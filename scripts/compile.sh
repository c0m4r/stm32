#!/bin/bash

# Exit on error
set -e

# Configuration
FQBN="STMicroelectronics:stm32:GenF1:pnum=BLUEPILL_F103C8"
SKETCH="Blink"

echo "Compiling $SKETCH for $FQBN..."
arduino-cli compile --fqbn "$FQBN" "$SKETCH" --output-dir build

echo "Compilation successful!"
