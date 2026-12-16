// V96 trial: axial cap with one front pin and two rear pins. Millimetres.
modo=0; $fn=48;
module front_post() {
 union() {
  intersection() {
   rotate([-90,0,0]) translate([16.625,-57.51,-3.65]) import("poste-com-batentes.stl",convexity=10);
   translate([-20,-20,0]) cube([80,80,52.1]);
  }
  translate([16.625,-1.1,51.7]) cylinder(d=3.0,h=8.4);
 }
}
module back_post() {
 union() {
  intersection() {
   translate([0,33.4,0]) mirror([0,1,0]) rotate([-90,0,0]) translate([16.625,-57.51,-3.65]) import("poste-com-batentes.stl",convexity=10);
   translate([-20,-20,0]) cube([80,80,52.1]);
  }
  for(x=[15.0,18.25]) translate([x,34.5,51.7]) cylinder(d=2.0,h=8.4);
 }
}
module top() {
 difference() {
  translate([.3,33.1,62.98]) rotate([180,0,0]) import("tampa-v94.stl",convexity=10);
  translate([16.625,-1.1,51.6]) cylinder(d=3.4,h=8.9);
  for(x=[15.0,18.25]) translate([x,34.5,51.6]) cylinder(d=2.4,h=8.9);
 }
}
if(modo==0) translate([-16.625,57.51,3.65]) rotate([90,0,0]) front_post();
if(modo==1) translate([-16.625,57.51,3.65]) rotate([90,0,0]) mirror([0,1,0]) translate([0,-33.4,0]) back_post();
if(modo==2) front_post();
if(modo==3) back_post();
if(modo==4) top();
if(modo==5) rotate([180,0,0]) translate([-.3,-33.1,-62.98]) top();
