use <trama.scad>
use <vazados.scad>

modo = 0; // V137 Compacta. 0 chassis; 1 battery tray; 3 electronics lid.
$fn = 48;
pocket = false;
case_r = 3.3;
probe_x = [126,148];
probe_z = 32.2;
probe_d = 10;
loaded = modo==21;
snap_open = modo==91 || modo==111;
part = modo % 20;
length = 174;
width = pocket ? 53 : 48;
lanes = 8.3;
cell_z = pocket ? 10.8 : 10.2;
cell_d = 14.8;
cell_length = 50.7;
spring_face = 8.5;
terminal_face = 163.3;
battery_seam = 20.02;
lid_seam = 24.1;
roof = 21.6;
snap_lanes = [-18,18];
support_x = [7.35,length-7.35];
support_y = [-17,17];
support_d = 4.2;
support_height = .9;
seat_d = 4.7;
seat_depth = 1.0;
esp_length = 51.8;
esp_width = 28.2;
esp_front = 2.75;
esp_z = 28.2;
esp_ties = [13.4,45];
esp_anchor_y = 17.6;
reg_length = 43;
reg_width = 21;
reg_front = 64;
reg_z = 25.2;
reg_ties = [78,93.5];
reg_anchor_y = 13.4;
tie_slot = [4.4,1.6];
tray_top = 23.35;
case_top = 43.6;
cassette_width = 39.1;
cell_stations = [36.55,87.25,137.95];
clip_root = 17.6;
clip_travel = .84;
spring_outer = 6.2;
latch_base = pocket ? 3.35 : 2.35;
latch_top = latch_base+1.2;
wire_slot = .98;
wire_d = .30;
snap_travel = .68;
key_y0 = 11.95;
key_y1 = 13.13;
key_depth = latch_base+4.4;

module box(x0,x1,y0,y1,z0,z1) {
    translate([x0,y0,z0]) cube([x1-x0,y1-y0,z1-z0]);
}

module outline(x0,x1,w,lo,hi,r=2) {
    translate([(x0+x1)/2,0,lo]) linear_extrude(hi-lo)
        offset(r=r) square([x1-x0-2*r,w-2*r],center=true);
}

module axis_x(x,y,z,d,h) {
    translate([x,y,z]) rotate([0,90,0]) cylinder(d=d,h=h);
}

module screw_pattern(upper=false,d=3.4,lo=0,hi=44) {
    for(x=upper?[5.1,length-5.1]:[18,length-18], side=[-1,1])
        translate([x,side*(width/2-(pocket&&!upper?3.45:4.4)),lo]) cylinder(d=d,h=hi-lo);
}

// The battery-facing plane is local X=0. Keep the load on that plane.
module at_end(front=false) {
    translate([front?terminal_face:spring_face,0,0])
        scale([front?-1:1,1,1]) children();
}

module wire_only_cut(y) {
    box(-2.37,.12,y-wire_slot/2,y+wire_slot/2,latch_base-.14,cell_z-1.65);
    hull() {
        box(-2.37,.12,y-.79,y+.79,latch_base-.13,latch_base+.03);
        box(-2.37,.12,y-wire_slot/2,y+wire_slot/2,latch_base+1.75,latch_base+1.85);
    }
}

module keyways() {
    for(front=[false,true]) at_end(front)
        for(side=[-1,1]) scale([1,side,1])
            box(-4.12,-2.70,key_y0-.22,key_y1+.22,latch_base+3.85,roof+.2);
}

module locking_keys(z_top=roof+.1) {
    for(front=[false,true]) at_end(front)
        for(side=[-1,1]) scale([1,side,1]) hull() {
            box(-3.89,-2.94,key_y0,key_y1,key_depth+.85,z_top);
            box(-3.68,-3.05,key_y0+.16,key_y1-.16,key_depth,key_depth+.92);
        }
}

module contact_cuts(panel_top) {
    for(front=[false,true]) at_end(front) {
        // A rear-side chase keeps the coil and spiral seats solid.
        box(-4.56,-.68,-15.15,15.15,latch_base-.12,latch_top+.14);
        box(-3.29,-2.14,-10.35,10.35,latch_top-.04,cell_z-1.56);
        for(y=[-lanes,lanes]) {
            wire_only_cut(y);
            box(front?-3.68:-2.85,-1.98,y-.85,y+.85,latch_top-.10,front?panel_top+.1:cell_z-.96);
        }
        for(side=[-1,1]) scale([1,side,1]) {
            box(-4.32,-2.61,11.80,14.48,latch_top-.02,latch_base+8.44);
            box(-4.32,-2.61,14.08,15.42,latch_base+5.67,latch_base+7.69);
        }
    }
    keyways();
}

