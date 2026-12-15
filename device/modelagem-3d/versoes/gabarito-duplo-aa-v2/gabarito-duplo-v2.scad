$fn=64;
spacing=15.9;
wire_channel=1.2;
negative_anchor=4.25;
positive_anchor=spacing+4.8;
module base_extension() {
    hull() for(x=[8,spacing+9],y=[-5,5])
        translate([x,y,0]) cylinder(h=3,r=2);
}
module positive_peg() {
    translate([spacing,0,2.95]) cylinder(h=3.05,d=2.4);
}
module bridge_path(from,to) {
    hull() for(x=[from,to]) translate([x,0,3.05]) sphere(d=.8,$fn=20);
}
module base_slot(x) {
    translate([x-wire_channel/2,-7.2,-.1]) cube([wire_channel,7.2,3.3]);
}
difference() {
    union() {
        import("gabarito-mola.stl",convexity=10);
        base_extension();
        positive_peg();
        translate([spacing+6,-.4,3]) cube([4,.8,.48]);
        translate([spacing+7.6,-2,3]) cube([.8,4,.48]);
    }
    base_slot(negative_anchor);
    base_slot(positive_anchor);
    translate([positive_anchor,0,-.1]) cylinder(h=3.3,d=1.2);
    bridge_path(negative_anchor,spacing-1.4);
    bridge_path(spacing+1.4,positive_anchor);
    translate([spacing-1.5,-.4,5.55]) cube([3,.8,.6]);
}
