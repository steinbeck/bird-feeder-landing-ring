// =============================================================================
// Ring segment — extends the existing landing ring outwards
// -----------------------------------------------------------------------------
// Seven identical parts form a closed outer landing ring. Each one has three
// sections:
//
//   Saddle   grips the profile of the existing base ring by positive fit, right
//            at a spoke junction. Held by a vertical M4 through-bolt with a nut
//            below the ring. The bolt is only ever loaded in clamping, never in
//            pull-out, so the infill of the base ring is irrelevant to how well
//            it holds.
//   Arm      radial extension outwards, same perch profile.
//   Arc      circular arc spanning 360/7 = 51.43 degrees, interlocking with its
//            neighbours through a tongue and groove joint.
//
// The saddle cavity is produced as a difference against the real ring geometry
// from landing_ring.scad, inflated by the fit clearance. It therefore matches the
// widened spoke junction exactly.
//
// Printing: flat as modelled, underside flat, no supports. 7 off.
// =============================================================================

include <landing_ring.scad>
draw_base_ring = false;   // only use the modules and dimensions from landing_ring.scad

part = "segment";         // "segment" or "guide"


// -----------------------------------------------------------------------------
// The one dimension that follows from the width of the feeder
// -----------------------------------------------------------------------------
// Measured on the object: above the 230 mm wide section holding the feeding ports
// the feeder grows to 97 cm in circumference and further to 103 cm. That is
// 309 mm and 328 mm in diameter. The base ring at 300 mm therefore ends 14 mm
// radially INSIDE the widest point — it sits entirely beneath the overhang, which
// is why the birds have no clear approach. That is exactly what the outer ring fixes.
//
// A bird lands outside in clear air and hops inwards along the arm to the feeding
// port. 420 mm leaves 46 mm of free rim beyond the widest point and a 48 mm arm
// as the path inwards.

house_circ_max = 1030;                     // measured, in mm
house_d_max    = house_circ_max / PI;      // 327.8 mm

outer_ring_d   = 420;


// -----------------------------------------------------------------------------
// Saddle
// -----------------------------------------------------------------------------

saddle_clear = 0.35;  // fit clearance against the base ring, all round
saddle_r_i   = 137;   // starts just inside the inner edge of the ring (136)
saddle_len   = 28;    // radial length, ends at r = 165
saddle_w     = 38;    // tangential width; the spoke junction measures 25.9 there,
                      // which leaves a good 4 mm of side wall
saddle_h     = 22;    // height; 9.65 mm remain above the ring cavity, and
                      // 7.7 mm of load-bearing material after the countersink
saddle_taper = 2;     // inset of the top face, giving sloped flanks

m4_d         = 4.5;   // clearance
m4_head_d    = 8.4;   // countersunk M4 head to DIN 965


// -----------------------------------------------------------------------------
// Joint between two segments
// -----------------------------------------------------------------------------
// Tongue and groove sit in the lower half of the profile and therefore rest
// directly on the bed while printing. The groove roof is a short bridge spanning
// 8.4 mm.

tongue_w    = 8;
tongue_h    = 6;
tongue_l    = 8;
joint_clear = 0.4;


// -----------------------------------------------------------------------------
// Derived dimensions
// -----------------------------------------------------------------------------

outer_r_o  = outer_ring_d / 2;
outer_r_m  = outer_r_o - perch_r;        // centre line of the outer ring
seg_angle  = 360 / n_feed_holes;         // 51.4286 degrees

arm_r0     = saddle_r_i + saddle_len - 10;   // the arm starts inside the saddle
arm_len    = outer_r_m - arm_r0;
arm_flare  = min(18, arm_len / 3);       // stays valid for a smaller ring too

screw_r    = ring_r_m;                   // bore through ring and spoke tip

guide_h    = 32;                         // guide length of the drill jig


assert(arm_len > 2 * arm_flare + 5,
       "outer_ring_d is too small for a sensible arm");

assert(outer_ring_d > house_d_max + 40,
       "outer_ring_d leaves less than 20 mm of free rim beyond the widest point of the feeder");


// =============================================================================
// Parts
// =============================================================================

// Negative of the existing base ring, inflated by saddle_clear.
// Only the landing ring and the single spoke at angle 0 are needed.
module base_ring_negative() {
    landing_ring(grow = saddle_clear);
    spoke(grow = saddle_clear);
}


