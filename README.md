# Project Standards

Unified documentation, code, and branding standards for all earnerbaymalay projects.

## Brand: Nocta

- **Theme**: Dark-only, always
- **Fonts**: Geist / Geist Mono
- **Accent**: `#d4a843` (amber)
- **Badges**: `flat-square` style
- **Colors**:
  - Void: `#000000`
  - Void Elevated: `#0a0a0a`
  - FG: `#fafafa`
  - FG Muted: `#a3a3a3`
  - Accent: `#d4a843`
  - Success: `#22c55e`
  - Error: `#dc2626`
  - Warning: `#f59e0b`

## Quick Start

```bash
# Apply standards to a repo
./scripts/audit-repo.sh /path/to/repo
./scripts/install-hooks.sh
```

## Contents

```
standards/
├── STANDARDS.md
├── templates/
│   ├── README.md
│   ├── LICENSE
│   ├── .gitignore
│   ├── .env.example
│   ├── CONTRIBUTING.md
│   ├── CHANGELOG.md
│   ├── ci.yml
│   └── dependabot.yml
├── scripts/
│   ├── pre-commit
│   ├── pre-commit.cmd
│   ├── commit-msg
│   ├── commit-msg.cmd
│   ├── pre-push
│   ├── pre-push.cmd
│   ├── install-hooks.sh
│   ├── install-hooks.cmd
│   ├── install-hooks.ps1
│   ├── audit-repo.sh
│   ├── audit-repo.cmd
│   └── audit-repo.ps1
└── templates/
    ├── README.md
    ├── LICENSE
    ├── .gitignore
    ├── .env.example
    ├── CONTRIBUTING.md
    ├── CHANGELOG.md
    ├── ci.yml
    └── dependabot.yml
```

- `STANDARDS.md` — Full standards document
- `templates/` — Template files
- `scripts/` — Automation scripts
- `scripts/pre-commit` — Unix pre-commit hook
- `scripts/pre-commit.cmd` — Windows pre-commit hook
- `scripts/commit-msg` — Unix commit-msg hook
- `scripts/commit-msg.cmd` — Windows commit-msg hook
- `scripts/pre-push` — Unix pre-push hook
- `scripts/pre-push.cmd` — Windows pre-push hook
- `scripts/install-hooks.sh` — Unix hook installer
- `scripts/install-hooks.cmd` — Windows hook installer
- `scripts/install-hooks.ps1` — PowerShell hook installer
- `scripts/audit-repo.sh` — Unix audit script
- `scripts/audit-repo.cmd` — Windows audit script
- `scripts/audit-repo.ps1` — PowerShell audit script
- `templates/` — Template files

## Usage

### Audit a Repository

```bash
# Unix/Linux/macOS/WSL
./scripts/audit-repo.sh /path/to/repo

# Windows
scripts\audit-repo.cmd C:\path\to\repo

# PowerShell
./scripts/audit-repo.ps1 C:\path\to\repo
```

### Install Git Hooks

```bash
# Unix/Linux/macOS/WSL
./scripts/install-hooks.sh

# Windows CMD
scripts\install-hooks.cmd

# PowerShell
./scripts/install-hooks.ps1
```

### Apply Templates

Copy template files to your repo root:
```bash
cp standards/templates/README.md /path/to/repo/README.md
cp standards/templates/LICENSE /path/to/repo/LICENSE
cp standards/templates/.gitignore /path/to/repo/.gitignore
cp standards/templates/.env.example /path/to/repo/.env.example
cp standards/templates/CONTRIBUTING.md /path/to/repo/CONTRIBUTING.md
cp standards/templates/CHANGELOG.md /path/to/repo/CHANGELOG.md
mkdir -p /path/to/repo/.github/workflows
cp standards/templates/ci.yml /path/to/repo/.github/workflows/ci.yml
mkdir -p /path/to/repo/.github
cp standards/templates/dependabot.yml /path/to/repo/.github/dependabot.yml
```

## Standards Summary

### Repository Requirements
- [ ] README.md (Nocta branded)
- [ ] LICENSE (MIT OR Apache-2.0)
- [ ] .gitignore
- [ ] .env.example
- [ ] CONTRIBUTING.md
- [ ] CHANGELOG.md
- [ ] CI workflow (.github/workflows/ci.yml)
- [ ] GitHub Pages deploy (if applicable)

### Code Standards
- **Rust**: `cargo fmt`, `cargo clippy -D warnings`, `cargo test`
- **TypeScript**: `prettier --check`, `tsc --noEmit`, `npm test`
- **Commits**: Conventional Commits format

### Branding
- Dark-only theme
- Geist / Geist Mono fonts
- Amber `#d4a843` accent
- Flat-square badges
- Nocta dark-only theme

## Applying to Existing Repos

Run the audit script on each repo:
```bash
./scripts/audit-repo.sh ~/projects/promptpack-marketplace
./scripts/audit-repo.sh ~/projects/hwcert
./scripts/audit-repo.sh ~/projects/profile-repo
```

Then install hooks and apply missing templates.

## License

MIT OR Apache-2.0