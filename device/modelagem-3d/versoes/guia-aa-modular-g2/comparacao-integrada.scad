use <guia-g2.scad>
modo=0;
$fn=64;
module integrated() {
    union() {
        frame(0);
        frame(1);
        tray();
        for (y=[10.95,53.85])
            translate([26.22,y,3.92]) cube([3.86,3.10,1.62]);
    }
}
if (modo==0) integrated();
if (modo==1) translate([-11.4,-7.65,-1.8]) integrated();
if (modo==2) translate([-1.8,-7.65,44.9]) rotate([0,90,0]) integrated();
if (modo==3) translate([-11.4,37.9,-7.65]) rotate([90,0,0]) integrated();
if (modo==4) translate([-11.4,-1.8,59.8]) rotate([-90,0,0]) integrated();
