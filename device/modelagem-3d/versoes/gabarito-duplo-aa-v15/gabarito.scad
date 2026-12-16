modo = 0; // 0: negative counterclockwise; 1: negative clockwise
$fn = 64;

base_height = 6;
edge = -15;
x_negative = -14;
x_positive = 14;
negative_height = 6.65;
positive_height = 6;
entry = .45;
wire_groove = .48;
bridge_y = -8;
bend = 3;
thread_hole_diameter = 1;
thread_hole_offset = 1.45;

function taper(base, tip, height, z) = (base + (tip-base)*z/height)/2;
function winding(t, center, base, tip, height, rise, turns, direction, phase) =
    let(z=entry+t*rise, r=taper(base,tip,height,z)+.04,
        angle=phase+direction*t*turns*360)
    [center+r*cos(angle), r*sin(angle), base_height+z];

function negative(t) = winding(t,x_negative,6.4,3.2,negative_height,6.20,4,1,0);
function positive(t) = winding(t,x_positive,3,1.8,positive_height,1.8,1.25,-1,180);
function lead(x,y) =
    let(t=max(0,min(1,(y-bridge_y-bend)/(-bridge_y-bend))))
    [x,y,base_height-.12+(.12+entry)*t*t*(3-2*t)];
function corner(x,side,a) =
    [x+side*bend*(1-cos(a)),bridge_y+bend*(1-sin(a)),base_height-.12];

module capsule(a,b,r) {
    hull() for (point=[a,b]) translate(point) sphere(r=r,$fn=12);
}

module through_slot(x) {
    for (face=[0,1])
        translate([0,0,face*base_height]) scale([1,1,1-2*face])
            hull() for (y=[edge-2,-3.7])
                translate([x,y,-.05]) cylinder(d1=3.4,d2=1.6,h=1.12);
    hull() for (y=[edge-2,-3.7])
        translate([x,y,-.1]) cylinder(d=1.6,h=base_height+.2);
    hull() for (y=[edge-.6,edge+2])
        translate([x,y,-.1]) cylinder(d=y<edge?4.5:1.6,h=base_height+.2);
}

module wire_recesses() {
    negative_x = negative(0)[0];
    positive_x = positive(0)[0];
    for (pair=[[negative_x,1],[positive_x,-1]]) {
        x=pair[0];
        for (i=[0:9])
            capsule(lead(x,-.5*i),lead(x,-.5*(i+1)),wire_groove);
        for (a=[0:10:80])
            capsule(corner(x,pair[1],a),corner(x,pair[1],a+10),wire_groove);
        through_slot(x);
    }
    capsule(corner(negative_x,1,90),corner(positive_x,-1,90),wire_groove);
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

module direction_mark() {
    translate([0,6.4,base_height-.55])
        linear_extrude(.65) {
            difference() {
                circle(r=2.8);
                circle(r=2);
                translate([-3,0]) square([6,3]);
            }
            polygon([[1.45,-.5],[3.35,-.5],[2.4,1.35]]);
        }
}

module station() {
    difference() {
        union() {
            hull() for (x=[-27,27],y=[edge+4,-edge-4])
                translate([x,y,0]) cylinder(r=4,h=base_height);
            translate([x_negative,0,base_height-.05])
                cylinder(h=negative_height+.05,d1=6.4,d2=3.2);
            translate([x_positive,0,base_height-.05])
                cylinder(h=positive_height+.05,d1=3,d2=1.8);
        }
        thread_hole(x_negative,negative_height);
        thread_hole(x_positive,positive_height);
        for (i=[0:159]) capsule(negative(i/160),negative((i+1)/160),wire_groove);
        for (i=[0:63]) capsule(positive(i/64),positive((i+1)/64),.43);
        for (side=[-1,1])
            scale([1,side,1]) wire_recesses();
        translate([x_negative-3.5,0,0]) direction_mark();
        translate([x_positive+3.5,0,0]) mirror([1,0,0]) direction_mark();
    }
}

scale([1,1-2*modo,1]) station();
