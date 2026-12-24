include <../../versoes/v172-flat-tela-12/conjunto.scad>

module version_stamp173(size=5) {
    scale(size/5) {
        translate([-6,0]) stamp_stroke([[-1.38,2.12],[0,-2.12],[1.38,2.12]]);
        translate([-2,0]) {
            stamp_stroke([[-0.92,1.27],[0.05,2.12],[0.05,-2.12]]);
            stamp_stroke([[-0.78,-2.12],[0.91,-2.12]]);
        }
        translate([2,0]) stamp_stroke([[-1.2,2.12],[1.2,2.12],[-0.5,-2.12]]);
        translate([6,0]) stamp_stroke([[1.2,2.12],[-0.8,2.12],[-1.2,1.0],[0.35,0.15],[-1.2,-0.7],[-1.2,-2.12],[1.2,-2.12]]);
    }
}

module compact_base() {
    difference() {
        union() {
            side_housing();
            // Close the obsolete USB and battery-contact openings in the V172 shell.
            box(-0.1,2.7,-5.8,5.8,6.5,13.1);
            box(2.6,3.15,-14.25,14.25,6.5,11.65);
            // Replace the old V172 mark on the front wall.
            box(79,95,-26.6,-23.2,7,14);
        }
        // Top-loaded jack pocket. The end wall keeps only the round P4 aperture.
        box(157.3,171.5,-4.5,4.5,4.0,30.0);
        translate([174,0,15]) rotate([0,90,0]) cylinder(d=8.4,h=5,center=true,$fn=48);
        // Rear lid catches.
        for (x=[38,136]) box(x-3.8,x+3.8,23.2,25.55,23.0,25.8);
        translate([87,-23.75,10.7]) rotate([90,0,0]) linear_extrude(3.1) version_stamp173(5.3);
    }
}

module compact_lid() {
    difference() {
        union() {
            outline(0,case_length,case_width,rim_z,lid_z);
            for (x=[38,136], side=[-1,1])
                translate([x,side > 0 ? 23.9 : -23.9,0])
                    scale([1,side,1])
                    multmatrix([[1,0,0,0],[0,1,release_deflection/6.8,-release_deflection*rim_z/6.8],[0,0,1,0],[0,0,0,1]]) {
                        box(-6,6,-0.55,0.55,22.8,rim_z+0.2);
                        hull() {
                            box(-3.3,3.3,0.45,0.65,23.2,23.4);
                            box(-3.3,3.3,0.45,1.0,24.0,25.35);
                        }
                    }
            // Two cantilever fingers flex onto the DC jack when the lid closes.
            for (y=[-3.5,3.5]) {
                box(158.5,159.9,y-0.7,y+0.7,23.75,rim_z);
                box(158.5,170.3,y-0.7,y+0.7,22.35,23.75);
            }
        }
        translate([87,0,rim_z-0.1]) linear_extrude(lid_z-rim_z+0.2) version_stamp173(10);
        sensor_numbers();
    }
}

module jack_dc005_reference() {
    translate([164.4,0,15]) cube([14.2,9,15.1],center=true);
    translate([174.35,0,15]) rotate([0,90,0]) difference() {
        cylinder(d=6.7,h=1.5,center=true,$fn=48);
        cylinder(d=4.2,h=1.7,center=true,$fn=48);
    }
    translate([172.4,0,15]) rotate([0,90,0]) cylinder(d=4.2,h=4.2,center=true,$fn=32);
    for (y=[-2.3,0,2.3]) translate([160.0,y,5.6]) cube([0.55,0.65,3.7],center=true);
}

if (modo == 30) compact_base();
if (modo == 31) compact_lid();
if (modo == 32) jack_dc005_reference();
if (modo == 33) { compact_base(); compact_lid(); jack_dc005_reference(); }
if (modo == 34) intersection() { compact_base(); jack_dc005_reference(); }
if (modo == 35) intersection() { compact_lid(); jack_dc005_reference(); }
