// Envelope study of a commercially available four-AA series holder.
// Contacts, carrier retention, and latch engagement require verification.
modo=0;
module shell() {
 difference() {
  import("carcaca.stl",convexity=10);
  translate([10.9,-1,1.7]) cube([34.6,10,35.2]);
  translate([11.0,59.5,1.6]) cube([34.3,2.6,35.4]);
  // Clearance for the bridge as the cassette slides.
  translate([25.1,0,36.35]) cube([6.6,3.5,2.25]);
  // Pocket for provisional connector-board envelope.
  translate([18.8,64.8,14.3]) cube([19.4,1.8,12.4]);
  for(x=[20.2,36.8]) translate([x,64.7,20.5]) rotate([-90,0,0]) cylinder(d=1.7,h=4,$fn=32);
 }
}
module carrier() {
 difference() {
 union() {
  // Front face and integral handle.
  translate([11.45,-7.8,2]) cube([33.45,5,34.5]);
  translate([22.15,-11.2,16.3]) cube([12,3.5,5.4]);
  // Side rails leave the battery-loading faces open.
  translate([11.45,-3,16.6]) cube([1.8,60.6,5]);
  translate([43.55,-3,16.6]) cube([1.35,60.6,5]);
  // Lower shoes retain the holder and leave the loading faces accessible.
  for(x=[11.45,41.5]) translate([x,-3,3]) cube([3.4,60.6,1.8]);
  for(x=[11.45,43.55]) translate([x,55,4.5]) cube([1.35,2.6,13]);
  // Rear plate carries the future contact pads.
  translate([11.45,57.5,3]) cube([33.45,1.8,32.5]);
  translate([25.3,56,33.35]) cube([6.2,3.3,3.15]);
  translate([11.45,57.0,3]) cube([33.45,2.3,2.5]);
  // Candidate snap projections on compliant side beams.
  translate([10.65,8.3,18]) cube([.85,2.6,3]);
  translate([44.85,8.3,18]) cube([.85,2.6,3]);
 }
 // M2 pilot holes for the removable bridge and the moving PCB.
 for(y=[-5.3,58.0]) translate([28.4,y,33]) cylinder(d=1.6,h=4,$fn=32);
 for(x=[20.2,36.8]) translate([x,57.4,20.5]) rotate([-90,0,0]) cylinder(d=1.4,h=2,$fn=32);
 // Wire passages from the holder side to the moving contact board.
 for(x=[24.5,32.5]) translate([x,57.4,20.5]) rotate([-90,0,0]) cylinder(d=2.1,h=2,$fn=32);
 // Release both cantilever tips and provide front access.
 translate([11.35,-.2,16.4]) cube([2.1,1.8,5.4]);
 translate([43.45,-.2,16.4]) cube([1.6,1.8,5.4]);
 translate([12.65,1.6,16.4]) cube([.7,14.4,5.4]);
 translate([43.15,1.6,16.4]) cube([.4,14.4,5.4]);
 translate([10.9,-8,16.4]) cube([3.1,5.2,5.4]);
 translate([42.6,-8,16.4]) cube([2.9,5.2,5.4]);
 }
}
module holder_envelope() {
 // Specified outer body only; batteries and contacts extend beyond this box.
 translate([13.35,-2.6,5.5]) cube([30,57,27]);
}
module batteries() {
 for(x=[20.95,35.45],z=[11.85,26.15])
  translate([x,.5,z]) rotate([-90,0,0]) cylinder(d=14.2,h=50,$fn=48);
}
if(modo==0) shell();
if(modo==1) carrier();
if(modo==2) holder_envelope();
if(modo==3) batteries();
if(modo==4) translate([0,0,59.3]) rotate([-90,0,0]) carrier();

// Simplified visual aid, not a model of the specified commercial holder.
if(modo==5) union() {
 translate([13.35,-2.6,18.92]) cube([30,57,.16]);
 translate([13.35,-2.6,5.5]) cube([30,2.5,27]);
 translate([13.35,51.9,5.5]) cube([30,2.5,27]);
}
// Conceptual PCB and pogo locations. Not yet mounting or electrical design.
if(modo==6) for(x=[24.5,32.5])
 translate([x,60.9,20.5]) rotate([-90,0,0]) cylinder(d=1.03,h=4,$fn=48);
if(modo==7) difference() {
 translate([19,64.9,14.5]) cube([19,1.6,12]);
 for(x=[20.2,36.8]) translate([x,64.8,20.5]) rotate([-90,0,0]) cylinder(d=1.7,h=1.8,$fn=32);
 for(x=[24.5,32.5]) translate([x,64.8,17]) rotate([-90,0,0]) cylinder(d=1.2,h=1.8,$fn=32);
}
if(modo==8) for(x=[24.5,32.5])
 translate([x,60.9,20.5]) rotate([-90,0,0]) cylinder(d=4,h=.035,$fn=48);
// Retaining bridge spans the commercial holder.
if(modo==9) difference() {
 union() {
 translate([25.3,-6.7,36.6]) cube([6.2,66.2,1.8]);
 for(y=[-2.6,51.3]) translate([25.3,y,32.6]) cube([6.2,1.4,4.05]);
 }
 for(y=[-5.3,58]) translate([28.4,y,36.5]) cylinder(d=2.3,h=2.1,$fn=32);
}
// Pad board, illustrated as a plain FR4 outline.
if(modo==10) difference() {
 translate([19,59.3,14.5]) cube([19,1.6,12]);
 for(x=[20.2,36.8]) translate([x,59.2,20.5]) rotate([-90,0,0]) cylinder(d=1.7,h=1.8,$fn=32);
 for(x=[24.5,32.5]) translate([x,59.2,20.5]) rotate([-90,0,0]) cylinder(d=1,h=1.8,$fn=32);
}

// Wire routing reference only; holder lead exit is not specified in the envelope.
if(modo==11) for(x=[24.5,32.5]) translate([x,54.4,20.5]) rotate([-90,0,0]) cylinder(d=1.3,h=3.3,$fn=32);
if(modo==12) for(x=[24.5,32.5]) translate([x,57.7,20.5]) rotate([-90,0,0]) cylinder(d=.75,h=3.2,$fn=32);
if(modo==13) translate([0,59.5,38.4]) rotate([180,0,0]) difference() {
 union() {
  translate([25.3,-6.7,36.6]) cube([6.2,66.2,1.8]);
  for(y=[-2.6,51.3]) translate([25.3,y,32.6]) cube([6.2,1.4,4.05]);
 }
 for(y=[-5.3,58]) translate([28.4,y,36.5]) cylinder(d=2.3,h=2.1,$fn=32);
}
