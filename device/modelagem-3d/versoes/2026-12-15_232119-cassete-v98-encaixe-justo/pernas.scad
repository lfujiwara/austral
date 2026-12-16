use <../v98-cassete-batentes/cassete.scad>

modo = 0; // 0 to 3: pairs A to D
$fn = 48;

leg(49.04 - 2*modo, fit_offset=.10);
