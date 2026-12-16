modo = 0; // 0: jig A, 1: cover as printed, 2: reference wire, 3: seated cover
$fn = 64;

base_height = 2.5;
base_half_width = 18;
base_corner_radius = 4;
edge = -13;
contact_spacing = 16;
x_negative = -contact_spacing/2;
x_positive = contact_spacing/2;
negative_rise = 9.0;
negative_height = negative_rise + .45;
positive_outer_radius = 5.95;
positive_inner_radius = .30;
positive_turns = 4;
positive_groove_radius = .35;
positive_thread_diameter = 2;
entry = .45;
wire_groove = .48;
bridge_y = -4.8;
bend = 1.2;
negative_wire_offset = .19;
lead_length = -bridge_y-bend;
thread_hole_diameter = 2;
cover_gap = .20;
cover_height = 1.6;
cover_pin_y = 8.2;
anchor_x = -4.15;
anchor_y = -2.20;
anchor_radius = .24;
anchor_bottom = .70;
anchor_entry = base_height-.12;

function taper(base, tip, height, z) = (base + (tip-base)*z/height)/2;
function winding(t, center, base, tip, height, rise, turns, direction, phase) =
    let(z=entry+t*rise, r=taper(base,tip,height,z)+negative_wire_offset,
        angle=phase+direction*t*turns*360)
    [center+r*cos(angle), r*sin(angle), base_height+z];

function negative(t) = winding(t,x_negative,8.4,4.2,negative_height,negative_rise,4,1,0);
function positive(t) =
    let(ease=.015, travel=(t<ease ? t*t/(2*ease) : t-ease/2)/(1-ease/2),
        radius=positive_outer_radius+(positive_inner_radius-positive_outer_radius)*travel,
        angle=180-t*positive_turns*360)
    [x_positive+radius*cos(angle),radius*sin(angle),base_height-.12];
function lead(x,y,height) =
    let(t=max(0,min(1,(y-bridge_y-bend)/(-bridge_y-bend))))
    [x,y,base_height-.12+(height+.12)*t*t*(3-2*t)];
function corner(x,side,a) =
    [x+side*bend*(1-cos(a)),bridge_y+bend*(1-sin(a)),base_height-.12];

module capsule(a,b,r) {
    hull() for (point=[a,b]) translate(point) sphere(r=r,$fn=12);
}

module through_slot(x) {
    for (face=[0,1])
        translate([0,0,face*base_height]) scale([1,1,1-2*face])
            hull() for (y=[edge-2,-3.7])
                translate([x,y,-.05]) cylinder(d1=3.4,d2=1.6,h=.82);
    hull() for (y=[edge-2,-3.7])
        translate([x,y,-.1]) cylinder(d=1.6,h=base_height+.2);
    hull() for (y=[edge-.6,edge+2])
        translate([x,y,-.1]) cylinder(d=y<edge?4.5:1.6,h=base_height+.2);
}

function anchor_path() = concat(
    [negative(0), [-3.84,-.90,2.78],
     [anchor_x,anchor_y+.65,anchor_entry],
     [anchor_x,anchor_y+anchor_radius,anchor_entry],
     [anchor_x,anchor_y+anchor_radius,anchor_bottom+anchor_radius]],
    [for (a=[15:15:180])
        [anchor_x,anchor_y+anchor_radius*cos(a),anchor_bottom+anchor_radius*(1-sin(a))]],
    [[anchor_x,anchor_y-anchor_radius,anchor_entry],
     [anchor_x,anchor_y-.69,anchor_entry],
     [negative(0)[0],bridge_y+bend,anchor_entry]]);

module trace(points,r) {
    for (i=[0:len(points)-2]) capsule(points[i],points[i+1],r);
}

module anchor_pocket() {
    trace(anchor_path(),.31);
    // A straight opening lets the loop lift out without being pulled sideways.
    hull() for (dy=[-anchor_radius,anchor_radius])
        translate([anchor_x,anchor_y+dy,anchor_bottom+anchor_radius])
            cylinder(d=.62,h=base_height-anchor_bottom+.4);
    for (i=[0:1]) hull() for (p=[anchor_path()[i],anchor_path()[i+1]])
        translate([p.x,p.y,p.z-.26])
            cylinder(r=.31,h=base_height+1.4-p.z);
    hull() for (dy=[-.35,.35])
        translate([anchor_x,anchor_y+dy,base_height-.28])
            cylinder(d1=.68,d2=1.40,h=.33);
}

function cover_pins() = [-cover_pin_y,cover_pin_y];

module cover_profile() {
    hull() {
        circle(r=6.55);
        for (y=cover_pins()) translate([0,y]) circle(r=2.25);
    }
}

