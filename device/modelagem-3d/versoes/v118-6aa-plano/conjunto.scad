// V118 study: 6 AA, two end-to-end rows, derived from V116.
modo=0;
$fn=32;
extension=101.3;
seam=61;
width=57.6;
length=101+extension;
xs=[20.2,36.1];
bat_z=10.15;

module body_old(){import("base-corpo.stl",convexity=10);}
module tray_old(){import("base-bandeja.stl",convexity=10);}
module lid_old(){translate([0,101,47])rotate([180,0,0])import("base-tampa.stl",convexity=10);}
module split_y(){
 intersection(){children();translate([-20,-10,-30])cube([100,seam+10,110]);}
 translate([0,extension,0]) intersection(){children();translate([-20,seam,-30])cube([100,120,110]);}
}
// Alternating, through-cut small triangular grid, leaving 1+ mm webs.
module floor_holes(z0,h){
 for(y=[seam+3:6:seam+extension-3], x=[4:5.2:width-4])
   translate([x,y,z0])rotate([0,0,(round(y/6)+round(x/5.2))%2*180])cylinder(d=2.8,h=h,$fn=3);
}
module side_holes(x0,dx,z0,z1){
 for(y=[seam+3:6:seam+extension-3], z=[z0:5.2:z1])
   translate([x0,y,z])rotate([0,90,0])rotate([0,0,(round(y/6)+round(z/5.2))%2*180])cylinder(d=2.8,h=dx,$fn=3);
}
module body_bridge(){
 difference(){
  union(){
   translate([0,seam-.1,0])cube([width,extension+.2,1.8]);
   for(x=[0,width-1.8])translate([x,seam-.1,0])cube([1.8,extension+.2,40]);
  }
  floor_holes(-.1,2.1);
  side_holes(-.1,2.0,4,36);
  side_holes(width-1.9,2.0,4,36);
 }
}
module strokes(p){for(i=[0:len(p)-2])hull()for(j=[i,i+1])translate(p[j])circle(d=.75,$fn=16);}
module mark118(stencil=false){
 translate([-6.2,0])strokes([[-1.5,2.8],[0,-2.8],[1.5,2.8]]);
 for(x=[-2.3,1])translate([x,0])strokes([[-.8,1.8],[0,2.8],[0,-2.8]]);
 translate([4.6,0])difference(){
  union(){translate([0,1.4])difference(){circle(d=2.8);circle(d=1.4);}translate([0,-1.4])difference(){circle(d=2.8);circle(d=1.4);}}
  if(stencil)for(z=[-1.4,1.4])translate([1.1,z])square([1.6,.7],center=true);
 }
}
module side_mark(){multmatrix([[0,0,-1,2.05],[-1,0,0,60.85],[0,1,0,8.3],[0,0,0,1]])linear_extrude(2.2)mark118(true);}
module battery_rails(){for(x=xs,side=[-1,1])translate([x+side*6.65-.45,8.5,1.65])cube([.9,151.6,4.45]);}
module pin_clearance(){for(y=[70.9+extension,96.3+extension],i=[0:14])translate([8.75+i*2.54,y-.35,6.4])cube([1.4,1.4,6.2]);}
module body(){difference(){
 union(){split_y()body_old();body_bridge();battery_rails();translate([0,51.5,5.05])cube([1.8,16.5,6.4]);}
 pin_clearance();side_mark();
}}
module tray_bridge(){
 difference(){
  union(){
   translate([0,seam-.1,0])cube([width,extension+.2,1.6]);
   for(x=[0,width-1.8])translate([x,seam-.1,0])cube([1.8,extension+.2,15]);
  }
  floor_holes(-.1,1.9);
  side_holes(-.1,2,3,12);
  side_holes(width-1.9,2,3,12);
 }
}
module tray(){difference(){
 union(){split_y()tray_old();tray_bridge();translate([20.5,2,0])cube([17,15,.72]);}
 translate([28.8,10.1,-.05])linear_extrude(.8)mirror([0,1,0])scale([.66,.66])mark118();
}}
module lid_bridge(){
 difference(){
  union(){
   translate([0,seam-.1,45.72])cube([width,extension+.2,1.28]);
   for(x=[0,width-1.8])translate([x,seam-.1,40])cube([1.8,extension+.2,6]);
  }
  floor_holes(45.62,1.5);
 }
}
module lid(){union(){difference(){union(){split_y()lid_old();lid_bridge();}translate([19,0,46.98])cube([20,8,2]);}
 translate([28.8,3.6,46.98])linear_extrude(.82)scale([.82,.53])mark118();
}}
module aa(x,y,front_positive=false){
 // Maximum AA length 50.5; positive button 1.1 mm, drawn as a reference.
 translate([x,y+(front_positive?1.1:0),bat_z])rotate([-90,0,0])cylinder(d=14.5,h=49.4);
 translate([x,y+(front_positive?0:49.4),bat_z])rotate([-90,0,0])cylinder(d=5.5,h=1.1);
}
module cells(){for(i=[0:2])for(x=xs)aa(x,8.2+i*50.5,x==xs[0]);}
module cell_envelope(d=14.5){for(i=[0:2],x=xs)translate([x,8.2+i*50.5,bat_z])rotate([-90,0,0])cylinder(d=d,h=50.5);}
// V68 reference flexure. Its travel is not yet validated for three cells.
module spring(x,z){
 hull(){translate([x-8,59.8,z-2])cube([1.5,1.6,4]);translate([x-6.8,59.6,z-2])cube([1,1.2,4]);}
 hull(){translate([x-7,59.6,z-2])cube([1,.8,4]);translate([x-1.5,58.15,z-2])cube([1,.8,4]);}
 translate([x-1.7,58.15,z-2.4])cube([3.4,.8,4.8]);
}
module rear_plate(){translate([0,extension,0])union(){
 difference(){
  import("base-placa.stl",convexity=10);
  for(x=xs)translate([x-6.4,58.7,bat_z-2.8])cube([9,2.2,5.6]);
  translate([0,-extension,0])union(){input_minus(2.5);input_plus(2.5);}
 }
 for(x=xs)spring(x,bat_z);
}}
module door(){import("base-portinhola.stl",convexity=10);}
module esp(){translate([0,extension,0]){
 translate([2.25,69.72,10.75])cube([51.8,28.2,1.6]);
 for(y=[70.9,96.3],i=[0:14])translate([9.1+i*2.54,y,8])cube([.65,.65,11]);
 translate([48.5,80,9])cube([6,9,3.2]);}}
