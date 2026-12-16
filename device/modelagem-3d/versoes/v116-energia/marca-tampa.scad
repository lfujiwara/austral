
module segments(p){for(i=[0:len(p)-2])hull()for(j=[i,i+1])translate(p[j])circle(d=.75,$fn=16);}
module number_105(stencil=false){
 translate([-6.2,0])segments([[-1.5,2.8],[0,-2.8],[1.5,2.8]]);
 for(x=[-2.3,1])translate([x,0])segments([[-.8,1.8],[0,2.8],[0,-2.8]]);
 translate([4.6,0]){
  difference(){segments([[1.1,2.5],[.4,2.9],[-.8,2.2],[-1.2,.4],[-1.2,-1.8],[-.7,-2.6],[.6,-2.6],[1.2,-1.8],[1.2,-.5],[.6,.1],[-1.1,.1]]); if(stencil) translate([1.2,-1.25]) square([1.6,.75],center=true);}
  if(!stencil)segments([[-1.2,-1.8],[-1.2,.4]]);
 }
}

modo=0;
union(){
 import("revisao-3.stl",convexity=10);
 // In print orientation the external face is down; flip the inscription back for assembly.
 translate([28.8,97.4,.05]) scale([1,-1,-1]) linear_extrude(.85) scale([.82,.53]) number_105();
}
