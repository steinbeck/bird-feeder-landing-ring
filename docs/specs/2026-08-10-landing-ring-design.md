# Landing Ring for a Bird Feeder — Design Spec

Date: 2026-08-10
Printer: Bambu Lab H2S (build volume 340 x 320 x 340 mm)

## Purpose

A 3D-printed part that bolts underneath an existing bird feeder and gives common
European songbirds (blue tit, great tit, chaffinch, nuthatch, sparrow) a place to
perch and land at the seven feeding ports.

## Constraints on the feeder

Measured on the object, from a photograph of the base taken from below at an
angle (not part of this repository):

| Dimension | Value |
|---|---|
| Outer diameter of the feeder at the bottom | 230 mm |
| Exposed base plate (inner diameter of the plastic rim) | 170 mm |
| Drop of the plastic rim below the base plate | 1 mm |
| Bottom edge of a feeding port above the bottom of the rim | 20 mm |
| Number of feeding ports | 7, evenly spaced |

The plastic rim wraps the base plate over a width of 20–30 mm. Nothing can be
screwed there, so the mounting ring stays inside 170 mm.

The feeder hangs free. There is clear air below the landing ring; no allowance
for feet is needed.

## Research: grip diameter

The reliable rule in the literature is not a figure per species but this: the toes
should wrap **two thirds to three quarters** around the cross section.

| Source | Recommendation for small songbirds |
|---|---|
| Commercial perches (Germany) | 8–12 mm |
| US feeder practice (chickadee/finch) | 12.7 mm (1/2 in) |
| Larger visitors (blackbird, starling, greenfinch, woodpecker) | 16–20 mm |

**Decision: 14 mm grip equivalent.** Thin enough for a blue tit to get a secure
grip, thick enough that a blackbird does not slip off.

Sources:
- https://vogelgaleria.de/news/optimale-sitzstangen-fuer-voegel
- https://sweetfeetandbeak.com/pages/bird-perch-size-guide
- https://vcahospitals.com/know-your-pet/perches-for-birds
- https://avianbliss.com/bird-feeders-for-small-birds/

## Construction

A single part printed flat. The underside lies wholly in one plane on the bed
(z = 0). Three assemblies:

```
        +---- landing ring, 300 mm dia ----+
   =====|=====\                    /=======|=====   <- landing ring, 14 x 12 mm profile
               \       spoke      /
                \=====+====+=====/
                      |    |
                  +===+====+===+
                  | mounting   |                     <- 169 mm dia, 14 mm tall
                  |    ring    |
                  +============+
   -------------------------------------------       <- flat underside, z = 0
```

### Perch profile

Landing ring and spokes share one cross section:

- Width 14 mm
- Overall height 12 mm
- 5 mm vertical flank, semicircular dome of r = 7 mm on top

The semicircle continues the flank tangentially, so no overhang and no undercut
arise — it prints without supports. The rounded top sheds rainwater; no puddle
forms.

A truncated full circle was rejected: the cut edge would create an undercut that
cannot be printed.

### Landing ring

- Outer diameter 300 mm
- Centre line 286 mm, inner diameter 272 mm
- Overhang beyond the feeder rim: 35 mm all round

The 300 mm limit follows from the build volume: the short bed axis measures
320 mm, and a larger circle would leave no room for the brim that ASA needs on
this part.

### Spokes

- 7 off, evenly spaced, radial
- Aligned with the feeding ports, so each spoke doubles as a perch directly
  beneath "its" port
- Same perch profile as the landing ring
- Run from the outer edge of the mounting ring to the landing ring
- Flared at both ends to avoid a notch effect at the transitions

Clearance in height: the top of the spokes is at 12 mm, the bottom of the plastic
rim at 13 mm. One millimetre of air remains between 170 mm and 230 mm diameter,
where the rim passes over the spokes.

### Mounting ring

- Outer diameter 169 mm, inner diameter 137 mm, width 16 mm
- Height 14 mm
- The topmost millimetre engages the 1 mm deep recess in the base plate and
  centres the part by itself while bolting
- 5 screw holes evenly spaced on a 153 mm bolt circle
  - 4.5 mm clearance bore for M4 or 4 mm wood screws
  - 9 mm counterbore, 6 mm deep from below, so short screws (4 x 20 or 4 x 25)
    suffice and the head disappears flush

