modo = 0; // Compacta 0–19, Pocket 20–39. Modes 40–79 show design travel.
$fn = 48;
pocket = (modo >= 20 && modo < 40) || (modo >= 60 && modo < 80) || modo==82 || modo==83;
loaded = modo >= 40 && modo < 80;
part = modo % 20;
length = 174;
width = pocket ? 53 : 48;
lanes = 8.3;
cell_z = pocket ? 10.8 : 10.2;
cell_d = 14.8;
cell_length = 50.7;
spring_face = 8.5;
terminal_face = 163.3;
roof = 21.6;
tray_top = 23.35;
case_top = 43.6;
cassette_width = 39.1;
cell_stations = [36.55,87.25,137.95];
clip_root = 17.6;
clip_travel = .84;
spring_outer = 6.2;
latch_base = pocket ? 3.35 : 2.35;
latch_top = latch_base+1.2;
metal_z = cell_z;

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

module latch_screws(d,z0,z1) {
    for(y=[-13.35,13.35]) translate([5.75,y,z0]) cylinder(d=d,h=z1-z0);
}

// Feed the bridge across the cell axes from the service face. The chamfer
// opens at that face, then converges into the metal seat under the two springs.
module bridge_entry() {
    box(3.9,8.30,-15.25,15.25,latch_base-.12,latch_top+.17);
    box(5.45,7.72,-11.55,11.55,latch_top-.05,metal_z+1.4);
    hull() {
        box(4.35,8.2,-11.7,11.7,latch_top-.04,latch_top+.02);
        box(5.45,7.72,-11.55,11.55,latch_top+2.55,latch_top+2.65);
    }
    latch_screws(1.85,latch_top,latch_top+4.1);
}

module bridge_latch() {
    difference() {
        union() {
            box(4.03,8.13,-15.07,15.07,latch_base+.08,latch_top);
            hull() {
                box(5.68,7.48,-10.8,10.8,latch_top-.05,latch_top+1);
                box(5.96,7.10,-10.8,10.8,metal_z-.67,metal_z-.59);
            }
        }
        latch_screws(2.15,latch_base, latch_top+.12);
    }
}

// The two front recesses remain electrically isolated.
module contact_cuts(panel_top) {
    bridge_entry();
    box(163.5,168.65,-14.9,14.9,latch_base-.12,latch_top+.13);
    for(y=[-13.2,13.2]) translate([166.55,y,latch_top-.07])
        cylinder(d=1.85,h=4.4);
    for(y=[-lanes,lanes]) {
        axis_x(7.3,y,cell_z,6.8,1.3);
        box(7.65,spring_face+.06,y-1.15,y+1.15,latch_top-.12,cell_z+3.68);
        box(8.24,8.65,y-3.38,y+3.38,latch_base-.12,cell_z+3.68);
        axis_x(7.2,y,cell_z,2.05,1.45);
        box(163.24,164.41,y-2.55,y+2.55,latch_base-.12,cell_z+2.74);
        hull() {
            box(163.18,164.82,y-3.0,y+3.0,latch_base-.12,latch_base+.1);
            box(163.24,164.41,y-2.55,y+2.55,latch_base+2.1,latch_base+2.2);
        }
        box(164.15,167.55,y-1.60,y+1.60,latch_base-.12,panel_top+.1);
    }
}

module terminal_keeper() {
    difference() {
        union() {
            box(163.63,168.51,-14.75,14.75,latch_base+.05,latch_top);
            for(y=[-lanes,lanes]) hull() {
                box(163.68,164.15,y-2.1,y+2.1,latch_top-.05,latch_top+.3);
                box(163.68,164.15,y-1.75,y+1.75,cell_z-2.8,cell_z-2.65+(loaded?-.06:.1));
            }
        }
        for(y=[-13.2,13.2]) translate([166.55,y,latch_base-.1])
            cylinder(d=2.2,h=1.6);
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
            box(x-5,x+5,20.45,24.55,3.55,3.65);
            box(x-5,x+5,19.70,24.55,5.40,18.9);
            box(x-5,x+5,19.70,24.55,18.8,19.00);
        }
    for(x=[2.33,170.99],y=[-7.5,7.5])
        hull() {
            box(x+(x>50?.47:0),x+(x>50?1.75:.3),y-2,y+2,3.55,3.65);
            box(x,x+(x>50?1.75:.68),y-2,y+2,5.35,18.99);
        }
    for(x=[42,127],y=[-13,13])
        box(x-3,x+3,y-2.6,y+2.6,18.59,19.03);
}

