// =============================================================================
// Preview — complete assembly on the bird feeder
// -----------------------------------------------------------------------------
// Base ring (already printed), seven fitted ring segments, and the bird feeder
// sketched in as a transparent body (%). A check view only; the printable parts
// come from landing_ring.scad and segment.scad.
//
// Wall height and plate thickness of the feeder are rough estimates; every
// dimension relevant to the fit comes from the part files.
// =============================================================================

include <segment.scad>
part = "none";   // segment.scad should not draw anything on its own here

plate_thickness = 15;   // estimated, no bearing on the fit
wall_h          = 70;   // estimated
hole_d          = 35;   // feeding port, estimated from the photograph

base_ring();

for (i = [0 : n_feed_holes - 1])
    rotate([0, 0, spoke_offset + i * seg_angle])
        segment();

%bird_feeder();


module bird_feeder() {
    z0 = mount_h - rim_drop;   // bottom edge of the plastic rim

    translate([0, 0, z0])
        difference() {
            union() {
                // base plate, set back by rim_drop
                translate([0, 0, rim_drop])
                    cylinder(d = plate_d, h = plate_thickness, $fn = 160);
                // surrounding plastic rim and wall
                difference() {
                    cylinder(d = house_d, h = wall_h, $fn = 160);
                    translate([0, 0, -1])
                        cylinder(d = plate_d, h = rim_drop + 1, $fn = 160);
                    translate([0, 0, rim_drop + plate_thickness])
                        cylinder(d = house_d - 10, h = wall_h, $fn = 160);
                }
            }
            // feeding ports, bottom edge feed_hole_h above z0
            for (i = [0 : n_feed_holes - 1])
                rotate([0, 0, spoke_offset + i * 360 / n_feed_holes])
                    translate([0, 0, feed_hole_h + hole_d / 2])
                        rotate([90, 0, 0])
                            cylinder(d = hole_d, h = house_d * 1.5,
                                     center = true, $fn = 48);
        }
}
