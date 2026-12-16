include <../v105-triangulos-maiores/compacta.scad>

// Keep the v105 mouth outline and extrude it through the panel.
function aperture(size,depth,n=48,blend=[lip,lip]) =
    let(path=[for (i=[0:n-1]) point_at(i*360/n)],
        sx=(size.x-2*blend.x)/(2*max([for (p=path) p.x])),
        sy=size.y/2-blend.x,
        contour=[for (i=[0:n-1])
            let(p=path[i])
            [sx*p.x,sy*(p.y-shape)]+blend.x*normal_at(i*360/n,[sx,sy])])
    vnf_vertex_array([for (z=[-.00004,depth+.00004])
        [for (p=contour) [p.x,p.y,z]]],col_wrap=true,caps=true,reverse=true);
