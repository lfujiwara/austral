use <circuito.scad>
use <../v103-cassete-L/cassete.scad>
use <../v105-cassete-divisorias/cassete.scad>
use <../v106-cassete-ponte-embutida/cassete.scad>

modo = 0; // 0 base, 1 lid, 2 cap, 3 assembly
$fn = 64;
skin = 1.12;

module closed_plate(top) {
    floor_z = top ? 2.13 : 5.04;
    difference() {
        union() {
            cover(top);
            barriers(top,floor_z);
            seats() {
                translate([-8.08,.5,0]) cube([6.45,3.6,floor_z]);
                translate([-8.08,.5,0]) cube([1.3,2.1,top ? 7.97 : 10.95]);
            }
        }
        seats() translate([0,0,floor_z]) cylinder(d=15.04,h=12);
        if (top)
            for (x=[8.5,24.8])
                translate([x,24.85,skin]) scale([x<16?1:-1,-1,1])
                    hull() for (offset=[-9,-2.6])
                        translate([offset,1.55,0]) cylinder(d=1.6,h=10);
    }
}

module plate_with_channels(top) {
    difference() {
        if (top) translate([-.3,33.1,0]) mirror([0,1,0]) closed_plate(true);
        else closed_plate(false);
        pairs(top) {
            seat();
            for (x=[4.29,10.05]) translate([x,0,-1.3]) cylinder(d=.80,h=4);
        }
    }
}

if (modo<2) plate_with_channels(modo==1);
if (modo==2) translate([-3.37,6.04,0]) plug();
if (modo==3) {
    for (top=[false,true])
        translate(top ? [.3,33.1,60.78] : [0,0,0]) rotate([top?180:0,0,0]) {
            plate_with_channels(top);
            wiring(top);
            pairs(top) translate([0,0,-.66]) plug();
        }
    mounts() translate([0,.305,6.57]) rotate([90,0,0]) post();
}
