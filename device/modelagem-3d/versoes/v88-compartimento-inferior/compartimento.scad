length = 101;
width = 57.6;
height = 15;
wall = 1.8;
floor = 1.8;
radius = 3;
$fn = 64;

module outline(inset) {
    offset(r=radius-inset)
        translate([radius, radius])
            square([width-2*radius, length-2*radius]);
}

difference() {
    linear_extrude(height) outline(0);
    translate([0, 0, floor])
        linear_extrude(height) outline(wall);
}
