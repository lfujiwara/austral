modo = 0; // 0: AC; 1: DB; 2: both on the build plate.
$fn = 64;

wire = .30;
pitch = 24.85 - 8.55;
cone_x = -pitch/2;
spiral_x = pitch/2;
anchor_d = 2;
base_h = 3;
groove_r = .45;
lead_r = .68;
spring_base_r = 3.13;
spring_tip_r = 1.64;
spring_start = .58;
spring_floor_drop = .53;
spring_rise = 6.20 - wire;
cone_h = spring_start + spring_rise + .16;
spiral_r = 2.10;
spiral_inner_r = .82;
spiral_turns = 1;
spiral_depth = .85;

function radial(x, r, a, z) = [x+r*cos(a), r*sin(a), z];
function spring_cut(t, offset) = radial(cone_x,
    spring_base_r+(spring_tip_r-spring_base_r)*t+offset,
    180+4*360*t, base_h+spring_start+spring_rise*t-spring_floor_drop);
function spiral(t) = radial(spiral_x,
    spiral_r+(spiral_inner_r-spiral_r)*t, -spiral_turns*360*t,
    base_h-spiral_depth);

// Vertical walls leave the full extraction path open, even at the two leads.
module open_groove_segment(a,b, end_r=groove_r) {
    floor = min(a.z,b.z);
    translate([0,0,floor])
        linear_extrude(base_h+cone_h+1-floor)
            hull() {
                translate([a.x,a.y]) circle(r=groove_r,$fn=24);
                translate([b.x,b.y]) circle(r=end_r,$fn=24);
            }
}

module anchor(x,height,mouth_d=2.65) {
    translate([x,0,-.05]) cylinder(d=anchor_d,h=height+.1);
    translate([x,0,-.01]) cylinder(d1=3.2,d2=anchor_d,h=.65);
    translate([x,0,height-.45]) cylinder(d1=anchor_d,d2=mouth_d,h=.46);
}

module forming_jig() {
    union() {
        linear_extrude(base_h) offset(r=2) square([32,12],center=true);
        translate([cone_x,0,base_h-.02])
            cylinder(r1=spring_base_r+.65,r2=spring_tip_r+.58,h=cone_h+.02);
    }
}

module jig(mirrored) {
    seat_offset = groove_r - wire/2;
    tip = spring_cut(1,seat_offset);
    lead = spring_cut(0,seat_offset);
    difference() {
        scale([1,mirrored?-1:1,1]) difference() {
            forming_jig();
            anchor(cone_x,base_h+cone_h);
            anchor(spiral_x,base_h,2.35);
            for(i=[0:191])
                open_groove_segment(spring_cut(i/192,seat_offset),
                                    spring_cut((i+1)/192,seat_offset));
            open_groove_segment(tip,[cone_x,0,tip.z]);
            open_groove_segment(lead,[cone_x-6,0,lead.z],lead_r);
            for(i=[0:79])
                open_groove_segment(spiral(i/80),spiral((i+1)/80));
            last=spiral(1);
            open_groove_segment(last,[spiral_x,0,last.z]);
            first=spiral(0);
            open_groove_segment(first,[spiral_x+6,0,first.z],lead_r);
            translate([cone_x-5.60,0,base_h]) sphere(r=1.35,$fn=32);
            translate([spiral_x+5.60,0,base_h]) sphere(r=1.35,$fn=32);
        }
        for(i=[0:mirrored?1:0])
            translate([i*2-1,5,base_h-.4]) cylinder(d=1.3,h=.45);
    }
}

if(modo==0) jig(false);
if(modo==1) jig(true);
if(modo==2) for(i=[0,1])
    translate([0,21*i,0]) jig(i==1);
