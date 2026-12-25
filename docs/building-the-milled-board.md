# Building the milled board

The milled board is double-sided, 50 x 75.5 mm, and drawn for a mill that can cut 0.4 mm gaps. Its holes are not plated, so some parts are soldered on both sides, and the order matters.

**Nobody has built this board yet.** Mill one, and check it with a multimeter before plugging in a Pico.

## Files

The files are in [hardware/mill/production](../hardware/mill/production). They all start at the lower left corner of the board, seen from the top, so they line up with each other.

| File | What it is |
| --- | --- |
| `PICOmingOut-mill-F_Cu.gtl` | top copper |
| `PICOmingOut-mill-B_Cu.gbl` | bottom copper, drawn as seen through the board from the top |
| `PICOmingOut-mill.drl` | all holes |
| `PICOmingOut-mill-Edge_Cuts.gm1` | board outline and antenna notch |
| `PICOmingOut-mill-Engrave.gbr` | pin names, optional |

Mirror the bottom copper in the CAM software, or let it do so when the board is flipped. The two sides must line up well: drill the holes from one side, and use them or a pair of dowel pins to place the board after flipping it.

## Milling

| Setting | Value |
| --- | --- |
| Smallest gap | 0.4 mm |
| Thinnest trace | 0.3 mm, at the USB-C connector |
| Drills | 0.8, 1.0, 1.1, 1.2 and 3.2 mm |
| Antenna notch | 13 mm wide, 2 mm inside corners |

To put the pin names on the board, engrave the **Engrave** layer (User.1) lightly into the top copper. Do not engrave the silkscreen layer: its part outlines cross live traces and would cut them.

## Soldering order

1. **Seven wire links.** Push a short wire through each 0.8 mm via and solder it on both sides.
2. **Tape under the USB-C connector.** The connector has a grounded metal tab in the middle of each long side that rests on the board, right over the D+ and D− traces. Stick a small piece of Kapton tape over the traces at both spots, about 1.6 x 0.9 mm, without covering the pads.
3. **USB-C connector (J4).** Solder the 16 small pads on top, then all four shell tabs on the bottom. Also solder the two shell tabs that have a copper ring on top.
4. **Resistors (R1, R2).** Solder both ends of each on top, then the GND ends on the bottom as well.
5. **Pogo pins.** Fit three P75 pins at TP1, TP2 and TP3. All three are soldered on the bottom, and TP3 on top as well, so do these before the sockets. See the next section for the height.
6. **Sockets and screw terminals.** Solder on the bottom.

## Pogo pin height

The pins have to press on the pads under the Pico. With a standard 8.5 mm socket and normal header pins, the underside of the Pico sits about 11 mm above the board. A P75 pin is 16.5 mm long and squeezes by about 2.7 mm at most, so aim for roughly 12.3 mm of pin above the board.

To get them straight, plug the Pico into the unsoldered sockets, hold everything in place on the board, and tack the pogo pins from the bottom against the Pico. Then take the Pico off, slide the sockets out, and finish the TP3 joint on top.

## Before plugging in a Pico

Check with a multimeter that none of these are connected to each other: VBUS, GND, D+ and D−. D+ or D− connected to GND usually means the tape under the USB-C connector has slipped.
