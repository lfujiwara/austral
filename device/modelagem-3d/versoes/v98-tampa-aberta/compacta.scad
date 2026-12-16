use <../v93-compacta-passante/compacta.scad>
use <../v95-tampa-unica/compacta.scad>
use <../v96-malha-fina/compacta.scad>
use <../v97-passagem-cabos/compacta.scad>

modo = 0;
layout = 3;
skin = 1.28;
roof_base = 22.55-skin;
$fn = 36;

module number_98() {
    translate([-6,0]) stroke([[-1.6,2.65],[0,-2.65],[1.6,2.65]]);
    stroke([[1.5,.7],[.8,0],[-.8,0],[-1.5,.7],[-1.5,2],[-.8,2.65],
            [.8,2.65],[1.5,2],[1.5,-1.9],[.7,-2.65],[-1.15,-2.65]]);
    translate([6,0]) {
        stroke([[-.7,0],[-1.5,.7],[-1.5,1.9],[-.7,2.65],[.7,2.65],
                [1.5,1.9],[1.5,.7],[.7,0],[-.7,0]]);
        stroke([[-.7,0],[-1.55,-.75],[-1.55,-1.85],[-.75,-2.65],
                [.75,-2.65],[1.55,-1.85],[1.55,-.75],[.7,0]]);
    }
}

module stencil_98() {
    difference() {
        number_98();
        for (x=[-1.5,1.5]) translate([x,1.3]) square([2,.76],center=true);
        for (z=[-1.3,1.3]) translate([7.5,z]) square([2,.76],center=true);
    }
}

module rib(a,b,span=2.15) {
    hull() for (p=[a,b]) translate(p) circle(d=span,$fn=20);
}

module interfaces() {
    difference() { footprint(); footprint(3.05); }
    for (y=[3.2,97.8]) rib([3,y],[54.6,y],4.2);
    translate([15.7,48.7]) square([26.2,17.1]);
    for (x=[20.2,36.1],y=[26.55,42.55])
        translate([x-2.1,y-1.95]) square([4.2,3.9]);
    rib([3.1,5],[33,5],3.1);
    if (layout!=2) {
        rib([2,69.88],[14.4,69.88],1.7);
        rib([55.6,69.88],[43.2,69.88],1.7);
    }
}

module cross_members() {
    if (layout==0) {
        for (x=[20.2,36.1]) rib([x,2],[x,99],2.0);
        for (y=[28,48.9,65.5,82]) rib([2,y],[55.6,y],1.9);
    } else if (layout==1 || layout==3) {
        for (y=[26.55,42.55,50.5,64.4,83.5]) rib([2,y],[55.6,y],1.85);
        rib([28.8,2],[28.8,99],2.15);
    } else {
        for (side=[false,true])
            translate([side?57.6:0,0]) scale([side?-1:1,1]) {
                rib([2.3,4],[20.2,26.55]);
                rib([20.2,26.55],[2.3,33.5]);
                rib([20.2,26.55],[20.2,42.55]);
                rib([2.3,55],[20.2,42.55]);
                rib([20.2,42.55],[28.8,56.5]);
                rib([2.3,72],[28.8,64.5]);
                rib([2.3,72],[28.8,98.5]);
                rib([28.8,64.5],[28.8,98.5]);
            }
    }
}

module open_plate() {
    intersection() {
        footprint();
        union() { interfaces(); cross_members(); }
    }
}

module lid_base_98() {
    union() {
        cover_fittings();
        translate([0,0,19.43]) linear_extrude(roof_base-19.40)
            difference() { footprint(.10); footprint(1.84); }
        if (skin<1.6)
            translate([0,0,20.94]) linear_extrude(roof_base-20.90)
                offset(delta=-.08) projection(cut=true)
                    translate([0,0,-20.955]) cover_fittings();
        translate([29,3.6,roof_base-.66]) linear_extrude(.72)
            mirror([0,1,0]) scale([.82,.53]) number_98();
    }
}

module lid_98() {
    difference() {
        union() {
            lid_base_98();
            translate([0,0,roof_base]) linear_extrude(skin) open_plate();
        }
        cable_relief();
    }
}

module marked_tray_98() {
    difference() {
        import("../v96-malha-fina/bandeja.stl",convexity=10);
        // The mark sits in a solid band and reads from the underside.
        translate([28.8,10.11,-.02]) linear_extrude(.66)
            mirror([0,1,0]) scale([.66,.66]) number_98();
    }
}

if (modo==0) patterned() body(5.32) stencil_98();
if (modo==1) marked_tray_98();
if (modo==2) lid_98();
if (modo==3) translate([0,101,22.55]) rotate([180,0,0]) lid_98();
if (modo==4) linear_extrude(1.6) footprint();
if (modo==5) difference() { lid_base_98(); cable_relief(); }
