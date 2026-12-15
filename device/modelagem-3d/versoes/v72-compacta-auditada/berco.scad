// The source uses assembly coordinates; mode 1 places the guide on the bed.
modo=0;
if(modo==0) import("berco-montado.stl",convexity=10);
if(modo==1) translate([-1.8,-8,44.9]) rotate([0,90,0]) import("berco-montado.stl",convexity=10);
