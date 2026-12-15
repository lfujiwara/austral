// Extract carcaca.stl and guia-com-rebaixos.stl from v64 into a sibling v64 folder.
// Modes: 0 guide assembled, 1 guide printable, 2 shell, 3 wire gauge.
modo = 0;
$fn = 64;

width = 57.6;
length = 101;
floor_height = 1.8;
pad_size = 18;
corner_radius = 3.2;
wire_x = 28.15;
wire_z = 3.1;
front = 8;
rear = 59.8;
frame_depth = 3.6;

module along_channel(from, to, points) {
    translate([wire_x,to,0]) rotate([90,0,0])
        linear_extrude(to-from) polygon(points);
}

module saddle() {
    along_channel(front, rear, [
        [-2.9,1.8], [2.9,1.8], [2.9,3.4],
        [1.35,5.55], [-1.35,5.55], [-2.9,3.4]
    ]);
}

module collar(from, to) {
    along_channel(from, to, [
        [-4,1.8], [4,1.8], [4,2.8], [3.35,3.6],
        [1.55,5.75], [-1.55,5.75], [-3.35,3.6], [-4,2.8]
    ]);
}

module open_channel() {
    along_channel(front-.12, rear+.12, [
        [-1.35,1.68], [1.35,1.68], [1.35,3.72],
        [.62,4.48], [-.62,4.48], [-1.35,3.72]
    ]);
    for(y=[front,rear]) hull() {
        along_channel(y-.02,y+.02, [
            [-1.75,1.68],[1.75,1.68],[1.75,3.72],
            [.83,4.6],[-.83,4.6],[-1.75,3.72]
        ]);
        inward = y == front ? y+.95 : y-.95;
        along_channel(inward-.02,inward+.02, [
            [-1.34,1.68],[1.34,1.68],[1.34,3.72],
            [.61,4.47],[-.61,4.47],[-1.34,3.72]
        ]);
    }
}

module guide() {
    difference() {
        union() {
            translate([44.9,front,1.8]) rotate([0,-90,0])
                import("v64/guia-com-rebaixos.stl",convexity=10);
            saddle();
            collar(front,front+frame_depth+3.1);
            collar(rear-frame_depth-3.1,rear);
        }
        open_channel();
    }
}

module solid_tape_corners() {
    intersection() {
        linear_extrude(floor_height)
            hull() for(x=[corner_radius,width-corner_radius], y=[corner_radius,length-corner_radius])
                translate([x,y]) circle(r=corner_radius);
        union() for(x=[0,width-pad_size], y=[0,length-pad_size])
            translate([x,y,0]) cube([pad_size,pad_size,floor_height]);
    }
}

if(modo==0) guide();
if(modo==1) translate([-1.8,-front,44.9]) rotate([0,90,0]) guide();
if(modo==2) union() {
    import("v64/carcaca.stl",convexity=10);
    solid_tape_corners();
}
if(modo==3)
    translate([wire_x,5.3,wire_z]) rotate([-90,0,0]) cylinder(d=2,h=55.7);
