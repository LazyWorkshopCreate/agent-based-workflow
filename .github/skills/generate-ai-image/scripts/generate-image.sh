#!/usr/bin/env bash
# generate-image.sh — Generate an AI image via OpenRouter API.
#
# By default, the Description is used directly as the image generation prompt.
# When --optimize-prompt is specified, an LLM is called first to craft an
# optimized prompt from the description before image generation.
# Reads API credentials from .env.
#
# Usage:
#   ./generate-image.sh "DESCRIPTION" [OUTPUT_FILE] [STYLE] [--optimize-prompt] [PROMPT_MODEL] [IMAGE_MODEL] [ENV_FILE]
#
# Arguments:
#   DESCRIPTION       Text description or full prompt for the image (required)
#   OUTPUT_FILE       Output image path (default: ai-image-<timestamp>.png)
#   STYLE             cover (1792x1024) or illustration (1024x1024, default)
#   --optimize-prompt Call an LLM to optimize the description into a refined prompt
#   PROMPT_MODEL      LLM for prompt optimization (default: openai/gpt-4o-mini)
#   IMAGE_MODEL       Image generation model (default: google/gemini-3.1-flash-image-preview)
#   ENV_FILE          Path to .env file (default: .env)
#
# Examples:
#   ./generate-image.sh "A detailed flat-design illustration of..." cover.png cover
#   ./generate-image.sh "agent-based workflow" cover.png cover --optimize-prompt

set -euo pipefail

PYTHON_CMD=""
if command -v python3 &>/dev/null; then
    PYTHON_CMD="python3"
elif command -v python &>/dev/null; then
    PYTHON_CMD="python"
fi

detect_media_type_from_file() {
    local file="$1"
    "$PYTHON_CMD" - "$file" <<'PY'
import sys
from pathlib import Path

path = Path(sys.argv[1])
data = path.read_bytes()[:512]
trimmed = data.lstrip(b"\xef\xbb\xbf \t\r\n")

if data.startswith(b"\x89PNG\r\n\x1a\n"):
    print("png")
elif data.startswith(b"\xff\xd8\xff"):
    print("jpeg")
elif data.startswith((b"GIF87a", b"GIF89a")):
    print("gif")
elif data.startswith(b"BM"):
    print("bmp")
elif len(data) >= 12 and data[:4] == b"RIFF" and data[8:12] == b"WEBP":
    print("webp")
elif trimmed.startswith(b"<svg") or (trimmed.startswith(b"<?xml") and b"<svg" in trimmed):
    print("svg")
else:
    print("unknown")
PY
}

extension_matches_media_type() {
    local ext="$1"
    local media_type="$2"
    case "$ext" in
        png) [ "$media_type" = "png" ] ;;
        jpg|jpeg) [ "$media_type" = "jpg" ] || [ "$media_type" = "jpeg" ] ;;
        bmp) [ "$media_type" = "bmp" ] ;;
        gif) [ "$media_type" = "gif" ] ;;
        webp) [ "$media_type" = "webp" ] ;;
        *) return 1 ;;
    esac
}

convert_image_to_target() {
    local input_file="$1"
    local output_file="$2"

    if command -v magick &>/dev/null; then
        magick "$input_file" "$output_file"
    elif command -v convert &>/dev/null; then
        convert "$input_file" "$output_file"
    elif command -v ffmpeg &>/dev/null; then
        ffmpeg -y -i "$input_file" "$output_file" >/dev/null 2>&1
    else
        echo "Error: image format mismatch and no converter available (install ImageMagick or ffmpeg)." >&2
        return 1
    fi
}

