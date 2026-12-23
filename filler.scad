// Filler block for a gap between two battens, next to the flush handle: it
// gives the ends of the trim ring something to rest on. Print two, flat on the
// bed, no supports. Each is held by a wood screw from behind the panel; the
// face on the bed goes against the panel. Units mm.
// Needs OpenscadPrintLib (on OPENSCADPATH).

use <OpenscadPrintLib/chamfers/cube.scad>
use <OpenscadPrintLib/fillets/rect.scad>

gap      = 30.5;    // gap between the battens
play     = 0;       // 0: the block is as wide as the gap, so it also sets the batten spacing
length   = 30;      // along the gap, beyond the end of the cutout
cut_r    = 10.25;   // corner radius of the handle cutout (as in flush_handle.scad)
tip      = 0.8;     // thickness of the two points that reach into the corners
height   = 19;      // batten thickness, the block ends flush with it
chamfer  = 0.6;     // 45 degree chamfer of all edges
pilot_d  = 2.5;     // pilot hole for a 3 mm wood screw

/* [Hidden] */
$fn = 128;
width = gap - 2 * play;
// how far the points reach past the end of the cutout towards its middle
horn  = cut_r - sqrt(cut_r * cut_r - (cut_r - tip) * (cut_r - tip));

// x = 0 is the straight end of the cutout; the end facing the handle follows
// the rounded cutout, so it also fills the corners under the trim ring
module filler()
difference() {
    translate([-horn, -width / 2, 0])
        chamfered_cube([length + horn, width, height], chamfer, center = false);
    translate([-2 * cut_r, 0, -1]) linear_extrude(height + 2)
        rounded_rect([4 * cut_r, gap], cut_r, center = true);
    // pilot hole right through: drill the panel through it to find the screw spot
    translate([length / 2, 0, -0.01]) cylinder(d = pilot_d, h = height + 0.02, $fn = 32);
}

// both blocks side by side on one plate
for (y = [-1, 1]) translate([0, y * (width / 2 + 3), 0]) filler();
