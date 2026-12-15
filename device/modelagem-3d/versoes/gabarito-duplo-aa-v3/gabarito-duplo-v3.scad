$fn = 64;

spacing = 15.9;
base_height = 3;
slot_width = 1.2;
slot_chamfer = .35;
bridge_y = -4.25;

module base() {
    hull() for (x = [-8, spacing + 9], y = [-5, 5])
        translate([x, y, 0]) cylinder(h = base_height, r = 2);
}

module negative_mandrel() {
    intersection() {
        rotate([0, 0, -90])
            import("../v46-compacta-leve/gabarito-mola.stl", convexity = 10);
        translate([-4, -5, base_height - .1]) cube([8, 9, 7]);
    }
}

module positive_mandrel() {
    translate([spacing, 0, 2.95]) cylinder(h = 3.05, d1 = 3, d2 = 2.6);
}

module tail_slot(x, end_y) {
    translate([x - slot_width/2, -7.2, -.1])
        cube([slot_width, end_y + 7.2, base_height + .2]);

    hull() {
        translate([x - slot_width/2, -7.2, base_height - slot_chamfer])
            cube([slot_width, end_y + 7.2, .01]);
        translate([x - slot_width/2 - slot_chamfer, -7.2, base_height])
            cube([slot_width + 2*slot_chamfer, end_y + 7.2, .01]);
    }
}

difference() {
    union() {
        base();
        negative_mandrel();
        positive_mandrel();
        translate([spacing + 6, -.4, 3]) cube([4, .8, .48]);
        translate([spacing + 7.6, -2, 3]) cube([.8, 4, .48]);
    }

    tail_slot(0, -2.85);
    tail_slot(spacing, -1.3);
    hull() for (x = [0, spacing])
        translate([x, bridge_y, 3.05]) sphere(d = .8, $fn = 20);
}
