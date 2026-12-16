// A/C and D/B. Assembly origin and terminal coordinates follow v100.
modo=0;
$fn=64;
back=.75;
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
            translate([2.85,4.8]) triangles(9.8,14.4);
            translate([2.85,39.8]) mirror([0,1]) translate([0,-18.6]) triangles(9.8,18.6);
        }
}
module end_relief(){
    translate([0,0,-1.1]) linear_extrude(.94)
        for(x=[1.4,9.95],i=[0:2]) translate([x,1.7+10.5*i])
            triangles(4.4,9,.54,1.15);
}
module dock_relief(){
    translate([0,0,67]) linear_extrude(3){
        for(x=[2.5,17.55]) translate([x,7.35]) triangles(13.25,11);
        translate([14.75,20.2]) triangles(3.8,8,.45,1.1);
    }
    // Shallow recesses on the four outside corner walls.
    for(x=[-.1,33.4],y=[1.4,32]) translate([x,y,55]) scale([x<0?-1:1,y<16?1:-1,1])
        translate([.72,0,0]) rotate([90,0,90]) linear_extrude(.9)
            triangles(5.6,10.2,.65,1.25);
}
module clip(){
 // Profile in transverse section. The hook deflects away from the AA.
 mirror([1,-1,0]) linear_extrude(6) polygon([[0,0],[1.05,0],[1.05,10.8],[2.04,11.95],[1.05,13.2],[0,13.2]]);
}
module bosses(d,length){
 for(z=[8,52]) translate([d>3?0:-.01,16.7,z]) rotate([0,90,0]) cylinder(d=d,h=length+(d>3?0:.01));
}
module tray(right){
 difference(){
  union(){
   bosses(5.2,1.65);
   translate([0,0,-1]) cube([back,width,63.58]);
   translate([0,0,-1]) cube([depth,width,4.08]);
   translate([0,0,60.04]) cube([depth,width,2.54]);
   for(y=[8.55,24.85]){
    bottomPositive=(y>16)!=right;
    if(bottomPositive) hull(){
     translate([axis-2.6,y-2.55,3.03]) cube([5.2,5.1,1.87]);
     translate([axis-4.6,y-2.55,3.03]) cube([.1,5.1,.05]);
    }
    else hull(){
     translate([axis-2.6,y-2.55,58.21]) cube([5.2,5.1,1.88]);
     translate([axis-4.6,y-2.55,60.04]) cube([.1,5.1,.05]);
    }
   }
   for(z=[13,40]){
    translate([0,0,z]) clip();
    translate([0,width,z]) mirror([0,1,0]) clip();
   }
   for(z=[12,39]) translate([0,16.1,z]) cube([13,1.2,8]);
  }
  for(y=[8.55,24.85]){
   bottomPositive=(y>16)!=right;
   lead=y+(y>16?1:-1)*(bottomPositive?1.68:3.13);
   translate([axis-.48,lead-.5,-2]) cube([10,1,7]);
   translate([axis+(bottomPositive?3.13:1.68)-.5,y-.5,58]) cube([10,1,6]);
  }
  translate([axis-.48,4.7,-2]) cube([1.1,24,3.25]);
  translate([-.1,8.05,61]) cube([17,1,3]);
  bosses(2.3,2);
  if(!right) translate([9.5,2,59]) cube([4,4,5]);
  translate([axis-.6,24.35,60.9]) cube([9,1,3]);
  back_relief();
  end_relief();
  // Finger access and reduced back area.
  for(y=[4,20.3]) translate([-1,y,21]) cube([3,9,17]);
 }
}
if(modo<2) rotate([0,-90,0]) translate([0,0,-62.58]) tray(modo==1);
if(modo==2) translate([16.65-tape/2,0,0]) mirror([1,0,0]) tray(false);
if(modo==3) translate([16.65+tape/2,0,0]) tray(true);
// Bench socket. The pack moves along +Z. Both latches open outwards.
module latch(){
 translate([0,20.2,0]) rotate([90,0,0]) linear_extrude(7)
 polygon([[-1.2,49],[-3.9,49],[-3.9,50.7],[-1.2,53.4],[-1.2,67.8],[.45,67.8],[.45,59.8],[2.05,59.8],[.45,57.6],[.45,48.5],[-1.2,48.5]]);
}
module dock(){
 difference(){
  union(){
   translate([-1.6,-2.4,67.2]) cube([36.5,38.2,2.6]);
   for(mx=[0,1],my=[0,1]) translate([mx*33.3,my*33.4,0]) scale([1-2*mx,1-2*my,1]){
    translate([-1.6,-2.4,53]) cube([2.05,11,15]);
    translate([-1.6,-2.4,53]) cube([11,2,15]);
    translate([10,1,62.58]) cube([3,3,5]);
   }
   translate([3.55,2.4,57.8]) cube([3.2,3.2,10]);
   latch();
   translate([33.3,0,0]) mirror([1,0,0]) latch();
   for(x=[8.5,24.8]) translate([x,24.85,65.9]) difference(){
    cylinder(d=9,h=1.5);translate([0,0,-.1]) cylinder(d=7.1,h=2);
   }
  }
  dock_relief();
  for(x=[8.5,24.8]){
   translate([x-.6,27.4,65]) cube([1.2,9,3.4]);
   translate([x-1.3,30,66]) cube([2.6,7,2.8]);
  }
 }
}
module hardware(){
 for(z=[8,52]) translate([15,16.7,z]) rotate([0,90,0]){
  cylinder(d=2,h=5);
  translate([0,0,-1.5]) cylinder(d=3.8,h=1.5);
  translate([0,0,3.3]) cylinder(d=4.62,h=1.6,$fn=6);
 }
}
if(modo==4) dock();
if(modo==5) translate([0,33.4,69.8]) rotate([180,0,0]) dock();
if(modo==6) hardware();
if(modo==7) for(x=[8.5,24.8]) translate([x,24.85,62.58]) cylinder(d=8,h=.2);
