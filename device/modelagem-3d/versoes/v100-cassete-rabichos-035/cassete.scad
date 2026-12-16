modo = 0; // 0 base, 1 upper plate
$fn = 64;

wire_slot = .35;
anchor_bore = 1.05;
patch_width = 3;
ring_inner = 15.10;
ring_outer = 16.18;

module original(upper) {
    if (upper)
        import("../v99-cassete-ancoras-rabichos/tampa.stl",convexity=10);
    else
        import("../v99-cassete-ancoras-rabichos/base.stl",convexity=10);
}

module seats(upper, negative) {
    xs = upper ? [8.2,24.5] : [8.5,24.8];
    ys = upper ? [8.25,24.55] : [8.55,24.85];
    for (col=[0,1],row=[0,1])
        if ((col==row)==negative)
            translate([xs[col],ys[row],0])
                rotate([0,0,upper ? (col==0 ? 90 : -90) : (row==0 ? 180 : 0)])
                    children();
}

module narrow_slot(edge,height) {
    hull() for (y=[-.05,edge+.2])
        translate([0,y,-.1]) cylinder(d=wire_slot,h=height+.2);
    hull() for (y=[edge-1.35,edge+.30])
        translate([0,y,-.1]) cylinder(d=y>edge ? 1.10 : wire_slot,h=height+.2);
}

module patch(edge,floor,low_floor,height) {
    difference() {
        translate([-patch_width/2,-.12,0])
            cube([patch_width,edge+.12,floor]);
        translate([0,0,low_floor])
            cylinder(r=3.52,h=floor-low_floor+.1);
    }
    intersection() {
        translate([-patch_width/2,-.12,floor-.03])
            cube([patch_width,edge+.12,height-floor+.03]);
        translate([0,0,floor-.03]) difference() {
            cylinder(d=ring_outer,h=height-floor+.03);
            translate([0,0,-.1]) cylinder(d=ring_inner,h=height-floor+.23);
        }
    }
}

module anchor_holes(floor,height) {
    for (point=[[-3.25,-2.5],[-2.2,-4],[2.6,-3.35]]) {
        translate([point.x,point.y,-.1]) cylinder(d=anchor_bore,h=height+.2);
        translate([point.x,point.y,floor-.32])
            cylinder(d1=anchor_bore,d2=1.65,h=.38);
    }
}

module cover(upper) {
    edge = upper ? 8.14 : 8.52;
    floor = upper ? 1.985 : 5.005;
    recessed_floor = upper ? .925 : 3.065;
    height = upper ? 7.97 : 10.95;
    difference() {
        union() {
            original(upper);
            seats(upper,false) patch(edge,floor,floor,height);
            seats(upper,true) patch(edge,floor,recessed_floor,height);
        }
        for (negative=[false,true])
            seats(upper,negative) {
                narrow_slot(edge,height);
                anchor_holes(floor,height);
            }
    }
}

cover(modo==1);
