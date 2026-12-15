use <../gabarito-duplo-aa-v8/gabarito-duplo-v8.scad>

ruler_zero = 28.6;
ruler_top = 2;
ruler_front = -6;
slot_width = 1.2;
slot_end = .75;

difference() {
    import("../gabarito-duplo-aa-v8/gabarito-duplo-v8.stl", convexity = 10);

    for (millimeters = [10:10:50]) {
        x = ruler_zero + millimeters;
        translate([x - slot_width/2, ruler_front - .1, -.1])
            cube([slot_width, slot_end - ruler_front + .1, ruler_top + .2]);
        rounded_entry(x, slot_end - .04, top = ruler_top, front = ruler_front);
    }
}
