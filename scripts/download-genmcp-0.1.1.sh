#!/bin/bash
# Download latest release version of gen-mcp

set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_ROOT="$(cd "$SCRIPT_DIR/.." && pwd)"
GENMCP_DIR="$PROJECT_ROOT/.genmcp"
BINARY_NAME="genmcp"

# Detect OS and architecture
OS=$(uname -s | tr '[:upper:]' '[:lower:]')
ARCH=$(uname -m)

case "$ARCH" in
    x86_64) ARCH="amd64" ;;
    arm64|aarch64) ARCH="arm64" ;;
    *) echo "Unsupported architecture: $ARCH"; exit 1 ;;
esac

case "$OS" in
    linux) PLATFORM="linux-${ARCH}" ;;
    darwin) PLATFORM="darwin-${ARCH}" ;;
    *) echo "Unsupported OS: $OS"; exit 1 ;;
esac

# Create .genmcp directory if it doesn't exist
mkdir -p "$GENMCP_DIR"

GENMCP_VERSION="v0.1.1"

echo "GenMCP Version: $GENMCP_VERSION"

# Download URL
ZIP_FILE="${BINARY_NAME}-${PLATFORM}.zip"
DOWNLOAD_URL="https://github.com/genmcp/gen-mcp/releases/download/${GENMCP_VERSION}/${ZIP_FILE}"

echo "Downloading from: $DOWNLOAD_URL"
curl -L -o "$GENMCP_DIR/${ZIP_FILE}" "$DOWNLOAD_URL"

# Extract
echo "Extracting..."
cd "$GENMCP_DIR"
unzip -q -o "${ZIP_FILE}"

# Find and rename the binary (could be genmcp-platform or just genmcp)
if [ -f "${BINARY_NAME}-${PLATFORM}" ]; then
    mv "${BINARY_NAME}-${PLATFORM}" "${BINARY_NAME}-${GENMCP_VERSION}"
fi

chmod +x "${BINARY_NAME}-${GENMCP_VERSION}"

# Clean up zip file
rm -f "${ZIP_FILE}"

echo "gen-mcp downloaded successfully to: $GENMCP_DIR/${BINARY_NAME}-${GENMCP_VERSION}"
echo "Version: $GENMCP_VERSION"

