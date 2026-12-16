use <vazados.scad>

modo = 0; // 0–4 Compacta; 10–14 Pocket.
$fn = 40;
pocket = modo >= 10;
part = modo % 10;
length = 174;
width = pocket ? 53 : 48;
gap = .45;
offset_y = width + gap;
base_bottom = 1.56;
base_top = 3.30;
cover_top = 25.30;
wall = 1.8;
probe_x = [117,132,147,162];

module outline(x0,x1,w,lo,hi,r=2) {
    translate([(x0+x1)/2,0,lo]) linear_extrude(hi-lo)
        offset(r=r) square([x1-x0-2*r,w-2*r],center=true);
}

module screws(d,lo,hi) {
    for(x=[5.1,length-5.1], s=[-1,1])
        translate([x,s*(width/2-4.4),lo]) cylinder(d=d,h=hi-lo);
}

module sleeve_floor() {
    difference() {
        union() {
            outline(0,length,width,base_bottom,base_top);
            for(x=[5.1,length-5.1], side=[-1,1])
                translate([x,side*(width/2-4.4),.62]) cylinder(d=7.4,h=1.10);
        }
        screws(3.4,base_bottom-.1,base_top+.1);
        for(s=[-1,1]) scale([1,s,1])
            panel_openings(13,161,2.4,width/2-3.6,base_bottom-.1,base_top+.1,6);
    }
}

module side_ports() {
    for(x=probe_x)
        translate([x,width/2-.96,13.9]) rotate([90,0,0])
            linear_extrude(3.45,center=true)
                union() {
                    circle(d=10);
                    polygon([[-3.54,-3.54],[3.54,-3.54],[0,-7.07]]);
                }
}

module cover() {
    difference() {
        union() {
            difference() {
                outline(0,length,width,base_top,cover_top);
                outline(wall,length-wall,width-2*wall,base_top-.1,cover_top-1.58,1);
            }
            for(x=[5.1,length-5.1],s=[-1,1])
                translate([x,s*(width/2-4.4),5.05])
                    cylinder(d=6.2,h=cover_top-5.45);
        }
        screws(3.45,base_top-.1,cover_top+.1);
        side_ports();
        for(s=[-1,1]) scale([1,s,1]) {
            panel_openings(14,159,2.4,width/2-3.4,cover_top-1.64,cover_top+.1,6);
            side_openings(17,96,width/2-1.86,width/2+.11,11.0,18.0,4);
        }
        translate([-.1,-5.8,9.8]) cube([2.75,11.6,6.6]);
        // Open the near rim for the two routed leads at the terminal end.
        translate([152,-width/2-.1,17.1]) cube([9,2.75,6.2]);
    }
}

module cable(points,d=1.35) {
    for(i=[0:len(points)-2]) hull()
        for(j=[i,i+1]) translate(points[j]) sphere(d=d,$fn=12);
}

module leads(positive) {
    lane = positive ? 8.30 : -8.30;
    crossover = positive ? 156.9 : 154.1;
    side = offset_y-width/2;
    cable([[166.15,lane,20.3],[166.15,lane,23.1],[crossover,lane,23.1],
           [crossover,side-2,22.6],[crossover,side+3.5,22.28],
           [crossover,side+5.6,9.3],[108,offset_y+(positive?5:-5),8.1]]);
}

module probe_envelope() {
    translate([119,-9.6,6.9]) cube([27,19.2,8]);
    for(i=[0:3])
        cable([[probe_x[i],width/2+.28,13.9],[probe_x[i],13,13.9],
               [120+i*6,9.6,11.2]],3.5);
}

if(part==0) translate([0,offset_y,0]) sleeve_floor();
if(part==1) translate([0,offset_y,0]) cover();
if(part==2) leads(true);
if(part==3) leads(false);
if(part==4) translate([0,offset_y,0]) probe_envelope();
