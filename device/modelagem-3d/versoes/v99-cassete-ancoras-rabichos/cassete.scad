use <../v98-cassete-batentes/cassete.scad>
use <../2026-12-15_195330-cassete-aa-2x2-ajuste-pressao-contatos/2026-12-15_195330-cassete-aa-2x2-ajuste-pressao-contatos.scad>

modo = 0; // 0 base, 1 upper plate
$fn = 48;
anchor_bore = 1.35;
anchor_radius = 1.85;

module anchor_positions(upper) {
    if (upper)
        for (x=[1.85,32.65-1.85], y=[3,30.0])
            translate([x,y,0]) rotate([0,0,x<16 ? -90 : 90]) children();
    else
        for (x=[4.5,28.8], y=[.85,33.4-.85])
            translate([x,y,0]) rotate([0,0,y<16 ? 0 : 180]) children();
}

module anchor_pad(height) {
    hull() for (y=[0,1.55])
        translate([0,y,0]) cylinder(r=anchor_radius,h=height);
}

module anchor_opening(height) {
    translate([0,0,-.1]) cylinder(d=anchor_bore,h=height+.2);
    translate([0,0,height-.40]) cylinder(d1=anchor_bore,d2=2.25,h=.45);
    hull() for (y=[-2,0])
        translate([0,y,.02]) sphere(r=.60,$fn=20);
}

module anchored_cover(upper) {
    height = upper ? 2.10 : 2.40;
    difference() {
        union() {
            children();
            difference() {
                anchor_positions(upper) anchor_pad(height);
                if (upper)
                    for (x=[8.2,24.5],y=[8.25,24.55])
                        translate([x,y,1.99]) cylinder(d=14.7,h=height);
            }
        }
        anchor_positions(upper) anchor_opening(height);
    }
}

if (modo==0)
    anchored_cover(false) reinforced_ends() base_with_contact_seats();
if (modo==1)
    anchored_cover(true) reinforced_ends(true) upper_with_contact_seats();
