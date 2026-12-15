modo = 0;
deflection = 0;
drop = 0;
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

pitch = 10.6;
web = .65;

// Reserve screw collars, latch windows and the revision stencil.
side_keepouts = [
    [7,21,12.5,29], [46,60,12.5,29],
    [28.5,38.5,26.3,36.8], [79.5,89.5,26.3,36.8],
    [52.6,69.4,4.2,12.1], [40.4,57.6,0,5.1]
];
tray_keepouts = [[40.6,57.4,0,15]];

function overlap(a,b) = a[0]<b[1] && a[1]>b[0] && a[2]<b[3] && a[3]>b[2];

module lattice(x0,x1,y0,y1,keepouts=[],step=pitch) {
    rise = step*sqrt(3)/2;
    scale_factor = is_undef($triangle_scale) ? 1 : $triangle_scale;
    inset = web*scale_factor;
    corner = .42*scale_factor;
    cadence = is_undef($window_rows) ? 0 : $window_rows;
    for (row=[0:floor((y1-y0)/rise)-1],
         column=[-1:ceil((x1-x0)/step)], direction=[0,1]) {
        x = x0 + step*(column + (row%2+direction)/2);
        z = y0 + row*rise;
        bounds = [x+inset*sqrt(3),x+step-inset*sqrt(3),
                  z+inset*(1+direction),z+rise-inset*(2-direction)];
        blocked = [for (zone=keepouts) if (overlap(bounds,zone)) 1];
        if (x>=x0 && x+step<=x1 && len(blocked)==0 && (cadence==0 || row%cadence!=1))
            translate([x,z])
                offset(r=corner,$fn=12) offset(delta=-inset-corner)
                    polygon(direction==0 ? [[0,0],[step,0],[step/2,rise]]
                            : [[0,rise],[step/2,0],[step,rise]]);
    }
}

module tray_floor_windows(step=pitch) {
    translate([0,0,-height-.1])
        linear_extrude(tray_floor+.2) lattice(3.2,width-3.2,3.2,length-3.2,step=step);
}

module body_side_windows(step=9.5) {
    multmatrix([[0,0,1,-.1],[1,0,0,0],[0,1,0,0],[0,0,0,1]])
        linear_extrude(2.2) lattice(4.5,96.5,3.1,37.7,side_keepouts,step);
}

module tray_side_windows(step=pitch) {
    both_sides()
        multmatrix([[0,0,1,-.1],[1,0,0,0],[0,1,0,-height],[0,0,0,1]])
            linear_extrude(2.2) lattice(4.5,96.5,2.8,13.9,tray_keepouts,step);
    for (y=[-.1,length+.1])
        multmatrix([[1,0,0,0],[0,0,y<0 ? 1 : -1,y],[0,1,0,-height],[0,0,0,1]])
            linear_extrude(2.2) lattice(4.5,width-4.5,2.8,13.9,step=step);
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
    translate([6,0]) stroke([[-1.4,2.05],[-.7,2.65],[.75,2.65],[1.5,1.9],
        [1.5,1],[.65,0],[1.55,-.85],[1.55,-1.9],[.75,-2.65],[-.8,-2.65],[-1.45,-1.9]]);
    translate([6,0]) stroke([[-.65,0],[.65,0]]);
}

module body_revision() {
    // Leave bridges to hold the counter of the 9 in the side panel.
    difference() {
        revision();
        for (x=[-1.5,1.5]) translate([x,1.3]) square([2,.76],center=true);
    }
}

module body(step=9.5) {
    difference() {
        union() {
            import("../v82-compacta-rapida/carcaca.stl", convexity=10);
            both_sides() receiver_block();
        }
        both_sides() receiver_channel();
        both_sides() body_side_windows(step);
        multmatrix([[0,0,-1,2.05],[-1,0,0,61],[0,1,0,8.3],[0,0,0,1]])
            linear_extrude(2.2)
                if ($children) children(); else body_revision();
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

module tray(step=pitch) {
    union() {
        difference() {
            translate([0,0,-height]) linear_extrude(height) outline(3.2);
            translate([0,0,-height+tray_floor])
                linear_extrude(height+1) outline(3.2-wall);
            both_sides() button_opening();
            tray_floor_windows(step);
            tray_side_windows(step);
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
            scale([scale_factor,scale_factor,1]) linear_extrude(.83)
                if ($children) children(); else revision();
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
