// Compacta V117. Six AA cells and the V116 enclosure interfaces, millimeters.
use <../v116-energia/conjunto.scad>

modo = 0;
$fn = 48;
columns = [12.4, 28.8, 45.2];
levels = [10.15, 28.75];
cells_y = 8.2;
cells_length = 50.2;
guide_diameter = 15.2;
front_contacts_y = 7.35;
rear_contacts_y = 59.45;

module radial_hole(x, y, z, diameter, length) {
    translate([x,y,z]) rotate([-90,0,0]) cylinder(d=diameter,h=length);
}

module cells(y=cells_y, length=cells_length, diameter=14.5) {
    for (x=columns, z=levels) radial_hole(x,y,z,diameter,length);
}

module wire(points, diameter) {
    for (i=[0:len(points)-2]) hull()
        for (p=[points[i],points[i+1]]) translate(p) sphere(d=diameter,$fn=16);
}

// Front bridges make the portinhola removable. Both pack leads exit the rear.
module circuit(front=true, rear=true, leads=true, clearance=0) {
    left=columns[0]; middle=columns[1]; right=columns[2];
    low=levels[0]; high=levels[1];
    if (front)
        for (pair=[[[left,low],[middle,low]],[[right,low],[right,high]],[[middle,high],[left,high]]])
            bridge(pair,front_contacts_y,-1,.9+clearance);
    if (rear)
        for (pair=[[[middle,low],[right,low]],[[right,high],[middle,high]]])
            bridge(pair,rear_contacts_y,1,.9+clearance);
    if (leads)
        {
            wire([[left,rear_contacts_y,low],[left,62.5,low],[5.1,62.5,10.15],
                  [5.1,67.3,20],[5.1,94,21.5],[8,94,21.5]],1.8+clearance);
            wire([[left,rear_contacts_y,high],[left,62.2,high],[15.6,63.5,28.75],
                  [15.6,68.8,22],[12.6,72,21.5],[7.8,76,21.5]],1.8+clearance);
        }
}

module bridge(pair, y, side, diameter) {
    wire([[pair[0].x,y,pair[0].y],[pair[0].x,y+1.5*side,pair[0].y],
          [pair[1].x,y+1.5*side,pair[1].y],[pair[1].x,y,pair[1].y]],diameter);
}

module terminals(y, length) {
    for (x=columns, z=levels, dx=[-1.7,1.7])
        radial_hole(x+dx,y,z,1.45,length);
}

module seven() {
    for (p=[[[-1.35,2.55],[1.35,2.55]], [[1.35,2.55],[-.65,-2.55]]])
        hull() for (q=p) translate(q) circle(d=.76,$fn=16);
}

module case_digit() {
    multmatrix([[0,0,-1,2.05],[-1,0,0,56.25],[0,1,0,8.3],[0,0,0,1]])
        linear_extrude(2.2) seven();
}

module shell() {
    difference() {
        union() {
            import("../v116-energia/carcaca-v116.stl",convexity=10);
            translate([0,54.35,4.9]) cube([1.77,3.75,6.8]);
            holder();
        }
        case_digit();
        cells(1.4,57.6,guide_diameter);
        for (x=[7.95,44.45])
            translate([x,5.99,16.2]) cube([3.9,1.7,6.5]);
        circuit(false,true,true,.55);
        // Clearance for the guide and the shoulders of the new contact plate.
        for (y=[8.3,54.65]) translate([3.55,y,1.9]) cube([50.5,3.45,35.75]);
        translate([3.55,58.85,2.1]) cube([50.5,2.55,35.15]);
    }
}

module guide() {
    difference() {
        union() {
            for (y=[8.55,54.9]) translate([3.8,y,2.1]) cube([50,2.9,35.3]);
            for (x=[5.65,50.55], z=[3.6,18.0])
                translate([x,8.55,z]) cube([1.4,49.25,1.2]);
        }
        cells(8.0,51,guide_diameter);
    }
}

module rear_plate() {
    difference() {
        union() {
            difference() {
                import("../v116-energia/placa-linguetas.stl",convexity=10);
                translate([3,56,2.15]) cube([52,3.00,34.2]);
                translate([16.6,65.19,27.349]) cube([.38,.54,.004]);
            }
            translate([3.8,58.95,2.4]) cube([50,2.1,33.45]);
        }
        terminals(58.8,8);
        circuit(false,true,true,.55);
    }
}

module door() {
    difference() {
        translate([-169.55,-152.8,2.2])
            import("../v73-compacta-cabos/portinhola-original.stl",convexity=10);
        cells(7.8,2,guide_diameter);
        terminals(-3,13);
        circuit(true,false,false,.8);
    }
}

module bottom() {
    difference() {
        union() {
            import("../v116-energia/revisao-1.stl",convexity=10);
            translate([30.55,7.95,0]) cube([2.68,4.34,.72]);
        }
        translate([31.84,10.11,-.04]) mirror([0,1,0]) linear_extrude(.70)
            scale([.66,.66]) seven();
    }
}

module lid() {
    union() {
        difference() {
            import("../v116-energia/tampa-v116.stl",convexity=10);
            translate([31.22,94.9,-.95]) cube([3.03,5,.96]);
        }
        translate([32.57,97.4,.05]) scale([.82,-.53,-1])
            linear_extrude(.85) seven();
    }
}

if (modo==0) shell();
if (modo==1) bottom();
if (modo==2) lid();
if (modo==3) guide();
if (modo==4) rear_plate();
if (modo==5) door();
if (modo==6) cells();
if (modo==7) circuit();
if (modo==8) esp();
if (modo==9) buck();

if (modo==10) intersection() { shell(); cells(-1,59.4,15); }
if (modo==11) intersection() { shell(); guide(); }
if (modo==12) intersection() { shell(); rear_plate(); }
if (modo==13) intersection() { shell(); door(); }
if (modo==14) intersection() { guide(); cells(-1,59.4,15); }
if (modo==15) intersection() { door(); cells(); }
if (modo==16) intersection() { rear_plate(); cells(); }
if (modo==17) intersection() { circuit(); union() { guide(); shell(); front_rear(); } }
if (modo==18) intersection() { circuit(); union() { esp(); buck(); cells(); } }

if (modo==19) intersection() { guide(); rear_plate(); }
if (modo==20) intersection() { shell(); translate([0,101,47]) rotate([180,0,0]) lid(); }
if (modo==21) intersection() { shell(); translate([0,0,-15]) bottom(); }
if (modo==22) intersection() { guide(); translate([0,101,47]) rotate([180,0,0]) lid(); }
if (modo==23) output_plus();
if (modo==24) output_ground();

module front_rear() {
    door();
    rear_plate();
}