save_image_file_matching_extension() {
    local input_file="$1"
    local output_file="$2"
    local reported_type="${3:-}"
    local out_ext="${output_file##*.}"
    out_ext=$(echo "$out_ext" | tr '[:upper:]' '[:lower:]')

    case "$out_ext" in
        png|jpg|jpeg|bmp|gif|webp) ;;
        *)
            echo "Error: unsupported output extension: .$out_ext" >&2
            return 1
            ;;
    esac

    local detected_type="$reported_type"
    if [ -z "$detected_type" ]; then
        detected_type=$(detect_media_type_from_file "$input_file")
    fi
    detected_type=$(echo "$detected_type" | tr '[:upper:]' '[:lower:]')
    if [ "$detected_type" = "jpg" ]; then
        detected_type="jpeg"
    fi

    if [ "$detected_type" = "unknown" ]; then
        echo "Error: could not determine returned image format for $output_file" >&2
        return 1
    fi

    if extension_matches_media_type "$out_ext" "$detected_type"; then
        cp "$input_file" "$output_file"
    else
        echo "Note: API returned $detected_type but output expects $out_ext. Converting..."
        convert_image_to_target "$input_file" "$output_file"
        echo "Conversion complete: $detected_type -> $out_ext"
    fi

    local saved_type
    saved_type=$(detect_media_type_from_file "$output_file")
    if ! extension_matches_media_type "$out_ext" "$saved_type"; then
        echo "Error: saved file format mismatch: expected .$out_ext but wrote $saved_type" >&2
        return 1
    fi
}

# --- Parse arguments ---
OPTIMIZE_PROMPT=false
POSITIONAL_ARGS=()
for arg in "$@"; do
    case "$arg" in
        --optimize-prompt)
            OPTIMIZE_PROMPT=true
            ;;
        *)
            POSITIONAL_ARGS+=("$arg")
            ;;
    esac
done

DESCRIPTION="${POSITIONAL_ARGS[0]:-}"
OUTPUT_FILE="${POSITIONAL_ARGS[1]:-}"
STYLE="${POSITIONAL_ARGS[2]:-illustration}"
PROMPT_MODEL="${POSITIONAL_ARGS[3]:-openai/gpt-4o-mini}"
IMAGE_MODEL="${POSITIONAL_ARGS[4]:-google/gemini-3.1-flash-image-preview}"
ENV_FILE="${POSITIONAL_ARGS[5]:-.env}"

if [ -z "$DESCRIPTION" ]; then
    echo "Usage: generate-image.sh \"DESCRIPTION\" [OUTPUT_FILE] [STYLE] [PROMPT_MODEL] [IMAGE_MODEL] [ENV_FILE]" >&2
    exit 1
fi

if [ "$STYLE" != "cover" ] && [ "$STYLE" != "illustration" ]; then
    echo "Error: Style must be 'cover' or 'illustration', got: $STYLE" >&2
    exit 1
fi

if ! command -v curl &>/dev/null; then
    echo "Error: curl is required." >&2
    exit 1
fi

if ! command -v jq &>/dev/null; then
    echo "Error: jq is required for JSON parsing." >&2
    exit 1
fi

if [ -z "$PYTHON_CMD" ]; then
    echo "Error: python3 or python is required for image signature validation." >&2
    exit 1
fi

# --- Locate .env ---
if [ ! -f "$ENV_FILE" ]; then
    REPO_ROOT=$(git rev-parse --show-toplevel 2>/dev/null || true)
    if [ -n "$REPO_ROOT" ] && [ -f "$REPO_ROOT/$ENV_FILE" ]; then
        ENV_FILE="$REPO_ROOT/$ENV_FILE"
    else
        echo "Error: .env file not found." >&2
        exit 1
    fi
fi

# --- Read credentials ---
API_URL=$(grep -E '^\s*openrouter_url\s*=' "$ENV_FILE" | sed 's/^[^=]*=\s*//' | tr -d '"' | tr -d "'" | tr -d '\r')
API_KEY=$(grep -E '^\s*openrouter_key\s*=' "$ENV_FILE" | sed 's/^[^=]*=\s*//' | tr -d '"' | tr -d "'" | tr -d '\r')

if [ -z "$API_URL" ] || [ -z "$API_KEY" ]; then
    echo "Error: .env must contain openrouter_url and openrouter_key" >&2
    exit 1
fi

