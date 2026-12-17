use <../../versoes/v63-compacta-buchas-press-fit/bucha.scad>
// Compacta v73 layout with the v123 six-cell cassette and a transverse service bay.
modo=0;
$fn=36;
length=210;
width=65;
wall=2.1;
floor=2.4;
roof=57.7;
bay=74.8;
pcb=[92.1,5.8,6.8];
deck_z=21.2;
module pen(a,b,w=.65){ hull(){ translate(a) circle(d=w,$fn=12); translate(b) circle(d=w,$fn=12); } }
module digit(n){
 if(n==1){pen([-.6,1.2],[0,1.8]); pen([0,1.8],[0,-1.8]); pen([-.7,-1.8],[.7,-1.8]);}
 if(n==2){pen([-1,1.3],[-.5,1.8]);pen([-.5,1.8],[.7,1.8]);pen([.7,1.8],[1,1]);pen([1,1],[-1,-1.5]);pen([-1,-1.5],[1,-1.5]);}
 if(n==3){pen([-1,1.5],[.8,1.5]);pen([.8,1.5],[1,.5]);pen([1,.5],[0,0]);pen([0,0],[1,-.5]);pen([1,-.5],[.8,-1.5]);pen([.8,-1.5],[-1,-1.5]);}
 if(n==6){pen([.8,1.5],[-.8,1.5]);pen([-.8,1.5],[-.8,-1.5]);pen([-.8,-1.5],[.8,-1.5]);pen([.8,-1.5],[.8,-1.3]);pen([.8,-.2],[.8,0]);pen([.8,0],[-.8,0]);}
 if(n==4){pen([-.8,1.7],[-.8,0]);pen([-.8,0],[1,0]);pen([.6,1.7],[.6,-1.7]);}
}
module mark(){pen([-5,1.8],[-4,-1.8]);pen([-4,-1.8],[-3,1.8]); for(i=[1:3]) translate([-2+i*2.7,0]) digit(i==1?1:i==2?6:4);}
module outline(l,w,r){
 hull() for(x=[r,l-r],y=[r,w-r]) translate([x,y]) circle(r=r);
}
module dock_rails(){
 for(y=[5,58]){
  translate([68.15,y,19]) cube([.55,1.45,14]);
  outside=y<10?3.4:59.55;
  translate([67.55,outside,floor-.01]) cube([1.1,1.55,20.65]);
  translate([67.55,y<10?4.8:58.6,20.4]) cube([1.1,1.55,2.6]);
  translate([73.05,y,floor-.01]) cube([1.45,1.45,42.1]);
  translate([68.15,y,floor-.01]) cube([6.35,1.45,5.57]);
 }
}
module pcb_rails(){
 for(side=[0,1]) translate([pcb[0]+side*28.2,10,0]) scale([1-2*side,1,1]){
  translate([-.8,0,floor]) cube([1.75,43,pcb[2]-floor]);
  for(y=[6,34]) translate([0,y+4,0]) rotate([90,0,0]) linear_extrude(4)
   polygon([[-1.35,floor],[-.12,floor],[-.12,8.7],[.60,8.7],[.60,9.1],[-.12,9.8],[-1.35,9.8]]);
 }
 translate([pcb[0]-.5,57.8,floor]) cube([29.2,1.4,6.4]);
}
module shell(){
 difference(){
  union(){
   linear_extrude(floor) outline(length,width,3.4);
   difference(){
    linear_extrude(roof) outline(length,width,3.4);
    translate([wall,wall,-.1]) linear_extrude(roof+.2) outline(length-2*wall,width-2*wall,1.3);
   }
   dock_rails();
   // Reinforced shoulders capture the drawer latches at both lateral edges.
   for(side=[0,1]) translate([0,side?64.5:0,14]) scale([1,1-2*side,1])
    linear_extrude(8.5) polygon([[-1.4,8.03],[4.85,8.03],[5.75,8.9],[5.75,9.55],
       [4.87,9.95],[4.87,9.22],[-1.4,9.22]]);
   for(side=[0,1]) translate([0,side?width:0,19]) scale([1,side?-1:1,1])
    translate([0,0,0]) cube([10,4,9]);
   pcb_rails();
   for(x=[bay,206.65],y=[6,35])
    translate([x,y,floor-.02]) cube([1.25,14,deck_z-floor+.02]);
   translate([bay,wall,floor]) cube([1.45,width-2*wall,roof-floor-2.1]);
   for(x=[149,166,183,200]) translate([x,width+.9,32]) rotate([90,0,0]) cylinder(d=16.6,h=3.5);
  }
  // Blind latch pockets leave an axial stop and make finger release accessible.
  for(side=[0,1]) translate([0,side?width:0,19]) scale([1,side?-1:1,1]){
   translate([-.2,-.15,-.3]) cube([8.0,2.45,9.6]);
   translate([4.0,1.5,-.3]) cube([1.35,1.9,9.6]);
  }
  for(y=[7.9,54.4]) translate([-3.3,y,13.9]) cube([9.2,2.3,8.8]);
  // Front drawer mouth, bottom latch access and protected battery-wire passage.
  translate([-1,3,2.72]) cube([5,59,roof]);
  hull() for(x=[40.4,59.5],y=[19,30]) translate([x,y,-.1]) cylinder(r=4,h=floor+.25);
  translate([bay-.2,18.0,9]) cube([2,18,10]);
  // Through-cut rounded triangular mesh away from the rails and fasteners.
  for(side=[0,1], x=[8:9:67], z=[7:9:34])
   translate([x,side?width+.15:wall+.15,z]) rotate([90,0,0])
    linear_extrude(2.5) triangle_cell(7.4,7.4);
  for(x=[8:9:67], y=[8:9:55])
   translate([x,y,-.15]) linear_extrude(floor+.3) triangle_cell(7.4,7.4);
  // Perforate the upper side walls and free wiring bay, keeping the rim intact.
  for(side=[0,1],x=[80:9:197],z=[7:9:46])
   if(!(side==1 && x>138 && z>20) && !(side==0 && x>=98 && x<=111 && z<16) && !(side==0 && x>=107 && x<=134 && z>=20 && z<=38))
    translate([x,side?width+.15:wall+.15,z]) rotate([90,0,0])
     linear_extrude(2.5) triangle_cell(7.4,7.4);
  // Rounded triangular through openings on the rear end.
  for(y=[8:9:53],z=[7:9:46])
   translate([length+.1,y,z]) rotate([90,0,90]) linear_extrude(2.5) triangle_cell(7.4,7.4);
  for(x=[80:9:203],y=[8:9:55]) if(!((x>=88 && x<=96) || (x>=116 && x<=124)))
   translate([x,y,-.15]) linear_extrude(floor+.3) triangle_cell(7.4,7.4);
  // Clearance for the cassette joining clip along the full extraction path.
  translate([3.8,3.3,23.5]) cube([6.5,1.3,6]);
  // Open stencil of the revision on the exterior side.
  translate([121,wall+.1,29]) rotate([90,0,0]) linear_extrude(2.5) mark();
  // Probe numbers engraved next to the cable outlets.
  for(i=[0:3]) translate([149+17*i,width+1.1,45]) rotate([90,0,0])
   linear_extrude(2.2) mirror([1,0,0]) digit(i+1);
  // USB access opposite the two numbered probe outlets.
  translate([100,-.2,7.1]) cube([12.4,2.6,6.4]);
  for(x=[149,166,183,200]){
   translate([x,width+1.2,32]) rotate([90,0,0]) cylinder(d=10,h=4);

  }
  for(x=[12,56,188],y=[-.08,width-wall-.13]) translate([x,y,52.5]) cube([6,2.4,3.2]);
  for(x=[74.65,207.7],y=[9,39]) translate([x,y,19.9]) cube([2.35,5,3.6]);
 }
}
pattern="hexagonos";
module triangle_cell(w,h){
 if(pattern=="hexagonos") translate([w/2,h/2]) circle(d=7.8,$fn=6);
 if(pattern=="circulos") translate([w/2,h/2]) circle(d=7.8,$fn=36);
 if(pattern=="triangulos") for(turn=[0,180]) translate([w/2,h/2]) rotate(turn) translate([-w/2,-h/2]) offset(r=.65) polygon([[1.4,1.4],[w-3.3,1.4],[1.4,h-3.3]]);
}
module roof_plate(){
 difference(){
  union(){
   translate([0,0,roof]) linear_extrude(2) outline(length,width,3.4);
   translate([110,7,roof+2]) linear_extrude(.6) mark();
   for(i=[0:3]) translate([149+17*i,61,roof+2]) linear_extrude(.6) digit(i+1);
   for(y=[5,58]) translate([71.55,y,53.1]) cube([1.23,1.45,4.65]);
   for(side=[0,1],x=[12.5,56.5,188.5])
    translate([x,side?width-wall:wall,0]) scale([1,side?-1:1,1])
     rotate([90,0,90]) linear_extrude(5)
      polygon([[0,roof+.02],[1.1,roof+.02],[1.1,53.15],[-.55,53.15],[-.55,54.75],[0,55.25]]);
  }

  for(x=[7:9:201],y=[7:9:57]) if((x!=34 || y!=24) && (x<106 || y>16) && !(x>140 && y>53))
   translate([x,y,roof-.12]) linear_extrude(2.3) triangle_cell(7.4,7.4);
 }
}
module deck(){
 difference(){
  union(){
   translate([76.4,5.6,deck_z]) cube([131.2,46.5,1.8]);
   translate([193,13,deck_z+1.8]) linear_extrude(.6) mark();
   for(x=[75.2,207.4],y=[9.5,39.5]) translate([x,y,deck_z]) cube([1.3,3.7,1.65]);
   for(x=[83.5,112.6],y=[9,43]) translate([x,y,deck_z+1.75]) cube([1.25,5,2]);
  }
  for(x=[136:9:199],y=[9:9:45]) if(!(x>180 && y<18))
   translate([x,y,deck_z-.1]) linear_extrude(2.2) triangle_cell(7.4,7.4);
  for(x=[83,113.3,206.1],y=[10,19,32,45])
   translate([x,y,deck_z-.1]) cube([1.35,2.9,2.1]);
 }
}
module drawer_face(){
 difference(){
  union(){
   hull() for(y=[2,63],z=[2,57.7]) translate([-3.2,y,z]) rotate([0,90,0]) cylinder(r=2,h=1.82);
   for(side=[0,1]) translate([0,side?64.5:0,14]) scale([1,1-2*side,1])
    linear_extrude(8.5) polygon([[-1.4,8.03],[4.85,8.03],[5.75,8.9],[5.75,9.55],
       [4.87,9.95],[4.87,9.22],[-1.4,9.22]]);
   for(side=[0,1]) translate([0,side?width:0,19]) scale([1,side?-1:1,1])
    linear_extrude(8.5) polygon([[-1.5,1.0],[6.8,1.0],[6.8,2.05],
      [5.45,2.05],[5.0,3.1],[4.3,3.1],[4.3,2.05],[-1.5,2.05]]);

  }
  translate([-3.32,21,18]) cube([1.3,23,12]);
  translate([-3.3,32,43]) rotate([90,0,90]) linear_extrude(2.1) mirror([1,0,0]) mark();
  for(y=[7:9:52],z=[8:9:52]) if(!(y>=16 && y<=45 && z>=12 && z<=50))
   translate([-3.3,y,z]) rotate([90,0,90]) linear_extrude(2.1) triangle_cell(7.4,7.4);
 }
}
module pcb(){translate(pcb) cube([28.2,51.8,1.6]);}
module lm(){translate([89.1,8,deck_z+1.8]) cube([21,43,14]);}
module terminals(){translate([121.3,9,deck_z+1.8]) cube([26,34,18]);}
module pcb_details(){
 translate([101.5,2.0,8.4]) cube([9.4,8,3.25]);
 translate([97,39,8.4]) cube([18,15,3.7]);
 for(x=[93.05,118.2]) translate([x,11,8.4]) cube([1.35,44,3.6]);
}
module lm_details(){
 for(y=[14,44]) translate([93.2,y,deck_z+12]) cylinder(d=6.8,h=3.8);
 translate([101.7,36,deck_z+12]) cube([5.7,8,3.8]);
 translate([100,25,deck_z+12]) cylinder(d=8.8,h=3.8);
}
module probes(){
 for(x=[149,166,183,200]) translate([x,width,32]) rotate([-90,0,0]){
  cylinder(d=3.5,h=17);
  translate([0,0,3.5]) cylinder(d=5.8,h=13.5);
 }
}
if(modo==0)shell();
if(modo==1)translate([0,width,roof+2])rotate([180,0,0])roof_plate();
if(modo==2)translate([0,0,-deck_z])deck();
if(modo==3)roof_plate();
if(modo==4)deck();
if(modo==5)pcb();
if(modo==6)lm();
if(modo==7)terminals();
if(modo==8)pcb_details();
if(modo==9)lm_details();
if(modo==10)probes();
if(modo==11)translate([59.7,0,3.2]) rotate([0,-90,0]) drawer_face();
if(modo==12)drawer_face();
if(modo==13) for(x=[149,166,183,200]) translate([x,width+.9,32]) rotate([90,0,0]) for(a=[0,180]) rotate([0,0,a]) half();

if(modo==20) intersection(){shell();drawer_face();}
if(modo==21) intersection(){shell();roof_plate();}
if(modo==22) intersection(){shell();deck();}

if(modo==23){ color("#73afbd") shell(); color("#7bd9d4") roof_plate(); color("#7bd9d4") drawer_face(); }
if(modo==24){ color("#73afbd") shell(); color("#7bd9d4") translate([0,0,20]) roof_plate(); color("#7bd9d4") translate([-15,0,0]) drawer_face(); }
