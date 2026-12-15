// V96: two stops on the v94 dovetail post, in its printing orientation.
// Frame nominal Z: 29.0 to 31.4 mm in assembled coordinates.
modo=0;
module post() {
 union() {
  import("poste-v94.stl",convexity=10);
  for(y=[24.46,28.76]) translate([-2.2,y,4.5]) cube([4.4,1.4,1.6]);
 }
}
if(modo==0) post();
if(modo==1) rotate([-90,0,0]) translate([16.625,-57.51,-3.65]) post();
if(modo==2) translate([0,33.4,0]) mirror([0,1,0]) rotate([-90,0,0]) translate([16.625,-57.51,-3.65]) post();
