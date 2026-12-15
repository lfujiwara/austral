$fn=64;
modo=0;
module jig() {
    union() {
    difference() {
        union() {
            hull() for(x=[2,58], y=[2,30]) translate([x,y,0]) cylinder(r=2,h=3);
            for(p=[[11,18,2.4],[21,18,3.2]])
                translate([p[0],p[1],2.9]) cylinder(d=p[2],h=5.1);
        }
        // Wire anchor slots on the forming mandrels.
        for(x=[11,21]) {
            translate([x-.45,11,-.1]) cube([.9,7,3.3]);
            translate([x-2.5,17.55,7.45]) cube([5,.9,.65]);
        }
        // Recess for a 19 x 12 mm reference plate, open at its near edge.
        translate([36.1,17,2]) cube([19.8,12.6,1.1]);
        // Separate feed channels for two insulated wires, ending at the plate pocket.
        for(x=[41.25,49.25]) translate([x-1.1,-.1,1.7]) cube([2.2,17.3,1.4]);
    }
    for(x=[37.3,53.9]) translate([x,23,1.95]) cylinder(d=1.3,h=3.05);
    }
}
if(modo==0) jig();
