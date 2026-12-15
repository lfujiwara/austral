// Set modo from 0 to 3 for pairs A to D. Each pair is 2 mm shorter.
modo = 0;
$fn = 44;

original_length = 51.04;
length = original_length - 2*(modo + 1);
head_width = 2*(3.09 + 1);
neck_width = 2*(2.12 + 1);
body_width = 4.24;
depth = 5.1;
head_depth = 1.73;
taper_length = 2.5;
flex_length = 13;
flex_radius = 1.1;

module symmetric_ends() {
    children();
    translate([0, length, 0]) mirror([0, 1, 0]) children();
}

module profile() {
    half = head_width/2;
    neck = neck_width/2;
    shaft = body_width/2;
    polygon([
        [-half, 0], [half, 0],
        [neck, head_depth], [shaft, head_depth + taper_length],
        [shaft, length - head_depth - taper_length], [neck, length - head_depth],
        [half, length], [-half, length],
        [-neck, length - head_depth], [-shaft, length - head_depth - taper_length],
        [-shaft, head_depth + taper_length], [-neck, head_depth]
    ]);
}

module finger_relief() {
    hull()
        for (y = [-1, flex_length - flex_radius])
            translate([0, y, -.1]) cylinder(h = depth + .2, r = flex_radius);
}

module insertion_chamfer() {
    // Lead into the socket from either end of the sliding axis.
    slope = (neck_width - head_width)/(2*head_depth);
    for (side = [-1, 1])
        scale([side, 1, 1])
            multmatrix([[1, slope, 0, 0], [0, 1, 0, 0], [0, 0, 1, 0], [0, 0, 0, 1]])
                translate([0, head_depth + .4, 0])
                    rotate([90, 0, 0]) linear_extrude(head_depth + .5)
                        polygon([
                            [head_width/2 - 1, -.1], [head_width/2 + .4, -.1],
                            [head_width/2 + .4, depth + .1], [head_width/2 - 1, depth + .1],
                            [head_width/2 + .04, depth - 1.1], [head_width/2 + .04, 1.1]
                        ]);
}

difference() {
    linear_extrude(depth) profile();
    symmetric_ends() {
        finger_relief();
        insertion_chamfer();
    }
}
