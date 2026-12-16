// A/C and D/B. Assembly origin and terminal coordinates follow v100.
modo=0;
$fn=64;
back=.75;
skin=.52;
divider=1.06;
tape=0;
axis=8.15-tape/2;
width=33.4;
depth=15.8;
// Two rounded openings separated by a diagonal web, dimensions in mm.
module triangles(w,h,r=.95,web=1.6){
    inset=(r+web/2)*sqrt(1/w/w+1/h/h);
    for(turn=[0,180]) translate([w/2,h/2]) rotate(turn) translate([-w/2,-h/2])
        offset(r=r,$fn=24) polygon([[r,r],[w*(1-inset-r/h),r],[r,h*(1-inset-r/w)]]);
}
module back_relief(){
    translate([-.1,0,0]) rotate([90,0,90]) linear_extrude(back+.2)
        for(side=[0,1]) translate([side*width,0]) scale([1-2*side,1]){
            translate([2.85,13.4]) triangles(9.8,5.8,.65,1.25);
            translate([2.85,46]) mirror([0,1]) triangles(9.8,6.2,.65,1.25);
        }
}
module end_relief(){
    translate([0,0,-1.1]) linear_extrude(.94)
        for(x=[1.4,9.95],i=[0:2]) translate([x,1.7+10.5*i])
            triangles(4.4,9,.54,1.15);
}
module dock_relief(){
    translate([0,0,67]) linear_extrude(3){
        for(x=[3,17.55]) translate([x,13.9]) triangles(12.75,5.6,.6,1.2);
        translate([14.75,20.2]) triangles(3.8,8,.45,1.1);
    }
    // Shallow recesses on the four outside corner walls.
    for(x=[-.1,33.4],y=[1.4,32]) translate([x,y,55]) scale([x<0?-1:1,y<16?1:-1,1])
        translate([.72,0,0]) rotate([90,0,90]) linear_extrude(.9)
            triangles(5.6,10.2,.65,1.25);
}
module clip(){
 // Profile in transverse section. The hook deflects away from the AA.
 mirror([1,-1,0]) linear_extrude(7) polygon([[0,0],[1.12,0],[1.12,9.9],[1.6,11],
   [2.8,12.95],[3.65,13.92],[3.65,14.26],[1.12,15.75],[0,15.1]]);
}
// Only the rolled rim rests on the lip. Keep the terminal axis clear.
module lip(y,z){
 translate([0,y,z]) linear_extrude(1.68) difference(){
  translate([.35,-2.5]) square([3.3,5]);
  translate([axis,0]) circle(r=5.25);
 }
}
// A continuous open slit with a flared mouth for a preformed wire.
module slot(start,edge,z,h){
 translate([0,0,z]) linear_extrude(h) polygon([
  [start,-.8],[edge-2.4,-.8],[edge,-1.6],[edge+1,-1.6],
  [edge+1,1.6],[edge,1.6],[edge-2.4,.8],[start,.8]]);
}
// Recess only the cell-facing side. Keep a solid floor between opposing marks.
module polarity(y,z,positive){
 translate([back-.5,y,z]){
  translate([0,-3,-.8]) cube([.6,6,1.6]);
  if(positive) translate([0,-.8,-3]) cube([.6,1.6,6]);
 }
}
module tray(right){
 difference(){
  union(){
   translate([0,0,-1]) cube([back,width,59.9]);
   translate([0,0,-1]) cube([depth,width,4.08]);
   // Latch land below the terminals, between the cells.
   translate([0,16,46.9]) cube([depth,1.4,3.1]);
   for(y=[8.55,24.85]){
    bottomPositive=(y>16)!=right;
    if(bottomPositive) hull(){
     translate([axis-2.6,y-2.55,3.03]) cube([5.2,5.1,1.87]);
     translate([axis-4.6,y-2.55,3.03]) cube([.1,5.1,.05]);
    }
    lip(y,bottomPositive?55.95:57.16);
   }
   for(z=[13,39]){
    translate([0,0,z]) clip();
    translate([0,width,z]) mirror([0,1,0]) clip();
   }
   for(z=[12,39]) translate([0,(width-divider)/2,z]) cube([13,divider,8]);
  }
  for(y=[8.55,24.85]){
   bottomPositive=(y>16)!=right;
   polarity(y,9,bottomPositive);
   polarity(y,50,!bottomPositive);
   lead=y+(y>16?1:-1)*(bottomPositive?1.68:3.13);
   translate([0,lead,0]) slot(axis-.8,depth,-2,7);

  }
  translate([axis-.48,4.7,-2]) cube([1.1,24,3.25]);

  translate([-1,-.1,46.5]) cube([3,4.25,14]);
  translate([-1,29.25,56]) cube([3,4.25,5]);
  // Keep full thickness around the clip roots, stops and center rib.
  for(side=[0,1],start=[5,42]) translate([skin,side*width,start]) scale([1,1-2*side,1])
   translate([0,3.6,0]) cube([back-skin+.1,10.6,start==5?15:12]);
  back_relief();
  end_relief();
  // Finger access and reduced back area.
  for(y=[4,20.3]) translate([-1,y,21]) cube([3,9,17]);
 }
}
if(modo<2) rotate([0,-90,0]) translate([0,0,-58.9]) tray(modo==1);
if(modo==2) translate([16.65-tape/2,0,0]) mirror([1,0,0]) tray(false);
if(modo==3) translate([16.65+tape/2,0,0]) tray(true);
// Bench socket. The pack moves along +Z. Both latches open outwards.
module latch(){
 translate([0,19.2,0]) rotate([90,0,0]) linear_extrude(5)
 polygon([[-1.2,36],[-3.9,36],[-3.9,37.7],[-1.2,40.4],[-1.2,67.8],[.45,67.8],[.45,46.65],[2.05,46.65],[.45,44.45],[.45,35.5],[-1.2,35.5]]);
}
module dock(){
 difference(){
  union(){
   translate([-1.6,-2.4,67.2]) cube([36.5,38.2,2.6]);
   for(mx=[0,1],my=[0,1]) translate([mx*33.3,my*33.4,0]) scale([1-2*mx,1-2*my,1]){
    translate([-1.6,-2.4,53]) cube([2.05,9.3,15]);
    translate([-1.6,-2.4,53]) cube([9,2,15]);
   }
   // Unequal end stops key the paired spine.
   for(side=[0,1]) translate([14.9,side?30.05:0,side?56:46.5])
    cube([3.5,3.35,side?12:21.5]);

   latch();
   translate([33.3,0,0]) mirror([1,0,0]) latch();
   for(t=terminals) translate([t[0],t[1],t[2]]) {
    cylinder(d=8.6,h=67.4-t[2]);
    if(t[2]>59) translate([0,0,-1]) difference(){
     cylinder(d=8.6,h=1.1);
     translate([0,0,-.1]) cylinder(d=7.1,h=1.4);
    }
   }
  }
  dock_relief();
  for(t=terminals) translate([t[0],t[1],0]) rotate([0,0,t[3]]){
   r=t[2]>59?3.13:1.68;
   slot(r-.75,t[3]==180 || t[3]==0?10.1:10.95,51,20);
   translate([r,0,68.05]) cylinder(d1=1.6,d2=3.2,h=1.8);
   translate([r,-1.3,68.15]) cube([14,2.6,2]);
  }
 }
}
// X, Y, seat height, outward radial exit. A, B, C, D.
terminals=[[8.5,24.85,60.04,180],[24.8,24.85,58.21,90],
           [8.5,8.55,58.21,270],[24.8,8.55,60.04,0]];
if(modo==4) dock();
if(modo==5) translate([0,33.4,69.8]) rotate([180,0,0]) dock();
