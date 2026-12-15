// Intermediate guide for the v94 AA cassette. Dimensions in millimetres.
modo=0;
$fn=96;
difference() {
 translate([-.5,-.5,0]) cube([34.25,34.4,2.4]);
 for(x=[8.5,24.8],y=[8.55,24.85]) {
  translate([x,y,-.1]) cylinder(d=14.9,h=2.6);
  translate([x,y,-.01]) cylinder(d1=15.5,d2=14.9,h=.31);
  translate([x,y,2.1]) cylinder(d1=14.9,d2=15.5,h=.31);
 }
 translate([-.6,32.0,-.1]) cube([12.7,2,2.6]);
 for(y=[-.6,31.7]) translate([13.25,y,-.1]) cube([6.75,2.3,2.6]);
}