// A relieved finger clicks into its shoulder. The electronics key occupies
// the space the finger needs to bend inward on release.
module cap_finger() {
    profile=[[13.25,1.08],[13.26,7.92],[13.62,8.15],[14.06,7.9],
             [14.94,7.22],[15.04,6.12],[14.10,5.76],[14.10,1.08]];
    translate([-4.07,0,latch_base]) rotate([90,0,90])
        linear_extrude(1.23)
            polygon([for(p=profile) [p.x-(snap_open?snap_travel*max(0,min(1,(p.y-1.08)/4.68)):0),p.y]]);
}

module keeper(front=false) {
    at_end(front) {
        box(-4.37,-.92,-14.98,14.98,latch_base+.08,latch_top);
        for(side=[-1,1]) scale([1,side,1]) cap_finger();
        // Keep the insulated wire in its chase. The metal loads the seat.
        box(-2.93,-2.46,-10.25,10.25,latch_top-.06,cell_z-3.14);
    }
}

module divider(x0,x1,z0,z1) {
    difference() {
        box(x0,x1,-.80,.80,z0,z1);
        for(x=[59,114]) translate([x,0,z0-.2])
            rotate([90,0,0]) cylinder(d=14,h=4,center=true);
    }
}

// The wall behind each spring leaf carries the load after the controlled travel.
module clip_pockets(bottom) {
    for(x=cell_stations,side=[-1,1]) scale([1,side,1])
        box(x-6.7,x+6.7,15.98,18.67,bottom-.1,clip_root);
}

function clip_y(y,z) = y+(loaded ? clip_travel*max(0,min(1,(clip_root-z)/9)) : 0);

module cell_clips(bottom,ceiling) {
    profile = [[16.45,bottom+.65],[15.05,8.60],[15.00,9.50],[15.54,11.0],
               [16.04,15.7],[16.04,ceiling],[17.48,ceiling],[17.48,8.0],[16.94,bottom+.65]];
    for(x=cell_stations,side=[-1,1]) scale([1,side,1])
        translate([x-5.45,0,0]) rotate([90,0,90])
            linear_extrude(10.9)
                offset(r=.25) offset(delta=-.25)
                    polygon([for(p=profile) [clip_y(p.x,p.y),p.y]]);
}

// Four short guides limit transverse play without a long friction fit.
module cassette_guides() {
    for(x=[28,139],side=[-1,1]) scale([1,side,1])
        hull() {
            box(x-5,x+5,20.45,width/2-1.22,3.55,3.65);
            box(x-5,x+5,19.70,width/2-1.22,5.40,18.9);
            box(x-5,x+5,19.70,width/2-1.22,18.8,20.11);
        }
    for(x=[2.33,170.99],y=[-7.5,7.5])
        hull() {
            box(x+(x>50?.47:0),x+(x>50?1.75:.3),y-2,y+2,3.55,3.65);
            box(x,x+(x>50?1.75:.68),y-2,y+2,5.35,20.12);
        }
    for(x=[42,127],y=[-13,13])
        box(x-3,x+3,y-2.6,y+2.6,18.59,20.14);
}

module end_pair() {
    children();
    translate([length,0,0]) mirror([1,0,0]) children();
}

module snap_openings(seam,direction) {
    end_pair() for(y=snap_lanes) {
        translate([0,y,seam]) scale([1,1,direction]) {
            box(-.15,2.7,-2.65,2.65,2.8,5.95);
            box(1.90,5.05,-2.9,2.9,-.11,6.55);
        }
    }
}

module case_snaps(seam,direction) {
    end_pair() for(y=snap_lanes) translate([0,y,seam]) scale([1,1,direction]) {
        hull() {
            box(1.15,3.25,-2.22,2.22,-.68,-.54);
            box(2.12,3.25,-2.22,2.22,-.18,-.10);
        }
        box(2.12,3.25,-2.22,2.22,-.14,5.32);
        hull() {
            box(2.12,2.32,-2.12,2.12,2.98,3.10);
            box(1.05,2.27,-2.12,2.12,3.1,3.65);
            box(2.12,2.32,-2.12,2.12,5.15,5.36);
        }
    }
}

