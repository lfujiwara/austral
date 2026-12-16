include <../v110-carcaca-aliviada/compacta.scad>

esp_grille = [7.7, 49.9, 71.3, 94.5];

function signed_root(x) = sign(x)*sqrt(abs(x));

function grille_slot(length, width, depth, n=48) =
    let(blend=[.22,.34],
        a=length/2-blend.x,
        b=width/2-blend.x,
        path=[for (i=[0:n-1])
            let(t=i*360/n) [a*signed_root(cos(t)), b*signed_root(sin(t))]],
        normals=[for (p=path) unit([(p.x/a)^3/a, (p.y/b)^3/b])],
        profile=bezier_curve([[1,0],[.5,0],[.25,0],[0,.25],[0,.5],[0,1]],6),
        edge=[for (p=profile) [p.x*blend.x,p.y==0 ? -.00004 : p.y*blend.y]],
        rows=concat(edge,[for (p=reverse(edge)) [p.x,depth-p.y]]))
    vnf_vertex_array([for (r=rows) [for (i=[0:n-1])
        let(p=path[i]+r.x*normals[i]) [p.x,p.y,r.y]]],
        col_wrap=true,caps=true,reverse=true);

module interior_floor() {
    windows(3.2,54.4,3.2,97.8,concat(floor_zones,[esp_grille]),
        interior_cut,mini=mini_interior,relief=1);
    mesh = grille_slot(17.2,3.6,floor_skin);
    for (x=[17.8,39.8],y=[75,80.5,86,91.5])
        translate([x,y,0]) cut_mesh(mesh);
}
