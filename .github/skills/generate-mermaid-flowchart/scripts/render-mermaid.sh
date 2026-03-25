#!/usr/bin/env bash
# render-mermaid.sh — Render a Mermaid .mmd file to PNG or SVG.
#
# Uses the local Mermaid CLI (mmdc). Requires @mermaid-js/mermaid-cli.
#
# Usage:
#   ./render-mermaid.sh INPUT_FILE [OUTPUT_FILE] [FORMAT]
#
# Arguments:
#   INPUT_FILE   Path to .mmd file (required)
#   OUTPUT_FILE  Output image path (default: <input_basename>.<format>)
#   FORMAT       png or svg (default: png)
#
# Examples:
#   ./render-mermaid.sh delivery-lifecycle.mmd
#   ./render-mermaid.sh diagram.mmd out.svg svg

set -euo pipefail

# --- Parse arguments ---
INPUT_FILE="${1:-}"
OUTPUT_FILE="${2:-}"
FORMAT="${3:-png}"

if [ -z "$INPUT_FILE" ]; then
    echo "Usage: render-mermaid.sh INPUT_FILE [OUTPUT_FILE] [FORMAT]" >&2
    exit 1
fi

if [ ! -f "$INPUT_FILE" ]; then
    echo "Error: Input file not found: $INPUT_FILE" >&2
    exit 1
fi

if ! command -v mmdc &>/dev/null; then
    echo "Error: mmdc not found. Install: npm install -g @mermaid-js/mermaid-cli" >&2
    exit 1
fi

# --- Validate format ---
if [ "$FORMAT" != "png" ] && [ "$FORMAT" != "svg" ]; then
    echo "Error: Format must be png or svg, got: $FORMAT" >&2
    exit 1
fi

# --- Determine output path ---
if [ -z "$OUTPUT_FILE" ]; then
    BASE_NAME="${INPUT_FILE%.*}"
    OUTPUT_FILE="${BASE_NAME}.${FORMAT}"
fi

# --- Ensure output directory exists ---
OUT_DIR=$(dirname "$OUTPUT_FILE")
if [ -n "$OUT_DIR" ] && [ ! -d "$OUT_DIR" ]; then
    mkdir -p "$OUT_DIR"
fi

# --- Render with mmdc ---
echo "Using Mermaid CLI (mmdc)..."
mmdc -i "$INPUT_FILE" -o "$OUTPUT_FILE" -e "$FORMAT"

if [ ! -f "$OUTPUT_FILE" ]; then
    echo "Error: Output file was not created: $OUTPUT_FILE" >&2
    exit 1
fi

if [ ! -s "$OUTPUT_FILE" ]; then
    rm -f "$OUTPUT_FILE"
    echo "Error: Output file is empty — the Mermaid syntax may be invalid." >&2
    exit 1
fi

SIZE=$(wc -c < "$OUTPUT_FILE" | tr -d ' ')
echo "Rendered ($SIZE bytes): $OUTPUT_FILE"
