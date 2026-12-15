$fn = 64;

wire_diameter = 0.3;
mandrel_diameter = 5.2;
winding_height = 6.2;
base_height = 3;
lead_in = 0.5;

difference() {
    hull() for (x = [-8, 8], y = [-5, 5])
        translate([x, y, 0]) cylinder(h = base_height, r = 2);

    translate([mandrel_diameter / 2 + 0.9, 0, -0.1])
        cylinder(h = base_height + 0.2, d = wire_diameter + 0.9);
}

translate([0, 0, base_height - 0.1])
    cylinder(h = winding_height + 0.1, d = mandrel_diameter);

translate([0, 0, base_height + winding_height - 0.1])
    cylinder(h = lead_in + 0.1, d1 = mandrel_diameter, d2 = mandrel_diameter - 1);
