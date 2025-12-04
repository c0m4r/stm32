# Arduino CLI setup

```bash
sudo apt install stm32flash
arduino-cli config add board_manager.additional_urls https://github.com/stm32duino/BoardManagerFiles/raw/main/package_stmicroelectronics_index.json
arduino-cli core update-index
arduino-cli core install STMicroelectronics:stm32
arduino-cli core list
arduino-cli config dump
```

# STM32 setup

The Blue Pill's micro USB port does not work for programming out of the box — it's just for power. The STM32F103C8 chip doesn't have a native USB bootloader.

You have two options:

## Option A: Use a USB-to-Serial adapter (recommended, works with stm32flash)
Connect a separate USB-to-Serial adapter (like CH340, CP2102, or FTDI):

- Adapter TX → Blue Pill PA10 (RX1)
- Adapter RX → Blue Pill PA9 (TX1)
- Adapter GND → Blue Pill GND

Power via micro USB (or adapter's 3.3V if available)

Then set BOOT0 to 1, reset, and run 

```bash
./scripts/upload.sh
```

## Option B: Use ST-Link programmer

If you have an ST-Link V2 (cheap clones exist), you can flash via SWD pins. This requires installing STM32CubeProgrammer.

# Upload

1. Connect your USB-to-Serial adapter to the Blue Pill:

- Adapter TX → Blue Pill PA10 (RX)
- Adapter RX → Blue Pill PA9 (TX)
- Adapter GND → Blue Pill GND

2. Set BOOT0 jumper to 1 (move it to the position closer to the edge of the board)
3. Reset the board (press the reset button)
4. Run the upload script:

```bash
./scripts/upload.sh
# Or specify a different port:
./scripts/upload.sh /dev/ttyACM0
```

After upload completes, set BOOT0 jumper back to 0 and reset the board — the LED should start blinking!
