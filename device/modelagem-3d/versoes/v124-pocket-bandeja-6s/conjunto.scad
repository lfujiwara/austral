use <../v119-pocket-v121-compacta-contatos/conjunto.scad>
use <../v122-pocket-triangulos/cartucho.scad>
use <../v123-pocket-modulos-rabichos/modulos.scad>

modo = 24;
piece = 0; // Tray, housing, battery lid, electronics lid, modules, electronics, wiring, assembly.
$fn = 42;

case_width = 53;
case_length = 174;
tray_height = 16.35;
housing_bottom = 18.2;
housing_top = 41.2;
lid_top = 43.6;
wire_outlet_x = 165.82;

module stamp_stroke(points) {
    for(i=[0:len(points)-2]) hull()
        for(p=[points[i],points[i+1]]) translate(p) circle(d=0.66);
}

module version_stamp(size=5) {
    scale(size/5) {
        translate([-6,0])
            stamp_stroke([[-1.38,2.12],[0,-2.12],[1.38,2.12]]);
        translate([-2,0]) {
            stamp_stroke([[-0.92,1.27],[0.05,2.12],[0.05,-2.12]]);
            stamp_stroke([[-0.78,-2.12],[0.91,-2.12]]);
        }
        translate([2,0])
            stamp_stroke([[-1.32,1.67],[-0.80,2.12],[0.80,2.12],
                          [1.32,1.65],[1.32,0.72],[-1.32,-1.53],[-1.32,-2.12],[1.32,-2.12]]);
        translate([6,0]) {
            stamp_stroke([[-0.48,2.10],[-1.34,-0.56],[1.40,-0.56]]);
            stamp_stroke([[0.74,1.35],[0.74,-2.12]]);
        }
    }
}

module tray_transform() {
    translate([0,0,19.7]) scale([1,1,-1]) children();
}

module module_socket(x0,x1) {
    box(x0,x1,-14.18,14.18,1.43,17.1);
}

module outlet(z0,z1) {
    box(wire_outlet_x-6.1,wire_outlet_x+6.1,-11.4,11.4,z0,z1);
}

module attachment_points(xs,diameter,z0,z1) {
    for(x=xs,y=[-22.1,22.1])
        translate([x,y,z0]) cylinder(d=diameter,h=z1-z0);
}

module alignment_posts(clearance,z0,z1) {
    for(x=[32,142],s=[-1,1]) scale([1,s,1])
        box(x-4.5-clearance,x+4.5+clearance,22.1-clearance,23.8+clearance,z0,z1);
}

module battery_tray() {
    difference() {
        union() {
            difference() {
                outline(0,case_length,case_width,0,2.15);
                box(9.2,162.84,-19,19,-0.1,2.2);
            }
            tray_transform() lightened_cartridge();
            attachment_points([5.1,168.9],5.6,1.85,tray_height);
            attachment_points([22,152],5.4,1.85,tray_height);
            alignment_posts(0,1.85,tray_height);
        }
        module_socket(2.88,8.68);
        module_socket(163.12,168.90);
        attachment_points([5.1,168.9,22,152],1.78,tray_height-6.8,tray_height+0.08);
        housing_tabs(0.22,15.20,18.25);
        for(x=[30,56,116,144],s=[-1,1]) scale([1,s,1])
            translate([x,21.0,-0.12]) linear_extrude(2.42)
                polygon([[-5.6,0],[5.6,0],[0,3.7]]);
        translate([87,-22.6,0.43]) rotate([180,0,0])
            linear_extrude(0.55) version_stamp(3.65);
    }
}

module housing_tabs(clearance,z0,z1) {
    for(x=[32,142],s=[-1,1]) scale([1,s,1])
        box(x-4.15-clearance,x+4.15+clearance,23.42-clearance,24.78+clearance,z0,z1);
}

module battery_lid() {
    union() {
        difference() {
            outline(2.25,case_length-2.25,49.5,tray_height,18.05);
            outlet(tray_height-0.1,18.2);
            housing_tabs(0.22,tray_height-0.1,18.2);
            attachment_points([5.1,168.9],2.24,tray_height-0.10,18.2);
            attachment_points([22,152],2.78,tray_height-0.10,18.2);
        }
        for(x=[6.1,167.4],y=[-12.55,12.55])
            box(x-0.85,x+0.85,y-0.72,y+0.72,12.87,tray_height+0.15);
        translate([86,-17,18.0]) linear_extrude(0.54) version_stamp(4.2);
    }
}

module upper_housing() {
    difference() {
        union() {
            difference() {
                outline(0,case_length,case_width,housing_bottom,housing_top);
                outline(2.45,case_length-2.45,case_width-4.9,housing_bottom-0.15,housing_top+0.15,1);
            }
            // The electronics shelf reuses the ESP32, regulator, and probe supports.
            board_tray(false);
            attachment_points([22,152],5.4,18.08,23.45);
            attachment_points([5.1,168.9],6.0,21.6,housing_top);
            // Tabs index the tray and leave room for the independent battery lid.
            housing_tabs(0,15.42,19.25);
        }
        outlet(housing_bottom-0.15,24.25);
        attachment_points([22,152],2.30,17.9,23.60);
        attachment_points([5.1,168.9],1.78,housing_top-6.3,housing_top+0.1);
        for(x=[126,148]) probe_cut(x,32.2);
        box(-0.1,2.65,-5.8,5.8,28.1,34.7);
        translate([87,-23.75,30]) rotate([90,0,0])
            linear_extrude(3.1) version_stamp(5.3);
    }
}

module electronics_lid() {
    difference() {
        union() {
            outline(0,case_length,case_width,housing_top,lid_top);
            difference() {
                outline(2.75,case_length-2.75,case_width-5.5,housing_top-0.88,housing_top+0.14,1);
                outline(4.35,case_length-4.35,case_width-8.7,housing_top-0.99,housing_top+0.31,1);
            }
            translate([87,0,lid_top-0.05]) linear_extrude(0.65) version_stamp(7);
        }
        attachment_points([5.1,168.9],6.55,housing_top-1.0,housing_top+0.02);
        attachment_points([5.1,168.9],2.26,housing_top-1.0,lid_top+0.10);
    }
}

module contact_modules() {
    translate([8.5,0,1.45]) wire_module(false,false);
    translate([163.3,0,1.45]) mirror([1,0,0]) wire_module(true,false);
}

module upward_wires() {
    for(side=[-1,1])
        tube([[wire_outlet_x,side*8.3,10.0],[wire_outlet_x,side*8.3,24.75],
              [164.6,side*12.5,25.8],[112,side*12.5,25.8],[108,side*4.5,26.5]],1.35);
}

if(piece==0) battery_tray();
if(piece==1) upper_housing();
if(piece==2) battery_lid();
if(piece==3) electronics_lid();
if(piece==4) contact_modules();
if(piece==5) tray_transform() batteries();
if(piece==6) upward_wires();
if(piece==7) {esp();regulator();sensor_space();}
if(piece==8) {battery_tray();contact_modules();battery_lid();upper_housing();electronics_lid();}
