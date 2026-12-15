use <../v93-compacta-passante/compacta.scad>
use <../v95-tampa-unica/compacta.scad>

modo = 0;
pattern_rows = 2;
scale_factor = .7;
pitch = 7.6*scale_factor;
$fn = 40;

module number_96() {
    translate([-6,0]) stroke([[-1.6,2.65],[0,-2.65],[1.6,2.65]]);
    stroke([[1.5,.7],[.8,0],[-.8,0],[-1.5,.7],[-1.5,2],[-.8,2.65],
            [.8,2.65],[1.5,2],[1.5,-1.9],[.7,-2.65],[-1.15,-2.65]]);
    translate([6,0])
        stroke([[1.3,2.4],[.55,2.65],[-.6,2.65],[-1.45,1.7],[-1.45,-1.8],
               [-.65,-2.65],[.75,-2.65],[1.5,-1.9],[1.5,-.55],
               [.75,.22],[-.65,.22],[-1.45,-.55]]);
}

module stencil_96() {
    difference() {
        number_96();
        for (x=[-1.5,1.5]) translate([x,1.3]) square([2,.76],center=true);
        translate([7.5,-1.25]) square([1.9,.76],center=true);
    }
}

module patterned() {
    $triangle_scale = scale_factor;
    $window_rows = pattern_rows;
    children();
}

if (modo==0) patterned() body(pitch) stencil_96();
if (modo==1) patterned() translate([0,0,15]) tray(pitch);
if (modo==2) patterned() cover(pitch) number_96();
if (modo==3) patterned() translate([0,101,22.55]) rotate([180,0,0]) cover(pitch) number_96();
