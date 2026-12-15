modo = 0;
deflection = 0;
drop = 0;
recesses = true;
$fn = 40;

width = 57.6;
length = 101;
height = 15;
wall = 1.8;
tray_floor = 1.6;
button_y = 49;
button_width = 13;
receiver_width = button_width + .6;

module outline(radius) {
    offset(r=radius)
        translate([3.2,3.2]) square([width-6.4,length-6.4]);
}

module triangle(w, h, angle=0) {
    rotate(angle) offset(r=.8, $fn=20) offset(delta=-.8)
        polygon([[-w/2,-h/2],[w/2,-h/2],[0,h/2]]);
}

module underside_pattern(depth) {
    for (x=[15.3,42.3], y=[20.5,50.5,80.5])
        translate([x,y,-.04]) linear_extrude(depth+.04)
            triangle(21.5,18,x<width/2 ? 0 : 180);
}

module side_pattern() {
    map = [[0,0,1,-.04],[1,0,0,0],[0,1,0,0],[0,0,0,1]];
    multmatrix(map)
        for (y=[14,34,77,91])
            translate([y,8.1,0]) linear_extrude(.52)
                triangle(y==91 ? 13 : y==34 ? 16 : 18,10);
}

module back_panel() {
    // Close the original rear grille, staying outside the electronics cavity.
    translate([1.6,99.6,0]) cube([54.4,1.402,39.4]);
}

module back_pattern() {
    multmatrix([[1,0,0,0],[0,0,-1,101.04],[0,1,0,0],[0,0,0,1]])
        for (x=[14,28.8,43.6])
            translate([x,17,0]) linear_extrude(.52)
                triangle(13,14,x==28.8 ? 180 : 0);
}

module both_sides() {
    children();
    translate([width,0,0]) mirror([1,0,0]) children();
}

module across_button(profile, span=button_width) {
    multmatrix([[1,0,0,0],[0,0,1,button_y-span/2],[0,1,0,0],[0,0,0,1]])
        linear_extrude(span) polygon(profile);
}

module receiver_block() {
    translate([.02,button_y-8.5,0]) cube([5,17,4.8]);
}

module receiver_channel() {
    across_button([[1.5,-.1],[4.56,-.1],[4.56,3.3],[3.6,4.25],
                   [1.25,4.25],[.45,3.45],[.45,1.2],[1.5,1.2]], receiver_width);
}

module stroke(points) {
    for (i=[0:len(points)-2])
        hull() for (p=[points[i], points[i+1]]) translate(p) circle(d=.9, $fn=20);
}

module revision() {
    translate([-6,0]) stroke([[-1.6,2.65],[0,-2.65],[1.6,2.65]]);
    stroke([[1.5,.7],[.8,0],[-.8,0],[-1.5,.7],[-1.5,2],[-.8,2.65],
            [.8,2.65],[1.5,2],[1.5,-1.9],[.7,-2.65],[-1.15,-2.65]]);
    translate([6,0]) stroke([[-1.5,1.6],[-.75,2.65],[.75,2.65],[1.5,1.9],
                             [1.5,.95],[-1.5,-2.4],[-1.5,-2.65],[1.5,-2.65]]);
}

module body_revision() {
    // Leave bridges to hold the counter of the 9 in the side panel.
    difference() {
        revision();
        for (x=[-1.5,1.5]) translate([x,1.3]) square([2,.76],center=true);
    }
}

module body() {
    difference() {
        union() {
            import("../v82-compacta-rapida/carcaca.stl", convexity=10);
            linear_extrude(.96) outline(3.05);
            both_sides() receiver_block();
            back_panel();
        }
        both_sides() receiver_channel();
        if (recesses) {
            both_sides() side_pattern();
            back_pattern();
            underside_pattern(.32);
        }
        multmatrix([[0,0,-1,2.05],[-1,0,0,61],[0,1,0,8.3],[0,0,0,1]])
            linear_extrude(2.2) body_revision();
    }
}

module button_opening() {
    multmatrix([[0,0,1,-.05],[1,0,0,button_y],[0,1,0,-5.4],[0,0,0,1]])
        linear_extrude(5)
            offset(r=.65, $fn=24) offset(delta=-.65)
                square([14.5,12.6], center=true);
}

module relaxed_button() {
    across_button([[.05,-13.2],[2.98,-13.2],[2.98,3.15],[1.9,3.15],
                   [.64,1.62],[.64,1.48],[1.8,1.48],[1.8,-4.7],
                   [.03,-6.35],[.03,-9.6],[.85,-10.45],[.05,-11.55]]);
}

module button() {
    multmatrix([[1,0,deflection/14.8,deflection*13.3/14.8],
                [0,1,0,0],[0,0,1,0],[0,0,0,1]]) relaxed_button();
}

module tray() {
    union() {
        difference() {
            translate([0,0,-height]) linear_extrude(height) outline(3.2);
            translate([0,0,-height+tray_floor])
                linear_extrude(height+1) outline(3.2-wall);
            both_sides() button_opening();
            if (recesses) translate([0,0,-height]) underside_pattern(.32);
        }
        both_sides() button();
    }
}

module lid_stamp(file, center, top, scale_factor=1) {
    union() {
        difference() {
            import(file, convexity=10);
            translate([center[0]-8.15,center[1]-3.35,top-.8])
                cube([16.3,6.7,.85]);
        }
        translate([center[0],center[1],top-.83])
            scale([scale_factor,scale_factor,1]) linear_extrude(.83) revision();
    }
}

if (modo==0) body();
if (modo==1) translate([0,0,height]) tray();
if (modo==2) translate([0,0,-drop]) tray();
if (modo==3) lid_stamp("../v87-compacta-vazados/tampa-aa.stl",[28.8,33.39],22.55);
if (modo==4) lid_stamp("../v87-compacta-vazados/tampa-esp.stl",[28.8,29.77],18.55,.84);
if (modo==5) intersection() {
    body();
    translate([0,0,-drop]) tray();
}
