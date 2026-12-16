// Study of thicker outer faces, derived from the 195330 contact-pressure revision.
// Mating surfaces remain at their original positions in the assembled study.
modo=0;
extra=2;
module arrow_cut(up=false) {
 translate([16.45,16.7,-.02]) rotate([0,0,up?180:0]) linear_extrude(.58)
  polygon([[-2.2,-1.2],[-.7,-1.2],[-.7,3],[.7,3],[.7,-1.2],[2.2,-1.2],[0,-3.4]]);
}
module thickened_base() {
 difference() {
 union() {
  translate([0,0,extra]) import("base.stl",convexity=10);
  linear_extrude(extra+.02) projection(cut=true)
   translate([0,0,-.1]) import("base.stl",convexity=10);
 }
 arrow_cut();
 }
}
module thickened_upper() {
 difference() {
 union() {
  translate([0,0,extra]) import("placa-de-pressao.stl",convexity=10);
  linear_extrude(extra+.02) projection(cut=true)
   translate([0,0,-.1]) import("placa-de-pressao.stl",convexity=10);
 }
 arrow_cut(true);
 }
}
if(modo==0) thickened_base();
if(modo==1) thickened_upper();
if(modo==2) import("poste.stl",convexity=10);
module post_assembled() {
 rotate([-90,0,0]) translate([16.625,-57.51,-3.65]) import("poste.stl",convexity=10);
}
if(modo==3) translate([0,0,-2]) thickened_base();
if(modo==4) translate([.3,33.1,62.98]) rotate([180,0,0]) thickened_upper();
if(modo==5) post_assembled();
if(modo==6) translate([0,33.4,0]) mirror([0,1,0]) post_assembled();
// Cylinders represent maximum-diameter AA cells, excluding their positive buttons.
if(modo==7) for(x=[8.5,24.8],y=[8.55,24.85]) translate([x,y,5.2]) cylinder(d=14.5,h=50.5,$fn=64);
// Trial shell opening for the wider, horizontal orientation of the cassette.
module adapted_shell() {
 difference() {
  import("carcaca-v91.stl",convexity=10);
  translate([8.15,-.1,1.85]) cube([40.5,9.4,35.55]);
  translate([9.3,9,14.35]) cube([1.8,51.4,.5]);
  translate([45.5,9,14.35]) cube([1.8,51.4,.5]);
  translate([9.3,60.05,14.3]) cube([3.1,.5,9.5]);
  translate([44,60.05,2.5]) cube([2.6,.5,33.1]);
 }
}
if(modo==8) adapted_shell();