# --- Determine output path ---
if [ -z "$OUTPUT_FILE" ]; then
    TIMESTAMP=$(date +"%Y%m%d-%H%M%S")
    OUTPUT_FILE="ai-image-${TIMESTAMP}.png"
fi

OUT_EXT="${OUTPUT_FILE##*.}"
OUT_EXT=$(echo "$OUT_EXT" | tr '[:upper:]' '[:lower:]')
case "$OUT_EXT" in
    png|jpg|jpeg|bmp|gif|webp) ;;
    *)
        echo "Error: unsupported output extension: .$OUT_EXT" >&2
        exit 1
        ;;
esac

OUT_DIR=$(dirname "$OUTPUT_FILE")
if [ -n "$OUT_DIR" ] && [ ! -d "$OUT_DIR" ]; then
    mkdir -p "$OUT_DIR"
fi

# --- Determine image size ---
if [ "$STYLE" = "cover" ]; then
    IMAGE_SIZE="1792x1024"
    STYLE_GUIDE="Create a professional, eye-catching article cover image. Landscape format (1792x1024), clean composition, suitable as a WeChat article header. Bold visual impact, minimal clutter."
else
    IMAGE_SIZE="1024x1024"
    STYLE_GUIDE="Create a clear, informative illustration for an article. Square format (1024x1024), supports the article content visually. Clean and professional."
fi

# --- Step 1: Determine image prompt ---
if [ "$OPTIMIZE_PROMPT" = true ]; then
    echo "Step 1: Generating optimized image prompt via LLM..."

    SYSTEM_PROMPT="You are an expert at writing image generation prompts. Generate a detailed, vivid prompt for an AI image generator.

Style requirement: ${STYLE_GUIDE}

Rules:
- Output ONLY the prompt text, no explanations or preamble
- Be specific about composition, colors, style, and mood
- For tech articles, prefer flat design, modern illustration, isometric, or minimalist tech art
- Avoid requesting text or words in the image
- Keep the prompt under 200 words
- Use English for the prompt regardless of input language"

    PROMPT_BODY=$(jq -n \
        --arg model "$PROMPT_MODEL" \
        --arg system "$SYSTEM_PROMPT" \
        --arg user "Generate an image prompt for: $DESCRIPTION" \
        '{
            model: $model,
            messages: [
                { role: "system", content: $system },
                { role: "user", content: $user }
            ],
            max_tokens: 500
        }')

    PROMPT_RESPONSE=$(curl -sSL -X POST "${API_URL}/chat/completions" \
        -H "Authorization: Bearer ${API_KEY}" \
        -H "Content-Type: application/json" \
        -d "$PROMPT_BODY")

    IMAGE_PROMPT=$(echo "$PROMPT_RESPONSE" | jq -r '.choices[0].message.content' | sed 's/^[[:space:]]*//;s/[[:space:]]*$//')

    if [ -z "$IMAGE_PROMPT" ] || [ "$IMAGE_PROMPT" = "null" ]; then
        echo "Error: Failed to generate image prompt." >&2
        echo "Response: $PROMPT_RESPONSE" >&2
        exit 1
    fi

    echo "Optimized prompt:"
    echo "  $IMAGE_PROMPT"
    echo ""
else
    echo "Step 1: Using provided description as image prompt (no optimization)."
    IMAGE_PROMPT="$DESCRIPTION"
fi

# --- Save prompt to file ---
PROMPT_FILE="${OUTPUT_FILE%.*}.prompt.txt"
PROMPT_DIR=$(dirname "$PROMPT_FILE")
if [ -n "$PROMPT_DIR" ] && [ ! -d "$PROMPT_DIR" ]; then
    mkdir -p "$PROMPT_DIR"
fi
printf '%s' "$IMAGE_PROMPT" > "$PROMPT_FILE"
echo "Prompt saved: $PROMPT_FILE"
echo ""

# --- Step 2: Generate image ---
echo "Step 2: Generating image with $IMAGE_MODEL ($IMAGE_SIZE)..."

