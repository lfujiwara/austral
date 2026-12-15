use <../2026-12-15_193358-cassete-aa-2x2-rotas-4s-perpendiculares/2026-12-15_193358-cassete-aa-2x2-rotas-4s-perpendiculares.scad>

modo=0;
$fn=64;
center=16.625;
base_top=8.4;
plate_top=62.18;
plate_socket_height=5.4;
post_top=plate_top-plate_socket_height;

module extrude_toward_front(profile, end_y, length) {
    translate([center,end_y,0]) rotate([90,0,0])
        linear_extrude(length) polygon(profile);
}

module on_both_edges() {
    children();
    translate([0,33.4,0]) mirror([0,1,0]) children();
}

module receiver(height) {
    difference() {
        translate([center-4.5,-4.2,0]) cube([9,6.2,height]);
        extrude_toward_front(
            [[-3.48,height-2.18],[3.48,height-2.18],
             [2.42,height-.25],[2.42,height+.15],
             [-2.42,height+.15],[-2.42,height-.25]],1.7,6.1);
    }
}

module original_post_clearance() {
    difference() {
        on_both_edges()
            translate([13.55,-.1,5.031]) cube([6.2,3.25,55]);
        for (x=[8.5,24.8], y=[8.55,24.85])
            translate([x,y,4.95]) cylinder(d=16.24,h=6.06);
    }
}

module base_with_sockets() {
    union() {
        difference() {
            cassette_4s();
            original_post_clearance();
        }
        on_both_edges() receiver(base_top);
    }
}

module upper_in_print_position() {
    union() {
        intersection() {
            pressure_plate_4s();
            translate([-1,-1,-.1]) cube([35,35,2.1]);
        }
        translate([-.3,33.1,0]) mirror([0,1,0])
            on_both_edges() receiver(plate_socket_height);
    }
}

module upright_post() {
    extrude_toward_front(
        [[-3.09,base_top-1.93],[3.09,base_top-1.93],
         [2.12,base_top-.20],[2.12,post_top+.20],
         [3.09,post_top+1.93],[-3.09,post_top+1.93],
         [-2.12,post_top+.20],[-2.12,base_top-.20]],1.45,5.1);
}

if (modo==0) base_with_sockets();
if (modo==1) upper_in_print_position();
if (modo==2) translate([-center,post_top+1.93,3.65]) rotate([90,0,0]) upright_post();
if (modo==3) {
    base_with_sockets();
    on_both_edges() upright_post();
    translate([.3,33.1,plate_top]) rotate([180,0,0]) upper_in_print_position();
}
