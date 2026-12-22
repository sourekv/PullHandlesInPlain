// Flush pull handle through a door: two halves pushed into the cutout from
// both sides and bolted together with two M3 screws. One half holds the socket
// head screws, the other the hex nuts. Units mm.
// Both halves print as modelled, trim ring on the bed, no supports.
//
// X = along the handle, Y = width, Z = from the outer face into the door.
// Needs OpenscadPrintLib (on OPENSCADPATH).

use <OpenscadPrintLib/chamfers/extrude.scad>
use <OpenscadPrintLib/fillets/rect.scad>
use <OpenscadPrintLib/fillets/extrude.scad>
use <OpenscadPrintLib/holes/counterbore.scad>
use <OpenscadPrintLib/holes/nut_pockets.scad>

/* [Door] */
door_t = 18;        // door thickness
cut_l  = 101;       // length of the cutout in the door
cut_w  = 30.5;      // width of the cutout
cut_r  = 10.25;     // corner radius of the cutout

/* [Handle] */
part    = "both";   // [both, head, nut]
play    = 0.25;     // clearance to the cutout on each side
mid_gap = 1;        // gap between the sleeve ends: the screws clamp the rings, not the halves
wall    = 2;
chamfer = 1.2;      // 45 degree chamfer of the finger opening
end_c   = 0.4;      // 45 degree lead-in on the sleeve end
fillet  = 3;        // rounded outer edge of the trim ring
ring_w  = 4.784;    // trim ring: how far it reaches past the sleeve
ring_h  = 4;        // trim ring: thickness on the door face
boss_l  = 10;       // solid block for the screw at each end

/* [Lap joint: tongue on the head half, rebate in the nut half] */
tongue_t = 0.8;     // tongue thickness, flush with the finger opening
tongue_h = 2.5;     // how far it sticks out of the sleeve end
tongue_c = 0.2;     // clearance of the tongue in the rebate

/* [Print] */
layer_h = 0.2;      // slicer layer height

/* [Hidden] */
$fn = 128;
eps = 0.01;

// M3, socket head ISO 4762 and hex nut
head_depth = 3.4;                  // counterbore depth of the library
nut_t      = 2.4;                  // nut height
nut_h_min  = 2.6;                  // shallowest nut pocket
screws     = [6, 8, 10, 12, 16, 20, 25, 30, 35, 40, 45, 50];

length = cut_l - 2 * play;         // outer size of the sleeve
width  = cut_w - 2 * play;
radius = cut_r - play;
pass_l = length - 2 * wall - 2 * boss_l;   // finger opening
pass_w = width - 2 * wall;
half_h = ring_h + (door_t - mid_gap) / 2;  // height of one half
total  = door_t + 2 * ring_h;              // outer face to outer face
screw_x = length / 2 - wall - boss_l / 2;
// rebate deeper than the tongue, so the tongue never bottoms out
rebate_h = tongue_h + 0.2;

// longest standard screw that stays inside the handle
screw_l = max([for (l = screws) if (l <= total - head_depth) l]);
// nut pocket deep enough for the screw to pass through the whole nut
nut_h = ceil(max(nut_h_min, total - head_depth - screw_l + nut_t) / layer_h - 0.001) * layer_h;

assert(fillet <= ring_h, "fillet larger than the ring thickness");
assert(pass_l > 40, "cutout too short for two screw bosses and the fingers");
assert(half_h - ring_h >= rebate_h, "door too thin for the lap joint");
assert(tongue_t + tongue_c <= wall - end_c - 0.4, "tongue too thick for the wall");
assert(half_h > nut_h + 2, "door too thin for this screw");
echo(str("screws: 2x M3x", screw_l, " socket head, 2x M3 hex nut; nut pocket ", nut_h, " mm deep"));

// Rounded outer edge that prints without supports (45 degree tangent at the
// bed). Extruded taller and cut at ring_h, so the face on the door stays sharp.
module trim_ring()
    intersection() {
        rounded_extrude(ring_h + fillet, fillet, bottom = "tangent")
            rounded_rect([length + 2 * ring_w, width + 2 * ring_w], radius + ring_w, center = true);
        translate([-length, -width, 0]) cube([2 * length, 2 * width, ring_h]);
    }

module half() {
    difference() {
        union() {
            trim_ring();
            chamfered_extrude(half_h, end_c, c_bottom = 0)
                rounded_rect([length, width], radius, center = true);
        }
        // finger opening with a lead-in on the outer face
        translate([0, 0, -eps]) linear_extrude(half_h + 2 * eps)
            rounded_rect([pass_l, pass_w], radius - wall, center = true);
        translate([0, 0, -eps])
            chamfered_extrude(chamfer + eps, chamfer + eps, c_bottom = 0)
                rounded_rect([pass_l + 2 * (chamfer + eps), pass_w + 2 * (chamfer + eps)],
                             radius - wall + chamfer + eps, center = true);
    }
}

// finger opening outline grown by d
module opening(d = 0)
    rounded_rect([pass_l + 2 * d, pass_w + 2 * d], radius - wall + d, center = true);

module tongue()
    translate([0, 0, half_h - eps]) difference() {
        chamfered_extrude(tongue_h + eps, 0.3, c_bottom = 0) opening(tongue_t);
        translate([0, 0, -eps]) linear_extrude(tongue_h + 3 * eps) opening();
    }

module rebate()
    translate([0, 0, half_h - rebate_h]) difference() {
        linear_extrude(rebate_h + eps) opening(tongue_t + tongue_c);
        translate([0, 0, -eps]) linear_extrude(rebate_h + 3 * eps) opening(-eps);
    }

module head_half() {
    tongue();
    difference() {
        half();
        for (x = [-screw_x, screw_x]) translate([x, 0, 0])
            bridged_counterbore(size = "M3", h_total = half_h + eps, layer_h = layer_h);
    }
}

module nut_half()
    difference() {
        half();
        rebate();
        for (x = [-screw_x, screw_x]) translate([x, 0, 0])
            hex_nut_trap(style = "bottom", size = "M3", h = nut_h, l = half_h + eps, layer_h = layer_h);
    }

if (part == "head") head_half();
else if (part == "nut") nut_half();
else {
    translate([0, -(width / 2 + ring_w + 4), 0]) head_half();
    translate([0,   width / 2 + ring_w + 4,  0]) nut_half();
}
