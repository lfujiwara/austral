// Compacta V73, reference assembly coordinates in millimeters.
modo=0;
$fn=48;
module ref_body(){import("base-v70.stl",convexity=10);}
module cradle(){import("berco-v70.stl",convexity=10);}
module spring(x,z){
    hull(){translate([x-8,59.8,z-2]) cube([1.5,1.6,4]); translate([x-6.8,59.6,z-2]) cube([1,1.2,4]);}
    hull(){translate([x-7,59.6,z-2]) cube([1,.8,4]); translate([x-1.5,58.15,z-2]) cube([1,.8,4]);}
    translate([x-1.7,58.15,z-2.4]) cube([3.4,.8,4.8]);
}
module terminal_plate(){
    union(){
        difference(){import("placa-base.stl",convexity=10); for(p=[[20.2,28.75],[36.1,10.15]]) translate([p[0]-6.4,58.7,p[1]-2.8]) cube([9,2.2,5.6]);}
        spring(20.2,28.75); spring(36.1,10.15);
    }
}
module cell(x,z){translate([x,8.2,z]) rotate([-90,0,0]) cylinder(d=14.5,h=50.2);}
module cells(){for(x=[20.2,36.1],z=[10.15,28.75]) cell(x,z);}
module pcb(){translate([2.25,69.72,10.75]) cube([51.8,28.2,1.6]);}
module headers(){for(y=[70.9,96.3],i=[0:14]) translate([9.1+i*2.54,y,8]) cube([.65,.65,11]);}
module usb(){translate([48.5,80,9]) cube([6,9,3.2]);}
module esp(){pcb();headers();usb();}
module buck(){
    translate([7.3,74.5,22.4]) cube([43,21,1.6]);
    for(x=[12,45]) translate([x,84.5,24]) cylinder(d=8,h=11);
    translate([24,79,24]) cube([10,10,9]);
}
module rail_pockets(){
    for(y=[68.75,96.65]) translate([4.65,y,10.4]) cube([3.4,2.65,7.3]);
    translate([4.65,68.75,12.15]) cube([3.4,30.5,1.7]);
    for(y=[68.35,99.2]) translate([4.65,y,11.0]) cube([3.4,.5,.8]);
}
module skirt(){
    difference(){
        translate([0,0,-7]) cube([57.6,101,7.1]);
        translate([1.8,-.1,-5.8]) cube([54,99.3,5.9]);
        translate([2.8,-.1,-7.1]) cube([52,99.3,1.4]);
        translate([1.8,-.1,-7.1]) cube([54,2,7.2]);
    }
}
module cable_passages(){
    // Two insulated battery leads into the lower compartment, two in the electronics bay.
    for(x=[11,44],y=[61.0,70.0]) translate([x,y,-.1]) cylinder(d=3.2,h=2.2);
}
module body(){
    difference(){ union(){ref_body();skirt();} rail_pockets(); harness(2.7); }
}
module cover(){
    // Sliding bottom cover. 0.2 mm lateral clearance against the side walls.
    translate([2,0,-5.75]) cube([53.6,98.9,1.35]);
}
module clip(){
    // Removable arch; the two legs slide into pockets beside the ESP.
    difference(){
      union(){
        translate([5,69.0,12.35]) cube([2.4,30,1.2]);
        for(y=[69,96.9]) translate([5,y,10.6]) cube([2.4,2.1,2.95]);
        translate([5.2,68.5,11.1]) cube([2,.7,.6]);
        translate([5.2,98.8,11.1]) cube([2,.7,.6]);
      }
      pcb();
    }
}
module segment(a,b,d){
    v=b-a; l=norm(v);
    translate(a) rotate([0,acos(v.z/l),atan2(v.y,v.x)]) cylinder(d=d,h=l);
}
module wire(path,d=1.8){
    for(i=[0:len(path)-2]) segment(path[i],path[i+1],d);
    for(p=path) translate(p) sphere(d=d);
}
module harness(d=1.8){
    wire([[20.2,4.2,10.15],[11,4.2,10.15],[11,4.2,-2.6],[11,68.5,-2.6],[11,68.5,19],[11,75,21]],d);
    wire([[20.2,4.2,28.75],[44,4.2,28.75],[44,4.2,-2.6],[44,68.5,-2.6],[44,68.5,19],[44,75,21]],d);
}
if(modo==0) body();
if(modo==1) cover();
if(modo==2) clip();
if(modo==3) harness();
if(modo==4) esp();
if(modo==5) buck();
if(modo==6) cells();
if(modo==7) intersection(){terminal_plate();cradle();}
if(modo==8) intersection(){terminal_plate();cells();}
if(modo==9) intersection(){body();clip();}
if(modo==10) intersection(){body();esp();}
if(modo==11) intersection(){body();buck();}
if(modo==12) intersection(){body();harness();}
if(modo==13) intersection(){cover();body();}
if(modo==14) intersection(){cover();harness();}
if(modo==15) intersection(){terminal_plate();body();}

if(modo==16) terminal_plate();
if(modo==17) cradle();
if(modo==18) intersection(){clip();esp();}
if(modo==19) intersection(){clip();buck();}

module original_door(){translate([-169.55,-152.8,2.2]) import("portinhola-original.stl",convexity=10);}
module door(){difference(){original_door(); harness(2.7);}}
if(modo==20) door();
if(modo==21) intersection(){door();harness();}
if(modo==22) intersection(){door();body();}
if(modo==23) intersection(){clip();body();}
if(modo==24) intersection(){harness();esp();}
if(modo==25) intersection(){body();union(){for(z=[.25:.25:4]) translate([0,0,z]) clip();}}
if(modo==26) intersection(){harness();cradle();}
if(modo==27) intersection(){harness();cells();}
if(modo==28) intersection(){harness();terminal_plate();}
if(modo==29) intersection(){harness();buck();}
if(modo==30) intersection(){cover();harness();}
if(modo==31) intersection(){body();union(){for(y=[-100:2:0]) translate([0,y,0]) cover();}}
if(modo==32) intersection(){body();translate([28,-10,-10]) cube([50,130,70]);}
if(modo==33) intersection(){cradle();translate([28,-10,-10]) cube([50,130,70]);}
module lid_aa(){translate([0,0,24.45]) import("tampa-aa-v71.stl",convexity=10);}
if(modo==34) intersection(){body();lid_aa();}
if(modo==35) intersection(){lid_aa();buck();}
