$fn=64;
modo=0;
difference() {
    union() {
        hull() for(x=[2,22],y=[2,14]) translate([x,y,0]) cylinder(r=2,h=3);
        translate([12,10,2.9]) cylinder(d=2.4,h=5.1);
    }
    translate([11.55,-.1,-.1]) cube([.9,9,3.3]);
    translate([9.5,9.55,7.45]) cube([5,.9,.65]);
}
