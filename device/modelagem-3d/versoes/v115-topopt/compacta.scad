include <../v114-passagens/compacta.scad>

// Flatten the reference solution and tie the interfaces to continuous ribs.
module web(lid,tray,zones) {
    offset(r=.35) projection() import("topopt.stl",convexity=12);
    for (z=zones)
        translate([z[0],z[2]]) square([z[1]-z[0],z[3]-z[2]]);
    if (tray) translate([22,0]) square([13.6,13]);
    if (lid) {
        translate([0,0]) square([57.6,5.5]);
        for (y=[26.55,42.55]) translate([0,y-1]) square([57.6,2]);
        translate([0,64]) square([57.6,6.8]);
        for (x=[0,53]) translate([x,0]) square([4.8,101]);
    }
    if (!tray && !lid) {
        for (x=[0,50]) translate([x,40]) square([7.6,19]);
        for (x=[17.9,37.9]) translate([x,69]) square([1.8,29]);
        for (x=[9.1,44.8]) translate([x,0]) square([2.5,67]);
        for (y=[7,62,71,96]) translate([0,y-1]) square([57.6,2]);
        for (x=[6,46]) translate([x,68]) square([2,31]);
    }
}

module windows(x0,x1,y0,y1,zones=[],mesh=wall_cut,panel=false,back=false,skip=[]) {
    lid=len(skip)>0;
    tray=len(zones)==1;
    if (x0==3.2)
        translate([0,0,-.001]) linear_extrude((lid ? 1.28 : tray ? 1.6 : 1.8)+.002)
            offset(r=.8) offset(delta=-.8) difference() {
                translate([4.35,y0]) square([48.9,y1-y0]);
                web(lid,tray,zones);
            }
    else
        // Sloped window roofs limit long horizontal bridges.
        translate([0,0,-.01]) linear_extrude(back ? 2.75 : panel ? 1.87 : 1.82)
            offset(r=.7) offset(delta=-.7) difference() {
                intersection() {
                    translate([x0,y0]) square([x1-x0,y1-y0]);
                    for (i=[-1:7],j=[0:3])
                        translate([12+16*i+8*(j%2),y0+4+9*j])
                            polygon([[-7,0],[0,-7],[7,0],[0,7]]);
                }
                for (z=zones)
                    translate([z[0]-.8,z[2]-.8]) square([z[1]-z[0]+1.6,z[3]-z[2]+1.6]);
            }
}

module number_105(stencil=false) {
    translate([-6.3,0]) offset(r=.2)
        polygon([[-1.6,2.85],[-.19,-2.87],[.19,-2.87],[1.6,2.85],[1.1,2.85],[0,-1.55],[-1.1,2.85]]);
    for (x=[-2.6,1]) translate([x,0]) offset(r=.2)
        polygon([[-1.45,1.85],[-.2,2.9],[.25,2.9],[.25,-2.9],[-.25,-2.9],[-.25,2.2],[-1.15,1.45]]);
    translate([4.8,0]) offset(r=.18)
        polygon([[-1.43,2.9],[1.32,2.9],[1.32,2.38],[-.88,2.38],[-.88,.58],
            [.65,.58],[1.45,-.22],[1.45,-2.1],[.65,-2.9],[-1.43,-2.9],
            [-1.43,-2.34],[.41,-2.34],[.9,-1.85],[.9,-.46],[.42,.02],[-1.43,.02]]);
}
