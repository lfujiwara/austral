// A tessellated equilateral grid. Inset half the web from each shared edge.
pitch = 5.65;
rise = pitch*sqrt(3)/2;
web = .92;
rounding = .54;
guard = pitch/sqrt(3);

function centroid(v) = [(v[0].x+v[1].x+v[2].x)/3,(v[0].y+v[1].y+v[2].y)/3];
function overlaps_circle(p,c) = norm([p.x-c[0],p.y-c[1]]) < c[2]+guard;
function overlaps_box(p,b) =
    p.x > b[0]-guard && p.x < b[1]+guard &&
    p.y > b[2]-guard && p.y < b[3]+guard;

module tri_aperture(v,bounds,circles,boxes) {
    p=centroid(v);
    inside=min([for(a=v) a.x])>=bounds[0] && max([for(a=v) a.x])<=bounds[1]
        && min([for(a=v) a.y])>=bounds[2] && max([for(a=v) a.y])<=bounds[3];
    blocked=len([for(c=circles) if(overlaps_circle(p,c)) c])
        +len([for(b=boxes) if(overlaps_box(p,b)) b])>0;
    if(inside && !blocked)
        offset(r=rounding) offset(delta=-rounding) offset(delta=-web/2) polygon(v);
}

module dense_mesh(x0,x1,y0,y1,circles=[],boxes=[]) {
    bounds=[x0,x1,y0,y1];
    for(row=[floor(y0/rise):ceil(y1/rise)-1],
        col=[floor(x0/pitch)-1:ceil(x1/pitch)]) {
        x=(col+((row%2+2)%2)/2)*pitch;
        y=row*rise;
        tri_aperture([[x,y],[x+pitch,y],[x+pitch/2,y+rise]],bounds,circles,boxes);
        tri_aperture([[x+pitch/2,y+rise],[x+pitch,y],[x+1.5*pitch,y+rise]],bounds,circles,boxes);
    }
}

module dense_roof(x0,x1,y0,y1,z0,z1,circles=[],boxes=[]) {
    translate([0,0,z0]) linear_extrude(z1-z0)
        dense_mesh(x0,x1,y0,y1,circles,boxes);
}

module dense_side(x0,x1,y0,y1,z0,z1,circles=[],boxes=[]) {
    translate([0,y1,0]) rotate([90,0,0])
        dense_roof(x0,x1,z0,z1,0,y1-y0,circles,boxes);
}

module dense_end(x0,x1,y0,y1,z0,z1,circles=[],boxes=[]) {
    translate([x0,0,0]) rotate([90,0,90])
        dense_roof(y0,y1,z0,z1,0,x1-x0,circles,boxes);
}
