modo = 1;
$fn = 96;
width = 57.6;
probe_z = 19.45;

module probe_axis(x, y) {
    multmatrix([[0,0,1,x],[1,0,0,y],[0,1,0,probe_z],[0,0,0,1]])
        children();
}

module side_fill() {
    thickness = modo == 2 ? 1.35 : 1.8;
    for (x=[0,width-thickness])
        for (span=[[6.5,98.25]])
            difference() {
                translate([x,span[0],1.7]) cube([thickness,span[1]-span[0],38.25]);
                for (y=[33.5,84.5])
                    translate([x-.1,y-5,25.5]) cube([thickness+.2,10,14.6]);
                if (x>0)
                    translate([width-2.2,77.44,7.29]) cube([2.4,12.92,9.62]);
            }
}

difference() {
    union() {
        import("../v81-fechamento-triangular/carcaca.stl", convexity=10);
        // Fill just the original roof of the teardrop on both walls.
        for (x=[0,width-3.0], y=[14,53])
            probe_axis(x,y)
                linear_extrude(height=3.0)
                    polygon([[-4,3.1],[4,3.1],[1.15,7.42],[-1.15,7.42]]);
        if (modo > 0) side_fill();
    }
    for (x=[-.12,width-3.12], y=[14,53])
        probe_axis(x,y) cylinder(d=10,h=3.24);
}
