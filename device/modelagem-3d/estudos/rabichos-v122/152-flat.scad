use <../../versoes/v119-pocket-v121-compacta-contatos/conjunto.scad>
use <../../versoes/v121-pocket-bercos-aa/cartucho.scad>
use <../../versoes/v124-pocket-bandeja-6s/conjunto.scad>
use <../../versoes/v123-pocket-modulos-rabichos/modulos.scad>

modo = 28; // Keep the imported parts in their Pocket modes.
piece = modo % 20;
release_deflection = modo >= 40 && modo < 80 ? 0.75 : 0;
$fn = 42;

case_length = 174;
case_width = 53;
seam_gap = -7.6;
battery_y = case_width + seam_gap;
rear_outer = battery_y + 19.6;
case_center_y = (rear_outer - 26.5) / 2;
rim_z = 29.6;
lid_z = 32.2;
electronics_z = -21.6;
wire_diameter = 1.35;
wire_slot_x = [8.0, 20.5];

module version_stamp(size = 5) {
 scale(size / 5) {
  translate([-6,0]) stamp_stroke([[-1.38,2.12],[0,-2.12],[1.38,2.12]]);
  translate([-2,0]) { stamp_stroke([[-0.92,1.27],[0.05,2.12],[0.05,-2.12]]); stamp_stroke([[-0.78,-2.12],[0.91,-2.12]]); }
  translate([2,0]) { stamp_stroke([[1.12,2.12],[-1.05,2.12],[-1.05,0.25],[0.55,0.25],[1.12,-0.4],[1.12,-1.48],[0.55,-2.12],[-0.85,-2.12],[-1.2,-1.5]]); }
  translate([6,0]) { stamp_stroke([[-1.2,1.0],[-0.7,2.12],[0.7,2.12],[1.2,1.2],[1.2,0.5],[-1.2,-1.4],[-1.2,-2.12],[1.2,-2.12]]); }
 }
}

sensor_x = [15,54,120,159];

module sensor_numbers() {
    for (i = [0:3])
        translate([sensor_x[i],-23.0,lid_z-0.8]) linear_extrude(0.9)
            scale(0.85) {
                if (i == 0) {
                    stamp_stroke([[-0.7,0.8],[0,1.5],[0,-1.4]]);
                    stamp_stroke([[-0.7,-1.4],[0.7,-1.4]]);
                }
                if (i == 1)
                    stamp_stroke([[-1,1],[-0.5,1.5],[0.6,1.5],[1,1],[1,0.5],
                                  [-1,-1],[-1,-1.4],[1,-1.4]]);
                if (i == 2)
                    stamp_stroke([[-1,1.2],[-0.5,1.5],[0.6,1.5],[1,1],
                                  [0.5,0.1],[-0.3,0.1],[0.5,-0.1],[1,-0.9],
                                  [0.6,-1.4],[-0.5,-1.4],[-1,-1.1]]);
                if (i == 3) {
                    stamp_stroke([[0.35,1.5],[-1,-0.45],[1,-0.45]]);
                    stamp_stroke([[0.5,1.1],[0.5,-1.4]]);
                }
            }
}

module probe_cables() {
    for (x = sensor_x)
        tube([[x,-35,10.6],[x,-25,10.6],[x,-14,10.6]],3.5);
}

module rim(wall, bottom) {
    difference() {
        outline(0, case_length, case_width, bottom, rim_z);
        outline(wall, case_length-wall, case_width-2*wall, bottom-0.1, rim_z+0.1, 1);
    }
}

module seam_slot() {
    box(wire_slot_x[0], wire_slot_x[1], 18.0, battery_y-17.0, 11.4, rim_z+0.1);
}

module pilot_holes() {
    attachment_points([5.1, 168.9], 1.78, rim_z-6.3, rim_z+0.1);
}

// Restore the old contact seats and mirror them so the leads leave at the electronics end.
module adapted_cartridge() {
    difference() {
        union() {
            pocket_cartridge();
            intersection() {
                contact_cuts(18.5);
                outline(3.15,170.85,39.1,3.35,18.5,1.3);
                union() {
                    box(3.15,8.5,-19.55,19.55,3.35,18.5);
                    box(163.3,170.85,-19.55,19.55,3.35,18.5);
                }
            }
        }
        translate([171.8,0,0]) mirror([1,0,0]) contact_cuts(18.5);
        for (y=[-8.3,8.3])
            translate([5.98,y,9.5]) cylinder(d=1.55,h=9.1,$fn=32);
    }
}

