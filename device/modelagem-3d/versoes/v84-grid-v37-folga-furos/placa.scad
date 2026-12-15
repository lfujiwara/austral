modo=0;
$fn=48;
contact_x=[9.4,25.3];
contact_y=[7.1,25.7];
hole_radius=1.17;
hole_clearance=5;
module field() {
    translate([4.35,3.65]) square([25.75,25.75]);
}
module lines() {
    for (angle=[0,60,120], i=[-20:20])
        translate([17.225,16.525]) rotate(angle)
            translate([-60,i*2.4-.375]) square([120,.75]);
}
module grid() {
    translate([0,0,-.01]) linear_extrude(.51)
        difference() {
            field();
            offset(r=.25) offset(delta=-.25)
                difference() {
                    field();
                    lines();
                }
            for (x=contact_x, y=contact_y)
                translate([x,y])
                    circle(r=(hole_radius+hole_clearance)/cos(180/96),$fn=96);
        }
}
module plate() {
    difference() {
        import("../v74-placa-contatos-grid/placa-v37.stl",convexity=10);
        for (y=contact_y) {
            hull() for (x=[-.6,contact_x[0]]) translate([x,y,-.1]) cylinder(d=1.2,h=5);
            hull() for (x=[contact_x[1],35]) translate([x,y,-.1]) cylinder(d=1.2,h=5);
        }
        grid();
    }
}
if(modo==0) plate();
if(modo==1) for(x=[0,40]) translate([x,33.45,4.73]) rotate([180,0,0]) plate();
