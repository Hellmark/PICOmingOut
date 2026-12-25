# PICOmingOut

A breakout board that helps your Raspberry Pi Pico come out: screw terminals for every pin, and a Micro-to-C transition.

Slot in a Pico with headers and use its USB through the USB-C connector on the board. Nothing is soldered to the Pico: the header pins go into sockets, and pogo pins touch the USB test pads underneath.

**Status:** both boards are drawn and pass KiCad's checks, but nobody has built one yet.

| Fab version | Milled version |
| --- | --- |
| ![Fab board, top](docs/images/fab-top.png) | ![Milled board, top](docs/images/mill-top.png) |

## Fits

The Pico, Pico W, Pico 2 and Pico 2 W, with header pins fitted pointing down. All four have their USB test pads in the same place.

## Two versions

| | [Fab](hardware/fab) | [Milled](hardware/mill) |
| --- | --- | --- |
| Made by | a PCB fab such as JLCPCB or PCBWay | a desktop mill, with 0.4 mm gaps |
| USB-C connector | HRO TYPE-C-31-M-12, plugs in from the side | G-Switch GT-USB-7051A, plugs in from above |
| CC resistors | 5.1 kΩ, 0603 | 5.1 kΩ, through-hole |
| Size | 50 x 75.5 mm | 50 x 75.5 mm |

The milled board's holes are not plated, and its USB-C connector needs a bit of tape under it: follow [Building the milled board](docs/building-the-milled-board.md).

The notch at the bottom keeps the board clear of the antenna on the Pico W and Pico 2 W.

## Connections

| Part | What it is |
| --- | --- |
| J1 | screw terminals for Pico pins 1-20 |
| J2 | screw terminals for Pico pins 21-40 |
| J3 | screw terminals for USB (VBUS, D−, D+, GND), for wiring up a different USB connector |
| J4 | USB-C connector |
| H1-H4 | M3 mounting holes |

A USB-C connector or breakout wired to J3 needs its own 5.1 kΩ resistors on CC1 and CC2.

**Use one USB port at a time.** J3, J4 and the Pico's own Micro-B port share the same power and data lines.

## Making one

| Version | File | How |
| --- | --- | --- |
| Fab | [PICOmingOut-fab-gerbers.zip](hardware/fab/production/PICOmingOut-fab-gerbers.zip) | Upload it to the fab. 2 layers, 1.6 mm thick, 1 oz copper; the usual default settings are fine |
| Milled | [hardware/mill/production](hardware/mill/production) | See [Building the milled board](docs/building-the-milled-board.md) |

After changing a board in KiCad, run `hardware/export.sh` to check both boards and write these files again.

## Parts

| Part | Quantity | Notes |
| --- | --- | --- |
| 1x20 socket, 2.54 mm | 2 | standard 8.5 mm height |
| P75 pogo pin, 16.5 mm long | 3 | TP1-TP3, about 12.3 mm above the board |
| 2.54 mm screw terminal, 20-way | 2 | drawn for the Xinya XY308-2.54 |
| 2.54 mm screw terminal, 4-way | 1 | same series |
| USB-C connector | 1 | see the table above, it differs per version |
| 5.1 kΩ resistor | 2 | see the table above |

## License

Copyright Hellmark 2026. This source describes Open Hardware and is licensed under the [CERN-OHL-S v2](LICENSE). It is distributed without any express or implied warranty, including of merchantability, satisfactory quality and fitness for a particular purpose.

Source location: https://github.com/Hellmark/PICOmingOut
