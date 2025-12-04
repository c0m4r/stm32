#!/bin/bash

# Exit on error
set -e

# Configuration
SKETCH="Blink"
BIN_FILE="build/${SKETCH}.ino.bin"
# Default port, can be overridden by argument
PORT="${1:-/dev/ttyUSB0}"

# Check if binary exists
if [ ! -f "$BIN_FILE" ]; then
    echo "Error: $BIN_FILE not found. Run ./scripts/compile.sh first."
    exit 1
fi

echo "Uploading $BIN_FILE to $PORT..."
echo "Make sure BOOT0 jumper is set to 1 and board is reset!"
stm32flash -w "$BIN_FILE" -v -g 0x0 "$PORT"

echo "Upload successful!"
echo "Set BOOT0 jumper back to 0 and reset the board to run the program."
