include <../v104-curvas-horizontais/curves.scad>
use <../v93-compacta-passante/compacta.scad>
use <../v95-tampa-unica/compacta.scad>
use <../v97-passagem-cabos/compacta.scad>


modo = 0;
$fn = 36;
step = 3.46;
rise = 3.00;
stagger = .75;
side_zones = [
    [6.4,21.6,11.8,29], [45.4,60.6,11.8,29],
    [66.2,67.8,0,40], [0,6.4,25,40],
    [28.5,38.5,26.3,36.8], [79.5,89.5,26.3,36.8],
    [40.4,57.6,0,5.1]
];

module one() {
    offset(r=.2)
        polygon([[-1.45,1.85],[-.2,2.9],[.25,2.9],[.25,-2.9],[-.25,-2.9],[-.25,2.2],[-1.15,1.45]]);
}

module number_110(stencil=false) {
    translate([-6.3,0]) offset(r=.2)
        polygon([[-1.6,2.85],[-.19,-2.87],[.19,-2.87],[1.6,2.85],[1.1,2.85],[0,-1.55],[-1.1,2.85]]);
    translate([-2.6,0]) one();
    translate([1,0]) one();
    translate([5.35,0]) difference() {
        offset(r=1.5) square([.20,2.9],center=true);
        offset(r=.73) square([.20,2.9],center=true);
        if (stencil) square([4,.78],center=true);
    }

}

opening_size = [1.955,1.815]*1.04;

function opening(depth) = aperture(opening_size,depth,28);
wall_cut = opening(1.8);
// Span three layers at the horizontal edges while retaining the same opening pitch.
function horizontal_opening(depth) = aperture(opening_size,depth,28,[.27,.48]);
floor_cut = horizontal_opening(1.6);
interior_cut = horizontal_opening(1.8);
panel_cut = opening(1.85);
back_cut = opening(2.73);


module cut_mesh(mesh) {
    polyhedron(mesh[0],mesh[1],convexity=4);
}

// The sixth harmonic rounds the six vertices with continuous curvature.
function hex_point(t) =
    [cos(t)-.036*cos(5*t),sin(t)+.036*sin(5*t)];
function hex_normal(t,s) =
    unit([s.y*(cos(t)+.18*cos(5*t)),s.x*(sin(t)-.18*sin(5*t))]);

function hex_aperture(depth,n=24,blend=[.11,.20]) =
    let(path=[for (i=[0:n-1]) hex_point(i*360/n)],
        sx=(.98/2-blend.x)/max([for (p=path) p.x]),
        sy=(1.02/2-blend.x)/max([for (p=path) p.y]),
        profile=bezier_curve([[1,0],[.5,0],[.25,0],[0,.25],[0,.5],[0,1]],6),
        edge=[for (p=profile) [p.x*blend.x,p.y==0 ? -.00004 : p.y*blend.y]],
        rows=concat(edge,[for (p=reverse(edge)) [p.x,depth-p.y]]))
    vnf_vertex_array([for (r=rows) [for (i=[0:n-1])
        let(p=path[i],q=[sx*p.x,sy*p.y]+r.x*hex_normal(i*360/n,[sx,sy]))
        [q.x,q.y,r.y]]],col_wrap=true,caps=true,reverse=true);

mini_wall = hex_aperture(1.8);
mini_back = hex_aperture(2.73);
mini_panel = hex_aperture(1.85);
mini_floor = hex_aperture(1.6,blend=[.11,.48]);
mini_interior = hex_aperture(1.8,blend=[.11,.48]);
mini_lid = hex_aperture(1.28,blend=[.11,.48]);

skin = modo==5 ? 1.30 : 1.04;
floor_skin = modo==5 ? 1.40 : 1.12;
side_pocket = [7,95,3.5,36.5];
floor_pocket = [4,53.6,4.4,96.6];
side_guards = concat(side_zones,[
    [52.2,70,3.6,12.8], [76.9,90.9,6.6,17.6], [0,57.6,0,3.5]
]);
floor_zones = concat(
    [[0,57.6,63.8,69.5],[0,57.6,0,4],[0,6,40.4,57.6],[51.6,57.6,40.4,57.6]],
    [for (x=[8,44.5]) [x,x+3.8,6,7.65]],
    [for (x=[9.5,45.2],y=[24,40]) [x,x+1.7,y,y+5]],
    [for (x=[9.72,43.2]) [x,x+3.1,60.15,65]],
    [for (x=[4.7,44.3],y=[69.62,96.02]) [x,x+4.15,y,y+2.2]]);
function expand_rect(b,d) = [b[0]-d,b[1]+d,b[2]-d,b[3]+d];
function inside_rect(a,b) = a[0]>b[0] && a[1]<b[1] && a[2]>b[2] && a[3]<b[3];
side_protected = [for (b=side_guards) expand_rect(b,1.073)];
floor_protected = [for (b=floor_zones) expand_rect(b,1.073)];
slim_tri = [opening(skin),horizontal_opening(floor_skin)];
slim_mini = [hex_aperture(skin),hex_aperture(floor_skin,blend=[.11,.48])];