# Detect API style: models containing "dall-e" or "gpt-image" use images/generations,
# all others (including Nano Banana 2) use chat/completions with modalities.
if echo "$IMAGE_MODEL" | grep -qE "dall-e|gpt-image"; then
    # Legacy images/generations endpoint
    IMAGE_BODY=$(jq -n \
        --arg model "$IMAGE_MODEL" \
        --arg prompt "$IMAGE_PROMPT" \
        --arg size "$IMAGE_SIZE" \
        '{
            model: $model,
            prompt: $prompt,
            n: 1,
            size: $size,
            response_format: "b64_json"
        }')

    IMAGE_RESPONSE=$(curl -sSL -X POST "${API_URL}/images/generations" \
        -H "Authorization: Bearer ${API_KEY}" \
        -H "Content-Type: application/json" \
        -d "$IMAGE_BODY")

    # --- Save image (legacy) ---
    B64_DATA=$(echo "$IMAGE_RESPONSE" | jq -r '.data[0].b64_json // empty')
    IMAGE_URL_RESULT=$(echo "$IMAGE_RESPONSE" | jq -r '.data[0].url // empty')

    if [ -n "$B64_DATA" ]; then
        TEMP_FILE=$(mktemp)
        echo "$B64_DATA" | base64 -d > "$TEMP_FILE"
        save_image_file_matching_extension "$TEMP_FILE" "$OUTPUT_FILE"
        rm -f "$TEMP_FILE"
    elif [ -n "$IMAGE_URL_RESULT" ]; then
        TEMP_FILE=$(mktemp)
        curl -sSL -o "$TEMP_FILE" "$IMAGE_URL_RESULT"
        save_image_file_matching_extension "$TEMP_FILE" "$OUTPUT_FILE"
        rm -f "$TEMP_FILE"
    else
        echo "Error: Unexpected response format." >&2
        echo "Response: $IMAGE_RESPONSE" >&2
        exit 1
    fi
else
    # Chat completions endpoint with modalities (Nano Banana 2 / Gemini)
    IMAGE_BODY=$(jq -n \
        --arg model "$IMAGE_MODEL" \
        --arg prompt "$IMAGE_PROMPT" \
        '{
            model: $model,
            messages: [
                { role: "user", content: $prompt }
            ],
            modalities: ["image", "text"]
        }')

    IMAGE_RESPONSE=$(curl -sSL -X POST "${API_URL}/chat/completions" \
        -H "Authorization: Bearer ${API_KEY}" \
        -H "Content-Type: application/json" \
        -d "$IMAGE_BODY")

    # Extract base64 from data URL in choices[0].message.images[0].image_url.url
    DATA_URL=$(echo "$IMAGE_RESPONSE" | jq -r '.choices[0].message.images[0].image_url.url // empty')

    if [ -z "$DATA_URL" ]; then
        echo "Error: No images returned in response." >&2
        echo "Response: $IMAGE_RESPONSE" >&2
        exit 1
    fi

    # Extract media type and base64 data from the data URL
    RETURNED_TYPE=$(echo "$DATA_URL" | sed -n 's|^data:image/\([^;]*\);base64,.*|\1|p')
    B64_DATA=$(echo "$DATA_URL" | sed 's|^data:image/[^;]*;base64,||')

    TEMP_FILE=$(mktemp)
    echo "$B64_DATA" | base64 -d > "$TEMP_FILE"
    save_image_file_matching_extension "$TEMP_FILE" "$OUTPUT_FILE" "$RETURNED_TYPE"
    rm -f "$TEMP_FILE"
fi

if [ ! -f "$OUTPUT_FILE" ]; then
    echo "Error: Output file was not created: $OUTPUT_FILE" >&2
    exit 1
fi

if [ ! -s "$OUTPUT_FILE" ]; then
    echo "Error: Output file is empty." >&2
    exit 1
fi

SIZE=$(wc -c < "$OUTPUT_FILE" | tr -d ' ')
echo "Image saved ($SIZE bytes): $OUTPUT_FILE"
