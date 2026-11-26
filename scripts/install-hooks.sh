#!/usr/bin/env bash
# Install all git hooks for this project
# Run: ./scripts/install-hooks.sh

set -euo pipefail

RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m'

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_ROOT="$(git rev-parse --show-toplevel 2>/dev/null || echo "$(pwd)")"
HOOKS_DIR="$REPO_ROOT/.git/hooks"

log_info() { echo -e "${BLUE}[INFO]${NC} $1"; }
log_success() { echo -e "${GREEN}[OK]${NC} $1"; }
log_warning() { echo -e "${YELLOW}[WARN]${NC} $1"; }
log_error() { echo -e "${RED}[ERROR]${NC} $1"; }

if [ ! -d "$HOOKS_DIR" ]; then
    log_error "Not a git repository (no .git/hooks directory)"
    exit 1
fi

log_info "Installing git hooks from $SCRIPT_DIR"

# Copy hooks
for hook in pre-commit commit-msg pre-push; do
    src="$SCRIPT_DIR/$hook"
    dst="$HOOKS_DIR/$hook"
    
    if [ -f "$src" ]; then
        cp "$src" "$dst"
        chmod +x "$dst"
        log_success "Installed $hook"
    else
        log_warning "Source hook not found: $src"
    fi
done

# Verify installation
log_info "Verifying installation..."
for hook in pre-commit commit-msg pre-push; do
    if [ -x "$HOOKS_DIR/$hook" ]; then
        log_success "$hook: installed and executable"
    else
        log_error "$hook: missing or not executable"
    fi
done

log_success "All hooks installed successfully!"
echo ""
echo "Hooks installed:"
echo "  - pre-commit: runs fmt, clippy, prettier, tsc, secret scan"
echo "  - commit-msg: enforces Conventional Commits format"
echo "  - pre-push: runs cargo test + npm test"
echo ""
echo "To bypass hooks temporarily:"
echo "  git commit --no-verify"
echo "  git push --no-verify"