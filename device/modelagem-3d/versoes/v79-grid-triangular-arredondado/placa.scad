modo=0;
$fn=48;
module field() {
    translate([4.35,3.65]) square([25.75,25.75]);
}
module lines() {
    for (angle=[0,60,120], i=[-14:14])
        translate([17.225,16.525]) rotate(angle)
            translate([-60,i*3.0-.275]) square([120,.55]);
}
module grid() {
    translate([0,0,-.01]) linear_extrude(.51)
        difference() {
            field();
            offset(r=.35) offset(delta=-.35)
                difference() {
                    field();
                    lines();
                }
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
