include <../v117-regioes-interligadas/compacta.scad>

battery_floor = [0,57.6,7.7,60.0];
front_vents = [13.65,42.55,4.95,7.78];
rear_ends = [[5.45,8.65,58.3,62.7],[49.05,52.25,58.3,62.7]];

module interior_floor() {
    windows(3.2,54.4,3.2,97.8,
        concat(floor_zones,[esp_grille,battery_floor,front_vents],rear_ends),
        interior_cut,mini=mini_interior,relief=1);
    mesh = grille_slot(17.2,3.6,floor_skin);
    for (x=[17.8,39.8],y=[75,80.5,86,91.5])
        translate([x,y,0]) cut_mesh(mesh);
    front_mesh = grille_slot(12.2,2.4,floor_skin);
    for (x=[20.1,35.9])
        translate([x,6.36,0]) cut_mesh(front_mesh);
    rear_mesh = grille_slot(4.1,2.8,floor_skin);
    for (x=[7.05,50.65])
        translate([x,60.5,0]) rotate([0,0,90]) cut_mesh(rear_mesh);
}

if (modo==0 || modo==5)
    import("apoios-aa.stl",convexity=10);
