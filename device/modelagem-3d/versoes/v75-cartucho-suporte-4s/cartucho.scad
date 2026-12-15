// Envelope study of a commercially available four-AA series holder.
// Contacts, carrier retention, and latch engagement require verification.
modo=0;
module shell() {
 difference() {
  import("carcaca.stl",convexity=10);
  translate([10.9,-1,1.7]) cube([34.6,10,35.2]);
  translate([11.0,59.5,1.6]) cube([34.3,2.6,35.4]);
  // Pocket for provisional connector-board envelope.
  translate([18.8,63.3,14.3]) cube([19.4,1.8,12.4]);
 }
}
module carrier() {
 difference() {
 union() {
  // Front face and integral handle.
  translate([11.45,-4.8,2]) cube([33.45,5,34.5]);
  translate([22.15,-8.2,16.3]) cube([12,3.5,5.4]);
  // Side rails leave the battery-loading faces open.
  translate([11.45,0,16.6]) cube([1.8,57.6,5]);
  translate([43.55,0,16.6]) cube([1.35,57.6,5]);
  // Lower shoes retain the holder and leave the loading faces accessible.
  for(x=[11.45,41.5]) translate([x,0,3]) cube([3.4,57.6,1.8]);
  for(x=[11.45,43.55]) translate([x,55,4.5]) cube([1.35,2.6,13]);
  // Rear plate carries the future contact pads.
  translate([11.45,57.5,3]) cube([33.45,1.8,32.5]);
  translate([11.45,57.0,3]) cube([33.45,2.3,2.5]);
  // Candidate snap projections on compliant side beams.
  translate([10.65,8.3,18]) cube([.85,2.6,3]);
  translate([44.85,8.3,18]) cube([.85,2.6,3]);
 }
 // Release both cantilever tips and provide front access.
 translate([11.35,-.2,16.4]) cube([2.1,1.8,5.4]);
 translate([43.45,-.2,16.4]) cube([1.6,1.8,5.4]);
 translate([12.65,1.6,16.4]) cube([.7,14.4,5.4]);
 translate([43.15,1.6,16.4]) cube([.4,14.4,5.4]);
 translate([10.9,-5,16.4]) cube([3.1,5.2,5.4]);
 translate([42.6,-5,16.4]) cube([2.9,5.2,5.4]);
 }
}
module holder_envelope() {
 // Specified outer body only; batteries and contacts extend beyond this box.
 translate([13.35,.4,5.5]) cube([30,57,27]);
}
module batteries() {
 for(x=[20.95,35.45],z=[11.85,26.15])
  translate([x,3.5,z]) rotate([-90,0,0]) cylinder(d=14.2,h=50,$fn=48);
}
if(modo==0) shell();
if(modo==1) carrier();
if(modo==2) holder_envelope();
if(modo==3) batteries();
if(modo==4) translate([0,0,59.3]) rotate([-90,0,0]) carrier();

// Simplified visual aid, not a model of the specified commercial holder.
if(modo==5) union() {
 translate([13.35,.4,18.92]) cube([30,57,.16]);
 translate([13.35,.4,5.5]) cube([30,2.5,27]);
 translate([13.35,54.9,5.5]) cube([30,2.5,27]);
}
// Conceptual PCB and pogo locations. Not yet mounting or electrical design.
if(modo==6) for(x=[23.5,33.5])
 translate([x,59.4,20.5]) rotate([-90,0,0]) cylinder(d=1.03,h=4,$fn=48);
if(modo==7) translate([19,63.4,14.5]) cube([19,1.6,12]);
if(modo==8) for(x=[23.5,33.5])
 translate([x,59.3,20.5]) rotate([-90,0,0]) cylinder(d=4,h=.1,$fn=48);
