// Extract the v46 and v62-compacta reference STL folders beside this file.
// Modes 0/1: guide mounted/printable, 2: wire gauges, 3: shell.
// Modes 4/5: terminal plate mounted/printable, 6/7: battery roof mounted/printable.
modo = 0;
$fn = 48;

frame_start = 8;
frame_end = 59.8;
frame_width = 3.6;
cell_x = [20.2, 36.1];
cell_z = [10.15, 28.75];
wire_offset = 6.08;
face_y = [8.84, 59.16];
side_x = [10.65, 45.65];
rail_x = [14,42];
rail_bottom = 2.4;
rail_top = 35.85;
wall_start = 64.3;
wall_end = 67.8;

module cell_bore(x,z,first,length,diameter) {
    translate([x,first,z]) rotate([-90,0,0]) cylinder(d=diameter,h=length);
}

module groove_sweep(diameter, clearance=0) {
    for (column=[0,1], z=cell_z) {
        x=cell_x[column] + (column==0 ? -wire_offset : wire_offset);
        for (end=[0,1]) {
            center_y=face_y[end];
            center_z=z+wire_offset;
            y0=end==0 ? frame_start : frame_end-frame_width;
            cell_bore(x,center_z,y0-clearance,frame_width+2*clearance,diameter);
            hull() {
                translate([x,center_y,center_z]) sphere(d=diameter);
                translate([side_x[column],center_y,center_z]) sphere(d=diameter);
            }
        }
    }
}

module middle_cradles() {
    for(y=[24,40]) difference() {
        translate([11.45,y,15.2]) cube([33.4,4.2,8.6]);
        for(x=cell_x,z=cell_z) cell_bore(x,z,y-.1,4.4,15.2);
    }
}

module guide() {
    difference() {
        union() {
            // Undo the placement and rotation in the original print tray.
            translate([44.9,-67,-168.2]) rotate([0,-90,0])
                import("v46/guia.stl",convexity=10);
            middle_cradles();
        }
        groove_sweep(2.6,.12);
        for(y=[24,40],x=[10.83,45.47]) cell_bore(x,19.35,y-.1,4.4,2.6);
    }
}

module dovetail(x, first_z, last_z, pocket=false) {
    outline = pocket
        ? [[-1.96,63.28],[1.96,63.28],[3.2,65.59],[3.2,66.27],[-3.2,66.27],[-3.2,65.59]]
        : [[-1.65,63.45],[1.65,63.45],[2.95,65.7],[2.95,66.02],[-2.95,66.02],[-2.95,65.7]];
    translate([x,0,first_z]) linear_extrude(last_z-first_z) polygon(outline);
}

module terminal_wall() {
    difference() {
        union() {
            translate([8.3,wall_start,2.15]) cube([41,wall_end-wall_start,34.7]);
            for(x=rail_x) translate([x-4.55,63.85,2.15]) cube([9.1,4.55,34.7]);
        }
        // Preserve the pass-through windows in the original partition.
        for(x=[4.6,46.1]) translate([x,63.36,26]) cube([5.5,5.08,5]);
        for(z=cell_z) translate([8.29,63.26,z-1.3]) cube([41.03,1.05,2.6]);
    }
}

module shell() {
    difference() {
        union() {
            import("v62-compacta/carcaca.stl",convexity=10);
            terminal_wall();
        }
        for(x=rail_x) {
            dovetail(x,2.18,40.1,true);
            hull() {
                dovetail(x,36.12,36.14,true);
                translate([x,65,40.1]) cube([7.25,3.5,.12],center=true);
            }
        }
    }
}

module plate() {
    union() {
        translate([-159.2,63.6,-184.6]) rotate([90,0,0])
            import("v46/placa-traseira.stl",convexity=10);
        for(x=rail_x) for(segment=[[rail_bottom,8.75],[11.55,27.35],[30.15,rail_top]])
            dovetail(x,segment[0],segment[1]);
    }
}

module roof() {
    union() {
        translate([0,66.77,42.2]) rotate([180,0,0])
            import("v62-compacta/tampa-aa.stl",convexity=10);
        for(x=rail_x) hull() {
            translate([x-2.25,61.35,36.05]) cube([4.5,1.75,.35]);
            translate([x-2.75,60.9,39.97]) cube([5.5,2.35,.35]);
        }
    }
}

if(modo==0) guide();
if(modo==1) translate([-1.8,-frame_start,44.9]) rotate([0,90,0]) guide();
if(modo==2) groove_sweep(2);
if(modo==3) shell();
if(modo==4) plate();
if(modo==5) translate([-10.8,-58.87,-rail_bottom]) plate();
if(modo==6) roof();
if(modo==7) translate([0,66.77,42.2]) rotate([180,0,0]) roof();