module hold_down() {
    difference() {
        union() {
            translate([0,0,cover_gap]) linear_extrude(cover_height) cover_profile();
            for (y=cover_pins()) translate([0,y,0]) {
                cylinder(d=4.4,h=cover_gap+.08);
                translate([0,0,-1.15]) cylinder(d=2.25,h=1.23);
                translate([0,0,-1.65]) cylinder(d1=1.55,d2=2.25,h=.51);
            }
        }
        translate([0,0,-.1]) cylinder(d=2.25,h=cover_height+cover_gap+.2);
        for (a=[0:90:270]) rotate([0,0,a])
            translate([0,0,cover_gap-.1]) linear_extrude(cover_height+.2)
                offset(r=.35) offset(delta=-.35)
                    polygon(concat(
                        [for (b=[14:4:78]) [5.65*cos(b),5.65*sin(b)]],
                        [for (b=[78:-4:14]) [1.52*cos(b),1.52*sin(b)]]));
    }
}

module cover_sockets() {
    for (y=cover_pins()) translate([x_positive,y,0]) {
        translate([0,0,.55]) cylinder(d=2.85,h=base_height);
        translate([0,0,base_height-.37]) cylinder(d1=2.85,d2=3.35,h=.42);
    }
}

module reference_wire() {
    r=.15;
    trace([for (i=[160:-1:0]) negative(i/160)],r);
    trace(anchor_path(),r);
    trace(concat(
        [for (a=[0:10:90]) corner(negative(0)[0],1,a)],
        [for (a=[90:-10:0]) corner(positive(0)[0],-1,a)],
        [for (j=[0:10]) lead(positive(0)[0],-lead_length*(1-j/10),-.12)],
        [for (i=[0:200]) positive(i/200)]),r);
}

module wire_recesses(front) {
    negative_x = negative(0)[0];
    positive_x = positive(0)[0];
    for (pair=[[negative_x,1,entry],[positive_x,-1,-.12]]) {
        x=pair[0];
        if (!front || pair[1]==-1) for (i=[0:9])
            capsule(lead(x,-lead_length*i/10,pair[2]),
                    lead(x,-lead_length*(i+1)/10,pair[2]),wire_groove);
        for (a=[0:10:80])
            capsule(corner(x,pair[1],a),corner(x,pair[1],a+10),wire_groove);
        if (!front || pair[1]==-1) through_slot(x);
    }
    capsule(corner(negative_x,1,90),corner(positive_x,-1,90),wire_groove);
    translate([(negative_x+positive_x)/2,bridge_y,base_height+.15]) sphere(r=1.15);
    capsule([negative_x,-11,.02],[positive_x,-11,.02],.65);
}

module negative_thread_path() {
    top=base_height+negative_height;
    translate([x_negative,0,-.1]) cylinder(d=thread_hole_diameter,h=top+.2);
    translate([x_negative,0,top-.45])
        cylinder(d1=thread_hole_diameter,d2=2.35,h=.50);
    capsule([x_negative,0,top-.12],[negative(1)[0],0,top-.12],wire_groove);
}

module direction_mark() {
    translate([0,4.8,base_height-.45]) scale([.65,.65,1])
        linear_extrude(.55) {
            difference() {
                circle(r=2.8);
                circle(r=2);
                translate([-3,0]) square([6,3]);
            }
            polygon([[1.45,-.5],[3.35,-.5],[2.4,1.35]]);
        }
}

module side_trim() {
    for (side=[-1,1],end=[-1,1])
        scale([side,end,1])
            hull() for (x=[-24,-9.75],y=[9.5,17])
                translate([x,y,-.1]) cylinder(r=2.5,h=base_height+.2);
}

module station() {
    difference() {
        union() {
            hull() for (side=[-1,1], end=[-1,1])
                translate([side*(base_half_width-base_corner_radius),end*(edge+base_corner_radius),0])
                    cylinder(r=base_corner_radius,h=base_height);
            translate([x_negative,0,base_height-.05])
                cylinder(h=negative_height+.05,d1=8.4,d2=4.2);
        }
        side_trim();
        negative_thread_path();
        for (x=[x_negative,x_positive])
            translate([x,0,-.1]) cylinder(d1=2.9,d2=2,h=.5);
        translate([x_positive,0,-.1]) cylinder(d=positive_thread_diameter,h=base_height+.2);
        translate([x_positive,0,base_height-.55])
            cylinder(d1=positive_thread_diameter,d2=2.35,h=.6);
        for (i=[0:159]) capsule(negative(i/160),negative((i+1)/160),wire_groove);
        for (i=[0:60*positive_turns-1])
            capsule(positive(i/(60*positive_turns)),positive((i+1)/(60*positive_turns)),positive_groove_radius);
        wire_recesses(true);
        mirror([0,1,0]) wire_recesses(false);
        anchor_pocket();
        cover_sockets();
        translate([x_negative-7.3,0,0]) direction_mark();
        translate([x_positive+7.3,0,0]) mirror([1,0,0]) direction_mark();
    }
}

if (modo==0) station();
if (modo==1) translate([0,0,cover_gap+cover_height]) rotate([180,0,0]) hold_down();
if (modo==2) reference_wire();
if (modo==3) translate([x_positive,0,base_height]) hold_down();
