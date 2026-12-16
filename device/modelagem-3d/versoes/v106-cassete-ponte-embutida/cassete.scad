// 0 base, 1 lid, 2 bridge cap, 3 assembled base, 4 assembled lid
part = 0;
$fn = 32;
channel = .80;
depth = 1.30;
cap = .66;
clearance = .12;
rib = .04;
left = 4.29;
right = 10.05;
radius = 1.20;
reach = 4.80;

module pairs(top) {
    if (top) translate([24.35,24.55,2.13]) mirror([1,0,0]) children();
    else for (side=[0,1])
        translate(side ? [24.8,24.7,5.04] : [8.5,8.7,5.04])
            rotate([0,0,side ? -90 : 90]) mirror([0,1,0]) children();
}

module footprint() {
    polygon([[3.25,-6],[11.15,-6],[11.15,-1.95],
             [3.89,-1.95],[3.89,-3.55],[3.25,-3.55]]);
}

module seat() {
    translate([0,0,-cap]) linear_extrude(9) footprint();
    for (x=[left,right]) {
        sign = x==left ? 1 : -1;
        cx = x+sign*radius;
        translate([x-channel/2,radius-reach,-depth])
            cube([channel,reach-radius+.12,9]);
        translate([cx,radius-reach,-depth])
            scale([sign,1,1]) rotate([0,0,180])
                rotate_extrude(angle=90)
                    translate([radius-channel/2,0]) square([channel,9]);
    }
    translate([left+radius-.02,-reach-channel/2,-depth])
        cube([right-left-2*radius+.04,channel,9]);
}

module plug() {
    linear_extrude(cap) offset(delta=-clearance) footprint();
    for (x=[5.6,9.65], y=[-6+clearance,-1.95-clearance])
        translate([x,y,0]) rotate([0,0,5]) cylinder(r=clearance+rib,h=cap);
}

module plate(top) {
    difference() {
        if (top) import("../v103-cassete-L/tampa.stl",convexity=10);
        else import("../v103-cassete-L/base.stl",convexity=10);
        pairs(top) seat();
    }
    if (part>2) color("teal") pairs(top) translate([0,0,-cap]) plug();
}

if (part==2) translate([-3.25-clearance,6+rib,0]) plug();
else plate(part==1 || part==4);
