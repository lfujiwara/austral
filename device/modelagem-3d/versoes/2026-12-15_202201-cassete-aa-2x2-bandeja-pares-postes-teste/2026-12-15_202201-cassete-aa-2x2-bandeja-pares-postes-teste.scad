use <../2026-12-15_193906-cassete-aa-2x2-postes-rabo-de-andorinha/2026-12-15_193906-cassete-aa-2x2-postes-rabo-de-andorinha.scad>

modo=0;
base_top=8.4;
post_top=62.18-1.2-5.4;
post_center=16.625;
delta=[-5,-3,2][modo];

module post_with_course_adjustment(adjustment) {
    adjusted_top=post_top+adjustment;
    extrude_toward_front(
        [[-3.09,base_top-1.93],[3.09,base_top-1.93],
         [2.12,base_top-.20],[2.12,adjusted_top+.20],
         [3.09,adjusted_top+1.93],[-3.09,adjusted_top+1.93],
         [-2.12,adjusted_top+.20],[-2.12,base_top-.20]],1.45,5.1);
}

translate([-post_center,post_top+delta+1.93,3.65])
    rotate([90,0,0]) post_with_course_adjustment(delta);
