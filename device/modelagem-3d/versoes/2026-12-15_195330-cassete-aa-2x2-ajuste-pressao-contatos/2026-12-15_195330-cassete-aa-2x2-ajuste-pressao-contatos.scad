use <../2026-12-15_194540-cassete-aa-2x2-aros-na-placa-superior/2026-12-15_194540-cassete-aa-2x2-aros-na-placa-superior.scad>
use <../2026-12-15_193906-cassete-aa-2x2-postes-rabo-de-andorinha/2026-12-15_193906-cassete-aa-2x2-postes-rabo-de-andorinha.scad>

modo=0;
$fn=64;
shorten=1.2;
base_top=8.4;
plate_top=62.18-shorten;
post_top=plate_top-5.4;
post_center=16.625;
slot_width=2.62;

module terminal_seat(x,y,z_bottom,z_top,direction) {
    translate([x,y,z_bottom]) rotate([0,0,direction])
        difference() {
            cylinder(d=5.2,h=z_top-z_bottom);
            translate([-3,-slot_width/2,-.1])
                cube([6,slot_width,z_top-z_bottom+.2]);
        }
}

module base_with_contact_seats() {
    union() {
        base_with_sockets();
        terminal_seat(8.5,24.85,3.03,4.90,90);
        terminal_seat(24.8,8.55,3.03,4.90,90);
    }
}

module upper_with_contact_seats() {
    union() {
        upper_with_rings();
        terminal_seat(24.5,8.25,.88,2.77,0);
        terminal_seat(8.2,24.55,.88,2.77,0);
    }
}

module shortened_post() {
    extrude_toward_front(
        [[-3.09,base_top-1.93],[3.09,base_top-1.93],
         [2.12,base_top-.20],[2.12,post_top+.20],
         [3.09,post_top+1.93],[-3.09,post_top+1.93],
         [-2.12,post_top+.20],[-2.12,base_top-.20]],1.45,5.1);
}

if (modo==0) base_with_contact_seats();
if (modo==1) upper_with_contact_seats();
if (modo==2) translate([-post_center,post_top+1.93,3.65]) rotate([90,0,0]) shortened_post();
