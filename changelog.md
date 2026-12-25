# Changelog

## 2026-12-24

Started PICOmingOut with KiCad 10 schematics for two versions of the board, one for a PCB fab and one for a desktop mill with 0.4 mm gaps. Both bring all 40 Pico pins out to 2.54 mm screw terminals, put a USB-C connector on the board, add a 4-way USB screw terminal for wiring up a different connector, and have four M3 mounting holes. The versions differ only in the USB-C connector and the CC resistors: the milled one uses a connector that plugs in from above, because its pads are far enough apart to mill.

The Pico slots in rather than being soldered. `hardware/lib` holds one part for the whole slot, two 1x20 sockets plus three pogo pins for the USB test pads (TP1 to TP3), placed from the Pico, Pico W, Pico 2 and Pico 2 W datasheets, which all agree on those positions. The debug and BOOTSEL pads have no pogo pins, because their positions differ between models.
