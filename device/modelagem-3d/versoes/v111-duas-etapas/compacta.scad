// Keep the V105 triangular grid and protected zones. Use paired V109 bushings.
include <../v105-triangulos-maiores/compacta.scad>

module number_105(stencil=false) {
    translate([-6.3,0]) offset(r=.2)
        polygon([[-1.6,2.85],[-.19,-2.87],[.19,-2.87],[1.6,2.85],[1.1,2.85],[0,-1.55],[-1.1,2.85]]);
    for (x=[-2.6,1,4.6]) translate([x,0]) offset(r=.2)
        polygon([[-1.45,1.85],[-.2,2.9],[.25,2.9],[.25,-2.9],[-.25,-2.9],[-.25,2.2],[-1.15,1.45]]);
}