// Block over the spoke junction, slightly inset towards the top.
module saddle_block() {
    hull() {
        translate([saddle_r_i, -saddle_w / 2, 0])
            cube([saddle_len, saddle_w, eps]);
        translate([saddle_r_i + saddle_taper,
                   -(saddle_w - 2 * saddle_taper) / 2,
                   saddle_h - eps])
            cube([saddle_len - 2 * saddle_taper,
                  saddle_w - 2 * saddle_taper, eps]);
    }
}


module clamp_screw() {
    translate([screw_r, 0, 0]) {
        translate([0, 0, -1])
            cylinder(d = m4_d, h = saddle_h + 2);
        // 90 degree countersink, wide end at the top face
        translate([0, 0, saddle_h - (m4_head_d - m4_d) / 2])
            cylinder(d1 = m4_d, d2 = m4_head_d, h = (m4_head_d - m4_d) / 2 + eps);
    }
}


// Radial arm, flared at both ends like the spokes of the base ring.
module arm() {
    hull() {
        spoke_slice(arm_r0, saddle_w / perch_w);
        spoke_slice(arm_r0 + arm_flare, 1);
    }
    hull() {
        spoke_slice(arm_r0 + arm_flare, 1);
        spoke_slice(outer_r_m - arm_flare, 1);
    }
    hull() {
        spoke_slice(outer_r_m - arm_flare, 1);
        spoke_slice(outer_r_m, flare_tip);
    }
}


module arc() {
    rotate([0, 0, -seg_angle / 2])
        rotate_extrude(angle = seg_angle, $fn = ring_fn)
            translate([outer_r_m, 0])
                perch_profile_2d();
}


// Tongue at the leading end of the arc, slightly tapered for easy entry.
module tongue() {
    rotate([0, 0, seg_angle / 2])
        translate([outer_r_m, 0, 0])
            hull() {
                translate([-tongue_w / 2, 0, 0])
                    cube([tongue_w, eps, tongue_h]);
                translate([-(tongue_w - 1.5) / 2, tongue_l - eps, 0])
                    cube([tongue_w - 1.5, eps, tongue_h - 1]);
            }
}


// Groove at the trailing end of the arc, receives the tongue of the neighbour.
module groove() {
    rotate([0, 0, -seg_angle / 2])
        translate([outer_r_m, 0, 0])
            translate([-(tongue_w + joint_clear) / 2, -eps, -eps])
                cube([tongue_w + joint_clear,
                      tongue_l + joint_clear,
                      tongue_h + joint_clear / 2]);
}


module segment() {
    difference() {
        union() {
            saddle_block();
            arm();
            arc();
            tongue();
        }
        base_ring_negative();
        groove();
        clamp_screw();
    }
}


// Small jig for pre-drilling the seven holes in the existing base ring.
// Grips ring and spoke junction by positive fit just like the saddle; the long
// guide keeps the 4.5 mm drill vertical.
module drill_guide() {
    difference() {
        hull() {
            translate([saddle_r_i, -saddle_w / 2, 0])
                cube([saddle_len, saddle_w, eps]);
            translate([saddle_r_i + saddle_taper,
                       -(saddle_w - 2 * saddle_taper) / 2, guide_h - eps])
                cube([saddle_len - 2 * saddle_taper,
                      saddle_w - 2 * saddle_taper, eps]);
        }
        base_ring_negative();
        translate([screw_r, 0, -1])
            cylinder(d = m4_d, h = guide_h + 2);
    }
}


if (part == "segment") segment();
else if (part == "guide") drill_guide();


// =============================================================================
// Check dimensions
// =============================================================================

echo(str("Outer ring: ", outer_ring_d, " mm dia, overhang beyond the feeder base: ",
         (outer_ring_d - house_d) / 2, " mm per side"));
echo(str("Widest point of the feeder: ", round(house_d_max),
         " mm dia — free rim outside: ", round((outer_ring_d - house_d_max) / 2), " mm"));
echo(str("Base ring at ", ring_d, " mm sits ", round((house_d_max - ring_d) / 2),
         " mm INSIDE the widest point (cause of the problem)"));
echo(str("Extension beyond the base ring: ", outer_r_o - ring_r_o, " mm"));
echo(str("Segment angle: ", seg_angle, " deg, arc length: ",
         round(outer_r_m * seg_angle * PI / 180), " mm"));
echo(str("Chord of one segment: ",
         round(2 * outer_r_o * sin(seg_angle / 2)), " mm"));
echo(str("Arm length: ", arm_len, " mm"));
echo(str("Bore in the base ring: ", m4_d, " mm dia at radius ", screw_r, " mm"));
