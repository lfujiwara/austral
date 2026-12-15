modo = 0;
closure_thickness = modo == 1 ? 1.25 : 1.85;

module triangular_opening(center_y) {
    // The two sloped edges meet at the top, so the closing layer is short.
    multmatrix([[0,0,1,55.55],[1,0,0,center_y],[0,1,0,9.15],[0,0,0,1]])
        linear_extrude(height=2.25)
            polygon([[-2.7,0],[2.7,0],[0,6.5]]);
}

union() {
    import("carcaca-v72.stl", convexity=10);
    difference() {
        translate([57.6-closure_thickness,77.45,7.3])
            cube([closure_thickness,12.9,9.6]);
        for (center_y=[80.55,87.25])
            triangular_opening(center_y);
    }
}
