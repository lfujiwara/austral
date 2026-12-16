// Experimental V98: two split snap pins join the posts to the base.
modo=0; $fn=48;
module bottom_pin() {
 translate([0,0,63.8]) mirror([0,0,1]) translate([16.625,-1.1,0]) union() {
  translate([0,0,51.7]) cylinder(d=3,h=7);
  translate([0,0,58.7]) scale([4/3,.9,1]) cylinder(d1=2.25,d2=3,h=.6);
  translate([0,0,59.3]) scale([4/3,.9,1]) cylinder(d1=3,d2=2.25,h=.6);
 }
}
module post(which=0) {
 difference() {
  union() {
   intersection() {
    if(which==0) import("j2.stl",convexity=10); else import("j3.stl",convexity=10);
    translate([-20,-20,8.5]) cube([80,80,80]);
   }
   if(which==0) bottom_pin(); else translate([0,33.4,0]) mirror([0,1,0]) bottom_pin();
  }
  translate([16.225,which==0?-3.5:32.1,3.6]) cube([.8,4.8,6.2]);
 }
}
module base() {
 difference() {
  union() {
   import("base-v97-montada.stl",convexity=10);
   for(y=[-4.2,31.95]) translate([13.535,y,3.9]) cube([6.18,5.65,4.5]);
  }
  for(y=[-1.1,34.5]) {
   translate([16.625,y,3.3]) cylinder(d=3.4,h=5.2);
   translate([16.625,y,3.3]) cylinder(d=4.3,h=1.85);
  }
 }
}
if(modo==0) translate([-16.625,3.65,-3.9]) post(0);
if(modo==1) translate([-16.625,-31.95,-3.9]) post(1);
if(modo==2) post(0);
if(modo==3) post(1);
if(modo==4) import("j4.stl",convexity=10);
if(modo==5) import("j5.stl",convexity=10);
if(modo==6) base();
if(modo==7) translate([0,0,2]) base();
// Experimental horizontal layout for comparison only.
if(modo==8) translate([0,0,6.1]) rotate([-90,0,0]) translate([-16.625,3.65,-3.9]) post(0);
if(modo==9) translate([0,0,5.1]) rotate([-90,0,0]) translate([-16.625,-31.95,-3.9]) post(1);
