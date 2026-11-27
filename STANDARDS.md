# PROJECT STANDARDS — Unified Documentation & Code Standards

**Organization:** earnerbaymalay  
**Brand:** Nocta (Dark-only, Geist/Geist Mono, Amber `#d4a843`)  
**Philosophy:** Local-first, zero cloud deps, dogfood everything, reuse aggressively, document as you go, no timeframes

---

## 1. REPOSITORY STANDARDS

### Required Files (Every Repo)
- `README.md`
  - Purpose: Project overview, usage, links
  - Template: [README Template](./templates/README.md)
- `LICENSE`
  - Purpose: MIT OR Apache-2.0
  - Template: [LICENSE](./templates/LICENSE)
- `.gitignore`
  - Purpose: Exclude build artifacts, secrets, IDE
  - Template: [.gitignore](./templates/.gitignore)
- `.env.example`
  - Purpose: Document all env vars
  - Template: [.env.example](./templates/.env.example)
- `CONTRIBUTING.md`
  - Purpose: Contribution guide
  - Template: [CONTRIBUTING.md](./templates/CONTRIBUTING.md)
- `CHANGELOG.md`
  - Purpose: Keep a changelog
  - Template: [CHANGELOG.md](./templates/CHANGELOG.md)
- `.github/workflows/ci.yml`
  - Purpose: CI/CD pipeline
  - Template: [CI Template](./templates/ci.yml)
- `.github/dependabot.yml`
  - Purpose: Dependency updates
  - Template: [Dependabot](./templates/dependabot.yml)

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
  <!-- Nocta badges: dark-only, amber accent -->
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
  <!-- Footer: Nocta branding, deployment info -->
</div>
```

### Badge Standards
- **Status**
  - Style: `flat-square`
  - Example: `![Active](https://img.shields.io/badge/Active-22c55e?style=flat-square)`
- **Version**
  - Style: `flat-square`
  - Example: `![v0.1.0](https://img.shields.io/badge/v0.1.0-000?style=flat-square)`
- **License**
  - Style: `flat-square`
  - Example: `![MIT](https://img.shields.io/badge/MIT-000?style=flat-square)`
- **Rust**
  - Style: `flat-square`
  - Example: `![Rust](https://img.shields.io/badge/Rust-000?style=flat-square&logo=rust)`
- **Tauri**
  - Style: `flat-square`
  - Example: `![Tauri 2](https://img.shields.io/badge/Tauri_2-000?style=flat-square&logo=tauri)`
- **Nocta**
  - Style: Custom
  - Example: `![Nocta](https://img.shields.io/badge/Nocta-Dark_Only-000?style=flat-square)`

### Colors
| Role | Hex | Usage |
|------|-----|-------|
| Void | `#000000` | Background |
| Void Elevated | `#0a0a0a` | Cards |
| FG | `#fafafa` | Primary text |
| FG Muted | `#a3a3a3` | Secondary text |
| Accent | `#d4a843` | **Primary brand** |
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
- [ ] Nocta dark-only theme
- [ ] Geist / Geist Mono fonts
- [ ] Amber `#d4a843` accent
- [ ] Badges in `flat-square` style
- [ ] Dark-mode only (no light mode)
- [ ] Consistent footer with brand
- [ ] GitHub Pages deployment (if applicable)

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
✅ Nocta branding present
✅ Badges use flat-square
✅ Conventional commits enforced
⚠️  Missing ARCHITECTURE.md
⚠️  Missing SECURITY.md
```

---

*Standards version: 1.0.0 | Updated: 2026-11-26 | Maintainer: earnerbaymalay*