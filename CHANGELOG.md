# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

---

## [1.0.0] - 2026-12-04

### Added
- Reusable GitHub Actions security and quality gates workflow (`.github/workflows/reusable-gates.yml`) with Gitleaks secret scanning, automatic stack detection, and Rust, Node/TypeScript, and Python checks (#1).
- Default `.github/CODEOWNERS` and reusable `templates/CODEOWNERS` (#1).
- Global AI git hooks (`hooks/global/pre-commit`, `hooks/global/commit-msg`, `hooks/global/post-commit`) enforcing branch locks, portability checks, secret/dotfile hygiene, Conventional Commits with `AI-Agent` trailer, and Obsidian worklog auto-logging (#1, #2).
- Portability & Distribution standard (`STANDARDS.md` section 7, rules P1–P8), zero-dependency checker (`scripts/check-portability.mjs`), guided prerequisite template (`templates/scripts/prereqs.mjs`), `.gitattributes` EOL rules, and `audit-repo.sh` integration (#2).
- Unified Palexus / Nocta README header and badge template (`templates/PALEXUS_README_HEADER.md`) (#1).
- Core engineering standards (`STANDARDS.md`), cross-platform audit and hook installation scripts (`scripts/`), and project templates (`templates/`).
- `NOTICE` file with attribution and Palexus branding reservation terms (#3).

### Changed
- Relicensed `standards` under the Apache License, Version 2.0 (`LICENSE`, `NOTICE`, `README.md`) while keeping `templates/LICENSE` available as a dual `MIT OR Apache-2.0` template for downstream projects (#3).
- Updated `STANDARDS.md` with non-breaking alignment notes for Apache-2.0 + `NOTICE`, conditional `.env.example` usage, and `templates/PALEXUS_README_HEADER.md`.

### Fixed
- Fixed PowerShell variable-delimiter parse error in `scripts/install-hooks.ps1` (`${hook}: installed` / `${hook}: missing`).
- Fixed portability checker P1 check to ignore placeholder usernames (#2).
- Supported `AI CLI WORK` paths containing spaces in global git hooks (#1).

---

*This changelog follows [Keep a Changelog](https://keepachangelog.com/en/1.0.0/).*
