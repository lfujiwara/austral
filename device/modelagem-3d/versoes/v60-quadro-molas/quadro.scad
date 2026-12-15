// Experimental AA frame for bench evaluation, dimensions in millimeters.
modo = 0;
$fn = 48;
width = 79.4;
inner_length = 52;
end_thickness = 6;
height = 18;
cell_z = 10.25;
stations = [-31, -13, 13, 31];

module frame() {
    difference() {
        union() {
            for (side = [-1, 1])
                translate([-width/2, side * inner_length/2 - (side < 0 ? end_thickness : 0), 0])
                    cube([width, end_thickness, height]);
            for (x = [-22, 22])
                translate([x - 1.6, -inner_length/2, 0]) cube([3.2, inner_length, 3]);
            translate([-width/2, -2, 0]) cube([width, 4, 3]);
        }
        for (i = [0:3], side = [-1, 1]) {
            spring = (i % 2 == 0 && side < 0) || (i % 2 == 1 && side > 0);
            depth = spring ? 2.8 : 0.8;
            diameter = spring ? 7.8 : 6;
            translate([stations[i], side * (inner_length/2 - 0.01), cell_z])
                rotate([side * -90, 0, 0]) cylinder(d=diameter, h=depth + 0.01);
            translate([stations[i], side * (inner_length/2 - 0.01), cell_z])
                rotate([side * -90, 0, 0]) cylinder(d=1.8, h=end_thickness + 0.02);
        }
    }
}

if (modo == 0) frame();
