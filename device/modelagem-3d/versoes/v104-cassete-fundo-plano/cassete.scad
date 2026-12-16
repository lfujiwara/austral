use <../v100-cassete-rabichos-035/cassete.scad>
use <../v102-cassete-gancho/cassete.scad>

modo = 0; // 0 base, 1 lid
$fn = 64;

module all_seats(upper) {
    for (negative=[false,true]) seats(upper,negative) children();
}

module flat_cover(upper) {
    floor_z = upper ? 2.01 : 5.03;
    edge = upper ? 8.09 : 8.47;
    difference() {
        cover(upper);
        all_seats(upper) translate([0,0,-.1]) cylinder(d=14.8,h=12);
    }
    all_seats(upper) difference() {
        cylinder(d=14.94,h=floor_z);
        narrow_slot(edge,floor_z);
        anchor_holes(floor_z,floor_z);
    }
}

flat_cover(modo == 1);
