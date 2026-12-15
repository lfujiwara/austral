use <../2026-12-15_192409-cassete-aa-2x2-rasgos-rabichos-2p6mm/2026-12-15_192409-cassete-aa-2x2-rasgos-rabichos-2p6mm.scad>

modo=0;
slot_width=2.62;
lower_x=[8.5,24.8];
lower_y=[8.55,24.85];

module cassette_4s() {
    difference() {
        union() {
            import("../2026-12-15_192409-cassete-aa-2x2-rasgos-rabichos-2p6mm/2026-12-15_192409-cassete-aa-2x2-rasgos-rabichos-2p6mm-referencia-cassete.stl",convexity=10);
            for (y=lower_y)
                translate([6.8,y-1.53,0]) cube([19.7,3.06,1.54]);
        }
        for (x=lower_x) {
            translate([x-slot_width/2,-1,-.1])
                cube([slot_width,35.4,2.4]);
            for (side=[0,1]) {
                y=side==0 ? -1 : lower_y[side]-.05;
                end_y=side==0 ? lower_y[side]+.05 : 34.4;
                translate([x-slot_width/2,y,-.1])
                    cube([slot_width,end_y-y,11.18]);
            }
        }
    }
}

module pressure_plate_4s() {
    difference() {
        union() {
            pressure_plate();
            translate([23.02,9.56,0]) cube([2.96,13.68,1.08]);
        }
        translate([8.18,24.55-slot_width/2,-.1])
            cube([16.34,slot_width,1.08]);
    }
}
if (modo==0) cassette_4s();
if (modo==1) pressure_plate_4s();
