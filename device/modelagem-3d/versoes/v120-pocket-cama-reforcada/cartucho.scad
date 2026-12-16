include <../v119-pocket-v121-compacta-contatos/conjunto.scad>

if (modo == 24) {
    rail_inner_offset = 4.25;
    rail_outer_offset = 6.10;
    rail_top = 17.00;
    for (lane = [-lanes, lanes], side = [-1, 1]) {
        inner = lane + side * rail_inner_offset;
        outer = lane + side * rail_outer_offset;
        box(11, 160.8, min(inner, outer), max(inner, outer), rail_top, 18.42);
    }
}
