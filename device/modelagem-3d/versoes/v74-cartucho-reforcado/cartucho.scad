// Mechanical study. Flexible beams do not yet engage the enclosure.
modo=0;
module guide() {
 rotate([0,-90,0]) translate([1.8,8,-44.9])
  import("berco-base.stl",convexity=10);
}
module front() {
 difference() {
  union() {
   translate([11.45,3.1,2]) cube([33.45,5,34.5]);
   translate([22.15,-.7,16.3]) cube([12,3.9,5.4]);
  }
  for (x=[15.0,41.3]) {
   for (side=[-1,1]) translate([x+side*2-.4,3,9]) cube([.8,5.2,19]);
   translate([x-2.4,3,27.2]) cube([4.8,5.2,.8]);
   translate([x-1.6,4.9,9]) cube([3.2,3.3,18.3]);
  }
 }
}
module cassette() {
 difference() {
 union() {
  guide();
  front();
  translate([11.45,59.7,2]) cube([33.45,2.1,34.5]);
 }
 for(x=[15.0,41.3]) translate([x-1.6,4.9,9]) cube([3.2,7.1,18.3]);
 }
}
module shell() {
 difference() {
  import("carcaca.stl",convexity=10);
  translate([10.9,-1,1.7]) cube([34.6,10,35.2]);
  translate([11.0,59.5,1.6]) cube([34.3,2.6,35.4]);
 }
}
if (modo==0) shell();
if (modo==1) cassette();
if (modo==2) for(x=[20.2,36.1],z=[10.15,28.75])
 translate([x,8.4,z]) rotate([-90,0,0]) cylinder(d=14.2,h=50,$fn=48);
if (modo==3) translate([0,0,61.8]) rotate([-90,0,0]) cassette();
if (modo==4) guide();
