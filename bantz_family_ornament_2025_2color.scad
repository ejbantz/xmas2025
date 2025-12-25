// Bantz Family 2025 Christmas Ornament - TWO COLOR VERSION
// For Flashforge AD5X dual extruder
// Export PART 1 (base) and PART 2 (details) as separate STL files

// ============ CHOOSE WHICH PART TO EXPORT ============
// Set to 1 for base layer, 2 for raised details, 0 for preview both
EXPORT_PART = 0;  // Change this before exporting each STL

// ============ PARAMETERS ============
diameter = 90;
thickness = 3.5;
raised = 2;
border = 5;
hook_size = 12;
hook_hole = 5;

// ============ ELEGANT OUTER FRAME ============
module decorative_frame() {
    difference() {
        cylinder(h = thickness, d = diameter, $fn = 150);
        translate([0, 0, -0.5])
            cylinder(h = thickness + 1, d = diameter - border*2, $fn = 150);
    }
}

// ============ CENTER DISC ============
module center_disc() {
    cylinder(h = thickness, d = diameter - border*2 - 0.5, $fn = 150);
}

// ============ HANGING HOOK ============
module hook() {
    translate([0, diameter/2 + 2, 0]) {
        difference() {
            hull() {
                cylinder(h = thickness, d = hook_size, $fn = 40);
                translate([0, -hook_size/2 - 2, 0])
                    cylinder(h = thickness, d = hook_size * 0.7, $fn = 40);
            }
            translate([0, 0, -0.5])
                cylinder(h = thickness + 1, d = hook_hole, $fn = 30);
        }
    }
}

// ============ INTRICATE SNOWFLAKE ============
module snowflake(size, h) {
    w = size * 0.06;

    for (i = [0:5]) {
        rotate([0, 0, i * 60]) {
            hull() {
                cylinder(h = h, d = w * 2, $fn = 16);
                translate([0, size, 0])
                    cylinder(h = h, d = w * 0.6, $fn = 12);
            }

            translate([0, size * 0.75, 0]) {
                for (a = [35, -35]) {
                    rotate([0, 0, a])
                        hull() {
                            cylinder(h = h, d = w * 1.2, $fn = 12);
                            translate([0, size * 0.2, 0])
                                cylinder(h = h, d = w * 0.4, $fn = 10);
                        }
                }
            }

            translate([0, size * 0.5, 0]) {
                for (a = [45, -45]) {
                    rotate([0, 0, a])
                        hull() {
                            cylinder(h = h, d = w, $fn = 12);
                            translate([0, size * 0.18, 0])
                                cylinder(h = h, d = w * 0.35, $fn = 10);
                        }
                }
            }

            translate([0, size * 0.28, 0]) {
                for (a = [55, -55]) {
                    rotate([0, 0, a])
                        hull() {
                            cylinder(h = h, d = w * 0.8, $fn = 10);
                            translate([0, size * 0.1, 0])
                                cylinder(h = h, d = w * 0.3, $fn = 8);
                        }
                }
            }
        }
    }

    cylinder(h = h, d = w * 5, $fn = 6);
    translate([0, 0, h - 0.3])
        cylinder(h = 0.5, d = w * 3, $fn = 6);
}

// ============ DECORATIVE STAR ============
module star(r, h) {
    linear_extrude(height = h)
        polygon([for (i = [0:9])
            let(rad = i % 2 == 0 ? r : r * 0.4)
            [rad * cos(i * 36 - 90), rad * sin(i * 36 - 90)]
        ]);
}

// ============ HOLLY SPRIG ============
module holly(scale_f) {
    s = scale_f;

    for (angle = [-25, 25]) {
        rotate([0, 0, angle])
            scale([s, s, 1])
                linear_extrude(height = raised)
                    polygon([
                        [0, 0], [1.5, 2], [1, 4], [2, 6], [1.5, 8],
                        [2.5, 10], [2, 12], [3, 14], [1.5, 15],
                        [0, 14], [-1.5, 15], [-3, 14], [-2, 12],
                        [-2.5, 10], [-1.5, 8], [-2, 6], [-1, 4], [-1.5, 2]
                    ]);
    }

    translate([0, 16 * s, 0]) {
        cylinder(h = raised * 1.3, d = 4 * s, $fn = 20);
        translate([3 * s, 2 * s, 0])
            cylinder(h = raised * 1.3, d = 3.5 * s, $fn = 20);
        translate([-3 * s, 2 * s, 0])
            cylinder(h = raised * 1.3, d = 3.5 * s, $fn = 20);
    }
}

// ============ PART 1: BASE LAYER ============
// Color 1 - Print this first (bottom)
module base_layer() {
    decorative_frame();
    center_disc();
    hook();
}

// ============ PART 2: RAISED DETAILS ============
// Color 2 - Print on top of base
module detail_layer() {
    // Inner accent ring
    translate([0, 0, thickness])
    difference() {
        cylinder(h = raised * 0.6, d = diameter - border*2 + 2, $fn = 150);
        translate([0, 0, -0.5])
            cylinder(h = raised + 1, d = diameter - border*2 - 3, $fn = 150);
    }

    // Decorative beads around the border
    for (i = [0:35]) {
        rotate([0, 0, i * 10])
            translate([diameter/2 - border/2, 0, thickness])
                sphere(d = 2.2, $fn = 16);
    }

    // "Bantz" text
    translate([0, 24, thickness])
        linear_extrude(height = raised)
            text("Bantz", size = 13, font = "Arial:style=Bold",
                 halign = "center", valign = "center");

    // "Family" text
    translate([0, 10, thickness])
        linear_extrude(height = raised * 0.9)
            text("Family", size = 10, font = "Arial:style=Bold",
                 halign = "center", valign = "center");

    // Snowflake
    translate([0, -12, thickness])
        snowflake(15, raised);

    // "2025"
    translate([0, -30, thickness])
        linear_extrude(height = raised)
            text("2025", size = 11, font = "Arial:style=Bold",
                 halign = "center", valign = "center");

    // Holly sprigs
    translate([-25, -14, thickness])
        rotate([0, 0, 35])
            holly(0.65);

    translate([25, -14, thickness])
        rotate([0, 0, -35])
            mirror([1, 0, 0])
                holly(0.65);

    // Stars in corners
    translate([30, 20, thickness])
        star(5, raised * 0.9);
    translate([-30, 20, thickness])
        star(5, raised * 0.9);
    translate([26, -30, thickness])
        star(3.5, raised * 0.8);
    translate([-26, -30, thickness])
        star(3.5, raised * 0.8);
}

// ============ RENDER BASED ON EXPORT_PART ============
if (EXPORT_PART == 1) {
    // Export base layer only
    color("white") base_layer();
}
else if (EXPORT_PART == 2) {
    // Export detail layer only
    color("red") detail_layer();
}
else {
    // Preview mode - show both with colors
    color("white") base_layer();
    color("red") detail_layer();
}