module corner_supports(face) {
    for(x=support_x,y=support_y) translate([x,y,face-support_height]) {
        cylinder(d1=support_d-.55,d2=support_d,h=.30);
        translate([0,0,.28]) cylinder(d=support_d,h=support_height-.12);
    }
}

module support_seats() {
    for(x=support_x,y=support_y) translate([x,y,battery_seam-seat_depth])
        cylinder(d=seat_d,h=seat_depth+.10);
}

module battery_tray() {
    difference() {
        union() {
            difference() {
                outline(0,length,width,.62,battery_seam,case_r);
                outline(1.85,length-1.85,width-3.70,2.35,battery_seam+.12,1);
                dense_roof(4.5,169.5,-21,21,.50,2.48,[],
                    [[6,168,-.8,.8],[6,168,16,19.8],[6,168,-19.8,-16],
                     [4,9,-18.9,18.9],[163,170,-18.9,18.9]]);
            }
            box(2.45,spring_face,-18.9,18.9,2.30,battery_seam);
            box(terminal_face,length-2.45,-18.9,18.9,2.30,battery_seam);
            for(side=[-1,1]) scale([1,side,1]) {
                box(7.9,164.1,16.05,18.45,16.55,battery_seam);
                for(x=cell_stations) {
                    box(x-8.5,x+8.5,16.05,19.72,2.30,battery_seam);
                    box(x-7,x+7,19.65,22.25,17.6,battery_seam);
                }
                box(7.95,14,16.05,18.45,2.30,battery_seam);
                box(157,164.1,16.05,18.45,2.30,battery_seam);
            }
            divider(8.3,163.5,2.30,battery_seam);
        }
        contact_cuts(battery_seam);
        clip_pockets(2.35);
        for(x=cell_stations,side=[-1,1]) scale([1,side,1])
            box(x-8.05,x+8.05,18.85,20.0,3.0,16.9);
        snap_openings(battery_seam,-1);
        support_seats();
        for(x=concat(esp_ties,reg_ties))
            box(x-2.45,x+2.45,-1.12,1.12,battery_seam-1.30,battery_seam+.12);
        for(x=esp_ties,side=[-1,1]) scale([1,side,1])
            box(x-2.55,x+2.55,14.75,19.0,battery_seam-1.30,battery_seam+.12);
        for(side=[-1,1]) scale([1,side,1])
            dense_side(6,168,width/2-1.91,width/2+.12,3.9,19.5,[],[[73,91,5,14.3]]);
        for(x=[-.2,length-2.1])
            dense_end(x,x+2.3,-20.5,20.5,4.2,19.5,[],
                [for(y=snap_lanes) [y-2.7,y+2.7,13.9,18]]);
        translate([82,width/2-2,9.5]) rotate([90,0,180])
            linear_extrude(3.7) revision_mark();
    }
    cell_clips(2.35,18.8);
    translate([82,-width/2+.06,9.5]) rotate([90,0,0])
        linear_extrude(.63) revision_mark();
}

// Separated strokes leave ties in the wall when used as a cutout.
module revision_mark() {
    h=[[0,3],[0,0],[0,-3]];
    v=[[-1.55,1.5],[1.55,1.5],[-1.55,-1.5],[1.55,-1.5]];
    for(i=[0:2]) translate([(i-1)*4.6,0]) {
        digit=[1,3,7][i];
        for(j=digit==1?[]:digit==7?[0]:[0:2])
            translate(h[j]) square([2.1,.72],center=true);
        for(j=digit==3?[1,3]:digit==2?[1,2]:[1,3])
            translate(v[j]) square([.72,2.02],center=true);
    }
}

module wire_passage() {
    for(y=[-lanes,lanes])
        hull() for(x=[164.75,168.25])
            translate([x,y,battery_seam-.2])
                cylinder(d=3.4,h=lid_seam-battery_seam+.5);
}

module chassis() {
    difference() {
        union() {
            difference() {
                outline(0,length,width,battery_seam,lid_seam,case_r);
                outline(1.85,length-1.85,width-3.7,roof-.05,lid_seam+.12,1);
            }
            board_tray(vents=false);
            corner_supports(battery_seam);
            case_snaps(battery_seam,-1);
            case_snaps(lid_seam,1);
        }
        wire_passage();
        anchor_slots(esp_ties,esp_anchor_y);
        anchor_slots(reg_ties,reg_anchor_y);
        panel_openings(22,152,-7.9,7.9,battery_seam-.15,tray_top+.15,7);
        translate([82,width/2-2,22.93]) rotate([90,0,180])
            linear_extrude(3.7) scale([.58,.28]) revision_mark();
    }
}

