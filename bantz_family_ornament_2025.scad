// Bantz Family 2025 Christmas Ornament - Refined Edition
// Designed for 3D printing

// ============ PARAMETERS ============
diameter = 90;
thickness = 3.5;
raised = 2;           // Height of raised elements for visibility
border = 5;
hook_size = 12;
hook_hole = 5;

// ============ ELEGANT OUTER FRAME ============
module decorative_frame() {
    // Main outer ring with smooth edge
    difference() {
        cylinder(h = thickness, d = diameter, $fn = 150);
        translate([0, 0, -0.5])
            cylinder(h = thickness + 1, d = diameter - border*2, $fn = 150);
    }

    // Inner accent ring (raised)
    translate([0, 0, thickness - 0.5])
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
}

// ============ CENTER DISC ============
module center_disc() {
    cylinder(h = thickness - 0.3, d = diameter - border*2 - 1, $fn = 150);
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
    w = size * 0.06;  // arm width

    // Six main arms with details
    for (i = [0:5]) {
        rotate([0, 0, i * 60]) {
            // Main arm - tapered
            hull() {
                cylinder(h = h, d = w * 2, $fn = 16);
                translate([0, size, 0])
                    cylinder(h = h, d = w * 0.6, $fn = 12);
            }

            // Branch pair at 75%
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

            // Branch pair at 50%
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

            // Small accent at 25%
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

    // Center decoration - hexagon with inner detail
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

    // Two leaves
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

    // Three berries
    translate([0, 16 * s, 0]) {
        cylinder(h = raised * 1.3, d = 4 * s, $fn = 20);
        translate([3 * s, 2 * s, 0])
            cylinder(h = raised * 1.3, d = 3.5 * s, $fn = 20);
        translate([-3 * s, 2 * s, 0])
            cylinder(h = raised * 1.3, d = 3.5 * s, $fn = 20);
    }
}

// ============ DECORATIVE SWIRL/FLOURISH ============
module flourish(length, h) {
    // Simple curved decorative line
    for (i = [0:20]) {
        t = i / 20;
        translate([length * t - length/2, sin(t * 180) * 3, 0])
            cylinder(h = h, d = 1.2 - t * 0.4, $fn = 12);
    }
}

// ============ MAIN ORNAMENT ============
module ornament() {
    // Base structure
    decorative_frame();
    center_disc();
    hook();

    // === TEXT ELEMENTS (most prominent) ===

    // "Bantz" - main family name
    translate([0, 24, thickness - 0.3])
        linear_extrude(height = raised)
            text("Bantz", size = 13, font = "Arial:style=Bold",
                 halign = "center", valign = "center");

    // "Family" - secondary
    translate([0, 10, thickness - 0.3])
        linear_extrude(height = raised * 0.9)
            text("Family", size = 10, font = "Arial:style=Bold",
                 halign = "center", valign = "center");

    // === CENTRAL SNOWFLAKE ===
    translate([0, -12, thickness - 0.3])
        snowflake(15, raised);

    // === YEAR ===
    translate([0, -30, thickness - 0.3])
        linear_extrude(height = raised)
            text("2025", size = 11, font = "Arial:style=Bold",
                 halign = "center", valign = "center");

    // === DECORATIVE ACCENTS ===

    // Holly sprigs flanking the snowflake - larger and more visible
    translate([-25, -14, thickness - 0.3])
        rotate([0, 0, 35])
            holly(0.65);

    translate([25, -14, thickness - 0.3])
        rotate([0, 0, -35])
            mirror([1, 0, 0])
                holly(0.65);

    // Stars in upper corners - larger
    translate([30, 20, thickness - 0.3])
        star(5, raised * 0.9);
    translate([-30, 20, thickness - 0.3])
        star(5, raised * 0.9);

    // Small stars near year
    translate([26, -30, thickness - 0.3])
        star(3.5, raised * 0.8);
    translate([-26, -30, thickness - 0.3])
        star(3.5, raised * 0.8);
}

// ============ RENDER ============
ornament();
