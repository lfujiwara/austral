// Experimental layout: AA contact wires, latch and electrical output remain unverified.
modo=0;$fn=48;
module front_plate() {
 multmatrix([[1,0,0,10.8],[0,0,1,-4.73],[0,-1,0,35.85],[0,0,0,1]]) import("placa-v80.stl",convexity=10);
}
module rear_plate() {
 multmatrix([[-1,0,0,45.5],[0,0,-1,57.53],[0,-1,0,35.85],[0,0,0,1]]) import("placa-v80.stl",convexity=10);
}
module shell() {
 difference() {
  import("carcaca-v79.stl",convexity=10);
  translate([10.45,-.1,2.05]) cube([35.15,9.4,34.15]);
  // Envelope for the fixed two-contact interface board.
  translate([18.8,63.03,13.0]) cube([19.4,1.8,12.4]);
  for(x=[20.2,36.8]) translate([x,62.9,19.2]) rotate([-90,0,0]) cylinder(d=1.6,h=4.6);
  // Clear the two existing side ribs for the rear plate to pass.
  translate([10.95,9,2.05]) cube([.4,48.8,34.15]);
  translate([45.05,9,2.05]) cube([.65,48.8,34.15]);
 }
}
module frame() {
 difference() {
  union() {
   front_plate();
   translate([11.5,-.25,17.55]) cube([33.05,53.2,3.0]);
   for(x=[13.1,41.2]) translate([x,-4.4,17.55]) cube([1.8,4.4,3]);
   for(x=[10.8,43.8]) translate([x,-.25,17.2]) cube([1.4,53.2,3.6]);
   translate([10.05,8.3,18]) cube([.8,2.6,2.4]);
   translate([45.15,8.3,18]) cube([.8,2.6,2.4]);
  }
  // Side windows and slots form two compliant beams.
  translate([10.7,-4.9,16.95]) cube([2.2,6.3,4.1]);
  translate([43.0,-4.9,16.95]) cube([2.3,6.3,4.1]);
  translate([12.1,1.4,16.95]) cube([.8,15,4.1]);
  translate([43.1,1.4,16.95]) cube([.8,15,4.1]);
  // Isolated cable channels run through the divider and front plate.
  for(x=[24.15,32.15]) translate([x,-4.84,19.05]) rotate([-90,0,0]) cylinder(d=1.8,h=57.9);
  // Axial pilot for rear cover fixing in the central divider.
  translate([28.15,45,19.2]) rotate([-90,0,0]) cylinder(d=1.6,h=8.3);
 }
}
module rear() {
 difference() {
  rear_plate();
  for(x=[24.15,32.15]) {
   translate([x,52.7,19.05]) rotate([-90,0,0]) cylinder(d=1.8,h=3.5);
   hull() for(p=[[56.1,19.05],[57.65,17.45]]) translate([x,p[0],p[1]]) sphere(d=1.8,$fn=20);
  }
  translate([28.15,52.7,19.2]) rotate([-90,0,0]) cylinder(d=2.25,h=5);
  for(x=[20.2,36.8]) translate([x,52.7,19.2]) rotate([-90,0,0]) cylinder(d=1.4,h=5);
 }
}
module cells() {
 for(x=[20.2,36.1],z=[10.15,28.75])
  translate([x,1,z]) rotate([-90,0,0]) cylinder(d=14.2,h=50.2);
}
if(modo==0) shell();
if(modo==1) frame();
if(modo==2) rear();
if(modo==3) cells();
// Print geometry at stable orientations.
if(modo==4) translate([0,36.8,0]) rotate([90,0,0]) frame();
if(modo==5) translate([-10.8,-2.4,57.53]) rotate([-90,0,0]) rear();
// Cable clearance gauge, not an electrical assembly.
if(modo==6) for(x=[24.15,32.15]) translate([x,-4.84,19.05]) rotate([-90,0,0]) cylinder(d=1.3,h=62.5);

// Provisional board outlines and nominal compression envelope only.
if(modo==7) difference() {
 translate([19,57.53,13.2]) cube([19,1.6,12]);
 for(x=[20.2,36.8]) translate([x,57.4,19.2]) rotate([-90,0,0]) cylinder(d=1.7,h=1.9);
 translate([28.15,57.4,19.2]) rotate([-90,0,0]) cylinder(d=2.5,h=1.9);
 for(x=[24.15,32.15]) {
  translate([x,57.4,17.45]) rotate([-90,0,0]) cylinder(d=1.6,h=1.9);
  hull() for(p=[[56.1,19.05],[57.65,17.45]]) translate([x,p[0],p[1]]) sphere(d=1.8,$fn=20);
 }
}
if(modo==8) difference() {
 translate([19,63.13,13.2]) cube([19,1.6,12]);
 for(x=[20.2,36.8]) translate([x,63,19.2]) rotate([-90,0,0]) cylinder(d=1.7,h=1.9);
}
if(modo==9) for(x=[24.15,32.15]) translate([x,59.13,19.05]) rotate([-90,0,0]) cylinder(d=1.03,h=4);
if(modo==10) for(x=[24.15,32.15]) translate([x,59.13,19.05]) rotate([-90,0,0]) cylinder(d=4,h=.035);

// Illustrative cable gauges turn into PCB through holes.
if(modo==11) for(x=[24.15,32.15]) {
 translate([x,-4.84,19.05]) rotate([-90,0,0]) cylinder(d=1.3,h=60.94);
 hull() for(p=[[56.1,19.05],[57.65,17.45]]) translate([x,p[0],p[1]]) sphere(d=1.3,$fn=20);
 translate([x,57.55,17.45]) rotate([-90,0,0]) cylinder(d=1.3,h=1.6);
}
if(modo==12) front_plate();
