$fn = 64;

difference() {
    import("../gabarito-duplo-aa-v5/gabarito-duplo-v5.stl", convexity = 10);

    hull() for (x = [0, 15.9])
        translate([x, -4.25, 0]) sphere(d = 1.2, $fn = 24);

    translate([28.6, .4, 2.18])
        rotate([0, 90, 0]) cylinder(h = 54.2, d = 1.2);
}
