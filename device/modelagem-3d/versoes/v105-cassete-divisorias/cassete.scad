use <../v103-cassete-L/cassete.scad>

modo = 0; // 0 base, 1 lid, 2 assembly
wall = 1.2;
bridge_offset = 4.8;
clearance = 1.1;
mid_x = 16.65;
mid_y = 16.70;

module barriers(top, floor_z) {
    height = top ? 9.2 : 12.1;
    translate([0,0,floor_z-.3]) linear_extrude(height-floor_z+.3) {
        translate([mid_x-wall/2,top ? mid_y : 2])
            square([wall,top ? 15.5 : 30.2]);
        if (top)
            translate([1.3,mid_y-wall/2]) square([30.7,wall]);
    }
}

module guarded_cover(top) {
    floor_z = top ? 2.13 : 5.04;
    difference() {
        union() {
            cover(top);
            barriers(top,floor_z);
        }
        seats() translate([-2.85,1.55,-.1]) cube([.5,1.8,13]);
        if (top)
            translate([mid_x-3.4,8.55+bridge_offset-clearance/2,floor_z])
                cube([6.8,clearance,12]);
        else
            for (x=[8.5-bridge_offset,24.8+bridge_offset])
                translate([x-clearance/2,mid_y-3.4,floor_z])
                    cube([clearance,6.8,12]);
    }
}

if (modo==0) guarded_cover(false);
if (modo==1) translate([-.3,33.1,0]) mirror([0,1,0]) guarded_cover(true);
if (modo==2) {
    guarded_cover(false);
    translate([0,0,60.78]) mirror([0,0,1]) guarded_cover(true);
    mounts() translate([0,.305,6.57]) rotate([90,0,0]) post();
}
