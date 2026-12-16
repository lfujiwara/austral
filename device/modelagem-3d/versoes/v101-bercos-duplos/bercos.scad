// A/C and D/B. Assembly origin and terminal coordinates follow v100.
modo=0;
$fn=64;
back=.75;
tape=.20;
axis=8.15-tape/2;
width=33.4;
depth=15.8;
module clip(){
 // Profile in transverse section. The hook deflects away from the AA.
 mirror([1,-1,0]) linear_extrude(6) polygon([[0,0],[1.05,0],[1.05,10.8],[2.04,11.95],[1.05,13.2],[0,13.2]]);
}
module tray(right){
 difference(){
  union(){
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
  // Finger access and reduced back area.
  for(y=[4,20.3]) translate([-1,y,21]) cube([3,9,17]);
 }
}
if(modo<2) rotate([0,-90,0]) translate([0,0,-62.58]) tray(modo==1);
if(modo==2) translate([16.65-tape/2,0,0]) mirror([1,0,0]) tray(false);
if(modo==3) translate([16.65+tape/2,0,0]) tray(true);