module board_holes(x0,x1,w,z) {
    for(x=[x0,x1],side=[-1,1])
        box(x-1.75,x+1.75,side*w/2-1,side*w/2+1,z,z+3.2);
}
module anchor_pads(xs,y) {
    for(x=xs,side=[-1,1]) scale([1,side,1])
        hull() {
            box(x-3.5,x+3.5,y-2.0,y+2.0,tray_top-.12,tray_top+.10);
            box(x-3.1,x+3.1,y-1.75,y+1.75,tray_top+.75,tray_top+.85);
        }
}

module anchor_slots(xs,y) {
    for(x=xs,side=[-1,1]) scale([1,side,1])
        hull() {
            box(x-tie_slot.x/2,x+tie_slot.x/2,y-tie_slot.y/2,y+tie_slot.y/2,
                battery_seam-.16,tray_top+.50);
            box(x-2.48,x+2.48,y-1.05,y+1.05,tray_top+.80,tray_top+1.02);
        }
}

module board_guides(x0,l,w,z,xpads) {
    for(side=[-1,1]) scale([1,side,1]) {
        for(x=xpads)
            box(x-2.3,x+2.3,w/2+.26,w/2+1.42,tray_top-.10,z+1.05);
        box(max(1.92,x0-1.30),x0-.32,w/2-2.55,w/2-1.45,tray_top-.10,z+.98);
        if(x0<4) box(1.55,2.42,w/2-2.55,w/2-1.45,tray_top-.25,lid_seam-.12);
        box(x0+l+.32,x0+l+1.30,w/2-2.55,w/2-1.45,tray_top-.10,z+.98);
    }
}

module supports(x0,x1,w,z) {
    for(x=[x0,x1],side=[-1,1])
        box(x-2.7,x+2.7,side*w/2-1.2,side*w/2+1.2,tray_top-.1,z);
}

module board_tray(lock=true,vents=true) {
    difference() {
        union() {
            outline(2.84,length-2.84,width-5.7,roof,tray_top,1.5);
            if(lock) locking_keys(roof+.30);
            supports(8,46,27,esp_z);
            board_guides(esp_front,esp_length,esp_width,esp_z,[8,46]);
            anchor_pads(esp_ties,esp_anchor_y);
            supports(70,102,20,reg_z);
            board_guides(reg_front,reg_length,reg_width,reg_z,[70,102]);
            anchor_pads(reg_ties,reg_anchor_y);
            supports(122,143,18,25.2);
            for(y=[-lanes,lanes]) box(155.5,158.5,y-.27,y+.27,tray_top-.02,tray_top+.45);
            box(156.73,157.27,lanes-1.5,lanes+1.5,tray_top-.02,tray_top+.45);
        }
        if(vents) panel_openings(14,153,-8.1,8.1,roof-.12,tray_top+.12,6);
        board_holes(128,138,23,roof-.1);
        for(y=[-lanes,lanes]) translate([166.15,y,roof-.1])
            cylinder(d=3.35,h=2.1);
    }
}

module circuit_lock() {
    locking_keys();
}

module side_locks() {
    locking_keys(24.45);
    for(front=[false,true]) at_end(front)
        hull() for(y=[-12.55,width/2+1.48])
            translate([-3.42,y,24.29]) cylinder(d=2.60,h=.99);
}

module probe_cut(x) {
    translate([x,0,probe_z]) rotate([90,0,0])
        cylinder(d=probe_d,h=width+.4,center=true,$fn=64);
}

module sensor_digit(d) {
    segments = d==1 ? [1,2] : d==2 ? [0,1,6,4,3] :
               d==3 ? [0,1,6,2,3] : [5,6,1,2];
    positions = [[0,1.45],[.75,.75],[.75,-.75],[0,-1.45],
                 [-.75,-.75],[-.75,.75],[0,0]];
    for(i=segments) translate(positions[i])
        square(i==0 || i==3 || i==6 ? [1.85,.42] : [.42,1.5],center=true);
}

