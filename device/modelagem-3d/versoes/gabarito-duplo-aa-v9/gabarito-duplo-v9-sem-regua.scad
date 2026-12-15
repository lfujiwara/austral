$fn = 64;

intersection() {
    import("gabarito-duplo-v9.stl", convexity = 10);
    union() {
        translate([-11, -8, -.1]) cube([35.9, 16, 10]);
        hull() for (y = [-5, 5])
            translate([24.9, y, -.1]) cylinder(r = 2.02, h = 10);
    }
}
