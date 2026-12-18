use <../../versoes/v134-pocket-buchas/integrado.scad>
use <../../versoes/v123-sem-parafusos/troca.scad>
mode=0;
module beds(){translate([16.65,0,0]) mirror([1,0,0]) tray(false); translate([16.65,0,0]) tray(true);}
if(mode==0) intersection(){extended();roof();}
if(mode==1) intersection(){beds(); cap();}
if(mode==2) intersection(){beds();dock();}
if(mode==3) intersection(){cap();dock();}
module bridges(){for(i=[0:2]) import(str("contatos/bridge-",i,".stl"));}
module terminals(){for(i=[0:5]) import(str("contatos/contact-",i,".stl"));}
if(mode==4) intersection(){cap();bridges();}
if(mode==5) intersection(){dock();terminals();}
x_position=0;
y_position=34.55;
z_position=13.8;
module pack(){beds();cap();dock();}
module installed(){translate([x_position,y_position,z_position]) multmatrix([[0,0,1,0],[0,1,0,0],[1,0,0,0],[0,0,0,1]]) children();}
if(mode==10)intersection(){extended();installed()pack();}
travel=0;
module aa(){for(x=[8.5,24.8],y=[8.55,24.85,41.15]) translate([x,y,7]) cylinder(d=14.5,h=50.5,$fn=48);}
module move_pack(){beds();cap();aa();}
if(mode==11) intersection(){extended();translate([travel,0,0]) installed()move_pack();}
if(mode==12) intersection(){installed()dock();translate([travel,0,0]) installed()move_pack();}
flex=1.5;
module opened_dock(){
 union(){
  difference(){dock();latch();translate([33.3,0,0])mirror([1,0,0])latch();}
  translate([-flex,0,0])latch();
  translate([33.3+flex,0,0])mirror([1,0,0])latch();
 }
}
if(mode==13) intersection(){installed()opened_dock();translate([travel,0,0]) installed()move_pack();}
if(mode==21){
 color([0.25,0.62,0.65,1]) installed() render() beds();
 color([0.38,0.78,0.73,1]) installed() render() cap();
 color([0.20,0.48,0.56,1]) installed() render() dock();
 color([0.95,0.79,0.39,1]) installed() aa();
}
