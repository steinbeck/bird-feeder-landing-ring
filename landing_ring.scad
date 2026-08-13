// =============================================================================
// Landing ring for a bird feeder — base ring
// -----------------------------------------------------------------------------
// A bolt-on part that mounts underneath a hanging bird feeder and gives common
// European songbirds (blue tit, great tit, chaffinch, nuthatch, sparrow) a place
// to perch and land at the feeding ports.
//
// Printing: Bambu Lab H2S, flat as modelled, no supports.
// Material: ASA or ASA-CF, PETG as a fallback. Not PLA (UV).
//
// The entire underside of the part lies in one plane at z = 0.
// =============================================================================


// -----------------------------------------------------------------------------
// Feeder — measured on the object
// -----------------------------------------------------------------------------

house_d      = 230;  // outer diameter of the feeder at the bottom
plate_d      = 170;  // exposed base plate, inside the plastic rim
rim_drop     = 1;    // how far the rim reaches below the base plate
feed_hole_h  = 20;   // bottom edge of a feeding port above the bottom of the rim
n_feed_holes = 7;    // evenly spaced


// -----------------------------------------------------------------------------
// Perch profile — shared cross section of landing ring and spokes
// -----------------------------------------------------------------------------
// A vertical flank with a semicircular dome on top. The semicircle continues the
// flank tangentially, so there is no overhang and no undercut: printable without
// supports. The grip circumference matches a round bar of about 14 mm, the
// researched optimum at which the toes wrap two thirds to three quarters around.

perch_w      = 14;   // width = 2 x dome radius
perch_flank  = 5;    // height of the vertical flank
perch_h      = perch_flank + perch_w / 2;   // overall height = 12


// -----------------------------------------------------------------------------
// Landing ring
// -----------------------------------------------------------------------------
// 300 mm is the limit for a single-piece circle: the short bed axis of the H2S
// measures 320 mm, and the remainder is needed for the brim that ASA requires here.

ring_d       = 300;


// -----------------------------------------------------------------------------
// Mounting ring
// -----------------------------------------------------------------------------
// Sits inside the plastic rim on the exposed base plate. Its topmost rim_drop
// millimetres engage the recess and centre the part by themselves while bolting.

mount_clear  = 1;    // undersize relative to plate_d
mount_gap    = 1;    // clearance between top of spokes and the plastic rim
mount_w      = 16;   // radial width

mount_d      = plate_d - mount_clear;              // 169
mount_h      = perch_h + mount_gap + rim_drop;     // 14


// -----------------------------------------------------------------------------
// Bolted joint
// -----------------------------------------------------------------------------
// Driven from below into the base plate. Clearance bore plus a 90 degree
// countersink, so the head sits flush and a short screw is enough.

n_screws     = 5;
screw_d      = 4.5;  // clearance for M4 or a 4 mm wood screw
head_d       = 9;    // clearance bore for the countersunk head
head_depth   = 6;    // depth of the clearance bore from the underside


// -----------------------------------------------------------------------------
// Spokes
// -----------------------------------------------------------------------------
// Radial, one per feeding port. Each spoke doubles as a perch directly beneath
// "its" port. Flared at both ends to avoid a notch effect at the transitions.

spoke_offset = 0;    // rotation relative to port 1, free to choose when mounting
flare_len    = 20;   // length of the flare
flare_root   = 2.0;  // width factor at the mounting ring
flare_tip    = 1.8;  // width factor at the landing ring


// -----------------------------------------------------------------------------
// Resolution
// -----------------------------------------------------------------------------

$fa = 2;
$fs = 0.4;
ring_fn      = 240;  // segments of both rings


// =============================================================================
// Derived dimensions — nothing to configure below this point
// =============================================================================

perch_r     = perch_w / 2;

ring_r_o    = ring_d / 2;                   // 150
ring_r_m    = ring_r_o - perch_r;           // 143, centre line
ring_r_i    = ring_r_o - perch_w;           // 136

mount_r_o   = mount_d / 2;                  // 84.5
mount_r_i   = mount_r_o - mount_w;          // 68.5
mount_r_m   = (mount_r_o + mount_r_i) / 2;  // 76.5, bolt circle radius

spoke_r0    = mount_r_o - 2;                // 2 mm overlap into the mounting ring
spoke_r1    = ring_r_m;                     // up to the centre line of the landing ring

hole_offset = 360 / n_feed_holes / 2;       // holes centred between the spokes

