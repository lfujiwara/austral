slot_width = 1.2;
entry_radius = .7;
base_top = 3;
front_edge = -7;
ruler_zero = 28.6;
ruler_span = 50;
ruler_top = 2;
positive_x = 15.9;

function curve_point(angle, side) =
    [side*(slot_width/2 - .01 + entry_radius*(1-cos(angle))), entry_radius*sin(angle)];

entry_profile = concat(
    [for (angle = [0:7.5:90]) curve_point(angle, 1)],
    [[1.29, .74], [-1.29, .74]],
    [for (angle = [90:-7.5:0]) curve_point(angle, -1)]
);

module rounded_entry(x, end_y, top = base_top, front = front_edge) {
    translate([x, end_y + .04, top - entry_radius])
        rotate([90, 0, 0]) linear_extrude(end_y - front + .15) polygon(entry_profile);

    translate([x, front + entry_radius, -.05])
        mirror([0, 1, 0]) linear_extrude(top + .09) polygon(entry_profile);
}

module positive_taper() {
    difference() {
        translate([positive_x, 0, 3.02]) cylinder(h = 3.1, d = 3.5, $fn = 64);
        translate([positive_x, 0, 2.95]) cylinder(h = 3.2, d1 = 3, d2 = 1.741, $fn = 64);
    }
}

module graduated_channel() {
    translate([27.05, -6.1, ruler_top - .001]) cube([56, 12.2, 1]);
    translate([ruler_zero, .4, 0])
        rotate([90, 0, 90]) linear_extrude(ruler_span + 4.2)
            polygon([[-.38, 1.62], [.38, 1.62], [1, 2.05], [-1, 2.05]]);

    for (millimeters = [0:2:ruler_span]) {
        major = millimeters % 10 == 0;
        width = major ? .85 : .65;
        length = major ? 3.8 : 2;
        translate([ruler_zero + millimeters - width/2, -.66 - length, 1.38])
            cube([width, length, .7]);
    }
}

difference() {
    import("../gabarito-duplo-aa-v7/gabarito-duplo-v7.stl", convexity = 10);
    rounded_entry(0, -3.25);
    rounded_entry(positive_x, -1.55);
    positive_taper();
    graduated_channel();
}
