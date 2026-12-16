modo = 0;
$fn = 64;

pitch = 16;
grid_x = 16.35;
grid_y = 16.40;
ring_inner = 15.05;
ring_outer = 16.24;
ring_top = 8;
plate_top = 2;
wire_slot = .35;
legacy_slot_offset = (16.30-pitch)/2;
notch_width = 1.15;
notch_floor = 2.50;
notch_flare = .35;
wire_anchor = [-4.15,-2.20];

module old_lid() {
    import("../v101-cassete-trava-t/tampa.stl",convexity=10);
}

module protected_locks() {
    for (flip=[false,true])
        translate([0,flip ? 32.8 : 0,0]) scale([1,flip ? -1 : 1,1])
            translate([10.55,-8,-.1]) cube([11.85,8.27,8.3]);
}

module clear_old_rings() {
    difference() {
        for (x=[8.2,24.5],y=[8.25,24.55])
            translate([x,y,plate_top+.001]) cylinder(d=16.44,h=ring_top);
        protected_locks();
    }
}

module ring(side) {
    difference() {
        translate([0,0,1.82]) difference() {
            cylinder(d=ring_outer,h=ring_top-1.82);
            translate([0,0,-.05]) cylinder(d=ring_inner,h=ring_top);
        }
        translate([min(0,side*9),-legacy_slot_offset-wire_slot/2,1.8])
            cube([9,wire_slot,ring_top]);
    }
}

module positive_seat() {
    difference() {
        translate([0,0,1.73]) cylinder(d=5.2,h=2.77-1.73);
        translate([-2.8,-1.31,1.68]) cube([5.6,2.62,1.2]);
    }
}

module pair(side) {
    translate([grid_x,grid_y,0]) rotate([0,0,side==1 ? 0 : 180])
        translate([0,-pitch/2,0]) children();
}

module bridge_notch(points) {
    hull() for (p=points)
        translate([p.x,p.y,notch_floor]) cylinder(d=notch_width,h=ring_top-notch_floor+.12);
    hull() for (p=points)
        translate([p.x,p.y,ring_top-.69])
            cylinder(d1=notch_width,d2=notch_width+2*notch_flare,h=.73);
}

module transfer_cuts() {
    bridge_notch([[-3.01,-4.18],[-1.12,-4.82]]);
    bridge_notch([[1.08,-4.82],[2.14,-3.56]]);
    translate([wire_anchor.x,wire_anchor.y,-.1]) cylinder(d=1.10,h=plate_top+.2);
    translate([wire_anchor.x,wire_anchor.y,plate_top-.42])
        cylinder(d1=1.10,d2=1.70,h=.55);
}

module lid() {
    difference() {
        union() {
            difference() {
                old_lid();
                clear_old_rings();
            }
            for (side=[1,-1]) pair(side) {
                translate([-pitch/2,0,0]) ring(-1);
                translate([ pitch/2,0,0]) {
                    ring(1);
                    positive_seat();
                }
            }
        }
        for (side=[1,-1]) pair(side) transfer_cuts();
    }
}

lid();
