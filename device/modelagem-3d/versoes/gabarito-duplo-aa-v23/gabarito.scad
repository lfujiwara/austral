modo = 0; // 0: negative counterclockwise; 1: negative clockwise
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
positive_thread_diameter = 1.2;
entry = .45;
wire_groove = .48;
bridge_y = -4.8;
bend = 1.2;
negative_wire_offset = .19;
lead_length = -bridge_y-bend;
thread_hole_diameter = 1;
thread_hole_offset = 1.45;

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

module wire_recesses() {
    negative_x = negative(0)[0];
    positive_x = positive(0)[0];
    for (pair=[[negative_x,1,entry],[positive_x,-1,-.12]]) {
        x=pair[0];
        for (i=[0:9])
            capsule(lead(x,-lead_length*i/10,pair[2]),
                    lead(x,-lead_length*(i+1)/10,pair[2]),wire_groove);
        for (a=[0:10:80])
            capsule(corner(x,pair[1],a),corner(x,pair[1],a+10),wire_groove);
        through_slot(x);
    }
    capsule(corner(negative_x,1,90),corner(positive_x,-1,90),wire_groove);
    translate([(negative_x+positive_x)/2,bridge_y,base_height+.15]) sphere(r=1.15);
    capsule([negative_x,-11,.02],[positive_x,-11,.02],.65);
}

module thread_hole(x, height) {
    radius=thread_hole_diameter/2;
    shoulder=radius/sqrt(2);
    translate([x,0,base_height+height-thread_hole_offset])
        rotate([90,0,0])
            linear_extrude(10,center=true)
                union() {
                    circle(r=radius,$fn=32);
                    polygon([[-shoulder,shoulder],[shoulder,shoulder],[0,radius*sqrt(2)]]);
                }
}

module wire_pickup_slot(x,height) {
    translate([x-.28,-4,base_height+height-thread_hole_offset])
        cube([.56,8,thread_hole_offset+.15]);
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
        thread_hole(x_negative,negative_height);
        wire_pickup_slot(x_negative,negative_height);
        translate([x_positive,0,-.1]) cylinder(d=positive_thread_diameter,h=base_height+.2);
        translate([x_positive,0,base_height-.55])
            cylinder(d1=positive_thread_diameter,d2=2,h=.6);
        for (i=[0:159]) capsule(negative(i/160),negative((i+1)/160),wire_groove);
        for (i=[0:60*positive_turns-1])
            capsule(positive(i/(60*positive_turns)),positive((i+1)/(60*positive_turns)),positive_groove_radius);
        for (side=[-1,1])
            scale([1,side,1]) wire_recesses();
        translate([x_negative-7.3,0,0]) direction_mark();
        translate([x_positive+7.3,0,0]) mirror([1,0,0]) direction_mark();
    }
}

scale([1,1-2*modo,1]) station();
