use <../2026-12-15_193906-cassete-aa-2x2-postes-rabo-de-andorinha/2026-12-15_193906-cassete-aa-2x2-postes-rabo-de-andorinha.scad>
use <../2026-12-15_192409-cassete-aa-2x2-rasgos-rabichos-2p6mm/2026-12-15_192409-cassete-aa-2x2-rasgos-rabichos-2p6mm.scad>

modo=0;
$fn=64;
contact_x=[8.2,24.5];
contact_y=[8.25,24.55];

module upper_rings() {
    difference() {
        for (x=contact_x,y=contact_y)
            translate([x,y,1.95]) difference() {
                cylinder(d=16.24,h=6.05);
                translate([0,0,-.1]) cylinder(d=15.05,h=6.25);
            }
        lead_slots(contact_x,contact_y,32.65,8.1);
    }
}

module upper_with_rings() {
    union() {
        upper_in_print_position();
        upper_rings();
    }
}

if (modo==0) upper_with_rings();
if (modo==1) {
    base_with_sockets();
    on_both_edges() upright_post();
    translate([.3,33.1,62.18]) rotate([180,0,0]) upper_with_rings();
}
