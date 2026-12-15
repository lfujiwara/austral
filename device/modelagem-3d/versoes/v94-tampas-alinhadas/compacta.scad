use <../v93-compacta-passante/compacta.scad>

modo = 0;
lift = 4;
roof_base = 15.55;
split_height = 15.531;
lid_width = 57.6;
lid_length = 33.77;
$fn = 40;

module mark() {
    translate([-6,0]) stroke([[-1.6,2.65],[0,-2.65],[1.6,2.65]]);
    stroke([[1.5,.7],[.8,0],[-.8,0],[-1.5,.7],[-1.5,2],[-.8,2.65],
            [.8,2.65],[1.5,2],[1.5,-1.9],[.7,-2.65],[-1.15,-2.65]]);
    translate([6,0]) {
        stroke([[.9,-2.65],[.9,2.65]]);
        stroke([[-.55,2.65],[-1.7,-.55],[1.65,-.55]]);
    }
}

module stencil() {
    difference() {
        mark();
        for (x=[-1.5,1.5]) translate([x,1.3]) square([2,.76],center=true);
        translate([6.9,.8]) square([1.6,.76],center=true);
    }
}

module electronics_lid() {
    lid_stamp("../v87-compacta-vazados/tampa-esp.stl",[28.8,29.77],18.55,.84) mark();
}

module rounded_rim(inset) {
    offset(r=2.5-inset)
        translate([2.5,2.5]) square([lid_width-5,lid_length-5]);
}

module lifted_electronics_lid() {
    union() {
        intersection() {
            electronics_lid();
            translate([-1,-1,-1]) cube([60,36,split_height+1]);
        }
        translate([0,0,lift])
            intersection() {
                electronics_lid();
                translate([-1,-1,split_height]) cube([60,36,5]);
            }
        // Keep the latch geometry below the rim and continue only the section at its top.
        translate([0,0,15.5]) linear_extrude(lift+.19)
            offset(delta=-.07) projection(cut=true) translate([0,0,-15.515]) electronics_lid();
        translate([0,0,roof_base]) linear_extrude(lift+.03)
            difference() {
                rounded_rim(.06);
                rounded_rim(1.30);
            }
    }
}

if (modo==0) body() stencil();
if (modo==3) lid_stamp("../v87-compacta-vazados/tampa-aa.stl",[28.8,33.39],22.55) mark();
if (modo==4) lifted_electronics_lid();
