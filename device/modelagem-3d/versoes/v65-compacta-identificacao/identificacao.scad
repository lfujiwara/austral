digits=[
 [[[0,-3],[0,3],[-1.4,1.8]],[[-1.25,-3],[1.25,-3]]],
 [[[-1.65,2.05],[-.85,3],[.95,3],[1.65,2.2],[1.65,1.2],[-1.65,-2.55],[-1.65,-3],[1.65,-3]]],
 [[[-1.6,2.35],[-.95,3],[.85,3],[1.60,2.25],[1.6,1.2],[.7,0],[1.65,-.9],[1.65,-2.25],[.9,-3],[-.95,-3],[-1.65,-2.35]],[[.7,0],[-.55,0]]],
 [[[1.05,-3],[1.05,3],[-1.75,-.75],[1.9,-.75]]],
 [[[1.5,3],[-1.4,3],[-1.4,.1],[.9,.1],[1.5,-.6],[1.5,-2.3],[.8,-3],[-1.4,-3]]],
 [[[1.4,2.7],[.8,3],[-.8,3],[-1.5,2],[-1.5,-2.1],[-.8,-3],[.8,-3],[1.5,-2.1],[1.5,-.6],[.8,0],[-1.5,0]]]
];
module strokes(lines) { for (line=lines, j=[0:len(line)-2]) hull() for (p=[line[j],line[j+1]]) translate(p) circle(d=1.04); }
module gravar_numero(n) { linear_extrude(.68) strokes(digits[n-1]); }
modo=0;
$fn=32;
ports=[[6,53,1],[6,14,2],[51.6,14,3],[51.6,53,4]];
module version_mark() {
    translate([28.8,88,-.01]) scale([1,-1,1]) linear_extrude(.65)
        union() {
            translate([-6,0]) strokes([[[-1.5,3],[0,-3],[1.5,3]]]);
            strokes(digits[5]);
            translate([6,0]) strokes(digits[4]);
        }
}
if (modo==0) difference() {
    union() {
        import("carcaca-v62.stl",convexity=10);
        translate([17.8,83,0]) cube([22,10,1.5]);
    }
    version_mark();
}
if (modo==1) difference() {
    union() {
        import("tampa-aa-v62.stl",convexity=10);
        for (p=ports) let(y=66.77-p[1])
            translate([p[0]-3.6,y-4.1,0]) cube([7.2,8.2,.74]);
    }
    for (p=ports) let(y=66.77-p[1]) difference() {
        translate([p[0]-3.6,y-4.1,-.01]) cube([7.2,8.2,.73]);
        translate([p[0],y,-.02]) scale([1,-1,1]) rotate([0,0,p[0]<20 ? -90 : 90]) scale([1,1,1.2]) gravar_numero(p[2]);
    }
}
