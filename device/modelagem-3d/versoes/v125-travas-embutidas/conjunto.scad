// V125: spatial study, dimensions in mm. Not validated for fabrication.
modo=0;
$fn=32;
w=57.6; l=168; wall=1.8;
// V113-sized rounded apertures on a staggered, alternating grid.
// Exclusions retain material at the rim, labels and cable collars.
module tri2(){offset(r=.22,$fn=12)polygon([[0,2.00],[-1.76,-1.22],[1.76,-1.22]]);}
module floor_grid(z,h,labels=false){
 for(row=[0:26], col=[0:13])let(x=6.3+col*3.46,flip=(row+col)%2,y=5.0+row*6+(flip-.5)*1.5)
 if(y>4 && y<164 && !(y<21 && x>17 && x<40) && !(labels && (x<12 || x>45) && (abs(y-38)<5 || abs(y-77)<5)))
 translate([x,y,z])rotate([0,0,flip*180])linear_extrude(h)tri2();
}
module side_grid(x,h,drawer=false){
 for(row=[0:7],col=[0:45])let(y=5.4+col*3.46,flip=(row+col)%2,z=5.2+row*6+(flip-.5)*1.5)
 if(y>4 && y<164 && z<(drawer?14.3:46) && !(y>53 && y<76 && z>20 && z<34) && !(!drawer && y>114 && y<134 && (z<28 || z>39)) &&
    !(!drawer && z>29 && z<47 && (abs(y-38)<10 || abs(y-77)<10)))
 multmatrix([[0,0,1,x],[1,0,0,y],[0,1,0,z],[0,0,0,1]])rotate([0,0,flip*180])linear_extrude(h)tri2();
}
module lines(p){for(i=[0:len(p)-2])hull()for(j=[i,i+1])translate(p[j])circle(d=.65,$fn=12);}
module stencil125(){lines([[-7,2],[-5,-2],[-3,2]]);translate([-1,0])lines([[-.6,1],[0,2],[0,-2]]);translate([2.5,0])lines([[-1,1],[0,2],[1,1],[1,0],[-1,-2],[1,-2]]);translate([6,0])lines([[1,2],[-1,2],[-1,0],[1,0],[1,-2],[-1,-2]]);}
module digit(i){if(i==1)lines([[-1,1],[0,2],[0,-2]]);if(i==2)lines([[-1,1],[0,2],[1,1],[1,0],[-1,-2],[1,-2]]);if(i==3)lines([[-1,2],[1,2],[0,0],[1,0],[1,-2],[-1,-2]]);if(i==4)lines([[1,-2],[1,2],[-1,0],[1,0]]);}
// Mirrored attachment sites, with the thumb surface recessed inside the wall.
module site(side){multmatrix([[side?-1:1,0,0,side?w:0],[0,1,0,0],[0,0,1,0],[0,0,0,1]])children();}
module tooth(points){multmatrix([[1,0,0,0],[0,0,1,120],[0,1,0,0],[0,0,0,1]])linear_extrude(8)polygon(points);}
// Lower tray tab: connected at its root and flexible along its height.
module lower_tab(){
 translate([2.1,120,18.2])cube([1.2,8,6.3]);
 translate([1.6,120,18.1])cube([.8,8,.4]);
 tooth([[2.2,22.6],[1.25,22.6],[1.25,24.1],[2.2,24.5]]);
}
// Upper lid tab: connected to the existing inside lip.
module upper_tab(){
 translate([2.1,120,43.0])cube([1.2,8,7.1]);
 tooth([[2.2,43.0],[1.25,43.3],[1.25,44.9],[2.2,44.9]]);
}
module shell(){difference(){union(){
 // Electronics enclosure sits above the battery module.
 translate([0,0,18.5])cube([wall,l,31.5]);translate([w-wall,0,18.5])cube([wall,l,31.5]);
 translate([0,0,18.5])cube([w,wall,31.5]);translate([0,l-wall,18.5])cube([w,wall,31.5]);
 translate([0,0,19.8])cube([w,l,1.8]);
 // Supports for generic PCB envelopes, not snap locks.
 for(x=[5,27])translate([x,109,21.6])cube([3,52,3]);
 for(x=[34,51])translate([x,108,21.6])cube([2.4,44,3]);

 }
 for(x=[5,29])translate([x-.4,111,21.5])cube([1.5,40,3.3]);
 floor_grid(19.7,2.1); side_grid(-.2,2.3);side_grid(w-2,2.3);
 // Flush thumb windows and the path for the lower tabs through the deck.
 for(side=[0,1])site(side){for(z=[22.5,41.0])translate([-.1,117.8,z])cube([2.0,12.4,4.0]);translate([1.9,117.8,19.7])cube([2.4,12.4,2]);}
 // Four through openings and USB-C reference opening.
 for(x=[0,w],y=[38,77])translate([x,y,37])rotate([0,90,0])cylinder(d=10,h=6,center=true);
 translate([5,l-2.2,24])cube([10,3,5]);
 // Through stencil V125 on external wall.
 translate([-.1,64,27])rotate([90,0,90])linear_extrude(2.1)mirror([1,0,0])stencil125();
 }

}
// Independent battery tray. Four low tabs locate it inside the upper shell.
module battery_base(){difference(){union(){
 translate([0,0,0])cube([w,l,1.8]);
 for(x=[0,w-wall])translate([x,0,1.7])cube([wall,l,16.8]);
 for(y=[0,l-wall])translate([0,y,1.7])cube([w,wall,16.8]);
 for(x=[21,36.8],side=[-1,1])translate([x+side*6.8-.5,5,1.7])cube([1,156,3]);
 for(side=[0,1])site(side)lower_tab();
 for(x=[2.0,w-3.2],y=[20,140])translate([x,y,18.2])cube([1.2,6,1.2]);
 for(x=[1.6,w-2.4],y=[20,140])translate([x,y,18.1])cube([.8,6,.35]);
 }
 floor_grid(-.1,2.1);
 side_grid(-.2,2.3,true);side_grid(w-2,2.3,true);
 }}
