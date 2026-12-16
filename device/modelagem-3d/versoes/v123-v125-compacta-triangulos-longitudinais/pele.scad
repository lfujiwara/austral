module rounded_triangle(w,h,r) {
    offset(r=r) offset(delta=-r)
        polygon([[-w/2,-h/3],[w/2,-h/3],[0,2*h/3]]);
}

module fine_mesh(w,h) {
    size=h<14?4.15:5.15;
    rise=size*.85;
    pitch=size+1.8;
    row_pitch=rise+.95;
    columns=floor((w-1.9)/pitch);
    rows=max(1,floor((h-.8)/row_pitch));
    for(row=[0:rows-1],col=[0:columns-1]) {
        x=w/2+(col-(columns-1)/2)*pitch+(row%2-.5)*pitch/2;
        y=h/2+(row-(rows-1)/2)*row_pitch;
        if(x>=size/2 && x<=w-size/2)
            translate([x,y])
                rotate((col+row)%2?180:0)
                    rounded_triangle(size,rise,.59);
    }
}

module pane(w,h,envelope) {
    count=max(2,round(w/(envelope>20?16:14)));
    pitch=w/count;
    for(i=[0:count-1]) {
        a=pitch*i+.4;
        usable=pitch-2.45;
        translate([a,0]) for(turn=[0,180])
            translate([usable/2,h/2]) rotate(turn) translate([-usable/2,-h/2])
                offset(r=.94) offset(delta=-.94)
                    polygon([[0,0],[usable-2.0,0],[0,h-2.45]]);
    }
}

module clustered_mesh(w,h) {
    radius=h<12?2.65:5.2;
    tooth=h<12?2.60:4.65;
    pitch=radius*2+tooth+2.7;
    rows=h>22?2:1;
    columns=max(1,floor(w/pitch));
    for(row=[0:rows-1],col=[0:columns-1]) {
        x=w/2+(col-(columns-1)/2)*pitch+(rows==1?0:(row-.5)*pitch/3);
        y=rows==1?h/2:h/2+(row-.5)*(pitch-.7);
        if(x>radius+tooth/2 && x<w-radius-tooth/2)
            translate([x,y]) for(a=[0:60:300])
                rotate(a) translate([0,radius])
                    rounded_triangle(tooth,tooth*.87,h<12?.39:.63);
    }
}

module grille(x0,x1,y0,y1,z0,z1,style) {
    translate([x0,y0,z0])
        linear_extrude(z1-z0)
            intersection() {
                square([x1-x0,y1-y0]);
                if(style==0) fine_mesh(x1-x0,y1-y0);
                if(style==1) pane(x1-x0,y1-y0,y1-y0);
                if(style==2) clustered_mesh(x1-x0,y1-y0);
            }
}

module flank(x0,x1,y0,y1,z0,z1,style) {
    translate([0,y1,0]) rotate([90,0,0])
        grille(x0,x1,z0,z1,0,y1-y0,style);
}
