#!/bin/bash
# Validate a tessl tile and display results
# Usage: lint-tile.sh <tile-path>

set -e

TILE_PATH="${1:?Usage: lint-tile.sh <tile-path>}"

if [ ! -d "$TILE_PATH" ]; then
    echo "Error: Directory not found: $TILE_PATH"
    exit 1
fi

if [ ! -f "$TILE_PATH/tile.json" ]; then
    echo "Error: No tile.json found in $TILE_PATH"
    exit 1
fi

echo "Validating tile: $TILE_PATH"
echo "================================"

# Run tessl tile lint
if tessl tile lint "$TILE_PATH"; then
    echo ""
    echo "Tile is valid!"
else
    echo ""
    echo "Tile has issues. Please fix the errors above."
    exit 1
fi

# Show tile structure
echo ""
echo "Tile structure:"
echo "---------------"
if command -v tree &> /dev/null; then
    tree "$TILE_PATH"
else
    find "$TILE_PATH" -type f | sort
fi
