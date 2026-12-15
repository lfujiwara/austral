use <../2026-12-15_192409-cassete-aa-2x2-rasgos-rabichos-2p6mm/2026-12-15_192409-cassete-aa-2x2-rasgos-rabichos-2p6mm.scad>

modo=0;

if (modo==0) {
    difference() {
        cassette();
        lead_slots([8.5,24.8],[8.55,24.85],33.25,11.08);
    }
}
if (modo==1) pressure_plate();