module buck(){translate([0,extension,0]){
 translate([7.3,74.5,22.5])cube([43,21,1.6]);
 for(x=[12,45])translate([x,84.5,24.1])cylinder(d=8,h=11);
 translate([24,79,24.1])cube([10,10,9]);}}
module bridge(){
 // One front crossover. Model insulated metal, not final electrical termination.
 for(x=xs)translate([x,6.6,bat_z])rotate([-90,0,0])cylinder(d=.9,h=1.7);
 translate([xs[0],6.6,bat_z])rotate([0,90,0])cylinder(d=.9,h=xs[1]-xs[0]);
}
if(modo==0)body();
if(modo==1)tray();
if(modo==2)lid();
if(modo==3)cells();
if(modo==4)rear_plate();
if(modo==5)door();
if(modo==6)esp();
if(modo==7)buck();
if(modo==8)bridge();
if(modo==9)intersection(){body();cell_envelope();}
if(modo==10)intersection(){body();esp();}
if(modo==11)intersection(){body();buck();}
if(modo==12)intersection(){body();rear_plate();}
if(modo==13)intersection(){body();translate([0,0,-15])tray();}
if(modo==14)intersection(){body();lid();}
if(modo==15)intersection(){rear_plate();cell_envelope();}
if(modo==16)intersection(){door();cell_envelope();}

if(modo==17)intersection(){body();union(){for(z=[0:2:24])translate([0,0,z])cell_envelope();}}
if(modo==18)intersection(){door();bridge();}
if(modo==19)intersection(){body();bridge();}
if(modo==20)intersection(){rear_plate();esp();}
module wire(points,d=1.2){
 for(i=[0:len(points)-2])hull()for(j=[i,i+1])translate(points[j])sphere(d=d,$fn=20);
}
module input_minus(d=1.8){wire([[20.2,161.4,13.6],[13,161.4,13.6],[7,161.4,13.6],[7,164,28],[7,170,28],[5,170.08,20.2],[5,195.3,20.2],[8,195.3,21]],d);}
module input_plus(d=1.8){wire([[36.1,161.4,13.6],[44,161.4,13.6],[50.6,161.4,13.6],[50.6,164,28],[50.6,170,28],[50.6,170.9,17],[40,170.9,17],[40,170.08,17],[40,170.08,20],[8,177.3,21]],d);}
module output_plus(){translate([0,extension,0])wire([[49.5,76,24.5],[49.5,76,26.5],[44.66,69.2,26.5],[44.66,69.2,20],[44.66,70.9,19.1]],1.2);}
module output_minus(){translate([0,extension,0])wire([[49.5,94,24.5],[49.5,94,26.5],[38,98,26.5],[38,69.2,26.5],[42.12,69.2,20],[42.12,70.9,19.1]],1.2);}
if(modo==21)intersection(){bridge();cells();}
if(modo==22)input_minus();
if(modo==23)input_plus();
if(modo==24)output_plus();
if(modo==25)output_minus();
if(modo==26)intersection(){input_minus();input_plus();}
if(modo==27)intersection(){body();union(){input_minus();input_plus();}}
if(modo==28)intersection(){rear_plate();union(){input_minus();input_plus();}}
if(modo==29)intersection(){esp();union(){input_minus();input_plus();}}
if(modo==30)intersection(){output_plus();output_minus();}
if(modo==31)intersection(){body();union(){output_plus();output_minus();}}
if(modo==32)intersection(){union(){input_minus();input_plus();}union(){output_plus();output_minus();}}

module coils(){
 for(x=xs){
  for(dx=[-.6,.6])wire([[x+dx,159.25,7.55],[x+dx,160.45,7.55],[x+dx,160.45,12.75],[x+dx,159.25,12.75],[x+dx,159.25,7.55]],.3);
  wire([[x-.6,160.45,12.75],[x+.6,160.45,12.75]],.3);
  wire([[x,160.45,12.75],[x,161.4,13.6]],.3);
 }
}
if(modo==33)coils();
if(modo==34)intersection(){coils();rear_plate();}
if(modo==35)intersection(){coils();cells();}

if(modo==36)intersection(){coils();body();}
if(modo==37)intersection(){input_minus();coils();}
if(modo==38)intersection(){input_plus();coils();}

