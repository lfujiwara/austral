// Study of one flexible contact on the V64 sliding plate, assembled with V67.
// The original plate mesh is included beside this file in assembly coordinates.
modo = 0;
$fn = 48;
x = 36.1;
z = 28.75;

module spring() {
    // Root overlaps the rear plate. A long thin arm rises towards the AA terminal.
    hull() {
        translate([x-8,59.8,z-2]) cube([1.5,1.6,4]);
        translate([x-6.8,59.6,z-2]) cube([1,1.2,4]);
    }
    hull() {
        translate([x-7,59.6,z-2]) cube([1,0.8,4]);
        translate([x-1.5,58.15,z-2]) cube([1,0.8,4]);
    }
    translate([x-1.7,58.15,z-2.4]) cube([3.4,0.8,4.8]);
}
module plate() {
    // The reference plate uses assembly coordinates.
    import("placa-montada.stl", convexity=8);
}
module relieved_plate() {
    difference() {
        plate();
        translate([x-6.4,58.7,z-2.8]) cube([9,2.2,5.6]);
    }
}
if (modo == 0) union() { relieved_plate(); spring(); }
if (modo == 1) spring();
if (modo == 2) intersection() { relieved_plate(); spring(); }
if (modo == 3) {
    // Diagrammatic bare conductor wound around the free end; not a routed harness.
    for (i=[-1,1])
        translate([x+i*0.6,58.55,z]) rotate([0,90,0])
            rotate_extrude() translate([2.7,0,0]) circle(d=0.3,$fn=16);
}

if (modo == 4) relieved_plate();