module side_tray() {
    translate([0, battery_y, 0]) difference() {
        union() {
            difference() {
                outline(0, case_length, case_width, 0, 2.15);
                box(9.2, 162.84, -19, 19, -0.1, 2.2);
            }
            tray_transform() adapted_cartridge();
            rim(2.0, 1.85);
        }
        translate([0, -battery_y, 0]) seam_slot();
        for (x = [38, 136])
            box(x-3.8, x+3.8, 23.35, 25.55, 23.0, 25.8);
        box(81,93,23.4,26.7,26.8,29.7);
        translate([87, -22.6, 0.48]) rotate([180, 0, 0])
            linear_extrude(0.6) version_stamp(3.65);
    }
}

module integrated_tray() {
 difference() {
  union() {
   difference() {
    side_tray();
    box(-0.1,174.1,rear_outer,110,-0.1,rim_z+1);
   }
   box(1.9,172.1,rear_outer-2,rear_outer,1.2,rim_z);
  }
  for (x=[38,136]) box(x-3.8,x+3.8,rear_outer-3.15,rear_outer-0.95,23,25.8);
  box(81,93,rear_outer-3.1,rear_outer+0.2,26.8,29.7);
 }
}

module side_housing() {
    difference() {
        union() {
            rim(2.0, 0);
            translate([0, 0, electronics_z]) board_tray(false);
            // Connect the shelf to the wall along both long edges.
            for (side = [-1, 1]) scale([1, side, 1])
                box(3.4, case_length-3.4, 23.0, 24.65, 0, 1.75);
        }
        seam_slot();
        for (x = [38, 136])
            box(x-3.8, x+3.8, -25.55, -23.2, 23.0, 25.8);
        box(81,93,-26.7,-23.2,26.8,29.7);
        intersection() {
            for (x = sensor_x) translate([x, 0, 32.2 + electronics_z])
                rotate([90, 0, 0]) cylinder(d=10, h=54, center=true);
            box(8, 166, -26.6, -23.25, 0, rim_z);
        }
        box(-0.1, 2.65, -5.8, 5.8, 28.1+electronics_z, 34.7+electronics_z);
        box(2.6, 3.15, -14.25, 14.25, 6.5, 11.65);
        translate([87, -23.75, 10.7]) rotate([90, 0, 0])
            linear_extrude(3.1) version_stamp(5.3);
    }
}

function overlaps(a,b) = a[0] < b[1] && a[1] > b[0] && a[2] < b[3] && a[3] > b[2];
function clear_cell(a, bounds, blockers) =
    a[0] >= bounds[0] && a[1] <= bounds[1] && a[2] >= bounds[2] && a[3] <= bounds[3] &&
    len([for (b = blockers) if (overlaps(a,b)) 1]) == 0;
module triangle_field(x0, x1, y0, y1, blockers=[]) {
    pitch = 5.65;
    rise = pitch * sqrt(3) / 2;
    bounds = [x0,x1,y0,y1];
    for (row = [floor(y0/rise)-1 : ceil(y1/rise)],
         col = [floor(x0/pitch)-1 : ceil(x1/pitch)]) {
        x = (col + (row % 2) / 2) * pitch;
        y = row * rise;
        if (clear_cell([x+1.03,x+pitch-1.03,y+0.59,y+rise-1.18],bounds,blockers))
            offset(r=0.18) offset(delta=-0.78)
                polygon([[x,y], [x+pitch,y], [x+pitch/2,y+rise]]);
        if (clear_cell([x+pitch/2+1.03,x+1.5*pitch-1.03,y+1.18,y+rise-0.59],bounds,blockers))
            offset(r=0.18) offset(delta=-0.78)
                polygon([[x+pitch,y], [x+pitch/2,y+rise], [x+1.5*pitch,y+rise]]);
    }
}
module mesh_cut(x0, x1, y0, y1, depth, blockers=[]) {
    linear_extrude(depth) triangle_field(x0,x1,y0,y1,blockers);
}

// Recess only the material adjacent to selected triangular apertures.
module thin_screen(x0,x1,y0,y1,depth,blockers=[]) {
 linear_extrude(depth) intersection() {
  translate([x0,y0]) square([x1-x0,y1-y0]);
  difference() {
   offset(delta=0.75) triangle_field(x0,x1,y0,y1,blockers);
   for (b=blockers) translate([b[0],b[2]]) square([b[1]-b[0],b[3]-b[2]]);
  }
 }
}

