use <../v101-cassete-trava-t/cassete.scad>
use <../v98-cassete-batentes/cassete.scad>

modo = 0; // 0 base, 1 lid, 2 post
$fn = 48;
hook = .84;
post_length = 50.64;
entry = -7.2;
pocket = -4.95;
stop = .46;
center_x = 16.625;

module track(height) {
    shoulder = height - .03;
    floor_z = height - 2.18 - hook;
    translate([center_x,entry-.1,floor_z]) {
        translate([-2.88,0,0]) cube([5.76,stop-entry+.1,5]);
        translate([-4.2,0,0]) cube([8.4,stop-entry+.1,shoulder-hook-floor_z]);
        translate([-4.2,pocket-entry+.1,0]) cube([8.4,stop-pocket,shoulder-floor_z]);
    }
}

module cover(upper) {
    height = upper ? 5.4 : 8.4;
    difference() {
        union() {
            prior_cover(upper);
            difference() {
                clips(height,upper) blank_receiver(height);
                for (x=upper ? [8.2,24.5] : [8.5,24.8],
                     y=upper ? [8.25,24.55] : [8.55,24.85])
                    translate([x,y,-.1]) cylinder(d=15.25,h=height+1.45);
            }
        }
        clips(height,upper) track(height);
    }
}

if (modo < 2) cover(modo == 1);
else solid_leg(post_length);
