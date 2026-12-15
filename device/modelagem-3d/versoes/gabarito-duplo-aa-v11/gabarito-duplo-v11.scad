// modo 0: ruler. modo 1: without ruler.
modo = 0;
$fn = 64;

spacing = 28;
row_offset = 11;
body_length = 62;
body_width = 52;
base_height = 6;
wire = .30;
slot_width = 1.6;
bridge_y = -8;
bridge_radius = 3;
edge_y = row_offset - body_width/2;

negative_x = -spacing/2;
positive_x = spacing/2;
cone_base = 6.4;
cone_tip = 3.2;
cone_height = 6.65;
helix_entry = .45;
helix_turns = 4;
helix_steps = helix_turns * 40;
pin_base = 3;
pin_tip = 1.8;
pin_height = 6;
positive_entry = .18;
groove_radius = .48;

ruler_zero = body_length/2 + 5;
ruler_span = 50;
ruler_height = 3;

function taper(base, tip, height, z) = (base + (tip - base)*z/height)/2;
function helix(t) =
    let(z = helix_entry + t*(cone_height - helix_entry),
        r = taper(cone_base, cone_tip, cone_height, z) + .04,
        angle = t*helix_turns*360)
    [negative_x + r*cos(angle), r*sin(angle), base_height + z];

negative_intake = helix(0)[0];
positive_intake = positive_x - taper(pin_base, pin_tip, pin_height, positive_entry) - wire/2 - .04;

function lead(x, y, height) =
    let(t = max(0, min(1, (y - bridge_y - bridge_radius)/(-bridge_y - bridge_radius))))
    [x, y, base_height - .12 + (height + .12)*t*t*(3 - 2*t)];

function bridge_corner(x, side, angle) =
    [x + side*bridge_radius*(1 - cos(angle)), bridge_y + bridge_radius*(1 - sin(angle)), base_height - .12];

module capsule(a, b, r) {
    hull() for (point = [a, b]) translate(point) sphere(r = r, $fn = 12);
}

module rounded_plate(x_min, x_max, half_width, height, radius) {
    hull()
        for (x = [x_min + radius, x_max - radius], y = [-half_width + radius, half_width - radius])
            translate([x, y, 0]) cylinder(r = radius, h = height);
}

module stations() {
    for (side = [1, -1])
        scale([1, side, 1]) translate([0, -row_offset, 0]) children();
}

module mandrels() {
    translate([negative_x, 0, base_height - .05])
        cylinder(h = cone_height + .05, d1 = cone_base, d2 = cone_tip);
    translate([positive_x, 0, base_height - .05])
        cylinder(h = pin_height + .05, d1 = pin_base, d2 = pin_tip);
}

module drop_slot(x) {
    hull() for (y = [edge_y - 2, -3.7])
        translate([x, y, -.1]) cylinder(d = slot_width, h = base_height + .2);
    hull() for (y = [edge_y - 2, -3.7])
        translate([x, y, base_height - .9]) cylinder(d1 = slot_width, d2 = 3, h = 1);
    // Widen at the edge so the wire can be guided in by feel.
    hull() for (point = [[x, edge_y + 2], [x, edge_y - .75]])
        translate([point.x, point.y, -.1])
            cylinder(d = point.y < edge_y ? 4 : slot_width, h = base_height + .2);
}

module wire_paths() {
    for (step = [0:helix_steps-1])
        capsule(helix(step/helix_steps), helix((step+1)/helix_steps), groove_radius);

    for (entry = [[negative_intake, helix_entry, 1], [positive_intake, positive_entry, -1]]) {
        x = entry[0];
        height = entry[1];
        side = entry[2];
        for (step = [0:9])
            capsule(lead(x, -.5*step, height), lead(x, -.5*(step+1), height), groove_radius);
        for (angle = [0:10:80])
            capsule(bridge_corner(x, side, angle), bridge_corner(x, side, angle+10), groove_radius);
        drop_slot(x);
    }
    capsule(bridge_corner(negative_intake, 1, 90), bridge_corner(positive_intake, -1, 90), groove_radius);
    capsule([negative_intake, -11, .02], [positive_intake, -11, .02], .65);
}

module direction_mark() {
    translate([0, -.2, base_height - .55])
        linear_extrude(.65) {
            difference() {
                circle(r = 2.8);
                circle(r = 2);
                translate([-3, 0]) square([6, 3]);
            }
            polygon([[1.45, -.5], [3.35, -.5], [2.4, 1.35]]);
        }
}

module ruler_cuts() {
    translate([ruler_zero, 0, ruler_height + .05])
        rotate([0, 90, 0]) cylinder(d = 1.5, h = ruler_span + 4.2);

    for (mm = [0:2:ruler_span]) {
        major = mm % 10 == 0;
        width = major ? 1.2 : .65;
        translate([ruler_zero + mm - width/2, .9, ruler_height - .60])
            cube([width, major ? 4.4 : 2.2, .7]);
        if (major && mm > 0)
            translate([ruler_zero + mm, -8.2, -.1])
                hull() {
                    cylinder(d = 1.8, h = ruler_height + .2);
                    translate([0, 8.5, 0]) cylinder(d = 1.2, h = ruler_height + .2);
                }
    }
}

difference() {
    union() {
        rounded_plate(-body_length/2, body_length/2, body_width/2, base_height, 4);
        stations() mandrels();
        if (modo == 0)
            rounded_plate(body_length/2 - 2, ruler_zero + ruler_span + 4, 7, ruler_height, 2);
    }
    stations() {
        wire_paths();
        direction_mark();
    }
    if (modo == 0) ruler_cuts();
}