module lid() {
    difference() {
        union() {
            translate([0,case_center_y,0])
                outline(0,case_length,rear_outer+26.5,rim_z,lid_z);
            for (x = [38,136], side = [-1,1])
                translate([x,side > 0 ? rear_outer-2.6 : -23.9,0])
                    scale([1,side,1])
                    multmatrix([[1,0,0,0],[0,1,release_deflection/6.8,-release_deflection*rim_z/6.8],[0,0,1,0],[0,0,0,1]]) {
                        box(-6,6,-0.55,0.55,22.8,rim_z+0.2);
                        hull() {
                            box(-3.3,3.3,0.45,0.65,23.2,23.4);
                            box(-3.3,3.3,0.45,1.0,24.0,25.35);
                        }
                    }
            for (x = [6.1,167.4], y = [-12.55,12.55])
                box(x-1.2,x+1.2,battery_y+y-1.0,battery_y+y+1.0,12.87,rim_z+0.15);
        }
        translate([87,case_center_y,lid_z-0.9])
            linear_extrude(1.0) version_stamp(10);
        sensor_numbers();
        translate([0,0,rim_z-0.01]) thin_screen(6,168,-20,58.1,1.41,[[65,109,14,40]]);
        difference() {
            translate([0,0,rim_z-0.1]) mesh_cut(6,168,-20,58.1,lid_z-rim_z+0.2,[[65,109,14,40]]);
            box(65,109,14,40,rim_z-0.2,lid_z+0.2);
            for (x = [38,136], y = [-23.9,rear_outer-2.6])
                box(x-7,x+7,y-2,y+2,rim_z-0.2,lid_z+0.2);
        }
    }
}

module keyed_insert(output) {
    union() {
        wire_module(output,false);
        if (output) {
            box(-4.1,-2.3,13.9,15.4,3.2,7.8);
            box(-4.1,-2.3,-14.6,-13.9,3.2,7.8);
        } else
            box(-4.1,-2.3,-16.0,-13.9,3.2,7.8);
    }
}

module wire_keeper() {
    difference() {
        keeper(false);
        for (y=[-8.3,8.3])
            translate([5.98,y,2.0]) cylinder(d=1.55,h=16.6,$fn=32);
    }
}

module contact_modules() {
    translate([8.5,0,1.45]) keyed_insert(true);
    translate([163.3,0,1.45]) mirror([1,0,0]) keyed_insert(false);
}

module lateral_wires() {
    for (lane = [-1,1])
        let(crossing_x = 13 + lane*2.1, inside_y = 15.8 + lane*2.4)
            tube([[5.98,battery_y+lane*8.3,1.28],
                  [5.98,battery_y+lane*8.3,10],
                  [5.98,battery_y+lane*8.3,17.6],
                  [crossing_x,battery_y+lane*8.3-1.9,17.6],
                  [crossing_x,inside_y,17.6],
                  [61+lane*3,inside_y,13.8],
                  [64,8+lane*2.5,6.2]],wire_diameter);
}

module electronics() {
    translate([0, 0, electronics_z]) {
        difference() {
            esp();
            for (x = [7.2,51.6], y = [-11.2,11.2])
                translate([x,y,27.5]) cylinder(d=3.2,h=4);
        }
        regulator();
        box(119,146,-9.6,9.6,25.2,33.2);
    }
}

// Reference positions are adjustable and must be checked on the real ESP32.
module esp_posts() {
    for (x = [7.2,51.6], y = [-11.2,11.2])
        translate([x,y,0]) cylinder(d=8,h=6.2);
}

module esp_mount_cuts() {
    for (x = [7.2,51.6], y = [-11.2,11.2]) {
        translate([x,y,-0.1]) cylinder(d=6.35,h=2.8,$fn=6);
        translate([x,y,-0.1]) cylinder(d=3.4,h=6.5);
    }
}

module wire_guides() {
    for (x = [62,108,150], y = [-21.75,18.85])
        difference() {
            box(x-2,x+2,y-2.25,y+2.25,1.1,6.2);
            translate([x,y,4.15]) rotate([0,90,0]) cylinder(d=2.6,h=4.4,center=true);
        }
}

module separator() {
    difference() {
        box(9.5,154,20.8,22.25,1.85,rim_z);
        seam_slot();
        for (x = [57,109])
            translate([x,21.5,5]) rotate([90,0,0]) cylinder(d=3.2,h=3,center=true);
        translate([0,24.1,0]) rotate([90,0,0])
            translate([0,0,-0.1]) mesh_cut(13,150,3,26.5,4,concat([[8,20.5,11.4,30],[55.4,58.6,3.4,6.6],[107.4,110.6,3.4,6.6]],[for (x=[62,108,150]) [x-2.4,x+2.4,0.8,6.7]]));
    }
}

