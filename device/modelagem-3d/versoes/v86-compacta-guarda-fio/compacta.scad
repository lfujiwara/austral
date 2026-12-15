use <tampa-base.scad>
modo = 0;
$fn = 64;
roof_lift = 4;

module stroke(points, width=1.05) {
    for (i=[0:len(points)-2])
        hull() for (p=[points[i], points[i+1]]) translate(p) circle(d=width);
}

module stencil() {
    translate([-7,0]) stroke([[-1.7,2.8],[0,-2.8],[1.7,2.8]]);
    stroke([[-1.25,.1],[-1.7,1],[-1.7,2],[-1,2.8],[1,2.8],[1.7,2],[1.7,1.35]]);
    stroke([[1,.45],[.85,.1],[-1.1,-.2],[-1.7,-1],[-1.7,-2],[-1,-2.8],[1,-2.8],[1.7,-2],[1.7,-1.3]]);
    translate([7,0]) {
        stroke([[1.5,2.25],[.8,2.8],[-.8,2.8],[-1.65,2],[-1.65,-1.9],[-.85,-2.8],[.85,-2.8],[1.65,-2],[1.65,-1.4]]);
        stroke([[-1.65,-.25],[-.7,.65],[.8,.65],[1.6,.1]]);
    }
}

module body() {
    difference() {
        import("../v82-compacta-rapida/carcaca.stl", convexity=10);
        // Stencil gaps keep the counters attached to the side wall.
        multmatrix([[0,0,-1,1.95],[-1,0,0,62],[0,1,0,8.2],[0,0,0,1]])
            linear_extrude(2.1) stencil();
    }
}

module original_cover() {
    translate([0,66.77,17.75]) rotate([180,0,0]) lid();
}

module rim_profile() {
    difference() {
        hull() for (x=[2.9,54.7],y=[2.9,63.87])
            translate([x,y]) circle(r=2.35);
        hull() for (x=[3.3,54.3],y=[3.3,63.47])
            translate([x,y]) circle(r=.95);
    }
}

module lift_rim() {
    translate([0,0,15.55]) linear_extrude(roof_lift+.04) rim_profile();
}

module triangular_guard() {
    // Two triangular guards spring from the back rim. Their gap stays open.
    for (x=[16,39.6])
        multmatrix([[0,0,1,x],[1,0,0,0],[0,1,0,0],[0,0,0,1]])
            linear_extrude(2)
                polygon([[64.8,15.56],[64.8,19.58],[56.6,19.58],[60.6,15.56]]);
    // Shield the top of the connector route while leaving its entrance open.
    translate([16,49,19.54]) cube([25.6,16.5,2.21]);
}

module raised_cover() {
    union() {
        intersection() { original_cover(); translate([-1,-1,-1]) cube([60,69,16.547]); }
        // Extend the existing legs and internal stops up to the raised roof.
        translate([0,0,15.51]) linear_extrude(roof_lift+.09)
            projection(cut=true) translate([0,0,-15.515]) original_cover();
        translate([0,0,roof_lift])
            intersection() { original_cover(); translate([-1,-1,15.55]) cube([60,69,5]); }
        lift_rim();
        triangular_guard();
    }
}

module door_rib_profile() {
    union() {
        difference() {
            translate([3.76,6.10]) square([3.39,2.91]);
            translate([7.15,9]) circle(r=2.8);
        }
        polygon(concat([[3.76,8.98],[4.35,8.98]],
            [for (i=[0:20])
                let(t=i/20) [4.35-.55*t*t*(3-2*t),9+10*t]],
            [[3.76,19]]));
    }
}

module door_ribs() {
    for (mirror_side=[false,true])
        translate([mirror_side?57.6:0,5.7,0])
            scale([mirror_side?-1:1,1,1]) rotate([90,0,0])
                linear_extrude(5.7) door_rib_profile();
}

module reinforced_door() {
    union() {
        import("portinhola-v79.stl", convexity=10);
        door_ribs();
    }
}

if (modo==0) body();
if (modo==1) raised_cover();
if (modo==2) translate([-.45,2.8,-2.2]) reinforced_door();
if (modo==3) reinforced_door();
if (modo==4) intersection() {
    import("../v82-compacta-rapida/carcaca.stl",convexity=10);
    difference() { door_ribs(); import("portinhola-v79.stl",convexity=10); }
}

module electronics_cover() {
    union() {
        import("tampa-esp-v82.stl",convexity=10);
        translate([20,93.6,41.4]) cube([17.6,6.8,.8]);
        translate([28.8,97,42.16]) linear_extrude(.84)
            scale([.84,.84,1]) stencil();
    }
}
if (modo==5) translate([0,-67.23001,-24.45]) electronics_cover();
if (modo==6) electronics_cover();