The 16 mm width leaves 3.5 mm of wall all round the 9 mm counterbore.

Fixing is from below directly into the base plate. Its thickness determines the
screw length and is established during assembly.

## Perching geometry

The landing ring sits 35 mm outside the feeder wall, its top 12 mm above the
underside of the part. The bottom edge of the feeding ports is at 33 mm, so
21 mm above the feet of a perched bird and 35 mm in front of it. A tit bridges
that by leaning forward; anything wanting to get closer perches on the spoke
directly beneath the port.

## Manufacturing

- **Material:** ASA or ASA-CF, PETG as a fallback. Not PLA — outdoors it turns
  brittle and UV-damaged within a season.
- **Orientation:** flat, as modelled. No supports needed.
- **Bed adhesion:** brim recommended. The contact area comes to roughly 250 cm²,
  which is ample; the warping risk with ASA lies in the large diameter.

Strength estimate: free spoke length 51.5 mm (from 169 mm to 272 mm dia), section
modulus W = 14 x 12² / 6 = 336 mm³. A 200 g load at the end of a spoke (magpie)
gives sigma = 0.3 MPa against roughly 40 MPa for ASA. Uncritical, even allowing
for layer adhesion.

## Implementation

A parametric OpenSCAD model. Every dimension above is a variable at the head of
the file, so adjustments need no work on the geometry itself.

## Deliberately out of scope

- Segmentation for larger ring diameters — a single piece was wanted
- Roof, weather or droppings protection
- Allowance for feet, since the feeder hangs free

---

# Addendum 2026-08-11: extension to 420 mm

The base ring was printed and fitted. The print itself was flawless, but the
geometry too small: the birds cannot make a clean approach.

## Cause

The first design worked from the 230 mm base diameter. What governs, however, is
the largest diameter of the feeder. Measured afterwards:

| Location | Circumference | Diameter |
|---|---|---|
| Section holding the feeding ports | — | 230 mm |
| Above that | 97 cm | 309 mm |
| Widest point | 103 cm | 328 mm |

The base ring at 300 mm therefore ends 14 mm radially **inside** the widest
point. It sits entirely beneath the overhang, with no clear air above it for a
bird to fly into.

## Solution

An outer landing ring of 420 mm made from seven identical segments. The bird
lands outside in clear air (46 mm of rim beyond the widest point) and hops
inwards along the arm to the feeding port.

The existing base ring stays in service. It was printed at 15 % infill, which
rules out drilling radially and glueing in dowels — past the first perimeter wall
a dowel would find almost nothing but cavity. So the load is clamped rather than
anchored: each segment ends in a saddle that grips the ring profile by positive
fit, held by a vertical M4 through-bolt with a nut below the flat underside of
the ring. The bolt is only ever loaded in clamping; the infill has no bearing on
how well it holds.

## Anatomy of a segment

| Section | Dimensions |
|---|---|
| Saddle | r = 137–165 mm, 38 mm wide, 22 mm tall, cavity built as a negative of the real ring geometry with 0.35 mm clearance |
| Clamping bolt | M4 x 25 countersunk, 4.5 mm bore at r = 143 mm, 7.7 mm of load-bearing material above the cavity |
| Arm | 48 mm, 14 x 12 mm perch profile, flared at both ends |
| Arc | 51.43 degrees at r = 203 mm, arc length 182 mm |
| Joint | 8 x 8 x 6 mm tongue in a groove with 0.4 mm clearance, both in the lower half of the profile and therefore on the bed while printing |

Part envelope 72 x 188 x 22 mm, 47.3 cm³. Four fit side by side on the bed.

## Verification

- Intersection of segment and base ring: empty — the saddle clears the ring
- Intersection of two neighbouring segments: 0.0000 mm³ — surface contact at the
  joint only
- Both parts manifold, `NoError`
- `landing_ring.scad` gained a parameter for the negative; the triangle set of
  the exported STL is demonstrably unchanged, so the printed part is
  geometrically identical

## Open

During assembly, check whether the 22 mm tall saddles (out to r = 165 mm) foul
the conical transition of the feeder. Judging by the photograph the feeder tapers
sharply enough in its lower section to leave clearance, but this was not measured.
