modo = 0;
$fn = 64;
front = 11.6;
rear = 56.2;
rail_x = [13.8, 42.5];
rail_bottom = 18.30;
rail_top = 22.25;
clearance = .26;
seam = .12;

module original() {
    import("../v70-compacta-eletronica/berco-marcado.stl",convexity=10);
}

module station(which) {
    y = which == 0 ? front : rear;
    translate([0,y,0]) scale([1,which == 0 ? 1 : -1,1]) children();
}

module rail_profile() {
    polygon([[-1.10,.40],[1.10,.40],[1.10,.04],[2.05,-1.86],
             [1.85,-2.06],[-1.85,-2.06],[-2.05,-1.86],[-1.10,.04]]);
}

module rail_pair(which, female=false) {
    station(which)
        for (x=rail_x)
            translate([x,0,female ? rail_bottom-.20 : rail_bottom])
                linear_extrude(female ? 19 : rail_top-rail_bottom)
                    if (female) offset(delta=clearance) rail_profile(); else rail_profile();
}

module pin_axis(which) {
    // Use one lateral locking pin on each end, on opposite sides of the guide.
    station(which) translate([which==0 ? 11.28 : 45.02,-.9,20.25])
        rotate([0,which==0 ? 90 : -90,0]) children();
}

module pin_bore(which) {
    pin_axis(which) union() {
        cylinder(h=5.9,d=1.95);
        cylinder(h=.65,d1=2.25,d2=1.95);
    }
}

module pins() {
    for (which=[0,1])
        pin_axis(which) translate([0,0,.15]) cylinder(h=5.25,d=1.75);
}

module frame(which) {
    difference() {
        union() {
            intersection() {
                original();
                if (which == 0) translate([0,0,0]) cube([57.6,front,40]);
                else translate([0,rear,0]) cube([57.6,10,40]);
            }
            // Back the original minus mark without entering the vertical rail.
            if (which == 0) translate([42.42,8.10,35.54]) cube([1.80,1.10,.76]);
        }
        rail_pair(which,true);
        pin_bore(which);
    }
}

module rail_roots(which) {
    station(which)
        for (x=rail_x) hull() {
            translate([x-1.20,.10,rail_bottom]) cube([2.40,.44,rail_top-rail_bottom]);
            translate([x < 28 ? 11.45 : 42.9,2.20,18.10])
                cube([x < 28 ? 2.95 : 1.95,1.10,2.40]);
        }
}

module spine_links() {
    // The slim waist stays in the gap between the lower AA cells.
    for (y=[27.8,43.8])
        translate([0,y,0]) rotate([90,0,0])
            linear_extrude(3.2) polygon([
                [25.70,4.80],[30.60,4.80],[29.00,7.25],[28.69,8.60],
                [28.69,12.00],[29.60,14.50],[30.60,16.35],[25.70,16.35],
                [26.70,14.50],[27.61,12.00],[27.61,8.60],[27.30,7.25]
            ]);
}

module divider_blank() {
    union() {
        intersection() {
            original();
            translate([0,front+seam,0]) cube([57.6,rear-front-2*seam,40]);
        }
        spine_links();
        for (which=[0,1]) {
            rail_pair(which);
            rail_roots(which);
        }
    }
}

module divider() {
    difference() {
        divider_blank();
        for (which=[0,1]) pin_bore(which);
    }
}

// Modes 1 to 3 keep the assembly coordinates. Modes 4 to 6 place parts on the bed.
if (modo==0) { frame(0); divider(); frame(1); }
if (modo==1) frame(0);
if (modo==2) divider();
if (modo==3) frame(1);
if (modo==4) translate([-11.4,36.7,-7.65]) rotate([90,0,0]) frame(0);
if (modo==5) translate([-11.4,58.26,23.8]) rotate([180,0,0]) divider();
if (modo==6) translate([-11.4,-1.8,59.8]) rotate([-90,0,0]) frame(1);
if (modo==7) pins();
