modo = 0; // 0: bridge. 1: output. 2–3: insertion with deflected keepers.
$fn = 36;

lane_offset = 8.3;
seat_width = 0.98;
entry_width = 1.58;
module_height = 11.2;

module slab(x0, x1, y0, y1, z0, z1) {
    translate([x0,y0,z0]) cube([x1-x0,y1-y0,z1-z0]);
}

module wire_slot(y) {
    slab(-1.60,0.1,y-seat_width/2,y+seat_width/2,-0.1,5.80);
    hull() {
        slab(-1.60,0.1,y-entry_width/2,y+entry_width/2,-0.1,0.02);
        slab(-1.60,0.1,y-seat_width/2,y+seat_width/2,1.70,1.79);
    }
}

module integral_keeper(y, open) {
    profile = [
        [-4.67,8.60],[-3.46,8.60],[-3.48,4.55],[-3.44,3.75],
        [-2.27,3.51],[-2.15,2.99],[-3.10,1.95],[-4.40,1.95],[-4.56,4.70]
    ];
    translate([0,y+0.64,0]) rotate([90,0,0])
        linear_extrude(1.28)
            polygon([for (p=profile)
                [p.x-(open ? 0.85*min(1,(8.60-p.y)/4.2) : 0),p.y]]);
}

module wire_module(output, open) {
    keeper_offset = output ? lane_offset : 5.0;

    difference() {
        translate([-2.7,0,0])
            linear_extrude(module_height)
                offset(r=0.65) square([4.10,26.70],center=true);

        if (output)
            for (side = [-1,1])
                let(y=side*lane_offset)
                    slab(-4.08,-1.44,y-1.25,y+1.25,-0.1,module_height+0.1);
        else
            slab(-4.08,-1.44,-11.5,11.5,-0.1,7.15);

        for (side = [-1,1]) {
            wire_slot(side*lane_offset);
            let(y=side*keeper_offset)
                slab(-5.5,-3.31,y-1.03,y+1.03,0.82,7.60);
        }
    }

    for (side = [-1,1]) integral_keeper(side*keeper_offset,open);
}

wire_module(modo%2==1,modo>=2);
