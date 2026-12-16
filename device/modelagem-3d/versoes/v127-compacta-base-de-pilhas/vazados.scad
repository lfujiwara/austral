// Paired rounded triangles leave a continuous diagonal between openings.
module panel_openings(x0,x1,y0,y1,z0,z1,bays) {
    pitch=(x1-x0)/bays;
    w=pitch-2.5;
    h=y1-y0;
    for(i=[0:bays-1]) translate([x0+i*pitch,y0,z0])
        linear_extrude(z1-z0)
            for(turn=[0,180]) translate([w/2,h/2]) rotate(turn) translate([-w/2,-h/2])
                offset(r=.85) offset(delta=-.85)
                    polygon([[0,0],[w-3.0,0],[0,h-2.7]]);
}

module side_openings(x0,x1,y0,y1,z0,z1,bays) {
    translate([0,y1,0]) rotate([90,0,0])
        panel_openings(x0,x1,z0,z1,0,y1-y0,bays);
}
