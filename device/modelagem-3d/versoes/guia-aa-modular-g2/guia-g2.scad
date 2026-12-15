modo = 0;
$fn = 64;
front = 11.6;
rear = 56.2;
center_x = 28.15;
clearance = .26;

module original() {
    import("../v70-compacta-eletronica/berco-marcado.stl", convexity=10);
}

module station(which) {
    translate([center_x,which==0 ? front : rear,0])
        scale([1,which==0 ? 1 : -1,1]) children();
}

module cut_frame(which) {
    intersection() {
        original();
        translate([0,which==0 ? 0 : rear,0])
            cube([57.6,which==0 ? front : 10,40]);
    }
}

module joint_profile() {
    polygon([[-1.07,-1.08],[1.07,-1.08],[1.07,.15],[1.88,1.27],[1.88,2.02],
             [1.69,2.21],[-1.69,2.21],[-1.88,2.02],[-1.88,1.27],[-1.07,.15]]);
}

module joint(which, female=false) {
    station(which) translate([0,0,female ? 1.7 : 3.90])
        linear_extrude(female ? 5.1 : 1.75)
            if (female) offset(delta=clearance) joint_profile(); else joint_profile();
}

module frame(which) {
    union() {
        cut_frame(which);
        // Raise the existing edge without making the circular seats smaller.
        translate([0,0,36.12]) linear_extrude(1.78)
            projection(cut=true) translate([0,0,-36.15]) cut_frame(which);
        joint(which);
        station(which) translate([-1.12,-1.22,4.15]) cube([2.24,1.20,1.50]);
    }
}

module pad_profile() {
    polygon([[-3.10,1.8],[3.10,1.8],[3.10,3.45],[2.15,5.65],
             [-2.15,5.65],[-3.10,3.45]]);
}

module tray() {
    difference() {
        union() {
            intersection() {
                original();
                translate([0,front+.10,0]) cube([57.6,rear-front-.20,5.80]);
            }
            for (which=[0,1]) station(which)
                translate([0,.10,0]) rotate([-90,0,0]) mirror([0,1,0])
                    linear_extrude(4.2) pad_profile();
        }
        // Keep the original underside open for the cable.
        translate([center_x-1.36,front-.1,1.6])
            cube([2.72,rear-front+.2,2.28]);
        for (which=[0,1]) joint(which,true);
    }
}

module rounded_rectangle(width,length,r=1) {
    hull() for (x=[r,width-r],y=[r,length-r]) translate([x,y]) circle(r=r);
}

module spacer() {
    // No joint or locating tabs. The battery rows sandwich this insert.
    for (x=[20.2,36.1]) {
        translate([x-2.1,13.5,17.65])
            linear_extrude(1.30) rounded_rectangle(4.2,40.8,1.2);
        for (y=[18.2,46.8])
            translate([x-2.1,y,18.91])
                linear_extrude(2.34) rounded_rectangle(4.2,6,1.2);
    }
    for (y=[18.8,48]) translate([20.2,y,17.65])
        linear_extrude(1.30) rounded_rectangle(15.9,3.2,1.1);
}

module assembly() { frame(0); tray(); spacer(); frame(1); }

// Modes 1–4 export the parts in assembly coordinates; modes 5–8 are printable.
if (modo==0) assembly();
if (modo==1) frame(0);
if (modo==2) tray();
if (modo==3) spacer();
if (modo==4) frame(1);
if (modo==5) translate([-11.4,37.9,-7.65]) rotate([90,0,0]) frame(0);
if (modo==6) translate([-24.15,-11.70,-1.8]) tray();
if (modo==7) translate([-18.1,-13.5,-17.65]) spacer();
if (modo==8) translate([-11.4,-1.8,59.8]) rotate([-90,0,0]) frame(1);
