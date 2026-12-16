use <../v98-cassete-batentes/cassete.scad>
use <../2026-12-15_193906-cassete-aa-2x2-postes-rabo-de-andorinha/2026-12-15_193906-cassete-aa-2x2-postes-rabo-de-andorinha.scad>

modo = 0; // 0 base, 1 lid, 2 to 5 legs A to D, 6 locking pin
$fn = 48;

center_x = 16.625;
receiver_front = -7.20;
receiver_stop = .46;
receiver_back = 2.17;
receiver_half = 5.65;
receiver_lip = 1.15;
pin_y = -5.67;
pin_radius = .975;
leg_depth = 5.1;
shaft_half = 2.70;
head_half = 4.03;
head_height = 1.80;
axial_setback = 1.93;

module prior_cover(upper) {
    if (upper)
        import("../v100-cassete-rabichos-035/tampa.stl",convexity=10);
    else
        import("../v100-cassete-rabichos-035/base.stl",convexity=10);
}

module blank_receiver(height) {
    hull() {
        translate([center_x-receiver_half,receiver_front,0])
            cube([2*receiver_half,receiver_back-receiver_front,.8]);
        translate([center_x-receiver_half+.12,receiver_front,height+.45])
            cube([2*receiver_half-.24,receiver_back-receiver_front,receiver_lip-.45]);
    }
}

module square_track(height) {
    half = 4.20;
    neck = 2.88;
    shoulder = height-.03;
    low = height-2.18;
    high = height+receiver_lip+.15;
    extrude_toward_front(
        [[-half,low],[half,low],[half,shoulder],[neck,shoulder],
         [neck,high],[-neck,high],[-neck,shoulder],[-half,shoulder]],
        receiver_stop,receiver_stop-receiver_front+.25);
}

module pin_passage(height) {
    shoulder = pin_radius/sqrt(2);
    translate([center_x,pin_y,height-1.08])
        rotate([0,-90,0]) linear_extrude(2*receiver_half+.4,center=true)
            union() {
                circle(r=pin_radius);
                polygon([[shoulder,-shoulder],[shoulder,shoulder],[pin_radius*sqrt(2),0]]);
            }
}

module rigid_cover(upper) {
    height = upper ? 5.4 : 8.4;
    difference() {
        union() {
            prior_cover(upper);
            difference() {
                clips(height,upper) blank_receiver(height);
                for (x=upper ? [8.2,24.5] : [8.5,24.8],
                     y=upper ? [8.25,24.55] : [8.55,24.85])
                    translate([x,y,-.1]) cylinder(d=15.25,h=height+receiver_lip+.3);
            }
        }
        clips(height,upper) {
            square_track(height);
            pin_passage(height);
        }
    }
}

module solid_leg(length) {
    linear_extrude(leg_depth)
        polygon([
            [-head_half,0],[head_half,0],[head_half,head_height],[shaft_half,head_height],
            [shaft_half,length-head_height],[head_half,length-head_height],
            [head_half,length],[-head_half,length],[-head_half,length-head_height],
            [-shaft_half,length-head_height],[-shaft_half,head_height],[-head_half,head_height]
        ]);
}

module locking_pin() {
    translate([0,0,1.3])
        intersection() {
            union() {
                rotate([0,90,0]) cylinder(d=1.64,h=11.18);
                translate([11.08,0,0]) rotate([0,90,0]) cylinder(d1=1.64,d2=1.98,h=.27);
                translate([11.35,0,0]) rotate([0,90,0]) cylinder(d1=1.98,d2=1.52,h=.57);
                translate([-1.0,0,0]) rotate([0,90,0]) cylinder(d=3.7,h=1.1);
            }
            translate([-1.1,-2,-1.3]) cube([13.2,4,3.2]);
        }
}

if (modo==0 || modo==1) rigid_cover(modo==1);
if (modo>=2 && modo<=5) solid_leg(49.04-2*(modo-2));
if (modo==6) locking_pin();
