# PROJECT STANDARDS — Unified Documentation & Code Standards

**Organization:** earnerbaymalay  
**Brand:** CyberSecure (Dark cyber theme, JetBrains Mono, Cyan `#569cd6`)  
**Philosophy:** Local-first, zero cloud deps, dogfood everything, reuse aggressively, document as you go, no timeframes

---

## 1. REPOSITORY STANDARDS

### Required Files (Every Repo)
| File | Purpose | Template |
|------|---------|----------|
| `README.md` | Project overview, usage, links | [README Template](./templates/README.md) |
| `LICENSE` | Apache-2.0 (+ `NOTICE`) or `MIT OR Apache-2.0` | [LICENSE](./templates/LICENSE) |
| `.gitignore` | Exclude build artifacts, secrets, IDE | [.gitignore](./templates/.gitignore) |
| `.env.example` | Document all env vars (only needed if the project reads env vars) | [.env.example](./templates/.env.example) |
| `CONTRIBUTING.md` | Contribution guide | [CONTRIBUTING.md](./templates/CONTRIBUTING.md) |
| `CHANGELOG.md` | Keep a changelog | [CHANGELOG.md](./templates/CHANGELOG.md) |
| `.github/workflows/ci.yml` | CI/CD pipeline | [CI Template](./templates/ci.yml) |
| `.github/dependabot.yml` | Dependency updates | [Dependabot](./templates/dependabot.yml) |
| `scripts/prereqs.mjs` | Guided prerequisite check/installer (see §7) | [prereqs.mjs](./templates/scripts/prereqs.mjs) |
| `.gitattributes` | `*.sh text eol=lf`, `*.cmd text eol=crlf` | - |

> **Alignment Notes:**
> - **Licensing:** `standards` itself and Palexus-branded repos use **Apache-2.0** paired with a root **`NOTICE`** file (see `./LICENSE` and `./NOTICE`). `templates/LICENSE` intentionally remains a dual `MIT OR Apache-2.0` template for downstream projects that opt for dual licensing.
> - **README Header:** Use [templates/PALEXUS_README_HEADER.md](./templates/PALEXUS_README_HEADER.md) for current Palexus / Nocta (`#d4a843` amber) headers; [templates/README.md](./templates/README.md) preserves the legacy CyberSecure layout.

### Optional Files
| File | When Required |
|------|---------------|
| `SECURITY.md` | Public security policy |
| `CODE_OF_CONDUCT.md` | Community projects |
| `ARCHITECTURE.md` | Complex systems |
| `docs/` | Extended documentation |

---

## 2. README STANDARD

### Structure (Required Sections)
```markdown
# Project Name

<div align="center">
  <!-- CyberSecure badges: dark cyber, cyan accent -->
</div>

---

## One-liner Description

**Tagline** — What problem does this solve?

<div align="center">
  <!-- Social/link badges -->
</div>

---

## Features
- Feature 1
- Feature 2

## Quick Start
```bash
# Minimal working example
```

## Installation
```bash
# Step-by-step
```

## Usage
```bash
# Common use cases
```

## Configuration
```toml
# Example config
```

## Architecture (Optional)
<!-- Mermaid diagram or description -->

## Tech Stack
`Rust` `TypeScript` `Tauri 2` `Ollama` ...

## Project Structure
```
project/
├── Cargo.toml
├── src/
└── ...
```

## Development
```bash
# build, test, lint, format commands
```

## Testing
```bash
# test commands
```

## CI/CD
<!-- Badge + brief description -->

## License
MIT OR Apache-2.0

---

<div align="center">
  <!-- Footer: CyberSecure branding, deployment info -->
</div>
```

### Badge Standards
| Type | Style | Example |
|------|-------|---------|
| Status | `flat-square` | `![Active](https://img.shields.io/badge/Active-569cd6?style=flat-square)` |
| Version | `flat-square` | `![v0.1.0](https://img.shields.io/badge/v0.1.0-000?style=flat-square)` |
| License | `flat-square` | `![MIT](https://img.shields.io/badge/MIT-000?style=flat-square)` |
| Rust | `flat-square` | `![Rust](https://img.shields.io/badge/Rust-000?style=flat-square&logo=rust)` |
| Tauri | `flat-square` | `![Tauri 2](https://img.shields.io/badge/Tauri_2-000?style=flat-square&logo=tauri)` |
| CyberSecure | Custom | `![CyberSecure](https://img.shields.io/badge/CyberSecure-Dark_Cyber-000?style=flat-square)` |

### Colors
| Role | Hex | Usage |
|------|-----|-------|
| Void | `#000000` | Background |
| Void Elevated | `#0a0a0a` | Cards |
| FG | `#e0e0e0` | Primary text |
| FG Muted | `#666666` | Secondary text |
| Accent | `#569cd6` | **Primary brand** - Cyan |
| Success | `#22c55e` | Active/valid |
| Error | `#dc2626` | Failed/invalid |
| Warning | `#f59e0b` | Pending |

---

## 3. PROJECT DOC STANDARDS

### Required Docs per Project
| Doc | Location | Purpose |
|-----|----------|---------|
| `README.md` | Root | Entry point |
| `ARCHITECTURE.md` | Root/`docs/` | System design |
| `DECISIONS.md` | Root/`docs/` | ADR log |
| `SPEC.md` | Root/`docs/` | API/spec |
| `CHANGELOG.md` | Root | Version history |

### ADR Format
```markdown
# ADR-001: Title

**Status:** Accepted/Proposed/Deprecated  
**Date:** YYYY-MM-DD  
**Context:** What problem?  
**Decision:** What we chose.  
**Consequences:** Trade-offs.  
**Alternatives:** What else considered.
```

