// The USB opening is covered at the external wall; internal board clearance remains.
modo=0;
if(modo==0) union() {
    import("carcaca-v72.stl",convexity=10);
    translate([55.75,77.45,7.3]) cube([1.85,12.9,9.6]);
}
