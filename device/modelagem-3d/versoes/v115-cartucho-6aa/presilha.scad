// Push onto the paired back edges before loading the AA cells.
modo=0;
gap=1.84;
reach=4.25;
span=5.6;
wall=1.2;
hook=.55;
module clip(){
 r=gap/2;
 linear_extrude(span) union(){
  for(side=[-1,1]) scale([side,1])
   polygon([[-.05,-3.8],[r+wall-.6,-3.8],[r+wall,-3.2],
            [r+wall,3.35],[r+.50,reach+.66],[r+.18,reach+.66],
            [r-hook,reach+.18],[r-hook,reach],[r,reach],
            [r,-2.05],[r-.35,-2.4],[-.05,-2.4]]);
  // Stop against the edge and keep the spring arms long.
  translate([-.38,-2.65]) square([.76,2.5]);
 }
}
if(modo==0) clip();
if(modo==1) for(side=[0,1])
 translate([16.65,49.7*side,side?37.7-span:21.3]) mirror([0,side,0]) clip();
