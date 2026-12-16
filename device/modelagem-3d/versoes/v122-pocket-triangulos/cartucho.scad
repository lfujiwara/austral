use <../v121-pocket-bercos-aa/cartucho.scad>

modo = 24;
$fn = 64;
saddles = [36.55, 87.25, 137.95];
side_windows = [[17, 7], [61.9, 14], [112.6, 14], [156.5, 6]];

module triangular_opening(width, height) {
    offset(r=0.45)
        offset(delta=-0.45)
            polygon([[-width/2, 0], [width/2, 0], [0, height]]);
}

module lightened_cartridge() {
    difference() {
        pocket_cartridge();
        for (side = [-1, 1]) scale([1, side, 1]) {
            for (window = side_windows)
                translate([window[0], 16.7, 15.15])
                    rotate([-90, 0, 0])
                        linear_extrude(height=3.3)
                            triangular_opening(window[1], 7.6);
            for (station = saddles)
                translate([station, 6.1, 17.8])
                    linear_extrude(height=1.2)
                        triangular_opening(12, 7.0);
        }
    }
}

lightened_cartridge();
