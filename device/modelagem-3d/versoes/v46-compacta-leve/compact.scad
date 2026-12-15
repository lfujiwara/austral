// Extract both reference archives alongside this file. Parts use assembly coordinates.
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

// Two short end frames locate the cells. Open rails support the upper row.
module guide() {
    start=8;
    end=59.8;
    band=3.6;
    difference() {
        union() {
            for(y=[start,end-band])
                translate([11.4,y,1.8]) cube([33.5,band,34.9]);
            for(x=[11.4,43.4])
                translate([x,start,17.85]) cube([1.5,end-start,3.05]);
            translate([17.8,start,19.3]) cube([4.8,end-start,1.6]);
            translate([33.7,start,19.3]) cube([4.8,end-start,1.6]);
        }
        for(y=[start,end-band],x=xs,z=zs) {
            bore(x,z,y-.1,band+.2,15.2);
            translate([x,y-.01,z]) rotate([-90,0,0])
                cylinder(h=.75,d1=16.7,d2=15.2);
            translate([x,y+band-.74,z]) rotate([-90,0,0])
                cylinder(h=.75,d1=15.2,d2=16.7);
        }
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
            translate([8,0,2.2]) cube([41.6,2.4,33.4]);
            for(z=zs)
                translate([8,2.3,z-4.5]) cube([41.6,3.4,9]);
            sides() latch();
            for(i=[0,1]) {
                bore(xs[1-i],zs[i],5.6,2.6,9.8);
                bore(xs[i],zs[i],5.6,2.4,11);
            }
        }
        for(i=[0,1]) {
            z=zs[i];
            bore(xs[i],z,4.4,3.8,7.9);
            bore(xs[1-i],z,7.45,1,5.9);
            // Drop the insulated jumper into the groove from the battery side.
            translate([xs[0]-1.4,3.0,z-1.4])
                cube([xs[1]-xs[0]+2.8,5.4,2.8]);
        }
    }
}

module rear_plate() {
    difference() {
        translate([10.8,63.6,2.4]) rotate([90,0,0])
            translate([-170,-173,0]) import("v45/placa-traseira.stl",convexity=5);
        // Open the terminal holes to the closest edge for prewired contacts.
        for(z=zs) {
            translate([10,58.7,z-1.4]) cube([10.3,5.2,2.8]);
            translate([36,58.7,z-1.4]) cube([10,5.2,2.8]);
        }
    }
}

if(modo==0) body();
if(modo==1) roof();
if(modo==2) guide();
if(modo==3) door();

// Wire gauges. Exclude from printing.
if(modo==4) for(z=zs)
    hull() for(x=xs) translate([x,4.2,z]) sphere(d=2,$fn=24);
if(modo==5) rear_plate();
if(modo==6) for(z=zs) for(i=[0,1])
    hull() for(x=[xs[i],i==0?10:46])
        translate([x,62.8,z]) sphere(d=2,$fn=24);
