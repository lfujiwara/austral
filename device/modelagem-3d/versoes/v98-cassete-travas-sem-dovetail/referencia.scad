// Visualization only: 50.5 mm AA envelope including a 1 mm positive button.
modo=0; $fn=64;
module cell(x,y,bottom,positive_up) {
 translate([x,y,bottom]) cylinder(d=14.5,h=49.5);
 if(positive_up) translate([x,y,bottom+49.5]) cylinder(d=5.5,h=1);
 else translate([x,y,bottom-1]) cylinder(d=5.5,h=1);
}
cell(8.5,24.85,6.2,false); cell(24.8,8.55,6.2,false);
cell(24.8,24.85,7.41,true); cell(8.5,8.55,7.41,true);
