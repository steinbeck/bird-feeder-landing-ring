# Bird Feeder Landing Ring

A 3D-printed landing ring that bolts underneath a hanging bird feeder and gives
common European songbirds — blue tit, great tit, chaffinch, nuthatch, sparrow — a
place to perch and land at the feeding ports.

![Assembly](renders/03-assembly-iso.png)

The model is fitted to one particular feeder (230 mm base diameter, 7 feeding
ports, 170 mm exposed base plate), but it is fully parametric: every dimension is
a named variable at the top of the respective `.scad` file.

## Parts

| File | Qty | Description |
|---|---|---|
| `landing_ring.scad` | 1 | Base ring, 300 mm dia: mounting ring, 7 spokes, inner landing ring |
| `segment.scad` | 7 | Ring segment, extending the base ring to a 420 mm outer landing ring |
| `drill_guide.scad` | 1 | Jig for pre-drilling the clamping bolts in the base ring |
| `preview.scad` | — | Check view of the assembly with the feeder sketched in |

## Design

The grip cross section matches a round bar of 14 mm. The reliable rule from the
literature is not a figure per species but this: the toes should wrap two thirds
to three quarters around the perch. 14 mm is the compromise — thin enough for a
blue tit to get a secure grip, thick enough that a blackbird does not slip off.

The profile is a vertical flank with a semicircular dome on top. The semicircle
continues the flank tangentially, so there is no overhang and no undercut: it
prints without supports, and rain runs off.

The outer ring had to be added in a second pass. What governs the size is not the
base diameter of the feeder but its **widest point** — 328 mm here. A ring that
ends inside that sits in the lee of the overhang and leaves the birds no clear
approach.

## Printing

- **Material:** ASA or ASA-CF, PETG as a fallback. Not PLA — outdoors it turns
  brittle and UV-damaged within a season.
- **Orientation:** flat as modelled; every underside lies in one plane. No
  supports needed.
- **Brim:** recommended, especially for the 300 mm base ring.
- Four segments fit side by side on a 340 x 320 mm bed.

## Assembly

1. Bolt the base ring to the feeder's base plate from below, 5 countersunk
   4 x 20 screws. The ring centres itself on the 1 mm deep recess.
2. Slip the drill guide over the ring at each spoke junction and drill 4.5 mm
   vertically, seven times.
3. Fit the segments, sliding the tongue of each into the groove of its
   neighbour. Spread the last one slightly to close the ring.
4. One M4 x 25 countersunk screw down through each saddle, with a washer and a
   self-locking nut underneath.

The segments are clamped, not anchored: the saddle grips the ring profile by
positive fit and the bolt is only ever loaded in clamping. The infill of the base
ring therefore has no bearing on how well it holds — which matters, because the
ring in the photographs was printed at 15 % infill.

## Documentation

`docs/specs/` holds the design spec: the measured constraints, the research
behind the grip diameter, the strength estimates, and the addendum covering the
extension.

## Licence

CC BY 4.0
