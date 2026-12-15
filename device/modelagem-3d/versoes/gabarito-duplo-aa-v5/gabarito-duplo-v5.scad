use <../gabarito-duplo-aa-v4/gabarito-duplo-v4.scad>

ruler_zero = 28.6;
ruler_span = 50;
ruler_height = 2;
mark_height = .6;
tick_width = .65;

forming_jig();
hull() for (x = [26.9, ruler_zero + ruler_span + 2.5], y = [-4.5, 4.5])
    translate([x, y, 0]) cylinder(h = ruler_height, r = 1.5);

for (millimeters = [0:2:ruler_span]) {
    major = millimeters % 10 == 0;
    tick_length = major ? 4.2 : 2.4;
    x = ruler_zero + millimeters;

    translate([x - tick_width/2, -tick_length - .25, ruler_height - .05])
        cube([tick_width, tick_length, mark_height + .05]);
    if (major)
        translate([x, 3.25, ruler_height - .05])
            linear_extrude(mark_height + .05) numeral(millimeters / 10);
}
