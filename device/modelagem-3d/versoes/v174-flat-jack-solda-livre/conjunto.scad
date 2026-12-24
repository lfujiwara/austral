include <../../versoes/v172-flat-tela-12/conjunto.scad>

module version_stamp174(size=5) {
    scale(size/5) {
        translate([-6,0]) stamp_stroke([[-1.38,2.12],[0,-2.12],[1.38,2.12]]);
        translate([-2,0]) {
            stamp_stroke([[-0.92,1.27],[0.05,2.12],[0.05,-2.12]]);
            stamp_stroke([[-0.78,-2.12],[0.91,-2.12]]);
        }
        translate([2,0]) stamp_stroke([[-1.2,2.12],[1.2,2.12],[-0.5,-2.12]]);
        translate([6,0]) {
            stamp_stroke([[-1.2,2.12],[-1.2,0.1],[1.2,0.1]]);
            stamp_stroke([[0.8,2.12],[0.8,-2.12]]);
        }
    }
}

module sensor_numbers_through() {
    for (i=[0:3])
        translate([sensor_x[i],-23.0,rim_z-0.2]) linear_extrude(lid_z-rim_z+0.4)
            scale(0.85) {
                if (i==0) {
                    stamp_stroke([[-0.7,0.8],[0,1.5],[0,-1.4]]);
                    stamp_stroke([[-0.7,-1.4],[0.7,-1.4]]);
                }
                if (i==1)
                    stamp_stroke([[-1,1],[-0.5,1.5],[0.6,1.5],[1,1],[1,0.5],
                                  [-1,-1],[-1,-1.4],[1,-1.4]]);
                if (i==2)
                    stamp_stroke([[-1,1.2],[-0.5,1.5],[0.6,1.5],[1,1],
                                  [0.7,0.55],[0,0.1],[0.7,-0.35],[1,-0.9],
                                  [0.6,-1.4],[-0.5,-1.4],[-1,-1.1]]);
                if (i==3) {
                    stamp_stroke([[0.35,1.5],[-1,-0.45],[1,-0.45]]);
                    stamp_stroke([[0.5,1.1],[0.5,-1.4]]);
                }
            }
}

module compact_base() {
    union() {
        difference() {
            union() {
                side_housing();
                // Close the obsolete USB and battery-contact openings in the V172 shell.
                box(-0.1,2.7,-5.8,5.8,6.5,13.1);
                box(2.6,3.15,-14.25,14.25,6.5,11.65);
                // Close the abandoned cable pass-through in the rear wall.
                box(8,20.5,24.5,26.55,11.4,rim_z);
                // Replace the old V172 mark on the front wall.
                box(79,95,-26.6,-23.2,7,14);
            }
            // Square top access lets the pre-wired jack drop vertically into place.
            box(151.5,171.5,-10,10,4,30);
            translate([174,0,15]) rotate([0,90,0]) cylinder(d=8.4,h=5,center=true,$fn=48);
            // Rear lid catches.
            for (x=[38,136]) box(x-3.8,x+3.8,23.2,25.55,23.0,25.8);
            // Through-cut revision stencil on the long side and the end below the P4 opening.
            translate([87,-23.8,10.7]) rotate([90,0,0]) linear_extrude(6) version_stamp174(5.3);
            translate([170,0,5.2]) rotate([90,0,90]) linear_extrude(8) version_stamp174(3.2);
        }
        // Side guides locate the jack while leaving its soldered terminals and leads clear below.
        for (side=[-1,1]) scale([1,side,1])
            box(157.3,171.5,4.5,5.2,4,7.2);
        // Two end stops register the jack socket with the P4 opening.
        for (side=[-1,1]) scale([1,side,1]) {
            box(157.0,157.3,3.8,4.5,7.2,22.4);
            box(171.5,171.8,3.8,4.5,7.2,22.4);
        }
        // The jack body rests on this shelf; the soldered pins remain over the open lead channel.
        box(162.2,171.5,-4.5,4.5,4,7.2);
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
        translate([87,0,rim_z-0.1]) linear_extrude(lid_z-rim_z+0.2) version_stamp174(10);
        sensor_numbers_through();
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