module electronics_cover() {
    difference() {
        union() {
            difference() {
                union() {
                    outline(0,length,width,lid_seam,case_top-.82,case_r);
                    hull() {
                        outline(0,length,width,case_top-.88,case_top-.80,case_r);
                        outline(.82,length-.82,width-1.64,case_top-.08,case_top,case_r-.82);
                    }
                }
                outline(1.8,length-1.8,width-3.6,lid_seam-.1,case_top-1.58,1);
            }
            corner_supports(case_top-1.58);
        }
        snap_openings(lid_seam,1);
        for(x=probe_x) probe_cut(x);
        dense_roof(4.5,169.5,-21,21,case_top-1.64,case_top+.1,
            concat([[5.1,-19.6,4],[5.1,19.6,4],[168.9,-19.6,4],[168.9,19.6,4]],
                [for(x=support_x,y=support_y) [x,y,support_d/2]]));
        for(side=[-1,1]) scale([1,side,1]) {
            dense_side(6,168,width/2-1.86,width/2+.11,24.9,42.0,
                [for(x=probe_x) [x,probe_z,6.35]],[[73,91,29,37.5],[120,132,37.8,41.5],[142,154,37.8,41.5]]);
        }
        dense_end(-.2,2.02,-20.5,20.5,24.9,42.0,[],concat([[-7.5,7.5,26.6,36.2]],[for(y=snap_lanes) [y-2.7,y+2.7,26.8,30.1]]));
        dense_end(length-2.02,length+.2,-20.5,20.5,24.9,42.0,[],
            [for(y=snap_lanes) [y-2.7,y+2.7,26.8,30.1]]);
        box(-.1,2.65,-5.8,5.8,28.1,34.7);
    }
    for(side=[-1,1], i=[0:1])
        translate([probe_x[i],side*(width/2+.44),39.5])
            rotate([90,0,side>0?0:180])
                linear_extrude(.58)
                    sensor_digit(side>0?i+1:i+3);
    translate([82,width/2-.06,33.4]) rotate([90,0,180])
        linear_extrude(.72) revision_mark();
}

module cartridge() {
    difference() {
        union() {
            difference() {
                outline(3.15,170.85,cassette_width,3.35,18.5,1.3);
                box(spring_face,terminal_face,-16.05,16.05,3.2,18.23);
            }
            divider(8.35,163.45,3.35,18.30);
        }
        contact_cuts(18.5);
        for(side=[-1,1]) scale([1,side,1]) {
            panel_openings(19,154,2.0,10.6,18.17,18.64,5);
            for(window=[[46,77],[98,127]])
                side_openings(window[0],window[1],16.0,19.7,6.2,14.45,2);
        }
        clip_pockets(3.35);
        for(side=[-1,1]) scale([1,side,1])
            box(12.8,161.2,18.43,19.20,3.22,4.58);
        for(x=[3,165.9],side=[-1,1]) scale([1,side,1])
            box(x,x+5.2,18.52,19.8,3.22,18.6);
        box(3.05,8.25,16.8,20,3.24,18.6);
        for(x=[5.3,168.75],y=[-16.3,16.3]) translate([x,y,3.24])
            cylinder(d=1.8,h=5.1);
    }
    cell_clips(3.35,18.41);
}

module cartridge_cover() {
    difference() {
        union() {
            outline(3.15,170.85,cassette_width,2.38,3.35,1.3);
            for(side=[-1,1]) scale([1,side,1])
                box(13,161,18.55,19.08,3.25,4.45);
        }
        box(3.05,8.25,16.8,20,2.25,3.45);
        for(x=[3,165.9],side=[-1,1]) scale([1,side,1])
            box(x,x+5.2,18.52,19.8,2.28,4.5);
        for(side=[-1,1]) scale([1,side,1])
            panel_openings(20,154,2.5,12.1,2.25,3.47,5);
        for(x=[5.3,168.75],y=[-16.3,16.3]) translate([x,y,2.2])
            cylinder(d=2.2,h=1.3);
    }
}

module battery(x,y,positive_right) {
    translate([x,y,cell_z]) scale([positive_right?1:-1,1,1]) {
        axis_x(-cell_length/2,0,0,cell_d,cell_length-1);
        axis_x(cell_length/2-1.03,0,0,5.2,1.03);
    }
}

module batteries() {
    for(s=[-1,1],i=[0:2])
        battery(terminal_face-(i+.5)*cell_length-(s>0?.30:2.40),s*lanes,s>0);
}

module tube(p,d) {
    for(i=[0:len(p)-2])
        hull() for(j=[i,i+1]) translate(p[j]) sphere(d=d,$fn=10);
}