module battery_frame() {
    difference() {
        union() {
            difference() {
                outline(0,length,width,2.35,roof);
                outline(2.5,length-2.5,width-5,2.2,18.95,1);
            }
            for(x=[18,length-18],side=[-1,1])
                translate([x,side*(width/2-(pocket?3.45:4.4)),2.35]) cylinder(d=6.4,h=16.8);
            for(x=[5.1,length-5.1],side=[-1,1])
                translate([x,side*(width/2-4.4),13]) cylinder(d=6.4,h=6.1);
            if(!pocket) {
                box(2.45,spring_face,-18.9,18.9,2.35,19.05);
                box(terminal_face,length-2.45,-18.9,18.9,2.35,19.05);
                for(side=[-1,1]) scale([1,side,1])
                    box(7.9,164.1,16.05,20.05,2.35,19.05);
                divider(8.3,163.5,2.35,19.05);
            }
            if(pocket) {
                box(4,8,17.25,20.6,7,19.05);
                cassette_guides();
            }
        }
        if(!pocket) {
            contact_cuts(roof);
            clip_pockets(2.35);
        }
        if(pocket) for(y=[-lanes,lanes])
            translate([166.15,y,18.6]) cylinder(d=3.15,h=3.2);
        screw_pattern(d=4.15,lo=2.2,hi=6.95);
        screw_pattern(true,4.15,16.95,roof+.15);
        // The side window leaves a stencil-connected revision number.
        translate([82,width/2-2,9.5]) rotate([90,0,180])
            linear_extrude(3.7) revision_mark();
    }
    if(!pocket) cell_clips(2.35,18.8);
}

// Separated strokes leave ties in the wall when used as a cutout.
module revision_mark() {
    horizontal = [[0,3],[0,0],[0,-3]];
    vertical = [[-1.55,1.5],[1.55,1.5],[-1.55,-1.5],[1.55,-1.5]];
    for(i=[0:2]) translate([(i-1)*4.6,0]) {
        if(i==2) {
            for(j=pocket?[0]:[0:2]) translate(horizontal[j])
                square([2.1,.72],center=true);
            for(j=pocket?[1,3]:[0,1,3])
                translate(vertical[j]) square([.72,2.02],center=true);
        } else for(j=[1,3]) translate(vertical[j])
            square([.72,2.02],center=true);
    }
}

module battery_cover() {
    difference() {
        union() {
            outline(0,length,width,-.8,2.35);
            if(pocket) for(x=[42,127],y=[-13,13])
                box(x-3,x+3,y-2.6,y+2.6,2.32,2.37);
        }
        screw_pattern(lo=-.9,hi=2.48);
    }
}

module board_holes(x0,x1,w,z) {
    for(x=[x0,x1],side=[-1,1])
        box(x-1.75,x+1.75,side*w/2-1,side*w/2+1,z,z+3.2);
}
module supports(x0,x1,w,z) {
    for(x=[x0,x1],side=[-1,1])
        box(x-2.7,x+2.7,side*w/2-1.2,side*w/2+1.2,tray_top-.1,z);
}

module board_tray() {
    difference() {
        union() {
            outline(2.84,length-2.84,width-5.7,roof,tray_top,1.5);
            supports(8,46,27,28.2);
            supports(70,102,20,25.2);
            supports(122,143,18,25.2);
            for(y=[-lanes,lanes]) box(155.5,158.5,y-.27,y+.27,tray_top-.02,tray_top+.45);
            box(156.73,157.27,lanes-1.5,lanes+1.5,tray_top-.02,tray_top+.45);
        }
        screw_pattern(true,3.55,roof-.1,tray_top+.15);
        board_holes(18,38,33,roof-.1);
        board_holes(77,95,25,roof-.1);
        board_holes(128,138,23,roof-.1);
        for(y=[-lanes,lanes]) translate([166.15,y,roof-.1])
            cylinder(d=3.35,h=2.1);
    }
}

