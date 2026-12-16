// Wiring reference only. Pads indicate electrical contact positions.
use <../v106-cassete-ponte-embutida/cassete.scad>
modo = 0; // 0 base bridges, 1 lid bridge, 2 negative lead, 3 positive lead
$fn = 24;

module route(points, diameter=.30) {
    for (i=[1:len(points)-1])
        hull() for (p=[points[i-1],points[i]]) translate(p) rotate([4,6,7]) sphere(d=diameter,$fn=12);
}

module pad(x,y) {
    translate([x,y,.02]) cylinder(r=2.1,h=.30);
}

module jumper() {
    for (x=[0,16]) pad(x,0);
    route(concat([[0,0,.17],[4.29,0,.17],[4.29,0,-.98]],
        [for (a=[180:10:270]) [5.49+1.2*cos(a),-3.6+1.2*sin(a),-.98]],
        [for (a=[270:10:360]) [8.85+1.2*cos(a),-3.6+1.2*sin(a),-.98]],
        [[10.05,0,-.98],[10.05,0,.17],[16,0,.17]]));
}

module output_lead(positive) {
    translate([positive ? 24.5 : 8.2,8.25,2.13]) scale([positive?1:-1,1,1]) {
        pad(0,0);
        route([[0,0,.17],[2,1.55,.17],[2.6,1.55,-.25],[3.3,1.55,-.25]]);
        route([[3.3,1.55,-.25],[22,1.55,-.25]],1.30);
    }
}

module wiring(top) {
    color("DarkOrange") pairs(top) jumper();
    if (top) {
        color("#222831") output_lead(false);
        color("#da3028") output_lead(true);
    }
}

if (modo<2) pairs(modo==1) jumper();
else output_lead(modo==3);