module rect(b) {
    translate([b[0],b[2]]) square([b[1]-b[0],b[3]-b[2]]);
}

module pocket(region,guards,skin,back) {
    translate([0,0,skin]) linear_extrude(back-skin)
        difference() {
            rect(region);
            for (b=guards) rect(b);
        }
}

module shell_relief() {
    both_sides()
        multmatrix([[0,0,1,0],[1,0,0,0],[0,1,0,0],[0,0,0,1]])
            pocket(side_pocket,side_protected,skin,2.07);
    pocket(floor_pocket,floor_protected,floor_skin,1.86);
}

// Alternate adjacent rows and center the array on each available panel.
module windows(x0,x1,y0,y1,zones=[],mesh=wall_cut,panel=false,back=false,skip=[],mini=mini_wall,relief=-1) {
    nx = floor((x1-x0-1.955)/(step/2));
    ny = floor((y1-y0-1.815-stagger)/rise);
    function x(col) = (x0+x1)/2+(col-nx/2)*step/2;
    function y(row) = (y0+y1)/2+(row-ny/2)*rise;
    function flip(row,col) = (row+col)%2;
    function cy(row,col) = y(row)+(flip(row,col)-.5)*stagger;
    function clear(x,y,dx,dy) =
        !len([for (zone=zones) if (overlap([x-dx,x+dx,y-dy,y+dy],zone)) 1]);
    function allowed(row,col) =
        !in_list([row,col],skip) && clear(x(col),cy(row,col),1.42,1.35);
    function depth_zone(x,y) =
        panel && x>77.45 && x<90.35 && y>7.3 && y<16.9 ? 1 :
        back && x>7.8 && x<46.8 && y<14.09 ? 2 : 0;
    function slim(x,y,r) =
        relief<0 ? false :
        let(b=[x-r,x+r,y-r,y+r],
            region=relief==0 ? side_pocket : floor_pocket,
            protected=relief==0 ? side_protected : floor_protected)
        inside_rect(b,region) && !len([for (z=protected) if (overlap(b,z)) 1]);
    for (row=[0:ny],col=[0:nx]) {
        kind = depth_zone(x(col),cy(row,col));
        if (allowed(row,col))
            translate([x(col),cy(row,col),0])
                scale([1,flip(row,col) ? -1 : 1,1])
                    cut_mesh(kind==1 ? panel_cut : kind==2 ? back_cut :
                             slim(x(col),cy(row,col),1.15) ? slim_tri[relief] : mesh);

        // The interstice lies between two opposing tips and their four neighbors.
        if (!is_undef(mini) && row<ny && col>0 && col<nx && flip(row,col)==0) {
            z = depth_zone(x(col),y(row+.5));
            if (clear(x(col),y(row+.5),.95,.95) &&
                !len([for (r=[row,row+1],c=[col-1:col+1])
                    if (!allowed(r,c) || depth_zone(x(c),cy(r,c))!=z) 1]))
                translate([x(col),y(row+.5),0])
                    cut_mesh(z==1 ? mini_panel : z==2 ? mini_back :
                             slim(x(col),y(row+.5),.65) ? slim_mini[relief] : mini);
        }
    }
}

module side(bottom,top,zones,panel=false,relief=-1) {
    multmatrix([[0,0,1,0],[1,0,0,0],[0,1,0,0],[0,0,0,1]])
        windows(4.5,96.5,bottom,top,zones,panel=panel,relief=relief);
}

module interior_floor() {
    windows(3.2,54.4,3.2,97.8,floor_zones,interior_cut,mini=mini_interior,relief=1);
}

module back_panel() {
    multmatrix([[1,0,0,0],[0,0,-1,101],[0,1,0,0],[0,0,0,1]])
        windows(4.5,53.1,2.9,38.1,[
            [11.9,16.1,34.35,39],[47.9,52.1,34.35,39],
            [7.79,7.81,0,14.1],[46.79,46.81,0,14.1],[7.8,46.8,14.08,14.1]
        ],back=true);
}

module shell() {
    difference() {
        union() {
            import("../v82-compacta-rapida/carcaca.stl",convexity=10);
            // Match the imported float32 face exactly to avoid a thin duplicate skin.
            translate([55.75,77.6,8]) cube([57.599998474121094-55.75,12.6,8.5]);
            // Restore the webs before cutting a common pattern.
            translate([3.7,4,0]) cube([50.2,93,1.799999952316284]);
            translate([4,99.19999694824219,3.9]) cube([49.6,1.80000305175781,31.6]);
            translate([8,99.14,4]) cube([38.6,.1,10]);
            both_sides() receiver_block();
        }
        both_sides() receiver_channel();
        shell_relief();
        interior_floor();
        back_panel();
        side(2.9,38.1,concat(side_zones,[[52.6,69.4,4.2,12.1]]),relief=0);
        translate([57.6,0,0]) mirror([1,0,0])
            side(2.9,38.1,concat(side_zones,[
                [77.44,77.46,7.3,16.9],[90.34,90.36,7.3,16.9],
                [77.45,90.35,7.29,7.31],[77.45,90.35,16.89,16.91]
            ]),true,relief=0);
        multmatrix([[0,0,-1,2.05],[-1,0,0,60.85],[0,1,0,8.3],[0,0,0,1]])
            linear_extrude(2.2) number_110(true);
    }
}

