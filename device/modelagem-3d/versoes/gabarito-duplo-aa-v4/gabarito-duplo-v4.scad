$fn = 64;

ruler_zero = 26.9;
mark_spacing = 20;
mark_count = 7;
ruler_length = mark_spacing * mark_count + 4;
ruler_width = 12;
ruler_height = 3;
corner_radius = 1.5;
engraving_depth = .55;

module forming_jig() {
    include <../gabarito-duplo-aa-v3/gabarito-duplo-v3.scad>
}

module ruler_base() {
    hull() for (x = [ruler_zero, ruler_zero + ruler_length - corner_radius],
                y = [-ruler_width/2 + corner_radius, ruler_width/2 - corner_radius])
        translate([x, y, 0]) cylinder(h = ruler_height, r = corner_radius);
}

module numeral(value) {
    segments = [
        [[-1,1.7],[1,1.7]], [[1,1.7],[1,0]], [[1,0],[1,-1.7]],
        [[-1,-1.7],[1,-1.7]], [[-1,-1.7],[-1,0]], [[-1,0],[-1,1.7]],
        [[-1,0],[1,0]]
    ];
    digits = [[0,1,2,3,4,5], [1,2], [0,1,3,4,6], [0,1,2,3,6], [1,2,5,6],
              [0,2,3,5,6], [0,2,3,4,5,6], [0,1,2], [0,1,2,3,4,5,6], [0,1,2,3,5,6]];
    for (segment = digits[value])
        hull() for (point = segments[segment]) translate(point) circle(d = .72, $fn = 16);
}

module graduation(x, label) {
    translate([x - .35, -3, ruler_height - engraving_depth])
        cube([.7, 2.4, engraving_depth + .1]);
    translate([x, 3.15, ruler_height - engraving_depth])
        linear_extrude(engraving_depth + .1) {
            if (label >= 10) translate([-1.8, 0]) numeral(floor(label / 10));
            translate([label >= 10 ? 1.8 : 0, 0]) numeral(label % 10);
        }
}

difference() {
    union() {
        forming_jig();
        ruler_base();
    }

    translate([ruler_zero, 0, ruler_height + .05])
        rotate([0, 90, 0]) cylinder(h = ruler_length + .1, d = 1.2);
    for (mark = [0:mark_count])
        graduation(ruler_zero + mark * mark_spacing, mark * mark_spacing / 10);
}
