use <../v93-compacta-passante/compacta.scad>
use <../v95-tampa-unica/compacta.scad>
use <../v97-passagem-cabos/compacta.scad>
use <../v98-tampa-aberta/compacta.scad>

modo = 0;
window_scale = .70;
corner = .65;
$fn = 36;
step = 5.32;
side_zones = [
    [7,21,12.5,29], [46,60,12.5,29],
    [28.5,38.5,26.3,36.8], [79.5,89.5,26.3,36.8],
    [52.6,69.4,4.2,12.1], [40.4,57.6,0,5.1]
];

module number_100(stencil=false) {
    translate([-6.3,0]) stroke([[-1.35,2.65],[0,-2.65],[1.35,2.65]]);
    stroke([[-3.75,1.7],[-2.6,2.65],[-2.6,-2.65]]);
    for (x=[1,5.35]) translate([x,0]) difference() {
        stroke([[-1.3,-1.8],[-1.3,1.8],[-.55,2.65],[.55,2.65],[1.3,1.8],
                [1.3,-1.8],[.55,-2.65],[-.55,-2.65],[-1.3,-1.8]]);
        if (stencil) square([4,.85],center=true);
    }
}

// Test the original footprint against keepouts before scaling each opening.
module windows(x0,x1,y0,y1,zones=[]) {
    rise = step*sqrt(3)/2;
    inset = .65*.7;
    for (row=[0:2:floor((y1-y0)/rise)-1],
         col=[0:floor((x1-x0)/step)], flip=[0,1]) {
        x = x0 + step*(col+flip/2);
        y = y0 + row*rise;
        bounds = [x+inset*sqrt(3),x+step-inset*sqrt(3),
                  y+inset*(1+flip),y+rise-inset*(2-flip)];
        if (x+step<=x1 && !len([for (zone=zones) if (overlap(bounds,zone)) 1]))
            translate([x+step/2,y+rise*(1+flip)/3])
                scale([window_scale,flip ? -window_scale : window_scale])
                    offset(r=corner,$fn=24) offset(delta=-inset-corner)
                        polygon([[-step/2,-rise/3],[step/2,-rise/3],[0,2*rise/3]]);
    }
}

module side(bottom,top,zones) {
    multmatrix([[0,0,1,-.1],[1,0,0,0],[0,1,0,0],[0,0,0,1]])
        linear_extrude(2.2) windows(4.5,96.5,bottom,top,zones);
}

// Recut the two sharp openings embedded in the v81 side panel.
module panel_pair() {
    for (y=[80.55,87.25])
        multmatrix([[0,0,1,55.55],[1,0,0,y],[0,1,0,9.15],[0,0,0,1]])
            linear_extrude(2.25) translate([0,6.5/3])
                scale([window_scale,window_scale]) translate([0,-6.5/3])
                    offset(r=corner,$fn=24) offset(delta=-corner)
                        polygon([[-2.7,0],[2.7,0],[0,6.5]]);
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
            linear_extrude(2.2) number_100(true);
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
                linear_extrude(2.2) windows(4.5,53.1,2.8,13.9);
        translate([0,0,-.1]) linear_extrude(1.8)
            windows(3.2,54.4,3.2,97.8);
        translate([28.8,10.11,-.02]) linear_extrude(.66)
            mirror([0,1,0]) scale([.66,.66]) number_100();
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
                mirror([0,1,0]) scale([.82,.53]) number_100();
            translate([0,0,21.27]) linear_extrude(1.28) open_plate();
        }
        cable_relief();
    }
}

if (modo==0) shell();
if (modo==1) base();
if (modo==2) lid();
if (modo==3) translate([0,101,22.55]) rotate([180,0,0]) lid();
