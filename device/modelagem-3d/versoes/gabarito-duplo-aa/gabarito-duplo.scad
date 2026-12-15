$fn=64;
module bridge() {
    hull() for(x=[8,31],y=[-5,5]) translate([x,y,0]) cylinder(h=3,r=2);
}
module positive_former() {
    difference() {
        union() {
            bridge();
            translate([22,0,2.95]) cylinder(h=3.05,d=2.4);
            translate([29,-.4,3]) cube([4,.8,.48]);
            translate([30.6,-2,3]) cube([.8,4,.48]);
        }
        translate([26.8,0,-.1]) cylinder(h=3.3,d=1.2);
        translate([20.5,-.4,5.55]) cube([3,.8,.6]);
        hull() for(x=[23.1,26.8]) translate([x,0,3.05]) sphere(d=.8,$fn=20);
    }
}
union() {
    import("gabarito-mola.stl",convexity=10);
    positive_former();
}
