#!/bin/bash
# Build DERP server binaries for Linux platforms
# Usage: ./build_derp_linux.sh [--strip] [--compress]

set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
STRIP=false
COMPRESS=false

# Parse command-line arguments
while [[ $# -gt 0 ]]; do
    case $1 in
        --strip)
            STRIP=true
            shift
            ;;
        --compress)
            COMPRESS=true
            shift
            ;;
        *)
            echo "Unknown option: $1"
            exit 1
            ;;
    esac
done

cd "$SCRIPT_DIR"

OUTPUT_DIR="dist"
mkdir -p "$OUTPUT_DIR"

# Define target architectures
declare -a ARCHITECTURES=("amd64" "arm64" "arm" "386")
declare -A GOARM_VALUES=( ["arm"]="7" )

echo "=========================================="
echo "Building DERP Server for Linux"
echo "=========================================="
echo "Go version: $(./tool/go version | cut -d' ' -f3)"
echo "Output directory: $OUTPUT_DIR"
echo ""

for ARCH in "${ARCHITECTURES[@]}"; do
    BINARY_NAME="derper-linux-${ARCH}"
    if [[ "$ARCH" == "arm" ]]; then
        BINARY_NAME="derper-linux-armv7"
        GOARM_VAL="${GOARM_VALUES[$ARCH]}"
    fi

    OUTPUT_PATH="$OUTPUT_DIR/$BINARY_NAME"

    echo "Building $BINARY_NAME..."

    if [[ "$ARCH" == "arm" ]]; then
        GOOS=linux GOARCH=arm GOARM="${GOARM_VAL}" CGO_ENABLED=0 \
            ./tool/go build -o "$OUTPUT_PATH" ./cmd/derper
    else
        GOOS=linux GOARCH="$ARCH" CGO_ENABLED=0 \
            ./tool/go build -o "$OUTPUT_PATH" ./cmd/derper
    fi

    # Optional: Strip debug symbols to reduce binary size
    if [[ "$STRIP" == "true" ]]; then
        echo "  Stripping debug symbols from $BINARY_NAME..."
        strip "$OUTPUT_PATH" || echo "  Warning: strip command failed (may not be available)"
    fi

    # Show binary size
    SIZE=$(ls -lh "$OUTPUT_PATH" | awk '{print $5}')
    echo "  ✓ Built successfully ($SIZE)"

    # Optional: Compress with gzip
    if [[ "$COMPRESS" == "true" ]]; then
        echo "  Compressing $BINARY_NAME..."
        gzip -k "$OUTPUT_PATH" || echo "  Warning: gzip command failed"
        COMPRESSED_SIZE=$(ls -lh "$OUTPUT_PATH.gz" 2>/dev/null | awk '{print $5}' || echo "N/A")
        echo "  ✓ Compressed ($COMPRESSED_SIZE)"
    fi

    echo ""
done

echo "=========================================="
echo "Build Summary"
echo "=========================================="
echo "Built binaries in $OUTPUT_DIR:"
ls -lh "$OUTPUT_DIR"/derper-linux-* 2>/dev/null || echo "No binaries found"

echo ""
echo "Version information:"
"$OUTPUT_DIR/derper-linux-amd64" --version || echo "Failed to get version"

echo ""
echo "To run the DERP server:"
echo "  ./$OUTPUT_DIR/derper-linux-amd64 -a :443 -c /path/to/config.yaml"
echo ""
echo "For more options, run:"
echo "  ./$OUTPUT_DIR/derper-linux-amd64 -h"
