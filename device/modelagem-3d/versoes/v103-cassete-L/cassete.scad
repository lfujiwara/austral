// 0 base, 1 lid, 2 post, 3 assembly
part = 0;
$fn = 64;
slot = 0.50;
neck = 0.35;
hole = 1.05;
hook = 0.84;
rear = 34.81;
centers = [6.25,27];
length = 50.64;
span = length + 6.57 + 3.57;

module align_lid(top) {
    if (top) translate([.3,33.1,0]) mirror([0,1,0]) children();
    else children();
}

module seats() {
    for (x=[8.5,24.8],y=[8.55,24.85])
        translate([x,y,0]) scale([x<16?1:-1,y<16?1:-1,1]) children();
}

module mounts() {
    translate([16.625,0,0]) children();
    for (x=centers) translate([x,rear,0]) mirror([0,1,0]) children();
}

module track(h) {
    translate([-2.88,-7.3,h-3.02]) cube([5.76,7.76,5]);
    translate([-4.2,-7.3,h-3.02]) cube([8.4,7.76,2.99-hook]);
    translate([-4.2,-4.95,h-3.02]) cube([8.4,5.41,2.99]);
}

module path_to_wire() {
    module pin(x,y,d) {translate([x,y,-1]) cylinder(d=d,h=14);}
    hull() {pin(-8.62,1.55,1.5);pin(-7,1.55,slot);}
    hull() {pin(-7,1.55,slot);pin(-2.6,1.55,slot);}
    hull() {pin(-2.6,1.55,slot);pin(-2.6,2.65,neck);}
    hull() {pin(-2.6,2.65,neck);pin(-2.6,3.35,neck);}
    pin(-2.6,3.35,hole);
}

module cover(top) {
    h = top?5.4:8.4;
    floor_z = top?2.13:5.04;
    difference() {
        union() {
            difference() {
                align_lid(top)
                    if (top) import("../v100-cassete-rabichos-035/tampa.stl",convexity=10);
                    else import("../v100-cassete-rabichos-035/base.stl",convexity=10);
                seats() translate([0,0,-1]) cylinder(d=14.97,h=9);
            }
            seats() cylinder(d=15.09,h=floor_z);
            difference() {
                mounts() translate([-5.65,-7.2,0]) cube([11.3,9.37,h+1.15]);
                seats() translate([0,0,-1]) cylinder(d=15.25,h=14);
            }
        }
        mounts() track(h);
        seats() path_to_wire();
    }
}

module post() {import("../v102-cassete-gancho/poste.stl");}
if (part==0) cover(false);
if (part==1) translate([-.3,33.1,0]) mirror([0,1,0]) cover(true);
if (part==2) post();
if (part==3) {
    cover(false);
    translate([0,0,span]) mirror([0,0,1]) cover(true);
    mounts() translate([0,.305,6.57]) rotate([90,0,0]) post();
}
