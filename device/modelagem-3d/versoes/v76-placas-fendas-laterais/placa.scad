modo=0;
$fn=48;
module plate() {
    difference() {
        import("../v74-placa-contatos-grid/placa-v37.stl",convexity=10);
        for (y=[7.1,25.7]) {
            hull() for (x=[-.6,9.4])
                translate([x,y,-.1]) cylinder(d=1.2,h=5);
            hull() for (x=[25.3,35])
                translate([x,y,-.1]) cylinder(d=1.2,h=5);
        }
        for (i=[0:14]) {
            translate([4.35+i*1.8,3.65,-.01]) cube([.55,25.75,.51]);
            translate([4.35,3.65+i*1.8,-.01]) cube([25.75,.55,.51]);
        }
    }
}
if(modo==0) plate();
if(modo==1) for(x=[0,40]) translate([x,33.45,4.73]) rotate([180,0,0]) plate();
