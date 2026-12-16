// 0/1: printable halves A/B. 2/3: assembled A/B. 4: assembled body without ribs.
modo = 0;
$fn = 96;

split_gap = 0.14;
shaft_diameter = 9.72;
flange_diameter = 15.4;
cable_throat = 3.70;
fit_diameter = modo % 2 == 0 ? 10.10 : 10.24;

module shell() {
    rotate_extrude() polygon([
        [0,-4.2], [3.85,-4.2], [7.7,-.92], [7.7,0],
        [shaft_diameter/2,0], [shaft_diameter/2,2.35], [4.38,3.6], [0,3.6]
    ]);
}

module lead_in_rib() {
    // The rib, rather than the entire shank, sets the interference.
    rotate([90,0,0]) linear_extrude(.42,center=true)
        polygon([[4.78,.15],[fit_diameter/2,.65],[fit_diameter/2,2.12],
                 [4.78,3.2]]);
}

module cable_profile(diameter) {
    tangent = diameter / (2*sqrt(2));
    union() {
        circle(d=diameter);
        // Keep the cable channel self-supporting when the split face is on the bed.
        polygon([[tangent,-tangent],[2*tangent,0],[tangent,tangent]]);
    }
}

module cable_channel() {
    translate([0,0,-4.22])
        linear_extrude(3.82,scale=cable_throat/5.2) cable_profile(5.2);
    translate([0,0,-.42])
        linear_extrude(3.30) cable_profile(cable_throat);
    translate([0,0,2.86])
        linear_extrude(.76,scale=4.45/cable_throat) cable_profile(cable_throat);
}

module half() {
    difference() {
        intersection() {
            union() {
                shell();
                if (modo != 4)
                    for (angle = [-42,0,42]) rotate([0,0,angle]) lead_in_rib();
            }
            translate([split_gap/2,-8,-4.25]) cube([8,16,8]);
        }

        cable_channel();

        if (modo % 2 == 1)
            translate([6.22,0,-2.55]) sphere(d=1.55,$fn=32);
    }
}

if (modo < 2)
    translate([0,0,-split_gap/2]) rotate([0,-90,0]) half();
else
    for (angle = [0,180]) rotate([0,0,angle]) half();
