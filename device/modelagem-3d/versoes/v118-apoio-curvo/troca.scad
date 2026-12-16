// Six AA cells in three rows. The paired beds share the X centerline.
modo=0;
$fn=64;
back=1.12;
skin=.94;
divider=1.06;
tape=0;
axis=8.15-tape/2;
width=49.7;
cell_y=[8.55,24.85,41.15];
wire_x=8.15;
depth=15.8;
// Two rounded openings separated by a diagonal web, dimensions in mm.
module triangles(w,h,r=.95,web=1.6){
    inset=(r+web/2)*sqrt(1/w/w+1/h/h);
    for(turn=[0,180]) translate([w/2,h/2]) rotate(turn) translate([-w/2,-h/2])
        offset(r=r,$fn=24) polygon([[r,r],[w*(1-inset-r/h),r],[r,h*(1-inset-r/w)]]);
}
module back_relief(){
 for(y=cell_y) translate([-.1,y-4.7,16.5]) cube([back+.2,9.4,26]);
 for(side=[0,1]) translate([0,side*width,0]) scale([1,1-2*side,1])
  translate([-.1,4,24.6]) cube([back+.2,2,9.8]);
}
// The contacts are inserted from the cell side through round holes.
module terminal_wall(){
 translate([0,2,-1.4]) cube([12,width-4,4.48]);
}
module wire_channel(a,b){
 hull() for(p=[a,b]) translate([p[0],p[1],-1.51]) cylinder(d=1.9,h=1.18,$fn=20);
}
module wire_routes(){
 // Both beds share the same port pattern and have both cross-channel options.
 for(y=cell_y, direction=[-1,1])
  hull() for(offset=[1.68,3.13])
   translate([wire_x,y+direction*offset,-1.5]) cylinder(d=1.45,h=6.55,$fn=24);
 wire_channel([wire_x,cell_y[0]-3.13],[wire_x,cell_y[2]+3.13]);
 for(side=[0,1]) translate([0,side*width,0]) scale([1,1-2*side,1])
  hull() for(pt=[[wire_x,42.83],[wire_x,44.28],[0,43.555]])
   translate([pt[0],pt[1],-1.51]) cylinder(d=1.9,h=1.18,$fn=20);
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
 mirror([1,-1,0]) linear_extrude(9.5) polygon([[0,0],[1.32,0],[1.12,9.9],[1.6,11],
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
 translate([.28,y,z]){
  translate([0,-3,-.8]) cube([.96,6,1.6]);
  if(positive) translate([0,-.8,-3]) cube([.96,1.6,6]);
 }
}
// Each cell bears on two cylindrical saddles. The insertion side stays open.
module saddle(y,z){
 translate([0,y,z]) difference(){
  hull(){
   translate([.40,-5.85,0]) cube([.35,11.7,4]);
   translate([3.8,-5.55,.40]) cube([.45,11.1,3.2]);
  }
  translate([axis,0,-.15]) cylinder(d=14.72,h=4.3);
 }
}
module tray(right){
 difference(){
  union(){
   translate([0,0,-1.4]) cube([back,width,60.3]);
   terminal_wall();
   for(y=cell_y,z=[11.9,42.65]) saddle(y,z);
   // Latch land below the terminals, between the cells.
   for(y=[16,32.3]) translate([0,y,46.9]) cube([depth,1.4,3.1]);
   for(i=[0:2]) let(y=cell_y[i]){
    bottomPositive=(i%2==0)!=right;
    if(bottomPositive) hull(){
     translate([axis-2.6,y-2.55,3.03]) cube([5.2,5.1,1.87]);
     translate([axis-4.6,y-2.55,3.03]) cube([.1,5.1,.05]);
    }
    lip(y,bottomPositive?55.95:57.16);
   }
   for(z=[11.75,37.75]){
    translate([0,0,z]) clip();
    for(side=[0,1]) translate([0,side*width,0]) scale([1,1-2*side,1])
     translate([0,16.3,z==37.75?35.25:z]) clip();
    translate([0,width,z]) mirror([0,1,0]) clip();
   }
   for(y=[16.7,33]) translate([0,y-divider/2,10]) cube([10,divider,3.5]);
  }
  for(i=[0:2]) let(y=cell_y[i]){
   bottomPositive=(i%2==0)!=right;
   polarity(y,9,bottomPositive);
   polarity(y,50,!bottomPositive);


  }
  wire_routes();
  // Leave the original seating plane under the center of each AA.
  for(y=cell_y) translate([.75,y-2.3,5.12]) cube([back-.75+.015,4.6,51.95]);

  translate([-1,-.1,46.5]) cube([3,4.25,14]);
  translate([-1,width-4.15,56]) cube([3,4.25,5]);
  // Keep full thickness around the clip roots, stops and center rib.
  for(side=[0,1],start=[5,47]) translate([skin,side*width,start]) scale([1,1-2*side,1])
   translate([0,4,0]) cube([back-skin+.1,10.6,7]);
  back_relief();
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
   translate([-1.6,-2.4,67.2]) cube([36.5,width+4.8,2.6]);
   for(mx=[0,1],my=[0,1]) translate([mx*33.3,my*width,0]) scale([1-2*mx,1-2*my,1]){
    translate([-1.6,-2.4,53]) cube([2.05,9.3,15]);
    translate([-1.6,-2.4,53]) cube([9,2,15]);
   }
   // Unequal end stops key the paired spine.
   for(side=[0,1]) translate([14.9,side?width-3.35:0,side?56:46.5])
    cube([3.5,3.35,side?12:21.5]);

   // Mid-side rails block crosswise insertion without touching the cells.
   for(side=[0,1], y=[22,29]) translate([33.3*side,y,53])
    scale([1-2*side,1,1]) translate([-1.0,0,0]) cube([1.45,3.8,15]);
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
   slot(r-.75,10.1,51,20);
   translate([r,0,68.05]) cylinder(d1=1.6,d2=3.2,h=1.8);
   translate([r,-1.3,68.15]) cube([14,2.6,2]);
  }
 }
}
// X, Y, seat height, outward radial exit. A, B, C, D.
terminals=[for(i=[0:2],side=[0:1])
 [side?24.8:8.5,cell_y[i],((i%2==0)!=(side==1))?60.04:58.21,side?0:180]];
if(modo==4) dock();
if(modo==5) translate([0,width,69.8]) rotate([180,0,0]) dock();
