// Coordinates in mm. Local X starts on the build plate.
modo=0;
x0=14.525;
module pair(){
 translate([x0,0,0]) children(0);
 translate([x0,33.4,0]) mirror([0,1,0]) children(1);
}
module tongue(w,root,lip){
 // Only the insertion edge slopes. The return face is square.
 rotate([90,0,90]) linear_extrude(w)
 polygon([[-2.65,root],[-2.65,lip],[-4.15,lip],[-4.15,lip+1.45],
 [-2.55,lip+3.15],[-1.25,lip+3.15],[-1.25,root]]);
}
module post(w){
 translate([0,-3.65,17]) cube([4.2,5.1,21]);
 for(z=[27.35,31.65]) translate([0,1.4,z]) cube([4.2,1.05,1.4]);
 tongue(w,37.9,56.25);
 translate([0,-4.15,46]) cube([4.2,1.65,5.5]);
 mirror([0,0,1]) tongue(4.2,-17.1,-5.25);
}
module socket(w,lip,entry){
 translate([-.25,-2.90,entry]) cube([w+.5,3.65,lip+3.55-entry]);
 translate([-.25,-5,lip-.20]) cube([w+.5,2.3,3.75]);
}
module pad(z,h){
 translate([-1.55,-4.2,z]) cube([7.3,6.35,h]);
}
module cap(){
 difference(){
  union(){
   import("j4.stl");
   pair(){pad(53,9);pad(53,9);}
  }
  pair(){socket(4.2,56.25,51);socket(3.1,56.25,51);}
 }
}
module base(){
 difference(){
  union(){
   import("j6.stl");
   pair(){pad(1,7.4);pad(1,7.4);}
  }
  mirror([0,0,1]) pair(){socket(4.2,-5.25,-12);socket(4.2,-5.25,-12);}
 }
}
if(modo==2) translate([x0,0,0]) post(4.2);
if(modo==3) translate([x0,33.4,0]) mirror([0,1,0]) post(3.1);
if(modo==4) cap();
if(modo==5) rotate([180,0,0]) translate([-.3,-33.1,-62.98]) cap();
if(modo==6) base();
if(modo==7) translate([0,0,2]) base();
if(modo==8 || modo==9) translate([0,-2.1,0]) rotate([0,-90,-90]) post(modo==8?4.2:3.1);
