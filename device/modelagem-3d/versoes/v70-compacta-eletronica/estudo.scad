// Concept based on Compacta v69; dimensions in mm.
modo=0;
$fn=32;
module body() {
    difference() {
        union() {
            import("carcaca-base.stl",convexity=10);
            // Raised ledges for a 43 x 21 mm reference converter, above the ESP.
            for(y=[72.7,95.6])
                translate([5.0,y,20.4]) cube([47.6,1.6,2.0]);
            // Ledges connect to the end walls, leaving the PCB and pin rows accessible.
            for(x=[2.1,51.9],y=[72.7,95.6])
                translate([x,y,1.7]) cube([3.5,1.6,20.7]);
            // Guides for a removable hold-down across the board, away from the USB opening.
            for(y=[69.0,96.6]) translate([5,y,10.5]) cube([2.4,1.8,7]);
        }
        // Clearance for the reference PCB, connector and the 30 header pins.
        translate([2.05,69.52,10.75]) cube([52.2,28.6,1.65]);
        for(y=[70.9,96.3],i=[0:14]) translate([8.75+i*2.54,y-.35,6.5]) cube([1.35,1.35,6]);
        translate([48.3,79.8,8.8]) cube([6.4,9.4,3.6]);
        // Two separated battery-output passages through the electronics partition.
        for(z=[27,30]) translate([46.5,64.1,z]) rotate([-90,0,0]) cylinder(d=2.3,h=5.3);
    }
}
module positive(x,z){
    translate([x-1.0,7.65,z-.25]) cube([2,1.5,.5]);
    translate([x-.25,7.65,z-1.0]) cube([.5,1.5,2]);
}
module negative(x,z){
    translate([x-1.0,7.65,z-.25]) cube([2,4,.5]);
}
module cradle(){
    union(){
        import("berco-base.stl",convexity=10);
        // Front-facing: upper left +, upper right -, lower left -, lower right +.
        positive(13,35.4); negative(43.3,35.4);
        negative(13,16.8); positive(43.3,16.8);
    }
}
module hold_down(){
    // Draft removable crossbar: interference fit and deflection not validated.
    difference() {
        union(){
            translate([5,70.6,13.3]) cube([2,26.6,1.5]);
            for(y=[69.2,96.7]) translate([5,y,11.4]) cube([2,1.8,3.4]);
        }
        esp_ref();
    }
}
module esp_ref(){
    // PCB reference and two rows of projecting male headers; not printed.
    translate([2.25,69.72,10.75]) cube([51.8,28.2,1.6]);
    for(y=[70.9,96.3],i=[0:14]) translate([9.1+i*2.54,y,8]) cube([.65,.65,11]);
    translate([48.5,80,9]) cube([6,9,3.2]);
}
module buck_ref(){ translate([7.3,74.5,22.4]) cube([43,21,14]); }
if(modo==0) body();
if(modo==1) cradle();
if(modo==2) hold_down();
if(modo==3) esp_ref();
if(modo==4) buck_ref();
if(modo==5) intersection(){body();esp_ref();}
if(modo==6) intersection(){body();buck_ref();}
if(modo==7) intersection(){hold_down();esp_ref();}
if(modo==8) intersection(){hold_down();buck_ref();}
if(modo==9) intersection(){body();hold_down();}
if(modo==10) intersection(){cradle(); for(x=[20.2,36.1],z=[10.15,28.75]) translate([x,8.2,z]) rotate([-90,0,0]) cylinder(d=14.5,h=50.2);}
