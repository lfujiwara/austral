use <../v93-compacta-passante/compacta.scad>

modo = 0;
width = 57.6;
length = 101;
lid_top = 22.55;
roof_base = lid_top-1.6;
step = 7.6;
guide_cut = 2.5;
latch_band = [29.5,37.5];
$fn = 40;

module mark() {
    translate([-6,0]) stroke([[-1.6,2.65],[0,-2.65],[1.6,2.65]]);
    stroke([[1.5,.7],[.8,0],[-.8,0],[-1.5,.7],[-1.5,2],[-.8,2.65],
            [.8,2.65],[1.5,2],[1.5,-1.9],[.7,-2.65],[-1.15,-2.65]]);
    translate([6,0])
        stroke([[1.5,2.65],[-1.45,2.65],[-1.45,.35],[.75,.35],[1.45,-.3],
            [1.45,-1.9],[.75,-2.65],[-1.4,-2.65]]);
}

module stencil() {
    difference() {
        mark();
        for (x=[-1.5,1.5]) translate([x,1.3]) square([2,.76],center=true);
    }
}

module footprint(inset=0) {
    offset(r=2.9-inset) translate([2.9,2.9]) square([width-5.8,length-5.8]);
}

module side_guide_clearance(y0,y1) {
    both_sides() translate([-.05,y0,-.1])
        cube([guide_cut+.05,y1-y0,5.8]);
}

module original_fittings() {
    difference() {
        union() {
            import("../v94-tampas-alinhadas/tampa-aa.stl",convexity=10);
            translate([0,67.23,0])
                import("../v94-tampas-alinhadas/tampa-esp.stl",convexity=10);
        }
        side_guide_clearance(0,latch_band[0]);
        side_guide_clearance(latch_band[1],length);
    }
}

module roof(pitch=step) {
    difference() {
        translate([0,0,roof_base]) linear_extrude(lid_top-roof_base) footprint();
        translate([0,0,19.44]) linear_extrude(3.25)
            lattice(5.1,52.5,4,97,[
                [14.8,42.8,47.5,66.7], [20,38,0,8.4],
                [17.9,22.5,24.5,28.6], [33.8,38.4,24.5,28.6],
                [17.9,22.5,40.5,44.6], [33.8,38.4,40.5,44.6]
            ],pitch);
    }
    translate([0,0,19.43]) linear_extrude(roof_base-19.40)
        difference() { footprint(.10); footprint(1.84); }
    // The marking faces the inside so the outside can print flat on the bed.
    translate([29,5,roof_base-.67]) linear_extrude(.72)
        if ($children) children(); else mark();
}

module cover_fittings() {
    union() {
        intersection() {
            original_fittings();
            union() {
                translate([-1,-1,-1]) cube([width+2,length+2,20.41]);
                // Keep the original shield over the battery wires.
                translate([15.9,48.9,19.33]) cube([25.8,16.67,2.44]);
            }
        }
        // Join the existing guides and stops to the new roof across the cut plane.
        translate([0,0,19.32]) linear_extrude(roof_base-19.28)
            offset(delta=-.06) projection(cut=true)
                translate([0,0,-19.36]) original_fittings();
    }
}

module cover(pitch=step) {
    union() {
        cover_fittings();
        if ($children) roof(pitch) children(); else roof(pitch);
    }
}

if (modo==0) body(step) stencil();
if (modo==1) translate([0,0,15]) tray(step);
if (modo==2) cover();
if (modo==3) translate([0,length,lid_top]) rotate([180,0,0]) cover();