module combined_body() {
    difference() {
        union() {
            main_body();
            separator();
            esp_posts();
            wire_guides();
        }

        for (y=[-8.3,8.3])
            translate([5.98,battery_y+y,0.5]) cylinder(d=1.55,h=17.2,$fn=32);

        // Mesh thickness is 1.2 mm normal to each exposed outer surface.
        translate([0,0,1.2007]) thin_screen(7,167,-20,58.1,1.2,concat(
            [for (x=[8,46], y=[-13.5,13.5]) [x-3.3,x+3.3,y-1.8,y+1.8]],
            [for (x=[70,102], y=[-10,10]) [x-3.3,x+3.3,y-1.8,y+1.8]],
            [for (x=[122,143], y=[-9,9]) [x-3.3,x+3.3,y-1.8,y+1.8]],
            [for (x=[18,38], y=[-16.5,16.5]) [x-2.4,x+2.4,y-1.6,y+1.6]],
            [for (x=[77,95], y=[-12.5,12.5]) [x-2.4,x+2.4,y-1.6,y+1.6]],
            [for (x=[128,138], y=[-11.5,11.5]) [x-2.4,x+2.4,y-1.6,y+1.6]],
            [for (x=[7.2,51.6], y=[-11.2,11.2]) [x-4.4,x+4.4,y-4.4,y+4.4]],
            [for (x=[36.55,87.25,137.95], side=[-1,1]) [x-7,x+7,battery_y+side*16.5-3.3,battery_y+side*16.5+3.3]],
            [for (side=[-1,1]) [8,166,battery_y+side*18.7-1.4,battery_y+side*18.7+1.4]],
            [[8,166,battery_y-1.2,battery_y+1.2]],
            [[8,166,21.5-1.7,21.5+1.7]],
            [for (x=[62,108,150], y=[-21.75,18.85]) [x-2.4,x+2.4,y-2.7,y+2.7]],
            [for (x=[24.55,48.55,75.25,99.25,125.95,149.95]) [x-3.2,x+3.2,25,66]],
            [[74,100,27,35],[93,105,27,64]]));
        translate([0,-26.6,0]) rotate([90,0,0]) translate([0,0,-2.11])
            thin_screen(8,166,3,23,0.81,concat([[72,102,5,15]],[for (x = sensor_x) [x-6.3,x+6.3,4.3,16.9]],[for (x=[62,108,150]) [x-2.4,x+2.4,0.8,6.7]]));
        translate([0,rear_outer-3.5,0]) rotate([90,0,0]) translate([0,0,-2.30])
            thin_screen(8,166,3,23,0.81,concat([[160,166,0,23]],[for (x=[36.55,87.25,137.95]) [x-7,x+7,0,16.8]],[for (x=[24.55,48.55,75.25,99.25,125.95,149.95]) [x-3.2,x+3.2,0,8.8]]));
        for (x=[3.4,174.1])
            translate([x,0,0]) rotate([90,0,90]) translate([0,0,x < 100 ? -2.20 : -2.11])
                thin_screen(-20,58.1,3,23,0.81,[[-17,17,0,15],[battery_y-17,battery_y+17,0,14],[battery_y-20,battery_y+20,14,17.2],[18,30,0,19.5]]);
        translate([0,24.1,0]) rotate([90,0,0]) translate([0,0,1.74])
            thin_screen(13,150,3,26.5,0.36,concat([[8,20.5,11.4,30],[55.4,58.6,3.4,6.6],[107.4,110.6,3.4,6.6]],[for (x=[62,108,150]) [x-2.4,x+2.4,0.8,6.7]]));
        esp_mount_cuts();
        box(-0.2,3.8,-6.8,6.8,1.85,24);
        for (x = [62,108,150], y = [-21.75,18.85])
            translate([x,y,4.15]) rotate([0,90,0]) cylinder(d=2.6,h=4.4,center=true);
        for (x = [57,109])
            translate([x,21.5,5]) rotate([90,0,0]) cylinder(d=3.2,h=3,center=true);
    }
}