module probe_cut(x,z) {
    translate([x,0,z]) rotate([90,0,0])
        linear_extrude(width+.4,center=true)
            union() {
                circle(d=10);
                polygon([[-3.54,-3.54],[3.54,-3.54],[0,-7.07]]);
            }
}

module electronics_cover() {
    difference() {
        union() {
            difference() {
                outline(0,length,width,roof,case_top);
                outline(2.45,length-2.45,width-4.9,roof-.1,case_top-2.4,1);
            }
            for(x=[5.1,length-5.1],side=[-1,1])
                translate([x,side*(width/2-4.4),tray_top])
                    cylinder(d=6.2,h=case_top-tray_top-.4);
        }
        screw_pattern(true,3.45,roof-.1,case_top+.15);
        for(x=[126,148]) probe_cut(x,32.2);
        box(-.1,2.65,-5.8,5.8,28.1,34.7);
    }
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
    for(side=[-1,1], i=[0:2])
        battery(terminal_face-(i+.5)*cell_length,side*lanes,side>0);
}

module tube(p,d) {
    for(i=[0:len(p)-2])
        hull() for(j=[i,i+1]) translate(p[j]) sphere(d=d,$fn=10);
}

module spring_bridge() {
    for(y=[-lanes,lanes]) {
        tube([for(i=[0:56]) let(t=i/56, a=90+t*1440,r=(spring_outer-2.8*t)/2)
            [spring_face+2.7*t,y+r*cos(a),cell_z+r*sin(a)]],.30);
        tube([[spring_face+.01,y,cell_z+spring_outer/2],[7.9,y,cell_z+spring_outer/2],
              [7.55,y,cell_z+.5],[6.5,y,cell_z]],.50);
    }
    tube([[6.5,-lanes,cell_z],[6.5,lanes,cell_z]],1.05);
}

module front_terminals() {
    for(y=[-lanes,lanes]) {
        box(163.3,164.30,y-2.45,y+2.45,cell_z-2.65,cell_z+2.65);
        box(164.3,164.48,y-.38,y+.38,cell_z,18.15);
    }
}

module contacts() {
    spring_bridge();
    front_terminals();
}

module esp() {
    box(2.75,54.55,-14.1,14.1,28.2,29.8);
    box(.1,7,-4.5,4.5,29.8,33.1);
    box(16,32,-8,8,29.8,33.1);
    for(y=[-10.5,10.5]) box(10,49,y-.75,y+.75,25.5,28.22);
}
module regulator() {
    box(64,107,-10.5,10.5,25.2,26.8);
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
if(part==0) battery_frame();
if(part==1) battery_cover();
if(part==2) board_tray();
if(part==3) electronics_cover();
if(part==4) cartridge();
if(part==5) cartridge_cover();
if(part==6) batteries();
if(part==7) contacts();
if(part==8) esp();
if(part==9) regulator();
if(part==10) sensor_space();
if(part==11) bridge_latch();
if(part==12) power_leads();
if(part==13) spring_bridge();
if(part==14) front_terminals();
if(part==15) difference() {
    battery_frame();
    box(18,155,-16,16,18.4,roof+.1);
}
if(part==16) difference() {
    cartridge();
    box(18,155,-16,16,17.95,18.6);
}
if(part==17) terminal_keeper();
if(part==18) power_leads([1]);
if(part==19) power_leads([-1]);
}

if(modo==80 || modo==82) intersection() {
    if(pocket) cartridge(); else battery_frame();
    box(27,46,-width,width,-1,22);
}
if(modo==81 || modo==83) intersection() {
    batteries();
    box(27,46,-21,21,-1,22);
}
