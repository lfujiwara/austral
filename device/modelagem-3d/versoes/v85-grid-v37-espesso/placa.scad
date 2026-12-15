use <../v80-grid-triangulos-menores/placa.scad>

modo=0;
$fn=48;
base_thickness=2.3;
added_thickness=2;
side_clearance=1.2;
seat_clearance_radius=4.5;
contact_x=[9.4,25.3];
contact_y=[7.1,25.7];

module reinforcement() {
    translate([0,0,base_thickness-.02])
        linear_extrude(added_thickness+.02)
            difference() {
                translate([side_clearance,.05]) square([34.4-2*side_clearance,33.35]);
                for (x=contact_x, y=contact_y)
                    translate([x,y]) circle(r=seat_clearance_radius);
                for (y=contact_y) {
                    hull() for (x=[-.6,contact_x[0]])
                        translate([x,y]) circle(d=1.24);
                    hull() for (x=[contact_x[1],35])
                        translate([x,y]) circle(d=1.24);
                }
            }
}

module thick_plate() {
    union() {
        plate();
        reinforcement();
    }
}

if(modo==0) thick_plate();
if(modo==1) for(x=[0,40]) translate([x,0,0]) thick_plate();
