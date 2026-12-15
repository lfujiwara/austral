// Set 0..4 to select the v40, v41, v42, v43 or v46 reference meshes.
// Body, AA lid and ESP lid in assembly coordinates. Add 3 for a pressed lid.
modo = 0;
variant = floor(modo / 10);
part = modo % 10;
reference = [40, 41, 42, 43, 46][variant];
horizontal = variant == 0 || variant == 2;
rim = horizontal ? 60 : 40;
lid_top = horizontal ? 62 : 42.2;
press_stroke = 2.12;
guide_depth = 10;
guide_half = 3;
guide_outer = 2.1;
guide_inner = 4.5;
guide_clearance = .15;
hook_seat = -11.4;

module reference_mesh(file) {
    import(str("v", reference, "/", file, ".stl"), convexity=10);
}

// Local coordinates run along the rim, inward from the wall and up from the seam.
module wall_site(position, opposite) {
    if (horizontal)
        translate([position, opposite ? 124 : 0, rim])
            scale([1, opposite ? -1 : 1, 1]) children();
    else
        translate([opposite ? 57.6 : 0, position, rim])
            scale([opposite ? -1 : 1, 1, 1]) rotate([0,0,-90]) children();
}

module at_latches(battery) {
    position = horizontal ? (battery ? 117 : 35) : (battery ? 26 : 82);
    for (opposite = [false, true]) wall_site(position, opposite) children();
}

module at_guides(battery) {
    position = horizontal ? (battery ? 139 : 49) : (battery ? 38 : 94);
    for (opposite = [false, true]) wall_site(position, opposite) children();
}

module wall_profile(width, points) {
    translate([-width/2,0,0]) rotate([90,0,90])
        linear_extrude(width) polygon(points);
}

module catch_bridge() {
    // A short bridge across the thumb window reacts the pull on the lid.
    wall_profile(15.6, [[.02,0],[2.3,0],[2.3,-15.6],[1.8,-17.2],[.02,-17.2]]);
}

module thumb_window() {
    translate([-5.9,-.1,-16]) cube([11.8,2.5,16 + hook_seat]);
}

module socket_blank() {
    wall_profile(9.2, [[1.28,0],[5.9,0],[5.9,-10.6],[1.28,-14.0]]);
    // Connect to the exterior skin where the interior relief intersects the socket.
    translate([-4.6,.02,-3]) cube([9.2,1.5,3]);
}

module socket_cut() {
    translate([-guide_half-guide_clearance, guide_outer-guide_clearance, -guide_depth-.25])
        cube([2*(guide_half+guide_clearance), guide_inner-guide_outer+2*guide_clearance,
              guide_depth+.4]);
    hull() {
        translate([-3.15,1.95,-.61]) cube([6.3,2.7,.02]);
        translate([-3.5,1.65,-.01]) cube([7,3.3,.16]);
    }
}

module guide_tip() {
    translate([-guide_half,guide_outer,-guide_depth+.65])
        cube([2*guide_half,guide_inner-guide_outer,guide_depth-.4]);
    hull() {
        translate([-2.7,2.35,-guide_depth]) cube([5.4,1.9,.02]);
        translate([-guide_half,guide_outer,-guide_depth+.65])
            cube([2*guide_half,guide_inner-guide_outer,.02]);
    }
}

function bent(point, stroke) =
    [point.x + stroke * pow(max(0,-point.y)/11.55,2), point.y];

module press_tab(stroke) {
    profile = [[2.55,.27],[4.65,.27],[4.3,-2.9],[4.3,-15.4],
               [2.85,-15.4],[.48,-13.1],[.48,hook_seat-.15],
               [2.85,hook_seat-.15],[2.85,-2.9]];
    button = [[2.95,-15.25],[.48,-13.1],[.48,hook_seat-.15],[2.95,hook_seat-.15]];
    wall_profile(8,[for (point = profile) bent(point,stroke)]);
    wall_profile(11.1,[for (point = button) bent(point,stroke)]);
}

module repair_old_wall() {
    if (horizontal) {
        for (span = [[98,114.5],[143.5,159]])
            translate([span[0],.4,56.76]) cube([span[1]-span[0],1.42,3.18]);
        translate([120.35,122.05,53.18]) cube([15.3,1.94,6.82]);
    }
}

module remove_old_lid_fixing(battery) {
    if (horizontal) {
        if (battery) {
            for (span = [[98,114.5],[143.5,159]])
                translate([span[0],-.02,56.6]) cube([span[1]-span[0],6.3,3.4]);
            translate([123.8,118.5,47.5]) cube([8.4,5.2,12.5]);
        }
    } else {
        for (x = [12,48], y = battery ? [2.9,63.5] : [68.9,97.35])
            translate([x-.02,y,36.08]) cube([4.02,1.7,3.92]);
    }
}

module enclosure() {
    difference() {
        union() {
            difference() {
                reference_mesh("corpo");
                if (horizontal) {
                    for (span = [[98,114.5],[143.5,159]])
                        translate([span[0],1.82,54.65]) cube([span[1]-span[0],2.5,5.35]);
                    translate([123.2,121.2,50.2]) cube([9.6,.95,4]);
                }
            }
            repair_old_wall();
            for (battery = [false, true]) {
                at_latches(battery) catch_bridge();
                at_guides(battery) socket_blank();
            }
        }
        for (battery = [false, true]) {
            at_latches(battery) thumb_window();
            at_guides(battery) socket_cut();
        }
    }
}

module lid(battery, stroke=0) {
    union() {
        difference() {
            reference_mesh(battery ? "tampa-aa" : "tampa-esp");
            remove_old_lid_fixing(battery);
        }
        at_latches(battery) press_tab(stroke);
        at_guides(battery) guide_tip();
    }
}

if (part == 0) enclosure();
if (part == 1 || part == 4) lid(true,part == 4 ? press_stroke : 0);
if (part == 2 || part == 5) lid(false,part == 5 ? press_stroke : 0);
if (part == 6 || part == 7)
    translate([0,horizontal ? 124 : 101,lid_top]) rotate([180,0,0]) lid(part == 6);
