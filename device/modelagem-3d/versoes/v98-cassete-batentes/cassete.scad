use <../2026-12-15_195330-cassete-aa-2x2-ajuste-pressao-contatos/2026-12-15_195330-cassete-aa-2x2-ajuste-pressao-contatos.scad>
use <../2026-12-15_193906-cassete-aa-2x2-postes-rabo-de-andorinha/2026-12-15_193906-cassete-aa-2x2-postes-rabo-de-andorinha.scad>

modo = 0; // 0 base, 1 upper plate, 2 leg, 3 assembled
$fn = 48;

leg_length = 49.04;
leg_depth = 5.1;
center_x = 16.625;
base_height = 8.4;
plate_socket_height = 5.4;
plate_top = 58.98;
head_height = 1.73;
head_half = 4.09;
neck_half = 3.12;
shaft_half = 2.70;
track_end = .40;
track_entry = -4.8;
stop_end = 2.1;
detent_height = .62;
detent_x = 3.65;
detent_radius = .45;

module socket_cut(height) {
    extrude_toward_front(
        [[-4.08,height-2.18],[4.08,height-2.18],
         [3.02,height-.25],[3.02,height+.2],
         [-3.02,height+.2],[-3.02,height-.25]], track_end, track_end-track_entry+.2);
    for (side = [-1,1])
        translate([center_x + side*(detent_x-.11), track_end-leg_depth/2,
                   height-1.93+detent_height])
            sphere(r=.63, $fn=24);
}

module reinforced_clip(height) {
    hull() {
        translate([center_x-5.7,track_entry,.05])
            cube([11.4,stop_end-track_entry,.75]);
        translate([center_x-5.45,track_entry,height-.85])
            cube([10.9,stop_end-track_entry,.85]);
    }
}

module clips(height, upper=false) {
    if (upper)
        translate([-.3,33.1,0]) mirror([0,1,0]) on_both_edges() children();
    else
        on_both_edges() children();
}

module reinforced_ends(upper=false) {
    height = upper ? plate_socket_height : base_height;
    difference() {
        union() {
            children();
            difference() {
                clips(height, upper) reinforced_clip(height);
                for (x = upper ? [8.2,24.5] : [8.5,24.8],
                     y = upper ? [8.25,24.55] : [8.55,24.85])
                    translate([x,y,-.1]) cylinder(d=15.15,h=height+.2);
            }
        }
        clips(height, upper) socket_cut(height);
    }
}

module shaft_profile(length, head, neck) {
    polygon([
        [-head,0], [head,0],
        [neck,head_height], [shaft_half,head_height+2.5],
        [shaft_half,length-head_height-2.5], [neck,length-head_height],
        [head,length], [-head,length],
        [-neck,length-head_height], [-shaft_half,length-head_height-2.5],
        [-shaft_half,head_height+2.5], [-neck,head_height]
    ]);
}

module both_tips(length) {
    children();
    translate([0,length,0]) mirror([0,1,0]) children();
}

module rounded_relief() {
    hull() {
        translate([0,-1,-.1]) cylinder(r=.95,h=leg_depth+.2);
        translate([0,11.5,-.1]) cylinder(r=1.25,h=leg_depth+.2);
    }
}

module lead_in(head, neck) {
    slope = (neck-head)/head_height;
    for (side=[-1,1])
        scale([side,1,1])
            multmatrix([[1,slope,0,0],[0,1,0,0],[0,0,1,0],[0,0,0,1]])
                translate([0,head_height+.4,0])
                    rotate([90,0,0]) linear_extrude(head_height+.5)
                        polygon([[head-.60,-.1],[head+.4,-.1],
                                 [head+.4,leg_depth+.1],[head-.60,leg_depth+.1],
                                 [head+.04,leg_depth-.8],[head+.04,.8]]);
}

module leg(length=leg_length, fit_offset=0) {
    head = head_half + fit_offset;
    neck = neck_half + fit_offset;
    difference() {
        linear_extrude(leg_depth) shaft_profile(length, head, neck);
        both_tips(length) {
            rounded_relief();
            lead_in(head, neck);
        }
    }
    both_tips(length)
        for (side=[-1,1])
            translate([side*(detent_x+fit_offset),detent_height,leg_depth/2])
                sphere(r=detent_radius,$fn=24);
}

if (modo==0 || modo==3) reinforced_ends() base_with_contact_seats();
if (modo==1) reinforced_ends(true) upper_with_contact_seats();
if (modo==2) leg();
if (modo==3) {
    translate([.3,33.1,plate_top]) rotate([180,0,0])
        reinforced_ends(true) upper_with_contact_seats();
    on_both_edges()
        translate([center_x,track_end,base_height-1.93]) rotate([90,0,0]) leg();
}
