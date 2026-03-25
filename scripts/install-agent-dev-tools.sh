#!/usr/bin/env bash
set -euo pipefail

SKIP_COMMON_TOOLS=0
SKIP_SKILL_TOOLS=0
FORCE=0
NODE_MAJOR="${NODE_MAJOR:-20}"

while [[ $# -gt 0 ]]; do
    case "$1" in
        --skip-common-tools)
            SKIP_COMMON_TOOLS=1
            shift
            ;;
        --skip-skill-tools)
            SKIP_SKILL_TOOLS=1
            shift
            ;;
        --force)
            FORCE=1
            shift
            ;;
        --node-major)
            NODE_MAJOR="${2:?missing value for --node-major}"
            shift 2
            ;;
        *)
            echo "Unknown argument: $1" >&2
            exit 1
            ;;
    esac
done

command_exists() {
    command -v "$1" >/dev/null 2>&1
}

if [[ "$(id -u)" -eq 0 ]]; then
    SUDO=""
elif command_exists sudo; then
    SUDO="sudo"
else
    echo "This script needs root privileges. Re-run as root or install sudo." >&2
    exit 1
fi

PACKAGE_MANAGER=""
for candidate in apt-get dnf yum pacman zypper brew; do
    if command_exists "$candidate"; then
        PACKAGE_MANAGER="$candidate"
        break
    fi
done

if [[ -z "$PACKAGE_MANAGER" ]]; then
    echo "No supported package manager found. Supported: apt-get, dnf, yum, pacman, zypper, brew." >&2
    exit 1
fi

ensure_packages() {
    local install_if_missing=0
    if [[ "$FORCE" -eq 1 ]]; then
        install_if_missing=1
    fi

    case "$PACKAGE_MANAGER" in
        apt-get)
            $SUDO apt-get update
            $SUDO apt-get install -y ca-certificates curl gnupg git jq python3 python3-pip ripgrep ffmpeg

            if ! command_exists node || [[ "$(node -p 'process.versions.node.split(".")[0]' 2>/dev/null || echo 0)" -lt 18 ]] || [[ "$FORCE" -eq 1 ]]; then
                install_nodesource_node
            fi

            if [[ "$SKIP_COMMON_TOOLS" -eq 0 ]]; then
                if apt-cache show gh >/dev/null 2>&1; then
                    $SUDO apt-get install -y gh
                else
                    echo "[warn] gh package not available in current apt sources; skipping GitHub CLI"
                fi
            fi
            ;;
        dnf)
            $SUDO dnf install -y git curl jq python3 python3-pip nodejs npm ripgrep ffmpeg
            [[ "$SKIP_COMMON_TOOLS" -eq 1 ]] || $SUDO dnf install -y gh || true
            ;;
        yum)
            $SUDO yum install -y git curl jq python3 python3-pip nodejs npm ripgrep ffmpeg
            [[ "$SKIP_COMMON_TOOLS" -eq 1 ]] || $SUDO yum install -y gh || true
            ;;
        pacman)
            $SUDO pacman -Sy --noconfirm git curl jq python python-pip nodejs npm ripgrep ffmpeg github-cli
            ;;
        zypper)
            $SUDO zypper --non-interactive install git curl jq python3 python3-pip nodejs npm ripgrep ffmpeg gh
            ;;
        brew)
            brew install git curl jq python ripgrep node ffmpeg gh
            ;;
    esac
}

install_nodesource_node() {
    echo "[install] Node.js ${NODE_MAJOR}.x via NodeSource"
    if [[ "$PACKAGE_MANAGER" != "apt-get" ]]; then
        echo "NodeSource setup is only implemented for apt-get. Install a recent Node.js manually for this platform." >&2
        exit 1
    fi

    $SUDO mkdir -p /etc/apt/keyrings
    curl -fsSL https://deb.nodesource.com/gpgkey/nodesource-repo.gpg.key | $SUDO gpg --dearmor -o /etc/apt/keyrings/nodesource.gpg
    echo "deb [signed-by=/etc/apt/keyrings/nodesource.gpg] https://deb.nodesource.com/node_${NODE_MAJOR}.x nodistro main" | $SUDO tee /etc/apt/sources.list.d/nodesource.list >/dev/null
    $SUDO apt-get update
    $SUDO apt-get install -y nodejs
}

ensure_npm_global_package() {
    local package_name="$1"
    local command_name="$2"

    if ! command_exists npm; then
        echo "npm is required before installing $package_name" >&2
        exit 1
    fi

    if command_exists "$command_name" && [[ "$FORCE" -eq 0 ]]; then
        echo "[skip] npm package $package_name already available"
        return
    fi

    echo "[install] npm package $package_name"
    npm install -g "$package_name"
}

ensure_packages

if [[ "$SKIP_SKILL_TOOLS" -eq 0 ]]; then
    ensure_npm_global_package "@mermaid-js/mermaid-cli" "mmdc"
fi

EXPECTED_COMMANDS=(git curl jq python3 node npm)
if [[ "$SKIP_COMMON_TOOLS" -eq 0 ]]; then
    EXPECTED_COMMANDS+=(rg gh)
fi
if [[ "$SKIP_SKILL_TOOLS" -eq 0 ]]; then
    EXPECTED_COMMANDS+=(ffmpeg mmdc)
fi

echo
echo "Tool status:"
for command_name in "${EXPECTED_COMMANDS[@]}"; do
    if command_exists "$command_name"; then
        printf '  [ok] %s\n' "$command_name"
    else
        printf '  [missing] %s\n' "$command_name"
    fi
done

echo
echo "Next step: copy .env.example to .env and set openrouter_url/openrouter_key if you plan to use AI image generation."