module base() {
    difference() {
        linear_extrude(15) outline(3.2);
        translate([0,0,1.6]) linear_extrude(16) outline(1.4);
        translate([0,0,15]) both_sides() button_opening();
        both_sides() side(2.5,14.2,[[40.6,57.4,0,15]]);
        for (y=[0,101])
            multmatrix([[1,0,0,0],[0,0,y==0 ? 1 : -1,y],[0,1,0,0],[0,0,0,1]])
                windows(4.5,53.1,2.5,14.2);
        windows(3.2,54.4,3.2,97.8,[[23,34.6,7.9,12.3]],floor_cut,mini=mini_floor);
        translate([28.8,10.11,-.02]) linear_extrude(.66)
            mirror([0,1,0]) scale([.66,.66]) number_110();
    }
    translate([0,0,15]) both_sides() button();
}

// Grid cells that would open into an inherited lid rib or stop.
lid_rib_cells = [
    for (entry=[
        [30,[0,28]], [29,[0,28]], [24,[0,28]], [23,[0,28]],
        [21,[for (col=[7:21]) col]],
        [20,[0,1,2,3,4,5,23,24,25,26,27,28]],
        [19,[5,23]], [12,[0,28]], [7,[0,28]]
    ]) for (col=entry[1]) [entry[0],col]
];

module lid() {
    difference() {
        union() {
            cover_fittings();
            translate([0,0,19.43]) linear_extrude(1.87)
                difference() { footprint(.10); footprint(1.84); }
            translate([0,0,20.94]) linear_extrude(.37)
                offset(delta=-.08) projection(cut=true)
                    translate([0,0,-20.955]) cover_fittings();
            translate([29,3.6,20.61]) linear_extrude(.72)
                mirror([0,1,0]) scale([.82,.53]) number_110();
            translate([0,0,21.27]) difference() {
                linear_extrude(1.28) footprint();
                windows(3.2,54.4,3.2,97.8,concat(
                    [[15.7,41.9,48.7,65.8],[20,38,0,6],
                     [0,15,68.9,70.8],[42.6,57.6,68.9,70.8]],
                    [for (x=[20.2,36.1],y=[26.55,42.55]) [x-2.1,x+2.1,y-2,y+2]]
                ),horizontal_opening(1.28),skip=lid_rib_cells,mini=mini_lid);
            }
        }
        cable_relief();
    }
}

if (modo==0 || modo==5) shell();
if (modo==1) base();
if (modo==2) lid();
if (modo==3) translate([0,101,22.55]) rotate([180,0,0]) lid();

// The contact region carries wire. Leave rounded islands instead of through holes.
function contact_island(n=28) =
    let(path=[for (i=[0:n-1]) point_at(i*360/n)],
        sx=.815/max([for (p=path) p.x]), sy=.745,
        arc=bezier_curve([[1,0],[.5,0],[.25,0],[0,.25],[0,.5],[0,1]],6)*.10,
        rows=concat([for (p=arc) [-p.x,p.y]],
                    [for (p=reverse(arc)) [p.x,.51-p.y]],[[.10,.55]]))
    vnf_vertex_array([for (r=rows) [for (i=[0:n-1])
        let(p=path[i],q=[sx*p.x,sy*(p.y-shape)]+r.x*normal_at(i*360/n,[sx,sy]))
        [q.x,q.y,r.y]]],col_wrap=true,caps=true,reverse=true);

module front_door() {
    difference() {
        union() {
            difference() {
                import("../v86-compacta-guarda-fio/portinhola.stl",convexity=10);
                translate([14.69,2.79,4.49]) cube([25.77,.521,25.77]);
            }

            multmatrix([[1,0,0,-.45],[0,0,1,2.8],[0,1,0,-2.2],[0,0,0,1]])
                windows(15.5,40.55,7.0,32.15,[
                    [7.3,20.8,9.55,10.75],[35.5,50.3,9.55,10.75],
                    [7.3,20.8,28.15,29.35],[35.5,50.3,28.15,29.35]
                ],contact_island(),mini=undef);
        }
        multmatrix([[1,0,0,0],[0,0,1,2.8],[0,1,0,0],[0,0,0,1]])
            windows(8.3,48.4,12.8,21.7,[[14.7,40.45,0,34]],opening(2.4),mini=undef);
    }
}

if (modo==4) front_door();
