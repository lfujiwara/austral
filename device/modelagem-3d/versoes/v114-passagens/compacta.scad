include <../v113-triangulos-reforcados/compacta.scad>

// [center x, center y, width, length] in the shell floor.
ports = [[6,32.5,6.4,14],[51.6,32.5,6.4,14],[28.8,83.5,20,12]];
rim = 0.9;
module interior_floor() {
    for (p=ports)
        translate([p.x,p.y,-.1]) linear_extrude(2)
            offset(r=1.4) square([p[2]-2.8,p[3]-2.8],center=true);
    windows(3.2,54.4,3.2,97.8,concat(
        [for (p=ports) [p.x-p[2]/2-rim,p.x+p[2]/2+rim,p.y-p[3]/2-rim,p.y+p[3]/2+rim]],
        [[0,57.6,63.8,69.5],[0,57.6,0,4],[0,6,40.4,57.6],[51.6,57.6,40.4,57.6]],
        [for (x=[8,44.5]) [x,x+3.8,6,7.65]],
        [for (x=[9.5,45.2],y=[24,40]) [x,x+1.7,y,y+5]],
        [for (x=[9.72,43.2]) [x,x+3.1,60.15,65]],
        [for (x=[4.7,44.3],y=[69.62,96.02]) [x,x+4.15,y,y+2.2]]),interior_cut);
}
module number_105(stencil=false) {
    translate([-6.3,0]) offset(r=.2)
        polygon([[-1.6,2.85],[-.19,-2.87],[.19,-2.87],[1.6,2.85],[1.1,2.85],[0,-1.55],[-1.1,2.85]]);
    for (x=[-2.6,1]) translate([x,0]) offset(r=.2)
        polygon([[-1.45,1.85],[-.2,2.9],[.25,2.9],[.25,-2.9],[-.25,-2.9],[-.25,2.2],[-1.15,1.45]]);
    translate([4.8,0]) offset(r=.16)
        polygon([[.4,-2.9],[1,-2.9],[1,-1],[1.52,-1],[1.52,-.4],[1,-.4],[1,2.9],[.4,2.9],[.4,-.4],[-1,-.4],[0,2.9],[-.6,2.9],[-1.66,-.4],[-1.66,-1],[.4,-1]]);
}
