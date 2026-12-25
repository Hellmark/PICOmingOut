# PICOmingOut

A breakout board that helps your Raspberry Pi Pico come out: screw terminals for every pin, and a Micro-to-C transition.

Slot in a Pico with headers and use its USB through the USB-C connector on the board. Nothing is soldered to the Pico: the header pins go into sockets, and pogo pins touch the USB test pads underneath.

**Status:** the schematics are done. The board layouts are not started, and nothing has been built yet.

## Fits

The Pico, Pico W, Pico 2 and Pico 2 W, with header pins fitted pointing down. All four have their USB test pads in the same place.

## Two versions

| | [Fab](hardware/fab) | [Milled](hardware/mill) |
| --- | --- | --- |
| Made by | a PCB fab such as JLCPCB or PCBWay | a desktop mill, with 0.4 mm gaps |
| USB-C connector | HRO TYPE-C-31-M-12, plugs in from the side | G-Switch GT-USB-7051A, plugs in from above |
| CC resistors | 5.1 kΩ, 0603 | 5.1 kΩ, through-hole |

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

## License

Copyright Hellmark 2026. This source describes Open Hardware and is licensed under the [CERN-OHL-S v2](LICENSE). It is distributed without any express or implied warranty, including of merchantability, satisfactory quality and fitness for a particular purpose.

Source location: https://github.com/Hellmark/PICOmingOut
