#!/bin/bash
# Create a new tessl tile using the tessl CLI
# Usage: create-tile.sh <name> <type> [output-dir] [summary]
# Types: docs, rules, skill, mixed
#
# Examples:
#   create-tile.sh local/my-docs docs
#   create-tile.sh myorg/api-docs docs ./api-tile "API documentation"
#   create-tile.sh local/standards rules ./standards "Coding standards"
#   create-tile.sh local/deploy skill ./deploy-tile "Deployment automation"

set -e

NAME="${1:?Usage: create-tile.sh <name> <type> [output-dir] [summary]}"
TYPE="${2:?Usage: create-tile.sh <name> <type> [output-dir] [summary] (type: docs|rules|skill|mixed)}"
OUTPUT_DIR="${3:-./$(basename "$NAME")}"
SUMMARY="${4:-TODO: Add description}"

# Extract workspace and tile name
if [[ "$NAME" == *"/"* ]]; then
    WORKSPACE="${NAME%/*}"
    TILE_NAME="${NAME#*/}"
else
    WORKSPACE="local"
    TILE_NAME="$NAME"
    NAME="$WORKSPACE/$TILE_NAME"
fi

echo "Creating tile: $NAME"
echo "Type: $TYPE"
echo "Output: $OUTPUT_DIR"
echo "Workspace: $WORKSPACE"
echo ""

case "$TYPE" in
    docs)
        tessl tile new \
            --name "$NAME" \
            --summary "$SUMMARY" \
            --workspace "$WORKSPACE" \
            --path "$OUTPUT_DIR" \
            --docs
        ;;

    rules)
        tessl tile new \
            --name "$NAME" \
            --summary "$SUMMARY" \
            --workspace "$WORKSPACE" \
            --path "$OUTPUT_DIR" \
            --rules "example-rule"
        ;;

    skill)
        tessl tile new \
            --name "$NAME" \
            --summary "$SUMMARY" \
            --workspace "$WORKSPACE" \
            --path "$OUTPUT_DIR" \
            --skill-name "$TILE_NAME" \
            --skill-description "Describe what this skill does. Use when [specific triggers]."
        ;;

    mixed)
        tessl tile new \
            --name "$NAME" \
            --summary "$SUMMARY" \
            --workspace "$WORKSPACE" \
            --path "$OUTPUT_DIR" \
            --docs \
            --rules "example-rule" \
            --skill-name "$TILE_NAME" \
            --skill-description "Describe what this skill does. Use when [specific triggers]."
        ;;

    *)
        echo "Unknown type: $TYPE"
        echo "Valid types: docs, rules, skill, mixed"
        exit 1
        ;;
esac

echo ""
echo "Tile created at: $OUTPUT_DIR"
echo ""
echo "Next steps:"
echo "  1. Edit tile.json to update summary (if using placeholder)"
echo "  2. Add your content to the appropriate folders"
echo "  3. Validate with: tessl tile lint $OUTPUT_DIR"
