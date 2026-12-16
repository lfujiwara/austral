use <../v119-pocket-v121-compacta-contatos/conjunto.scad>

modo = 24;
$fn = 64;
cell_stations = [36.55, 87.25, 137.95];
cell_center = 10.8;
lane_offset = 8.3;
saddle_diameter = 15.10;
retention_blocks = [12, 29.4, 43.7, 80.1, 94.4, 130.8, 145.1, 160.8];

module pocket_cartridge() {
    difference() {
        cartridge();
        for (i = [0:2:6], side = [-1, 1])
            scale([1, side, 1])
                box(retention_blocks[i], retention_blocks[i+1], 16, 17.65, 4.6, 18.23);
    }

    for (station = cell_stations, support = [-12, 12], side = [-1, 1])
        scale([1, side, 1])
            let(x = station + support)
                difference() {
                    box(x-2.4, x+2.4, 0.70, 17.80, 12.35, 18.42);
                    axis_x(x-2.5, lane_offset, cell_center, saddle_diameter, 5);
                }
}

pocket_cartridge();
