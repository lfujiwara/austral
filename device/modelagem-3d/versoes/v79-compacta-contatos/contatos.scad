modo=0;
$fn=48;
xs=[20.2,36.1];
zs=[10.15,28.75];
grid_x=15.15;
grid_z=6.70;
grid_pitch=1.8;
grid_width=.55;
grid_span=25.75;
module slots(y,h) {
    for (z=zs) {
        hull() for (x=[7.9,xs[0]])
            translate([x,y,z]) rotate([-90,0,0]) cylinder(d=1.2,h=h);
        hull() for (x=[xs[1],49.7])
            translate([x,y,z]) rotate([-90,0,0]) cylinder(d=1.2,h=h);
    }
}
module grid(y) {
    for(i=[0:14]) {
        translate([grid_x+i*grid_pitch,y,grid_z]) cube([grid_width,.52,grid_span]);
        translate([grid_x,y,grid_z+i*grid_pitch]) cube([grid_span,.52,grid_width]);
    }
}
module front() {
    difference() {
        import("portinhola-v73.stl",convexity=10);
        slots(-.1,8.4);
        grid(-.01);
    }
}
module rear() {
    difference() {
        import("placa-v73.stl",convexity=10);
        slots(58.8,7.4);
        difference() {
            grid(63.09);
            for(x=[10.5,38.5]) translate([x,62.9,2]) cube([7.0,1,35]);
        }
    }
}
if(modo==0) front();
if(modo==1) rear();
if(modo==2) translate([-.45,2.8,-2.2]) front();
if(modo==3) translate([-10.8,-58.87,-2.4]) rear();