### Obsidian Vault Structure
```
vault/
├── 00-META/
│   ├── MASTER_EXECUTION_PLAN.md
│   ├── ARCHITECTURE.md
│   └── DECISIONS.md
├── 01-PROJECT-NAME/
│   ├── README.md
│   ├── SPEC.md
│   └── ...
└── SHARED/
    ├── TAURI_TEMPLATE.md
    └── ...
```

### Frontmatter Standard
```yaml
---
project: project-name
status: active/planned/archived
tags: [rust, tauri, ollama]
dependencies: [tauri-rust-template, palexus-brain]
created: YYYY-MM-DD
updated: YYYY-MM-DD
---
```

---

## 4. CODE STANDARDS

### Rust
| Tool | Config | Standard |
|------|--------|----------|
| `rustfmt` | `rustfmt.toml` | 2021 edition, 100 col |
| `clippy` | `clippy.toml` | Deny warnings |
| `cargo-audit` | CI | No vulnerabilities |
| `cargo-deny` | CI | License/bans check |

### TypeScript/Frontend
| Tool | Config | Standard |
|------|--------|----------|
| `prettier` | `.prettierrc` | 2 space, semi, single quote |
| `eslint` | `.eslintrc.json` | TypeScript strict |
| `tsc` | `tsconfig.json` | `noUncheckedIndexedAccess` |

### Conventional Commits
```
<type>(<scope>): <description>

[optional body]

[optional footer]
```

**Types:** `feat`, `fix`, `docs`, `style`, `refactor`, `perf`, `test`, `chore`, `build`, `ci`

---

## 4. CI/CD STANDARDS

### Required Workflows
| Workflow | Trigger | Jobs |
|----------|---------|------|
| `ci.yml` | push, PR | lint, test, build |
| `release.yml` | tag `v*` | build, release, publish |
| `dependabot.yml` | schedule | auto-PR updates |
| `deploy-pages.yml` | push to main | GitHub Pages deploy |

### Matrix Strategy
```yaml
strategy:
  matrix:
    crate: [tauri-rust-template, hwcert, promptpack-marketplace]
    os: [ubuntu-latest, windows-latest, macos-latest]
```

---

## 5. BRANDING CHECKLIST

Every project must have:
- [ ] CyberSecure dark theme
- [ ] JetBrains Mono fonts
- [ ] Cyan `#569cd6` accent
- [ ] Badges in `flat-square` style
- [ ] Dark-mode only (no light mode)
- [ ] Consistent footer with brand
- [ ] GitHub Pages deployment (if applicable)

---

## 7. PORTABILITY & DISTRIBUTION (MANDATORY — everything here is built to be marketed and used by strangers)

**Rule: a user must never need my filesystem layout, my sibling repos, my tools or my accounts.**

| ID | Rule | Enforcement |
| :-- | :-- | :-- |
| P1 | No hard-coded user/home paths (`C:\Users\<name>`, `/home/<name>`, `/Users/<name>`) in code or config. Use env vars, `$HOME`, `%USERPROFILE%`, or paths relative to the script (`%~dp0`, `dirname "$0"`). | FAIL (code/config), warn (docs) |
| P2 | No dependency that leaves the repo: no Cargo `path = "../x"`, npm `file:../x` / `link:../x` / `../` workspaces, pip `-e ../x`, go `replace => ../x`. Use a git, registry or vendored dependency. | FAIL |
| P3 | Build/dev scripts must not reference sibling directories (`../x`) and must be self-locating (`cd "$(dirname "$0")"`, `cd /d "%~dp0"`). A build creates and uses its own output directory inside the repo. | warn |
| P4 | Git dependencies pin a `tag` or `rev`, not a moving `branch`. | warn |
| P5 | Every repo with a build manifest ships a **guided prerequisite script** `scripts/prereqs.mjs` (copy [templates/scripts/prereqs.mjs](./templates/scripts/prereqs.mjs), edit the `TOOLS` list). It detects what is missing, shows the exact per-OS install command, and asks before running it. `--check` = report only (CI), `--yes` = accept all, never installs without a human or `--yes`. | warn |
| P6 | README has a **Prerequisites** section (tool, version, why) that points to the prereq script. | warn |
| P7 | Applications commit `Cargo.lock` / `package-lock.json` for reproducible builds. | warn |
| P8 | Build scripts (`build.sh` / `build.cmd`) call the prereq script first and, where choices exist (install vs skip optional tool, target, features), present numbered options instead of failing. Force `eol=lf` for `*.sh` via `.gitattributes`. | review |

Check any repo: `node scripts/check-portability.mjs <repo> [--strict]` (exit 1 on FAIL; `--strict` also fails on warnings). It also runs from `scripts/audit-repo.sh` and from the global pre-commit hook on every commit (set `SKIP_PORTABILITY=1` only for an emergency).

---

## 6. REPO AUDIT TOOL

Run `./scripts/audit-repo.sh <path>` to check compliance.

```
✅ README.md exists
✅ LICENSE exists
✅ .gitignore exists
✅ .env.example exists
✅ CONTRIBUTING.md exists
✅ CHANGELOG.md exists
✅ CI workflow exists
✅ CyberSecure branding present
✅ Badges use flat-square
✅ Conventional commits enforced
⚠️  Missing ARCHITECTURE.md
⚠️  Missing SECURITY.md
```

---

*Standards version: 1.1.0 | Updated: 2026-12-02 | Maintainer: earnerbaymalay*