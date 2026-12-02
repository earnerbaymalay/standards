#!/usr/bin/env bash
# Repository audit script - checks compliance with standards
# Run: ./scripts/audit-repo.sh [path]

set -euo pipefail

RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m'

TARGET_DIR="${1:-$(pwd)}"
cd "$TARGET_DIR"

log_info() { echo -e "${BLUE}[INFO]${NC} $1"; }
log_success() { echo -e "${GREEN}[OK]${NC} $1"; }
log_warning() { echo -e "${YELLOW}[WARN]${NC} $1"; }
log_error() { echo -e "${RED}[FAIL]${NC} $1"; }

PASS=0
FAIL=0
WARN=0

check() {
    local desc="$1"
    local cmd="$2"
    if eval "$cmd" >/dev/null 2>&1; then
        log_success "$desc"
        ((PASS++))
    else
        log_error "$desc"
        ((FAIL++))
    fi
}

check_warn() {
    local desc="$1"
    local cmd="$2"
    if eval "$cmd" >/dev/null 2>&1; then
        log_success "$desc"
        ((PASS++))
    else
        log_warning "$desc"
        ((WARN++))
    fi
}

echo "========================================"
echo "  Repository Audit: $(basename "$TARGET_DIR")"
echo "========================================"
echo ""

log_info "Checking required files..."

# Required files
check "README.md exists" "[ -f README.md ]"
check "LICENSE exists" "[ -f LICENSE ]"
check ".gitignore exists" "[ -f .gitignore ]"
check_warn ".env.example exists (only needed if the project reads env vars)" "[ -f .env.example ]"
check "CONTRIBUTING.md exists" "[ -f CONTRIBUTING.md ]"
check "CHANGELOG.md exists" "[ -f CHANGELOG.md ]"

log_info "Checking CI/CD..."

# CI/CD
check "CI workflow exists" "[ -f .github/workflows/ci.yml ]"
check_warn "Release workflow exists" "[ -f .github/workflows/release.yml ]"
check_warn "Dependabot config exists" "[ -f .github/dependabot.yml ]"
check_warn "Pages deploy workflow exists" "[ -f .github/workflows/deploy-pages.yml ]"

log_info "Checking code standards..."

# Rust
if [ -f Cargo.toml ]; then
    check "cargo fmt passes" "cargo fmt --all -- --check"
    check "cargo clippy passes" "cargo clippy --workspace -- -D warnings"
    check_warn "cargo test passes" "cargo test --workspace --release"
fi

# Frontend
if [ -d frontend ]; then
    cd frontend
    check_warn "npm install works" "npm ci"
    check_warn "prettier passes" "npx prettier --check ."
    check_warn "TypeScript compiles" "npx tsc --noEmit"
    check_warn "npm test passes" "npm test"
    cd ..
fi

log_info "Checking branding..."

# Branding - CyberSecure: cyan accent #569cd6
check_warn "CyberSecure accent present in README" "grep -q '569cd6' README.md"
check_warn "Flat-square badges used" "grep -q 'flat-square' README.md"
check_warn "CyberSecure theme mentioned" "grep -qi 'cybersecure' README.md"

log_info "Checking git hooks..."

# Git hooks
if [ -d .git/hooks ]; then
    check_warn "pre-commit hook installed" "[ -x .git/hooks/pre-commit ]"
    check_warn "commit-msg hook installed" "[ -x .git/hooks/commit-msg ]"
    check_warn "pre-push hook installed" "[ -x .git/hooks/pre-push ]"
fi

log_info "Checking documentation..."

# Docs
check_warn "ARCHITECTURE.md exists" "[ -f ARCHITECTURE.md ]"
check_warn "DECISIONS.md exists" "[ -f DECISIONS.md ]"
check_warn "SPEC.md exists" "[ -f SPEC.md ]"
check_warn "docs/ directory exists" "[ -d docs ]"

log_info "Checking portability (STANDARDS.md section 7)..."
PORT_SCRIPT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)/check-portability.mjs"
if command -v node >/dev/null 2>&1 && [ -f "$PORT_SCRIPT" ]; then
    if node "$PORT_SCRIPT" "$TARGET_DIR"; then ((PASS++)) || true; else ((FAIL++)) || true; fi
else
    log_warning "node not found: portability check skipped"; ((WARN++)) || true
fi

echo ""
echo "========================================"
echo "  Summary"
echo "========================================"
log_success "Passed: $PASS"
log_warning "Warnings: $WARN"
log_error "Failed: $FAIL"
echo ""

if [ $FAIL -gt 0 ]; then
    exit 1
else
    exit 0
fi