module main_body() {
    difference() {
        union() {
            integrated_tray();
            side_housing();
            box(3, 171, 22.0, 25.0, 0, 2.15);
            for (x = [0,171.5]) box(x,x+2.5,18.9,26.5,0,rim_z);
        }
        // Open the central wall while keeping low structural ribs and end connections.
        box(9.5, 154, 18.7, 27.4, 4.0, rim_z+0.2);
        difference() {
            box(10, 154, 27.4, 30.2, 4.0, rim_z+0.2);
            for (x = [36.55,87.25,137.95]) {
                box(x-6.5,x+6.5,27.3,30.3,3.9,rim_z+0.3);
                for (dx = [-12,12])
                    box(x+dx-3.2,x+dx+3.2,27.3,30.3,3.9,rim_z+0.3);
            }
        }
        // Exclude whole triangles near supports, electrical hardware and battery saddles.
        translate([0,0,-0.1]) mesh_cut(7,167,-20,58.1,2.4,concat(
            [for (x=[8,46], y=[-13.5,13.5]) [x-3.3,x+3.3,y-1.8,y+1.8]],
            [for (x=[70,102], y=[-10,10]) [x-3.3,x+3.3,y-1.8,y+1.8]],
            [for (x=[122,143], y=[-9,9]) [x-3.3,x+3.3,y-1.8,y+1.8]],
            [for (x=[18,38], y=[-16.5,16.5]) [x-2.4,x+2.4,y-1.6,y+1.6]],
            [for (x=[77,95], y=[-12.5,12.5]) [x-2.4,x+2.4,y-1.6,y+1.6]],
            [for (x=[128,138], y=[-11.5,11.5]) [x-2.4,x+2.4,y-1.6,y+1.6]],
            [for (x=[7.2,51.6], y=[-11.2,11.2]) [x-4.4,x+4.4,y-4.4,y+4.4]],
            [for (x=[36.55,87.25,137.95], side=[-1,1]) [x-7,x+7,battery_y+side*16.5-3.3,battery_y+side*16.5+3.3]],
            [for (side=[-1,1]) [8,166,battery_y+side*18.7-1.4,battery_y+side*18.7+1.4]],
            [[8,166,battery_y-1.2,battery_y+1.2]],
            [[8,166,21.5-1.7,21.5+1.7]],
            [for (x=[62,108,150], y=[-21.75,18.85]) [x-2.4,x+2.4,y-2.7,y+2.7]],
            [for (x=[24.55,48.55,75.25,99.25,125.95,149.95]) [x-3.2,x+3.2,25,66]],
            [[74,100,27,35],[93,105,27,64]]));
        // Keep the snap pockets and the sensor openings surrounded by material.
        for (y = [-26.6, rear_outer-3.5])
            difference() {
                translate([0,y,0]) rotate([90,0,0])
                    translate([0,0,-3.5]) mesh_cut(8,166,3,23.0,3.6,y < 0 ? concat([[72,102,5,15]],[for (x = sensor_x) [x-6.3,x+6.3,4.3,16.9]],[for (x=[62,108,150]) [x-2.4,x+2.4,0.8,6.7]]) : concat([[160,166,0,23]],[for (x=[36.55,87.25,137.95]) [x-7,x+7,0,16.8]],[for (x=[24.55,48.55,75.25,99.25,125.95,149.95]) [x-3.2,x+3.2,0,8.8]]));
                if (y < 0) {
                    box(72,102,-27,-22,5,15);
                    for (x = sensor_x)
                        translate([x,-27,10.6]) rotate([-90,0,0]) cylinder(d=12.6,h=6);
                }
            }
        // End faces preserve the USB port and contact-module seats.
        for (x = [3.4,174.1])
            difference() {
                translate([x,0,0]) rotate([90,0,90])
                    translate([0,0,-3.5]) mesh_cut(-20,58.1,3,23.0,3.6,[[-17,17,0,15],[battery_y-17,battery_y+17,0,14],[battery_y-20,battery_y+20,14,17.2],[18,30,0,19.5]]);
                box(-1,4,-8,8,4,15);
                for (y = [0,battery_y]) box(x-4,x+4,y-17,y+17,0,14);
            }
    }
}

if (piece == 0) combined_body();
if (piece == 1) side_housing();
if (piece == 2) lid();
if (piece == 3) translate([0, battery_y, 0]) tray_transform() { wire_keeper(); keeper(true); }
if (piece == 4) translate([0, battery_y, 0]) tray_transform() batteries();
if (piece == 5) lateral_wires();
if (piece == 6) electronics();
if (piece == 7) translate([0, battery_y, lid_z]) rotate([180, 0, 0]) lid();
if (piece == 9) probe_cables();
if (piece == 12) adapted_cartridge();
if (piece == 13) translate([171.8,0,0]) mirror([1,0,0]) contacts();
if (piece == 10) wire_keeper();
if (piece == 11) keeper(true);
if (piece == 8) {
    combined_body();
    lid();
}
