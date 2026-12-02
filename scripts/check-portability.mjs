#!/usr/bin/env node
// Portability check: a user must not need MY filesystem layout to build or use a repo.
// Usage: node scripts/check-portability.mjs [repoPath] [--strict] [--quiet]
// Exit 1 on any FAIL (or any WARN with --strict). Zero dependencies; works on Windows, macOS, Linux.
import { execFileSync } from 'node:child_process';
import { readFileSync, existsSync, statSync } from 'node:fs';
import { join, basename, dirname, resolve, relative, isAbsolute } from 'node:path';

const args = process.argv.slice(2);
const strict = args.includes('--strict'), quiet = args.includes('--quiet');
const root = args.find((a) => !a.startsWith('--')) || process.cwd();
const res = { fail: [], warn: [] };
const fail = (id, f, m) => res.fail.push(`${id} ${f}: ${m}`);
const warn = (id, f, m) => res.warn.push(`${id} ${f}: ${m}`);

let files;
try {
  files = execFileSync('git', ['ls-files', '--cached', '--others', '--exclude-standard'], { cwd: root, encoding: 'utf8', maxBuffer: 1 << 26 }).split('\n').filter(Boolean);
} catch { console.error('not a git repo: ' + root); process.exit(2); }
files = files.filter((f) => existsSync(join(root, f)) && statSync(join(root, f)).isFile() && !/(^|\/)(node_modules|target|dist|\.git)\//.test(f) && !/\.(lock|png|jpg|jpeg|gif|ico|icns|svg|woff2?|ttf|zip|gz|bin|wasm|pdf)$/i.test(f) && !/(package-lock\.json|CHANGELOG\.md)$/.test(f) && !/(^|\/)gen\/schemas\//.test(f));
const read = (f) => { try { return readFileSync(join(root, f), 'utf8'); } catch { return ''; } };
const CODE = /\.(json|toml|ya?ml|sh|cmd|bat|ps1|mjs|cjs|js|ts|tsx|rs|py|cfg|ini)$/i;
const TESTISH = /(^|\/)(__tests__|tests?|fixtures?|__mocks__|examples?)\/|\.(test|spec)\.[a-z]+$/i;
const PLACEHOLDER = /^(you|me|u|user|username|name|example|builder|runner|palexus|claude|en-us|vagrant|ubuntu|\w*user\w*)$/i;
const escapes = (f, rel) => { const abs = resolve(root, dirname(f), rel); const r = relative(resolve(root), abs); return isAbsolute(rel) || r.startsWith('..') || isAbsolute(r); };
const SELF = /(^|\/)(check-portability\.mjs|audit-repo[^/]*|STANDARDS\.md|README\.md)$/;

for (const f of files) {
  const t = read(f); if (!t) continue; const base = basename(f); const code = CODE.test(f);
  // P1 hard-coded user paths
  if (!SELF.test(f) && !TESTISH.test(f)) {
    for (const m of t.matchAll(/[A-Za-z]:\\{1,2}Users\\{1,2}(\w+)|\/Users\/([A-Za-z][\w.-]*)\/|\/home\/([a-z][\w.-]*)\//g)) {
      const who = m[1] || m[2] || m[3]; if (PLACEHOLDER.test(who)) continue;
      (code ? fail : warn)('P1', f, `hard-coded user path "${m[0]}" — use env vars / relative paths`); break;
    }
  }
  // P2 dependencies that escape the repo
  if (base === 'Cargo.toml') for (const m of t.matchAll(/path\s*=\s*"([^"]+)"/g)) if (escapes(f, m[1])) fail('P2', f, `Cargo path dependency "${m[1]}" leaves the repo (use a git/registry dep)`);
  if (base === 'package.json') for (const m of t.matchAll(/"(?:file|link):([^"]+)"/g)) if (escapes(f, m[1])) fail('P2', f, `npm ${m[0]} leaves the repo`);
  if (base === 'package.json') { try { for (const w of [].concat(JSON.parse(t).workspaces?.packages || JSON.parse(t).workspaces || [])) if (typeof w === 'string' && escapes(f, w.replace(/\*.*$/, ''))) fail('P2', f, `npm workspace "${w}" leaves the repo`); } catch {} }
  if (/^requirements.*\.txt$/.test(base)) for (const m of t.matchAll(/^\s*(?:-e\s+)?(\.\.[\\/][^\s#]*)/gm)) if (escapes(f, m[1])) fail('P2', f, `pip requirement "${m[1]}" leaves the repo`);
  if (base === 'go.mod') for (const m of t.matchAll(/=>\s*(\.\.[\\/][^\s]*)/g)) if (escapes(f, m[1])) fail('P2', f, `go replace "${m[1]}" leaves the repo`);
  // P3 scripts reaching into sibling directories
  if (/\.(sh|cmd|bat|ps1)$/i.test(f) && !SELF.test(f) && /(cd|Set-Location|pushd)\s+["']?\.\.[\\/][A-Za-z]|["'(]\.\.[\\/](shared|[a-z][\w-]+)[\\/]/i.test(t)) warn('P3', f, 'script references a sibling directory (../x)');
  // P4 moving git dependencies
  if (base === 'Cargo.toml') for (const l of t.split('\n')) if (/git\s*=/.test(l) && /branch\s*=/.test(l) && !/(rev|tag)\s*=/.test(l)) warn('P4', f, 'git dependency tracks a branch; pin a tag or rev for reproducible installs');
}

// P5/P6/P7 install story
const has = (p) => existsSync(join(root, p));
const manifest = has('Cargo.toml') || has('src-tauri/Cargo.toml') || has('package.json') || has('pyproject.toml') || has('requirements.txt');
if (manifest) {
  if (!['scripts/prereqs.mjs', 'scripts/prereqs.sh', 'scripts/prereqs.ps1', 'scripts/setup.mjs', 'scripts/install.mjs', 'install.sh', 'install.ps1'].some(has)) warn('P5', '.', 'no guided prerequisite/install script (copy standards/templates/scripts/prereqs.mjs to scripts/)');
  const rd = has('README.md') ? read('README.md') : '';
  if (!/^#{1,3}\s*(prerequisites|requirements|pre-?reqs)\b/im.test(rd)) warn('P6', 'README.md', 'no "Prerequisites" section documenting required tools and the prereq script');
  const app = has('src-tauri/Cargo.toml') || (has('Cargo.toml') && /\[\[bin\]\]|tauri/.test(read('Cargo.toml')));
  if (app && !has('Cargo.lock') && !has('src-tauri/Cargo.lock')) warn('P7', '.', 'application without a committed Cargo.lock (builds not reproducible)');
}

const name = basename(root.replace(/[\\/]+$/, '') || '.');
if (!quiet || res.fail.length || (strict && res.warn.length)) {
  for (const l of res.fail) console.log(`  FAIL ${l}`);
  for (const l of res.warn) console.log(`  warn ${l}`);
  console.log(`portability ${name}: ${res.fail.length} fail, ${res.warn.length} warn`);
}
process.exit(res.fail.length || (strict && res.warn.length) ? 1 : 0);