module contact_head(y,cone=false) {
    if(cone)
        tube([for(i=[0:80]) let(t=i/80,a=-90+t*1440,r=3.10-1.72*t)
            [.15+2.10*t,y+r*cos(a),cell_z+r*sin(a)]],wire_d);
    else
        tube([for(i=[0:48]) let(t=i/48,a=-90-t*360,r=2.10-1.28*t)
            [.15,y+r*cos(a),cell_z+r*sin(a)]],wire_d);
}

module contact_tail(y,cone=false) {
    r=cone?3.10:2.10;
    tube([[.15,y,cell_z-r],[-1.06,y,cell_z-r],
          [-2.64,y,cell_z-2.53]],wire_d);
}

module spring_bridge() {
    at_end() {
        for(side=[-1,1]) {
            contact_head(side*lanes,side>0);
            contact_tail(side*lanes,side>0);
        }
        tube([[-2.64,-lanes,cell_z-2.53],[-2.64,lanes,cell_z-2.53]],.78);
    }
}

module front_terminals() {
    at_end(true) for(side=[-1,1]) {
        contact_head(side*lanes,side<0);
        contact_tail(side*lanes,side<0);
        tube([[-2.64,side*lanes,cell_z-2.53],[-2.52,side*lanes,cell_z-1.45],
              [-2.52,side*lanes,18.42]],.65);
    }
}

module contacts() {
    spring_bridge();
    front_terminals();
}

module esp() {
    box(esp_front,esp_front+esp_length,-esp_width/2,esp_width/2,esp_z,29.8);
    box(.1,7,-4.5,4.5,29.8,33.1);
    box(16,32,-8,8,29.8,33.1);
    for(y=[-10.5,10.5]) box(10,49,y-.75,y+.75,25.5,28.22);
}
module regulator() {
    box(reg_front,reg_front+reg_length,-reg_width/2,reg_width/2,reg_z,26.8);
    for(x=[71,100]) translate([x,0,26.78]) cylinder(d=8,h=11);
    box(81,91,-5,5,26.78,36.8);
}
module sensor_space() {
    box(119,146,-9.6,9.6,25.2,33.2);
    for(x=[126,148],s=[-1,1])
        tube([[x,s*(width/2+.25),32.2],[x,s*11,32.2],[x-2,s*9.6,29.5]],3.5);
}

module power_leads(sides=[-1,1]) {
    for(s=sides)
        tube([[166.15,s*lanes,pocket?18.35:17.7],
              [166.15,s*lanes,24.65],
              [165,s*15,25.1],[112,s*15,25.1],[108,s*5,26.4]],1.35);
}

if(modo<80) {
if(part==0) chassis();
if(part==1) battery_tray();
if(part==2) board_tray();
if(part==3) electronics_cover();
if(part==4) cartridge();
if(part==5) cartridge_cover();
if(part==6) batteries();
if(part==7) contacts();
if(part==8) esp();
if(part==9) regulator();
if(part==10) sensor_space();
if(part==11) keeper();
if(part==12) power_leads();
if(part==13) spring_bridge();
if(part==14) front_terminals();
if(part==15) difference() {
    battery_tray();
    box(18,155,-16,16,18.4,roof+.1);
}
if(part==16) difference() {
    cartridge();
    box(18,155,-16,16,17.95,18.6);
}
if(part==17) keeper(true);
if(part==18) power_leads([1]);
if(part==19) power_leads([-1]);
}

if(modo==80 || modo==100) circuit_lock();
if(modo==81 || modo==101) intersection() {
    if(pocket) cartridge(); else battery_tray();
    box(0,17,-17,17,-1,24);
}
if(modo==82 || modo==102) intersection() {
    if(pocket) cartridge(); else battery_tray();
    box(154,174,-17,17,-1,24);
}
if(modo==91 || modo==111) keeper();
if(modo==92 || modo==112) locking_keys();
if(modo==93 || modo==113) board_tray(false);
if(modo==94 || modo==114) side_locks();
if(modo==95 || modo==115) {
    keeper();
    keeper(true);
}

if(modo==128) corner_supports(battery_seam);
if(modo==129) corner_supports(case_top-1.58);

if(modo==130)
    for(x=esp_ties,y=[-esp_anchor_y,esp_anchor_y])
        box(x-1.8,x+1.8,y-.44,y+.44,battery_seam-1.12,tray_top+1.15);
if(modo==131)
    for(x=reg_ties,y=[-reg_anchor_y,reg_anchor_y])
        box(x-1.8,x+1.8,y-.44,y+.44,battery_seam-1.12,tray_top+1.15);
