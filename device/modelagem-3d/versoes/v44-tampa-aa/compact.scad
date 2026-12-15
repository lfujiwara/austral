// Extract the v43 archive alongside this file. All parts use assembly coordinates.
modo=0;
$fn=80;
xs=[20.2,36.1];
zs=[10.15,28.75];

module sides() {
    children();
    translate([57.6,0,0]) mirror([1,0,0]) children();
}

module bore(x,z,y,h,d) {
    translate([x,y,z]) rotate([-90,0,0]) cylinder(h=h,d=d);
}

module body() {
    difference() {
        union() {
            difference() {
                import("v43-compacta/corpo.stl",convexity=10);
                translate([-1,-1,1.8]) cube([60,7.1,35.1]);
                translate([8,5.8,1.8]) cube([40,42,35.5]);
            }
            sides() translate([0,0,1.7]) cube([1.8,6.3,35.4]);
            translate([0,0,36.9]) cube([57.6,3.04,3.1]);
            for (x=[9.5,45.2], y=[24,40])
                translate([x,y,1.65]) cube([1.7,5,13]);
            for (x=[8,44.5]) {
                translate([x,6,1.65]) cube([3.8,1.65,36]);
                translate([x,2.9,36.1]) cube([3.3,3.3,1.4]);
            }
            for(x=[10,44.1]) translate([x,60.15,1.65]) cube([2.2,1,13]);
        }
        sides() translate([-.1,1.55,21.5]) cube([2.1,4.85,10]);
    }
}

module roof() {
    difference() {
        import("v43-compacta/tampa-aa.stl",convexity=10);
        translate([16,2,35]) cube([24,5,5]);
        translate([16,23,35]) cube([24,23,2]);
    }
}

// Continuous sleeves keep the upper cells independent of the lower pair.
module guide() {
    difference() {
        union() {
            for (x=xs,z=zs) bore(x,z,8,51.8,17.6);
            for (x=[11.4,43.4]) translate([x,8,9]) cube([1.5,51.8,21]);
            translate([27.3,8,9]) cube([1.7,51.8,21]);
        }
        for (x=xs,z=zs) bore(x,z,7,54,15.2);
        translate([0,0,-1]) cube([60,61,2.8]);
        translate([0,0,36.7]) cube([60,61,5]);
    }
}

module latch() {
    translate([2.2,0,2.2]) cube([1.6,5.7,28.7]);
    translate([2.2,-2.8,22]) cube([3,3,8.9]);
    translate([2.2,0,2.2]) cube([7,5.7,4]);
    translate([0,0,22]) linear_extrude(8.9)
        polygon([[.45,1.95],[2.4,1.95],[2.4,5.7],[1.95,5.7],[.45,4]]);
}

module door() {
    difference() {
        union() {
            translate([8,0,2.2]) cube([41.6,5.7,33.4]);
            sides() latch();
            for(i=[0,1]) bore(xs[1-i],zs[i],5.6,2.53,8.6);
        }
        for(i=[0,1]) {
            z=zs[i];
            bore(xs[i],z,4.4,1.5,7.9);
            bore(xs[1-i],z,7.45,1,5.9);
            for(x=xs) bore(x,z,-.1,9,2.34);
            // Recess the jumper and secure it with two tie loops.
            hull() for(x=xs) bore(x,z,-.1,1.6,2.5);
            for(x=[25,31.3]) for(dz=[-2,2]) bore(x,z+dz,-.1,6,1.6);
        }
    }
}

if(modo==0) body();
if(modo==1) roof();
if(modo==2) guide();
if(modo==3) door();

// Insulated wire gauge for the two removable jumpers. Exclude from printing.
if(modo==4) for(i=[0,1]) {
    z=zs[i];
    path=concat([[xs[0],i==0?4.4:7.45,z]],
        [for(a=[180:10:270]) [xs[0]+1+cos(a),1.85+sin(a),z]],
        [for(a=[270:10:360]) [xs[1]-1+cos(a),1.85+sin(a),z]],
        [[xs[1],i==0?7.45:4.4,z]]);
    for(j=[1:len(path)-1]) hull()
        for(k=[j-1,j]) translate(path[k]) sphere(d=1.1,$fn=20);
}
