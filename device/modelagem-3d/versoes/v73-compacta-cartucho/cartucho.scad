// Concept geometry. Terminal hardware and latch require separate design.
modo=0;
module guide() {
 rotate([0,-90,0]) translate([1.8,8,-44.9])
  import("berco-base.stl",convexity=10);
}
module cassette() {
 union() {
  guide();
  translate([11.45,6.3,2]) cube([33.45,1.8,34.5]);
  translate([11.45,59.7,2]) cube([33.45,2.1,34.5]);
  translate([11.45,4.5,2]) cube([33.45,1.8,34.5]);
  translate([23,1.5,17]) cube([10,3.1,4]);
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
