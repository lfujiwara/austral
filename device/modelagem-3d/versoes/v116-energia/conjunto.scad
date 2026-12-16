// Compacta V116 concept based on V115. Millimeters.
modo=0; $fn=40;
module shell_ref(){import("carcaca-v116.stl",convexity=10);}
module bottom_ref(){translate([0,0,-15]) import("revisao-1.stl",convexity=10);}
module lid_ref(){translate([0,101,47]) rotate([180,0,0]) import("tampa-v116.stl",convexity=10);}
module esp(){
 translate([2.25,69.72,10.75]) cube([51.8,28.2,1.6]);
 for(y=[70.9,96.3],i=[0:14]) translate([9.1+i*2.54,y,8]) cube([.65,.65,11]);
 translate([48.5,80,9]) cube([6,9,3.2]);
}
module buck_pcb(){translate([7.3,74.5,22.5]) cube([43,21,1.6]);}
module buck(){buck_pcb();for(x=[12,45])translate([x,84.5,24.1])cylinder(d=8,h=11);translate([24,79,24.1])cube([10,10,9]);}
module holder(){
 for(y=[75.0,93.4]) translate([4.2,y,20.8]) cube([49.2,1.7,1.7]);
 for(x=[4.2,51.7]) translate([x,75,20.8]) cube([1.7,20.1,1.7]);
 for(x=[8,48]) translate([x,66.8,20.8]) cube([1.7,9.9,1.7]);
 for(x=[5.9,50.5],y=[75.0,85.4]){
  translate([x,y,21.8]) cube([1.2,9.7,3.6]);
  translate([x<20?x+1:x-.4,y+(y<80?7.5:0),24.15]) cube([.6,2,.8]);
 }
}
module shell(){difference(){union(){shell_ref();holder();}pack_circuit(1.5);}}
module plate(){import("placa-linguetas.stl",convexity=10);}
module cell(x,z){translate([x,8.2,z])rotate([-90,0,0])cylinder(d=14.5,h=50.2);}
module cells(){for(x=[20.2,36.1],z=[10.15,28.75])cell(x,z);}
module line(a,b,d=1.2){v=b-a;translate(a)rotate([0,acos(v.z/norm(v)),atan2(v.y,v.x)])cylinder(d=d,h=norm(v));}
module path(p,d=1.2){for(i=[0:len(p)-2])line(p[i],p[i+1],d);for(a=p)translate(a)sphere(d=d);}
module pack_circuit(factor=1){
 path([[20.2,60,10.15],[20.2,62.7,10.15],[36.1,62.7,10.15],[36.1,60,10.15]],.9*factor);
 path([[20.2,60,28.75],[20.2,62.7,28.75],[36.1,62.7,28.75],[36.1,60,28.75]],.9*factor);
 path([[36.1,5.5,10.15],[43.5,5.5,10.15],[43.5,5.5,28.75],[36.1,5.5,28.75]],.9*factor);
 path([[20.2,5.5,10.15],[13,4,10.15],[5,4,10.15],[5,10,10.15],[4.8,30,4],[4.8,30,-6],[27,83,-6],[27,83,4],[14,68.78,4],[14,68.78,20.2],[5,68.78,20.2],[5,94,20.2],[8,94,21]],1.8*factor);
 path([[20.2,5.5,28.75],[12,4,28.75],[5,4,28.75],[5,10,25],[8,27.5,4],[8,27.5,-8],[30,84,-8],[30,84,4],[40,68.78,4],[40,68.78,20],[8,76,21]],1.8*factor);
}
if(modo==0)shell();
if(modo==1)holder();
if(modo==2)esp();
if(modo==3)buck();
if(modo==4)pack_circuit();
if(modo==5)cells();
if(modo==6)intersection(){holder();esp();}
if(modo==7)intersection(){holder();buck();}
if(modo==8)intersection(){holder();shell_ref();}
if(modo==9)intersection(){holder();lid_ref();}
if(modo==10)intersection(){pack_circuit();shell();}
if(modo==11)intersection(){plate();cells();}

if(modo==12)intersection(){holder();union(){for(z=[.5:.5:14])translate([0,0,z])buck();}}
if(modo==13)intersection(){shell();bottom_ref();}
if(modo==14)intersection(){shell();lid_ref();}
if(modo==15)intersection(){pack_circuit();plate();}

module plate_routed(){difference(){plate();pack_circuit(1.6);}}
if(modo==16)plate_routed();
if(modo==17)intersection(){plate_routed();pack_circuit();}
if(modo==18)intersection(){plate_routed();shell();}
if(modo==19)intersection(){pack_circuit();cells();}
if(modo==20)intersection(){pack_circuit();esp();}
module guide_ref(){import("berco-ref.stl",convexity=10);}
module door_ref(){import("portinhola-ref.stl",convexity=10);}
if(modo==21)intersection(){plate_routed();guide_ref();}
if(modo==22)intersection(){door_ref();shell();}
if(modo==23)intersection(){holder();guide_ref();}
if(modo==24)intersection(){pack_circuit();guide_ref();}
if(modo==25)intersection(){pack_circuit();door_ref();}
module door_routed(){difference(){door_ref();pack_circuit(1.5);}}
if(modo==26)door_routed();
if(modo==27)intersection(){door_routed();pack_circuit();}
if(modo==28)intersection(){door_routed();shell();}
module lead_minus(){path([[20.2,5.5,10.15],[13,4,10.15],[5,4,10.15],[5,10,10.15],[4.8,30,4],[4.8,30,-6],[27,83,-6],[27,83,4],[14,68.78,4],[14,68.78,20.2],[5,68.78,20.2],[5,94,20.2],[8,94,21]],1.8);}
module lead_plus(){path([[20.2,5.5,28.75],[12,4,28.75],[5,4,28.75],[5,10,25],[8,27.5,4],[8,27.5,-8],[30,84,-8],[30,84,4],[40,68.78,4],[40,68.78,20],[8,76,21]],1.8);}
if(modo==29)intersection(){lead_minus();lead_plus();}

module output_plus(){path([[49.5,76,24.5],[49.5,76,26.5],[44.66,69.2,26.5],[44.66,69.2,20],[44.66,70.9,19.1]],1.2);}
module output_ground(){path([[49.5,94,24.5],[49.5,94,26.5],[38,98,26.5],[38,69.2,26.5],[42.12,69.2,20],[42.12,70.9,19.1]],1.2);}
if(modo==30)output_plus();
if(modo==31)output_ground();
if(modo==32)intersection(){output_plus();output_ground();}
if(modo==33)intersection(){output_plus();shell();}
if(modo==34)intersection(){output_ground();shell();}
if(modo==35)intersection(){lead_minus();lead_plus();}
if(modo==36)intersection(){union(){output_plus();output_ground();}pack_circuit();}
if(modo==37)intersection(){union(){output_plus();output_ground();}translate([2.25,69.72,10.75]) cube([51.8,28.2,1.6]);}
if(modo==38)intersection(){union(){output_plus();output_ground();}buck();}
if(modo==39)intersection(){union(){output_plus();output_ground();}lid_ref();}
if(modo==40)intersection(){union(){output_plus();output_ground();}for(y=[70.9,96.3],i=[0:14])translate([9.1+i*2.54,y,8])cube([.65,.65,11]);}
