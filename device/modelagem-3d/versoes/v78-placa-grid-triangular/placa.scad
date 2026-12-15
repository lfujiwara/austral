modo=0;
$fn=48;
module grid() {
    intersection() {
        translate([4.35,3.65,-.01]) cube([25.75,25.75,.51]);
        for (angle=[0,60,120], i=[-24:24])
            translate([17.225,16.525,0]) rotate([0,0,angle])
                translate([-60,i*1.8-.275,-.01]) cube([120,.55,.51]);
    }
}
module plate() {
    difference() {
        import("../v74-placa-contatos-grid/placa-v37.stl",convexity=10);
        for (y=[7.1,25.7]) {
            hull() for (x=[-.6,9.4]) translate([x,y,-.1]) cylinder(d=1.2,h=5);
            hull() for (x=[25.3,35]) translate([x,y,-.1]) cylinder(d=1.2,h=5);
        }
        grid();
    }
}
if(modo==0) plate();
if(modo==1) for(x=[0,40]) translate([x,33.45,4.73]) rotate([180,0,0]) plate();
