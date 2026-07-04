#!/bin/bash
# McKinsey Deck Building — Dual-Platform Installer
# ./install.sh              → Claude Code (default)
# ./install.sh --antigravity → Antigravity
# ./install.sh --symlink     → dev mode (symlink instead of copy)
# ./install.sh --all         → install to all supported platforms

set -e

SKILL_NAME="mckinsey-deck"
SKILL_DIR="$(cd "$(dirname "$0")" && pwd)/skills/${SKILL_NAME}"

# Colors
GREEN='\033[0;32m'
BLUE='\033[0;34m'
NC='\033[0m'

log() { echo -e "${BLUE}→${NC} $1"; }
success() { echo -e "${GREEN}✓${NC} $1"; }

# Detect mode
TARGETS=()
USE_SYMLINK=false

for arg in "$@"; do
    case "$arg" in
        --antigravity) TARGETS+=("antigravity") ;;
        --symlink) USE_SYMLINK=true ;;
        --all) TARGETS=("claude" "antigravity" "cursor" "codex") ;;
    esac
done

# Default to Claude if nothing specified
[[ ${#TARGETS[@]} -eq 0 ]] && TARGETS=("claude")

# Validate skill directory exists
if [[ ! -f "${SKILL_DIR}/SKILL.md" ]]; then
    echo "Error: SKILL.md not found at ${SKILL_DIR}/SKILL.md"
    echo "Run this script from the repo root."
    exit 1
fi

# Install to each target
for TARGET in "${TARGETS[@]}"; do
    DEST="${HOME}/.${TARGET}/skills/${SKILL_NAME}"
    
    # Remove existing if present
    if [[ -d "$DEST" ]] || [[ -L "$DEST" ]]; then
        log "Removing existing ${TARGET} install..."
        rm -rf "$DEST"
    fi
    
    # Create parent directory
    mkdir -p "${HOME}/.${TARGET}/skills"
    
    if $USE_SYMLINK; then
        log "Symlinking ${SKILL_NAME} → ${TARGET} (dev mode)"
        ln -s "$SKILL_DIR" "$DEST"
    else
        log "Copying ${SKILL_NAME} → ${TARGET}"
        cp -r "$SKILL_DIR" "$DEST"
    fi
    
    success "Installed for ${TARGET}: ${DEST}"
done

echo ""
success "Done! ${SKILL_NAME} is ready."
echo ""
echo "Try these commands:"
echo "  /mckinsey:build \"AI strategy for a bank\""
echo "  /mckinsey:audit [paste your slides]"
echo "  /mckinsey:transform [paste your data]"
