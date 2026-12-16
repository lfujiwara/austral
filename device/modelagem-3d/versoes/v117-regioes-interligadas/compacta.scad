include <../v116-grelha-esp/compacta.scad>

battery_grille = [17.6, 40, 5.4, 60.9];

module interior_floor() {
    windows(3.2,54.4,3.2,97.8,concat(floor_zones,[esp_grille,battery_grille]),
        interior_cut,mini=mini_interior,relief=1);
    mesh = grille_slot(17.2,3.6,floor_skin);
    for (x=[17.8,39.8],y=[75,80.5,86,91.5])
        translate([x,y,0]) cut_mesh(mesh);
    battery_mesh = grille_slot(18,3.6,floor_skin);
    for (y=[8.5,16.75,25,33.25,41.5,49.75,58])
        translate([28.8,y,0]) cut_mesh(battery_mesh);
}
