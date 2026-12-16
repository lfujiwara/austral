use <../v93-compacta-passante/compacta.scad>
use <../v95-tampa-unica/compacta.scad>
use <../v97-passagem-cabos/compacta.scad>
use <../v98-tampa-aberta/compacta.scad>

modo = 0;
corner = .65;
$fn = 36;
$triangle_scale = .7;
$window_rows = 2;
step = 5.32;
side_zones = [
    [7,21,12.5,29], [46,60,12.5,29],
    [28.5,38.5,26.3,36.8], [79.5,89.5,26.3,36.8],
    [52.6,69.4,4.2,12.1], [40.4,57.6,0,5.1]
];

module number_99() {
    translate([-6,0]) stroke([[-1.6,2.65],[0,-2.65],[1.6,2.65]]);
    for (x=[0,6]) translate([x,0])
        stroke([[1.5,.7],[.8,0],[-.8,0],[-1.5,.7],[-1.5,2],[-.8,2.65],
                [.8,2.65],[1.5,2],[1.5,-1.9],[.7,-2.65],[-1.15,-2.65]]);
}

module rounded() {
    offset(r=corner,$fn=24) offset(delta=-corner) children();
}

module side(bottom,top,zones) {
    multmatrix([[0,0,1,-.1],[1,0,0,0],[0,1,0,0],[0,0,0,1]])
        linear_extrude(2.2) rounded() lattice(4.5,96.5,bottom,top,zones,step);
}

// Recut the two sharp openings embedded in the v81 side panel.
module panel_pair() {
    for (y=[80.55,87.25])
        multmatrix([[0,0,1,55.55],[1,0,0,y],[0,1,0,9.15],[0,0,0,1]])
            linear_extrude(2.25) rounded() polygon([[-2.7,0],[2.7,0],[0,6.5]]);
}

module shell() {
    difference() {
        union() {
            import("../v82-compacta-rapida/carcaca.stl",convexity=10);
            // Match the imported float32 face exactly to avoid a thin duplicate skin.
            translate([55.75,77.6,8]) cube([57.599998474121094-55.75,12.6,8.5]);
            both_sides() receiver_block();
        }
        panel_pair();
        both_sides() receiver_channel();
        side(3.1,37.7,side_zones);
        // Keep the small windows separate from the two taller openings.
        translate([57.6,0,0]) mirror([1,0,0])
            side(3.1,37.7,concat(side_zones,[[77.8,90,9,16]]));
        multmatrix([[0,0,-1,2.05],[-1,0,0,61],[0,1,0,8.3],[0,0,0,1]])
            linear_extrude(2.2) difference() {
                number_99();
                for (x=[-1.5,1.5,4.5,7.5]) translate([x,1.3]) square([2,.76],center=true);
            }
    }
}

module base() {
    difference() {
        linear_extrude(15) outline(3.2);
        translate([0,0,1.6]) linear_extrude(16) outline(1.4);
        translate([0,0,15]) both_sides() button_opening();
        both_sides() side(2.8,13.9,[[40.6,57.4,0,15]]);
        for (y=[-.1,101.1])
            multmatrix([[1,0,0,0],[0,0,y<0 ? 1 : -1,y],[0,1,0,0],[0,0,0,1]])
                linear_extrude(2.2) rounded() lattice(4.5,53.1,2.8,13.9,step=step);
        translate([0,0,-.1]) linear_extrude(1.8)
            rounded() lattice(3.2,54.4,3.2,97.8,step=step);
        translate([28.8,10.11,-.02]) linear_extrude(.66)
            mirror([0,1,0]) scale([.66,.66]) number_99();
    }
    translate([0,0,15]) both_sides() button();
}

module lid() {
    difference() {
        union() {
            cover_fittings();
            translate([0,0,19.43]) linear_extrude(1.87)
                difference() { footprint(.10); footprint(1.84); }
            translate([0,0,20.94]) linear_extrude(.37)
                offset(delta=-.08) projection(cut=true)
                    translate([0,0,-20.955]) cover_fittings();
            translate([29,3.6,20.61]) linear_extrude(.72)
                mirror([0,1,0]) scale([.82,.53]) number_99();
            translate([0,0,21.27]) linear_extrude(1.28) open_plate();
        }
        cable_relief();
    }
}

if (modo==0) shell();
if (modo==1) base();
if (modo==2) lid();
if (modo==3) translate([0,101,22.55]) rotate([180,0,0]) lid();
