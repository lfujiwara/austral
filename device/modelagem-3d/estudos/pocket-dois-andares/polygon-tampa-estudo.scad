use <../../versoes/v134-pocket-buchas/conjunto.scad>
modo=0;
pattern="hexagons";
$fn=32;
L=224; ymin=-26.5; ymax=91.9; H=57.7; T=2.1; yoff=26.9;
module tri(){offset(r=.35) polygon([[.8,.8],[5.5,.8],[3.15,4.65]]);}
module perforate_wall(y){
 for(x=[8:8:216],z=[25:8:49])
  translate([x,y,z]) rotate([90,0,0]) linear_extrude(3.5) tri();
}
module extended(){
 difference(){
  union(){
   side_housing();
   translate([0,yoff,0]) intersection(){import("../../versoes/v134-pocket-buchas/compartimento-v129.stl");translate([-4,-2,-1]) cube([80,69,60]);}
   // Extend the existing electronics floor by 50 mm and create the second bay.
   translate([173.9,ymin,0]) cube([50.1,53,2.4]);
   translate([75.8,26.4,0]) cube([148.2,65.5,2.4]);
   // Continuous structural bridge, stopping short of the drawer mouth.
   translate([3,25.8,0]) cube([221,2.2,19.6]);
   translate([0,ymin,19.5]) cube([224,T,H-19.5]);
   translate([174,ymin,0]) cube([50,T,19.6]);
   translate([0,ymax-T,0]) cube([224,T,H]);
   translate([222,ymin,0]) cube([2,ymax-ymin,H]);
   translate([0,ymin,19.5]) cube([T,53,H-19.5]);
   translate([75.5,26,0]) cube([2.1,65.9,H]);
  }
  // Restore the drawer latch reliefs in both adjoining walls.
  for(side=[0,1]) translate([0,yoff+(side?65:0),19]) scale([1,side?-1:1,1]){
   translate([-.2,-.15,-.3]) cube([8,2.45,9.6]);
   translate([4,1.5,-.3]) cube([1.35,1.9,9.6]);
  }
  for(y=[7.9,54.4]) translate([-3.3,yoff+y,13.9]) cube([9.2,2.3,8.8]);
  // Keep the front entrance and its original latch geometry clear.
  translate([-4,yoff+3,2.72]) cube([8,59,H]);
  // Leave a free path for the two cartridge joining clips during the slide.
  translate([3.8,30.2,23.5]) cube([6.5,1.3,6]);
  // Cable opening from the contact base toward the electronics compartment.
  translate([55,22,5]) cube([9,16,9]);
  for(x=[84:8:216],y=[32:8:84]) translate([x,y,-.1]) linear_extrude(2.6) tri();
  for(x=[182:8:214],y=[-20:8:20]) translate([x,y,-.1]) linear_extrude(2.6) tri();
  perforate_wall(ymin+T+.1);
  perforate_wall(ymax+.1);
  for(x=[25,65,145,205], y=[ymin-.1,ymax-T-.1]) translate([x,y,52.5]) cube([6,T+.2,3.2]);
 }
}
module roof(){
 difference(){
  union(){
   translate([0,ymin,H]) cube([224,ymax-ymin,2]);
   for(x=[25,65,145,205],side=[0,1])
    translate([x+.5,side?ymax-T:ymin+T,0]) scale([1,side?-1:1,1]) rotate([90,0,90]) linear_extrude(5)
     polygon([[0,H+.02],[1.1,H+.02],[1.1,53.15],[-.55,53.15],[-.55,54.75],[0,55.25]]);
  }
  if(pattern=="triangles") {
   pitch=5.65; rise=pitch*sqrt(3)/2;
   for(row=[0:22],col=[0:38],down=[0,1])
    let(x=6+col*pitch+(row%2)*pitch/2,y=ymin+6+row*rise,
        xa=x+(down?pitch/2:0), xb=x+(down?1.5*pitch:pitch), yt=y+rise)
    if(xa>=5 && xb<=219 && y>=ymin+5 && yt<=ymax-5 &&
       !(xb>95 && xa<125 && yt>20 && y<35) &&
       !((y<ymin+6 || yt>ymax-6) && (abs(x-28)<8 || abs(x-68)<8 || abs(x-148)<8 || abs(x-208)<8)))
     translate([0,0,H-.1]) linear_extrude(2.2) offset(delta=-.6)
      polygon(down?[[x+pitch,y],[x+1.5*pitch,yt],[x+pitch/2,yt]]:[[x,y],[x+pitch,y],[x+pitch/2,yt]]);
  } else {
   for(row=[0:18],col=[0:37]) let(x=6+col*5.65,y=ymin+6+row*5.65,r=2.225)
    if(x+r<219 && y+r<ymax-5 && !(x+r>95 && x-r<125 && y+r>20 && y-r<35) &&
       !((y-r<ymin+6 || y+r>ymax-6) && (abs(x-28)<6 || abs(x-68)<6 || abs(x-148)<6 || abs(x-208)<6)))
     translate([x,y,H-.1]) linear_extrude(2.2) circle(r=r,$fn=pattern=="hexagons"?6:36);
  }
 }
 translate([110,27,H+2]) linear_extrude(.55) version_stamp(6);
}
if(modo==0) extended();
if(modo==1) roof();
if(modo==2) translate([0,0,H+2]) mirror([0,0,1]) roof();
