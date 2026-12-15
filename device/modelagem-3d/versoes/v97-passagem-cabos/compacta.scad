use <../v93-compacta-passante/compacta.scad>
use <../v95-tampa-unica/compacta.scad>
use <../v96-malha-fina/compacta.scad>

modo = 0;
pitch = 5.32;
$fn = 40;

module number_97() {
    translate([-6,0]) stroke([[-1.6,2.65],[0,-2.65],[1.6,2.65]]);
    stroke([[1.5,.7],[.8,0],[-.8,0],[-1.5,.7],[-1.5,2],[-.8,2.65],
            [.8,2.65],[1.5,2],[1.5,-1.9],[.7,-2.65],[-1.15,-2.65]]);
    translate([6,0]) stroke([[-1.55,2.65],[1.55,2.65],[-.6,-2.65]]);
}

module stencil_97() {
    difference() {
        number_97();
        for (x=[-1.5,1.5]) translate([x,1.3]) square([2,.76],center=true);
    }
}

module cable_relief() {
    // Both cross ribs open from below. The triangular roof keeps the shield intact.
    for (x=[21.5,36.1])
        multmatrix([[1,0,0,x],[0,0,1,63.8],[0,1,0,0],[0,0,0,1]])
            linear_extrude(5.7)
                polygon([[-2.05,13.4],[2.05,13.4],[2.05,18.47],
                         [0,19.12],[-2.05,18.47]]);
}

module lid_with_relief() {
    difference() {
        patterned() cover(pitch) number_97();
        cable_relief();
    }
}

if (modo==0) patterned() body(pitch) stencil_97();
if (modo==2) lid_with_relief();
if (modo==3) translate([0,101,22.55]) rotate([180,0,0]) lid_with_relief();
