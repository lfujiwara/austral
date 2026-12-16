modo = 0; // 0: AC; 1: DB; 2: both on the build plate.
$fn = 64;

wire = .30;
pitch = 24.85 - 8.55;
cone_x = -pitch/2;
spiral_x = pitch/2;
anchor_d = 2;
base_h = 3;
groove_r = .34;
spring_base_r = 3.13;
spring_tip_r = 1.64;
spring_start = wire/2 + .06;
spring_rise = 6.20 - wire;
cone_h = spring_start + spring_rise + .16;
spiral_r = 2.10;
spiral_inner_r = .82;
spiral_turns = 1.25;

function radial(x, r, a, z) = [x+r*cos(a), r*sin(a), z];
function spring(t, offset=0) = radial(cone_x,
    spring_base_r+(spring_tip_r-spring_base_r)*t+offset,
    180+4*360*t, base_h+spring_start+spring_rise*t);
function spiral(t) = radial(spiral_x,
    spiral_r+(spiral_inner_r-spiral_r)*t, -spiral_turns*360*t,
    base_h-.43);

// Vertical walls leave the full extraction path open, even at the two leads.
module open_groove_segment(a,b) {
    floor = min(a.z,b.z);
    translate([0,0,floor])
        linear_extrude(base_h+cone_h+1-floor)
            hull() for(p=[a,b]) translate([p.x,p.y]) circle(r=groove_r,$fn=16);
}

module anchor(x,height) {
    translate([x,0,-.05]) cylinder(d=anchor_d,h=height+.1);
    translate([x,0,-.01]) cylinder(d1=3.2,d2=anchor_d,h=.65);
    translate([x,0,height-.45]) cylinder(d1=anchor_d,d2=2.65,h=.46);
}

module forming_jig() {
    union() {
        linear_extrude(base_h) offset(r=2) square([32,12],center=true);
        translate([cone_x,0,base_h-.02])
            cylinder(r1=spring_base_r+.40,r2=spring_tip_r+.34,h=cone_h+.02);
    }
}

module jig(mirrored) {
    seat_offset = groove_r - wire/2;
    tip = spring(1,seat_offset)-[0,0,wire/2+.08];
    lead = spring(0,seat_offset)-[0,0,wire/2+.08];
    difference() {
        scale([1,mirrored?-1:1,1]) difference() {
            forming_jig();
            anchor(cone_x,base_h+cone_h);
            anchor(spiral_x,base_h);
            for(i=[0:191])
                open_groove_segment(spring(i/192,seat_offset)-[0,0,wire/2+.08],
                                    spring((i+1)/192,seat_offset)-[0,0,wire/2+.08]);
            open_groove_segment(tip,[cone_x,0,tip.z]);
            open_groove_segment(lead,[cone_x-6,0,lead.z]);
            for(i=[0:79])
                open_groove_segment(spiral(i/80),spiral((i+1)/80));
            last=spiral(1);
            open_groove_segment(last,[spiral_x,0,last.z]);
            first=spiral(0);
            open_groove_segment(first,[spiral_x+6,0,first.z]);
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
