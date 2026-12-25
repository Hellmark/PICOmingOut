#!/bin/bash
# Check both boards, then write the manufacturing files to <version>/production.
# Coordinates start at the lower left corner of the board.
set -e
cd "$(dirname "$0")"

check() {
    kicad-cli pcb drc --severity-error --schematic-parity --exit-code-violations -o "$2" "$1" > /dev/null ||
        { echo "$1 fails the design rule check, see $2"; exit 1; }
}

tmp=$(mktemp -d)
check fab/PICOmingOut-fab.kicad_pcb "$tmp/fab.rpt"
check mill/PICOmingOut-mill.kicad_pcb "$tmp/mill.rpt"
rm -r "$tmp"

# Fab: one zip to upload
out=fab/production
rm -rf "$out"; mkdir -p "$out/gerbers"
kicad-cli pcb export gerbers -o "$out/gerbers/" --use-drill-file-origin --subtract-soldermask \
    -l F.Cu,B.Cu,F.Mask,B.Mask,F.Paste,F.Silkscreen,B.Silkscreen,Edge.Cuts fab/PICOmingOut-fab.kicad_pcb > /dev/null
kicad-cli pcb export drill -o "$out/gerbers/" --drill-origin plot --excellon-separate-th \
    --excellon-units mm fab/PICOmingOut-fab.kicad_pcb > /dev/null
(cd "$out/gerbers" && zip -qX ../PICOmingOut-fab-gerbers.zip ./*)
rm -r "$out/gerbers"

# Mill: copper, outline and engraving as Gerbers, all holes in one drill file
out=mill/production
rm -rf "$out"; mkdir -p "$out"
kicad-cli pcb export gerbers -o "$out/" --use-drill-file-origin --no-netlist \
    -l F.Cu,B.Cu,Edge.Cuts,User.1 mill/PICOmingOut-mill.kicad_pcb > /dev/null
kicad-cli pcb export drill -o "$out/" --drill-origin plot --excellon-units mm mill/PICOmingOut-mill.kicad_pcb > /dev/null
rm -f "$out"/*.gbrjob

echo "Wrote fab/production and mill/production"
