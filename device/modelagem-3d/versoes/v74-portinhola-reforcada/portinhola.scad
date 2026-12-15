use <../v46-compacta-leve/compact.scad>

modo = 0;
$fn = 80;
root_z = 6.2;
arm_edge = 3.8;
rib_depth = 5.7;
fillet_radius = 2.8;
reinforcement = .55;
taper_end = 19;
bend_start = root_z + fillet_radius;
reinforced_edge = arm_edge + reinforcement;

// The rounded transition joins the existing foot and the tapered inner face.
module reinforcement_profile() {
    union() {
        difference() {
            translate([arm_edge - .04, root_z - .1])
                square([fillet_radius + reinforcement + .04, fillet_radius + .11]);
            translate([reinforced_edge + fillet_radius, bend_start])
                circle(r = fillet_radius);
        }
        polygon(concat([[arm_edge - .04, bend_start - .02],
                        [reinforced_edge, bend_start - .02]],
            [for (i = [0:30])
                let(t = i / 30, smooth = t*t*(3-2*t))
                [reinforced_edge - reinforcement*smooth, bend_start + (taper_end-bend_start)*t]],
            [[arm_edge - .04, taper_end]]));
    }
}

module reinforced_door() {
    union() {
        door();
        sides() translate([0, rib_depth, 0]) rotate([90, 0, 0])
            linear_extrude(rib_depth) reinforcement_profile();
    }
}

// Assembly coordinates and one flat print orientation.
if (modo == 0) reinforced_door();
if (modo == 1) translate([-.45, 35.6, 2.8]) rotate([90, 0, 0]) reinforced_door();
