include <BOSL2/std.scad>

lip = .20;
shape = .19;

// A regular periodic curve, strictly convex for 0 < shape < 1/4.
function point_at(t) = [cos(t)-shape*sin(2*t),sin(t)-shape*cos(2*t)];
function normal_at(t,s) = unit([s.y*(cos(t)+2*shape*sin(2*t)),
                                s.x*(sin(t)+2*shape*cos(2*t))]);

// Three collinear controls at each end give zero curvature at both joins.
function aperture(size,depth,n=48,blend=[lip,lip]) =
    let(path=[for (i=[0:n-1]) point_at(i*360/n)],
        sx=(size.x-2*blend.x)/(2*max([for (p=path) p.x])),
        sy=size.y/2-blend.x,
        profile=bezier_curve([[1,0],[.5,0],[.25,0],[0,.25],[0,.5],[0,1]],6),
        arc=[for (p=profile) [p.x*blend.x,p.y*blend.y]],
        // Overshoot each plane by 0.04 microns to avoid coplanar STL facets.
        edge=[for (p=arc) [p.x,p.y==0 ? -.00004 : p.y]],
        rows=concat(edge,[for (p=reverse(edge)) [p.x,depth-p.y]]))
    vnf_vertex_array([for (r=rows) [for (i=[0:n-1])
        let(p=path[i],q=[sx*p.x,sy*(p.y-shape)]+r.x*normal_at(i*360/n,[sx,sy]))
        [q.x,q.y,r.y]]],col_wrap=true,caps=true,reverse=true);
