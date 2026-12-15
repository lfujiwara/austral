modo=0;
slot_width=2.62;

module lead_slots(contact_x, contact_y, right_edge, depth) {
    for (y=contact_y, side=[0,1]) {
        x=side==0 ? -1 : contact_x[side]-.05;
        end_x=side==0 ? contact_x[side]+.05 : right_edge+1;
        translate([x,y-slot_width/2,-.1])
            cube([end_x-x,slot_width,depth+.1]);
    }
}

module cassette() {
    difference() {
        import("2026-12-15_192409-cassete-aa-2x2-rasgos-rabichos-2p6mm-referencia-cassete.stl",convexity=10);
        lead_slots([8.5,24.8],[8.55,24.85],33.25,5.12);
    }
}

module pressure_plate() {
    difference() {
        import("2026-12-15_192409-cassete-aa-2x2-rasgos-rabichos-2p6mm-referencia-placa.stl",convexity=10);
        lead_slots([8.2,24.5],[8.25,24.55],32.65,2.1);
    }
}

if(modo==0) cassette();
if(modo==1) pressure_plate();