module lid(){union(){for(side=[0,1])site(side)upper_tab();difference(){union(){translate([0,0,50])cube([w,l,1.8]);for(x=[2,w-3.2])translate([x,3,47])cube([1.2,l-6,3]);}floor_grid(49.9,2,true);for(side=[0,1])site(side)translate([1.9,119.6,46.8])cube([1.6,8.8,3.2]);}
 translate([28.8,12,51.8])linear_extrude(.7)stencil125();
 for(i=[0:3])let(x=i<2?7:50.6,y=i%2==0?38:77)translate([x,y,51.8])linear_extrude(.7)digit(i+1);
}}
module cells(){for(x=[21,36.8],i=[0:2])translate([x,6+i*50.5,9.3])rotate([-90,0,0])union(){translate([0,0,x==21?1.1:0])cylinder(d=14.5,h=49.4);translate([0,0,x==21?0:49.4])cylinder(d=5.5,h=1.1);}}
module esp(){translate([3.3,110.5,24.6])cube([28.2,51.8,1.6]);translate([10,156,26.2])cube([14,9,3]);translate([6,162.3,24.6])cube([8,5.2,3]);for(x=[5,29],i=[0:14])translate([x,113+i*2.54,22])cube([.65,.65,7]);}
module lm(){translate([33,109,24.6])cube([21,43,1.6]);for(y=[115,145])translate([43.5,y,26.2])cylinder(d=8,h=11);translate([38,127,26.2])cube([10,10,9]);}
module bridge(){translate([21,4.7,9.3])rotate([0,90,0])cylinder(d=1,h=15.8);for(x=[21,36.8])translate([x,4.7,9.3])rotate([-90,0,0])cylinder(d=1,h=1.3);}
if(modo==0)shell(); if(modo==1)battery_base(); if(modo==2)lid();if(modo==3)cells();if(modo==4)esp();if(modo==5)lm();if(modo==6)bridge();
if(modo==7)intersection(){shell();battery_base();} if(modo==8)intersection(){shell();cells();} if(modo==9)intersection(){shell();esp();} if(modo==10)intersection(){shell();lm();}

if(modo==11)intersection(){shell();union(){for(z=[-30:2:-2])translate([0,0,z])battery_base();}}
if(modo==12)intersection(){battery_base();cells();}
if(modo==13)intersection(){shell();lid();}

// Four independent V63 bushings, each formed by two halves around a cable.
module bushings(){for(side=[0,1],y=[38,77],half=[0,1])multmatrix([[side?1:-1,0,0,side?w:0],[0,1,0,y],[0,0,half?1:-1,half?37.07:36.93],[0,0,0,1]])import("meia-bucha-A-v63.stl",convexity=10);}
module cable_ref(){for(x=[0,w],y=[38,77])translate([x,y,37])rotate([0,90,0])cylinder(d=3.5,h=20,center=true);}
if(modo==14)bushings();
if(modo==15)intersection(){shell();bushings();}
if(modo==16)intersection(){cable_ref();bushings();}
if(modo==17)intersection(){cable_ref();shell();}
if(modo==18)cable_ref();

if(modo==19)intersection(){shell();translate([0,0,-.3])battery_base();}
if(modo==20)intersection(){shell();translate([0,0,.3])lid();}

if(modo==21)intersection(){shell();for(side=[0,1],z=[-6:.5:0])site(side)translate([.7,0,z])lower_tab();}
if(modo==22)intersection(){shell();for(side=[0,1],z=[0:.5:6])site(side)translate([.7,0,z])upper_tab();}
