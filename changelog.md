# Changelog

## 2026-12-24

Started PICOmingOut with KiCad 10 schematics for two versions of the board, one for a PCB fab and one for a desktop mill with 0.4 mm gaps. Both bring all 40 Pico pins out to 2.54 mm screw terminals, put a USB-C connector on the board, add a 4-way USB screw terminal for wiring up a different connector, and have four M3 mounting holes. The versions differ only in the USB-C connector and the CC resistors: the milled one uses a connector that plugs in from above, because its pads are far enough apart to mill.

The Pico slots in rather than being soldered. `hardware/lib` holds one part for the whole slot, two 1x20 sockets plus three pogo pins for the USB test pads (TP1 to TP3), placed from the Pico, Pico W, Pico 2 and Pico 2 W datasheets, which all agree on those positions. The debug and BOOTSEL pads have no pogo pins, because their positions differ between models.

## 2026-12-24 (board layouts)

Both boards are laid out at 50 x 75.5 mm, with the pin terminals along the long edges, the USB-C connector and USB terminal at the Pico's USB end, and an M3 hole in each corner. A 13 mm wide notch at the other end keeps copper and board away from the antenna on the W models, as their datasheets ask. The fab board passes KiCad's design rule check with only silkscreen warnings at the board edge, and the milled board passes with none.

The milled board keeps 0.4 mm between all copper of different nets and has its own copies of the parts in `hardware/lib` (names ending in `_Mill`), without copper where an unplated hole could not be soldered. Its vertical USB-C connector has grounded metal tabs that rest on the board over the data traces, so it needs tape there. That, the wire links and the soldering order are in `docs/building-the-milled-board.md`. Pin names for engraving are on a separate Engrave layer, because the silkscreen crosses live traces.

## 2026-12-24 (manufacturing files)

Added the files to make both boards: a zip of Gerbers and drill files to upload to a fab, and separate copper, drill, outline and engraving files for a mill. `hardware/export.sh` checks both boards and writes them again after a change. Reading the milled files back confirmed at least 0.4 mm between copper areas, and that all 108 holes line up with their pads.