eps         = 0.01;


// =============================================================================
// Parts
// =============================================================================

// Perch profile as a 2D cross section in the XY plane.
// x = width (symmetric about 0), y = height (from 0 up).
// sk stretches the width only; the dome becomes a half ellipse while the overall
// height is preserved.
// grow inflates the profile on all sides. Always 0 for the part itself; segment.scad
// uses it to build a negative with fit clearance for the saddles.
module perch_profile_2d(sk = 1, grow = 0) {
    // offset() is only inserted for grow != 0: it retessellates the polygon and
    // would otherwise alter the part slightly.
    if (grow == 0)
        perch_profile_raw_2d(sk);
    else
        offset(delta = grow) perch_profile_raw_2d(sk);
}


module perch_profile_raw_2d(sk = 1) {
    intersection() {
        scale([sk, 1])
            union() {
                translate([-perch_r, 0]) square([perch_w, perch_flank]);
                translate([0, perch_flank]) circle(r = perch_r);
            }
        // clip below z = 0 so the underside stays flat
        translate([-perch_w * 4, 0]) square([perch_w * 8, perch_h + 1]);
    }
}


module landing_ring(grow = 0) {
    rotate_extrude($fn = ring_fn)
        translate([ring_r_m, 0])
            perch_profile_2d(grow = grow);
}


module mount_ring() {
    rotate_extrude($fn = ring_fn)
        translate([mount_r_i, 0])
            square([mount_w, mount_h]);
}


// Hair-thin slice of the perch profile, stood upright at radius r,
// width tangential, height along z.
module spoke_slice(r, sk, grow = 0) {
    translate([r, 0, 0])
        rotate([0, 0, 90])
            rotate([90, 0, 0])
                linear_extrude(height = eps)
                    perch_profile_2d(sk, grow);
}


// Three sections: root flare, constant middle, tip flare. Hulled section by
// section, because a single hull would remove the waist.
module spoke(grow = 0) {
    hull() {
        spoke_slice(spoke_r0, flare_root, grow);
        spoke_slice(spoke_r0 + flare_len, 1, grow);
    }
    hull() {
        spoke_slice(spoke_r0 + flare_len, 1, grow);
        spoke_slice(spoke_r1 - flare_len, 1, grow);
    }
    hull() {
        spoke_slice(spoke_r1 - flare_len, 1, grow);
        spoke_slice(spoke_r1, flare_tip, grow);
    }
}


module screw_holes() {
    for (i = [0 : n_screws - 1])
        rotate([0, 0, hole_offset + i * 360 / n_screws])
            translate([mount_r_m, 0, 0]) {
                // clearance bore
                translate([0, 0, -eps])
                    cylinder(d = screw_d, h = mount_h + 2 * eps);
                // counterbore from below
                translate([0, 0, -eps])
                    cylinder(d = head_d, h = head_depth + eps);
                // 90 degree countersink as the head seat
                translate([0, 0, head_depth])
                    cylinder(d1 = head_d, d2 = screw_d,
                             h = (head_d - screw_d) / 2);
            }
}


module base_ring() {
    difference() {
        union() {
            landing_ring();
            mount_ring();
            for (i = [0 : n_feed_holes - 1])
                rotate([0, 0, spoke_offset + i * 360 / n_feed_holes])
                    spoke();
        }
        screw_holes();
    }
}


// segment.scad includes this file and sets the variable to false afterwards to
// get at the modules and dimensions only. In OpenSCAD the last assignment in file
// scope wins, so a single line after the include is enough there.
draw_base_ring = true;

if (draw_base_ring) base_ring();


// =============================================================================
// Check dimensions (printed to the console)
// =============================================================================

echo(str("Landing ring outer diameter: ", ring_d, " mm"));
echo(str("Overhang beyond the feeder rim: ", (ring_d - house_d) / 2, " mm per side"));
echo(str("Perch profile: ", perch_w, " x ", perch_h, " mm"));
echo(str("Mounting ring: ", mount_d, " outer, ", mount_d - 2 * mount_w,
         " inner, ", mount_h, " mm tall"));
echo(str("Bolt circle: ", 2 * mount_r_m, " mm, ", n_screws, " holes"));
echo(str("Free spoke length: ", ring_r_i - mount_r_o, " mm"));
echo(str("Feeding port above top of landing ring: ",
         (mount_h - rim_drop) + feed_hole_h - perch_h, " mm"));
