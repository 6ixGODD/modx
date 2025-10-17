#!/bin/sh
# ============================================================================
# Relative File Finder
# ============================================================================
# Description: Recursively find files with a specific extension
# Usage: relfind.sh <directory> <extension>
# Example: relfind.sh proto proto
# ============================================================================

set -e

# Get script directory
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"

# Source common utilities
# shellcheck source=bin/tools/common.sh
. "$SCRIPT_DIR/common.sh"

# Parse arguments
DIR="$1"
EXT="$2"

# Validate arguments
validate_args() {
    if [ -z "$DIR" ] || [ -z "$EXT" ]; then
        log_error "Missing required arguments"
        echo ""
        echo "Usage: $0 <directory> <extension>"
        echo "Example: $0 proto proto"
        exit 1
    fi

    if ! dir_exists "$DIR"; then
        die "Directory not found: $DIR"
    fi
}

# Find files
find_files() {
    find "$DIR" -type f -name "*.$EXT"
}

# Main
main() {
    validate_args
    find_files
}

main