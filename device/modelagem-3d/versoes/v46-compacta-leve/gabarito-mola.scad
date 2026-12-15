$fn = 96;

modo = 0; // 0: compact base, 1: bench base
wire_diameter = 0.3;
groove_diameter = 0.84;
wide_diameter = 6.4;
tip_diameter = 3.2;
turns = 4;
winding_height = 6.2;
base_height = modo == 1 ? 6 : 3;
entry_height = 0.45;
mandrel_height = entry_height + winding_height;
anchor_x = wide_diameter / 2 + 1.05;
steps = turns * 48;

function groove_point(t) =
    let(
        z = entry_height + t * winding_height,
        radius = (wide_diameter + (tip_diameter - wide_diameter) * z / mandrel_height) / 2 + 0.03,
        angle = t * turns * 360
    )
    [radius * cos(angle), radius * sin(angle), base_height + z];

module groove_cutter(at, diameter = groove_diameter) {
    translate(at) sphere(d = diameter, $fn = 12);
}

difference() {
    union() {
        if (modo == 1) {
            hull() for (x = [-43, 9], y = [-11, 11])
                translate([x, y, 0]) cylinder(h = base_height, r = 3);
        } else {
            hull() for (x = [-8, 8], y = [-5, 5])
                translate([x, y, 0]) cylinder(h = base_height, r = 2);
        }

        translate([0, 0, base_height - 0.1])
            cylinder(h = mandrel_height + 0.1, d1 = wide_diameter, d2 = tip_diameter);
    }

    for (step = [0 : steps - 1]) hull() {
        groove_cutter(groove_point(step / steps));
        groove_cutter(groove_point((step + 1) / steps));
    }

    translate([anchor_x, 0, -0.1])
        cylinder(h = base_height + 0.4, d = wire_diameter + 0.9);

    if (modo == 1) {
        for (x = [-34, -16])
            translate([x, 0, -0.1]) cylinder(h = base_height + 0.2, d = 4.5);

        // Let the wire tail exit at the front while the base is clamped flat.
        hull() {
            translate([anchor_x - 1, -3, -0.1]) cube([9, 6, 0.1]);
            translate([anchor_x - 1, -0.8, 2.2]) cube([9, 1.6, 0.1]);
        }
    }

    hull() {
        groove_cutter([anchor_x, 0, base_height], 1.5);
        groove_cutter(groove_point(0));
    }

    hull() {
        groove_cutter(groove_point(1 - 1 / steps));
        groove_cutter(groove_point(1), 1.2);
    }
}
