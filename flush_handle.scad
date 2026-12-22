// Flush pull handle: a sleeve pushed into a cutout, held by two snap tongues,
// with a trim ring around it. Units mm. Copy of Fusion360/madlo.f3d.
// Printed as modelled, trim ring on the bed.
//
// X = along the handle, Y = width, Z = depth (trim ring at z = 0).
// Needs OpenscadPrintLib (on OPENSCADPATH).

use <OpenscadPrintLib/chamfers/extrude.scad>
use <OpenscadPrintLib/fillets/rect.scad>

/* [Sleeve] */
length  = 100.5;    // outer size along X
width   = 30;       // outer size along Y
depth   = 25.1;     // total height including the trim ring
radius  = 10;       // outer corner radius
wall    = 2;
chamfer = 1.2;      // all 45 degree chamfers

/* [Trim ring] */
ring_w = 4.784;     // how far it reaches past the sleeve
ring_h = 4;

/* [Snap tongues] */
slot_w  = 1;        // slot on each side of a tongue
slot_h  = 10;       // slot depth from the top
bead_r  = 1.6;      // radius of the round bead
bead_in = 0.56;     // bead axis inside the outer wall face
bead_z  = 23.6;     // height of the bead axis

/* [Hidden] */
$fn = 128;
straight = length - 2 * radius;   // straight part of the long walls = tongue length
eps = 0.01;

// outline of the sleeve grown (d > 0) or shrunk (d < 0) by d
module outline(d = 0)
    rounded_rect([length + 2 * d, width + 2 * d], radius + d, center = true);

module sleeve() {
    difference() {
        union() {
            // chamfer around the top of the rounded ends
            chamfered_extrude(depth, chamfer, c_bottom = 0) outline();
            // the long walls keep a sharp top edge
            translate([-straight / 2, -width / 2, 0]) cube([straight, width, depth]);
        }
        translate([0, 0, -eps]) linear_extrude(depth + 2 * eps) outline(-wall);
        // lead-in at the mouth
        translate([0, 0, -eps])
            chamfered_extrude(chamfer + eps, chamfer + eps, c_bottom = 0)
                outline(-wall + chamfer + eps);
        for (x = [-1, 1])
            translate([x * (straight + slot_w) / 2 - slot_w / 2, -width, depth - slot_h])
                cube([slot_w, 2 * width, slot_h + eps]);
    }
}

module trim_ring()
    difference() {
        chamfered_extrude(ring_h, 0, c_bottom = chamfer) outline(ring_w);
        translate([0, 0, -eps]) linear_extrude(ring_h + 2 * eps) outline();
    }

// round beads on the outside of the tongues
module beads()
    for (s = [0, 1]) mirror([0, s, 0])
        intersection() {
            translate([-straight / 2, width / 2 - bead_in, bead_z])
                rotate([0, 90, 0]) cylinder(r = bead_r, h = straight);
            translate([-straight / 2, width / 2 - eps, bead_z - bead_r])
                cube([straight, bead_r, depth - bead_z + bead_r]);
        }

sleeve();
trim_ring();
beads();
