// 0–2: Base shell, ESP cover, AA cover. 3–5: Compact shell, ESP cover, AA roof.
// Extract v42-base.zip and v46.zip alongside this file before exporting.
modo = 0;
stroke = 0;
$fn = 48;

base_stations = [[20, 60], [104, 150]];
compact_stations = [[75, 94], [25.65, 41.35]];

module profile_along(left, right, outline, flex = 0) {
    translate([left, 0, 0]) rotate([90, 0, 90])
        linear_extrude(right - left)
            polygon([for (point = outline)
                [point.x - flex * min(1, pow(max(0, -point.y) / 12.8, 2)), point.y]]);
}

module on_sides(compact) {
    if (compact) {
        translate([0, 0, 40]) rotate([0, 0, 90]) children();
        translate([57.6, 0, 40]) mirror([1, 0, 0]) rotate([0, 0, 90]) children();
    } else {
        translate([0, 0, 60]) mirror([0, 1, 0]) children();
        translate([0, 124, 60]) children();
    }
}

module pillar(station) {
    profile_along(station - 3.8, station + 3.8, [
        [-.85, -19.5], [0, -19.5], [6.5, -16.45], [6.5, -10.75],
        [5.2, -10.75], [4.25, -12.95], [5.40, -12.95], [5.40, -16.1],
        [.75, -16.1], [.75, -.15], [-.85, -.15]
    ]);
}

module release_bar(stations) {
    left = stations[0];
    right = stations[1];
    middle = (left + right) / 2;
    pad_half_width = min(4.8, (right - left) / 2 - 4.15);

    for (station = stations) {
        profile_along(station - 2.85, station + 2.85, [
            [-1.2, .28], [-1.2, 1.85], [3.86, 1.85], [3.86, -15.55],
            [2.46, -15.55], [2.46, -.75], [1.68, .28]
        ], stroke);
        profile_along(station - 2.65, station + 2.65, [
            [3.60, -15.55], [3.85, -15.55], [5.15, -14.25],
            [5.15, -13.22], [3.60, -13.22]
        ], stroke);
    }

    profile_along(left - .15, right + .15, [
        [2.5, -13.85], [3.86, -13.85], [3.86, -10.2], [2.5, -10.2]
    ], stroke);
    profile_along(middle - pad_half_width, middle + pad_half_width, [
        [3.65, -14.35], [4.45, -14.35], [5.85, -12.95],
        [5.85, -11.15], [4.95, -10.25], [3.65, -10.25]
    ], stroke);
}

module original_shell(compact) {
    if (compact) translate([-25, -75, 0]) import("v46/corpo.stl", convexity = 10);
    else import("v42-base/corpo.stl", convexity = 10);
}

module original_cover(compact, battery) {
    if (compact) {
        if (battery)
            translate([-96, 141.77, 42.2]) rotate([180, 0, 0])
                import("v46/cobertura-aa.stl", convexity = 10);
        else
            translate([-96, 255, 42.2]) rotate([180, 0, 0])
                import("v46/tampa-esp.stl", convexity = 10);
    } else if (battery) import("v42-base/tampa-aa.stl", convexity = 10);
    else import("v42-base/tampa-esp.stl", convexity = 10);
}

module shell(compact) {
    union() {
        original_shell(compact);
        on_sides(compact)
            for (stations = compact ? compact_stations : base_stations)
                for (station = stations) pillar(station);
    }
}

module cover(compact, battery) {
    union() {
        difference() {
            original_cover(compact, battery);
            if (compact) {
                for (x = [12, 48], y = battery ? [2.9, 63.5] : [68.8, 97.5])
                    translate([x, y, 35.95]) cube([4.05, 2.4, 4.0]);
            } else if (battery) {
                for (x = [98, 143])
                    translate([x, .48, 56.9]) cube([14.2, 5.8, 3.1]);
                translate([118, 118.55, 47.5]) cube([14.2, 5.1, 12.5]);
            }
        }
        on_sides(compact)
            release_bar((compact ? compact_stations : base_stations)[battery ? 1 : 0]);
    }
}

if (modo == 0 || modo == 3) shell(modo == 3);
if (modo == 1 || modo == 2 || modo == 4 || modo == 5)
    cover(modo >= 3, modo == 2 || modo == 5);
