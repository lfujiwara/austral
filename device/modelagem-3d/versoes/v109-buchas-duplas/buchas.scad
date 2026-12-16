// 0: one paired half; 1: four paired halves; 2: eight reference halves.
use <../v63-compacta-buchas-press-fit/bucha.scad>

modo = 0;
$fn = 96;
probe_pitch = 53-14;
split_gap = .14;
row_pitch = 14;

module printable_half() {
    translate([0,0,-split_gap/2]) rotate([0,-90,0]) half();
}

module paired_half(link=true) {
    for (y=[0,probe_pitch]) translate([0,y,0]) printable_half();
    if (link)
        hull() for (y=[7,probe_pitch-7])
            translate([.70,y,0]) cylinder(d=1.10,h=2.2,$fn=32);
}

if (modo==0) paired_half();
if (modo==1 || modo==2)
    for (row=[0:3]) translate([row*row_pitch,0,0]) paired_half(link=modo==1);
