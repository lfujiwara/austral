// Preserve the V105 interfaces, ribs, wall thicknesses and rounded edge profiles.
include <../v105-triangulos-maiores/compacta.scad>

module number_105(stencil=false) {
    translate([-6.3,0]) offset(r=.2)
        polygon([[-1.6,2.85],[-.19,-2.87],[.19,-2.87],[1.6,2.85],[1.1,2.85],[0,-1.55],[-1.1,2.85]]);
    for (x=[-2.6,1]) translate([x,0]) offset(r=.2)
        polygon([[-1.45,1.85],[-.2,2.9],[.25,2.9],[.25,-2.9],[-.25,-2.9],[-.25,2.2],[-1.15,1.45]]);
    translate([4.8,0]) offset(r=.16)
        polygon([[-1.35,2.35],[-.7,2.9],[.75,2.9],[1.4,2.2],[1.4,.5],[-.8,-2.34],[1.4,-2.34],[1.4,-2.9],[-1.42,-2.9],[-1.42,-2.1],[.8,.72],[.8,2.05],[.5,2.34],[-.5,2.34],[-1,1.94]]);
}

opening_size = [4.65,4.3];
step = 6.92;
rise = 6;
stagger = 1.50;

module windows(x0,x1,y0,y1,zones=[],mesh=wall_cut,panel=false,back=false,skip=[]) {
    nx = floor((x1-x0-opening_size.x)/(step/2));
    ny = floor((y1-y0-opening_size.y-stagger)/rise);
    // Map the original lid exclusions to physical coordinates.
    stops = [for (cell=skip) let(x=28.8+(cell.y-14)*1.73,
        y=50.5+(cell.x-15)*3+((cell.x+cell.y)%2-.5)*.75)
        [x-1,x+1,y-.95,y+.95]];
    for (row=[0:ny], col=[0:nx]) {
        flip = (row+col)%2;
        x = (x0+x1)/2 + (col-nx/2)*step/2;
        y = (y0+y1)/2 + (row-ny/2)*rise + (flip-.5)*stagger;
        bounds = [x-2.72,x+2.72,y-2.55,y+2.55];
        if (!len([for (zone=concat(zones,stops)) if (overlap(bounds,zone)) 1]))
            translate([x,y,0]) scale([1,flip ? -1 : 1,1]) cut_mesh(
                panel && x>77.45 && x<90.35 && y>7.3 && y<16.9 ? panel_cut :
                back && x>7.8 && x<46.8 && y<14.09 ? back_cut : mesh);
    }
}
