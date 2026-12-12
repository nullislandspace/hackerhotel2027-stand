// Hackerhotel 2027 PCB, exported from KiCad 10 as STEP and tessellated by
// tools/step2scad.py.  1 OpenSCAD unit = 1 mm.
//
// Board: 95.36 x 99.88 x 1.51 mm, sitting on z = 0, centred near the origin
// (x -47.22..48.15, y -45.63..54.25).  The 13 holes are already drilled.

module board()
{
    import("hackerhotel2027_board.stl");
    // Patch the holes
    translate([-1, 48, 0]) {
        cube([3.5, 3.5, 1.5]);
    }
    translate([-25, -35, 0]) {
        cube([8, 8, 1.5]);
    }
    translate([-20, -30, 0]) {
        cube([8, 8, 1.5]);
    }
    translate([5, -26.5, 0]) {
        cube([8, 8, 1.5]);
    }
    translate([13, -34, 0]) {
        cube([8, 8, 1.5]);
    }

}

module fullholder() {
    difference() {
        translate([0, 0, -15.5]) {
            scale([1.1, 1.1, 15.5]) {
                board();
            }
        }
        union() {
            color("red") {
                translate([0, 0, 5]) {
                    scale([1.0, 1.0, 15]) {
                        board();
                    }
                }    
            }

            color("green") {
                translate([0, 0, -14]) {
                    scale([0.95, 0.95, 15]) {
                        board();
                    }
                }    
            }
        }
    }
}

union() {
    difference() {
        fullholder();
        union() {
            color("blue") {
                translate([-45, -55, -16]) {
                    cube([90, 40, 25]);
                }
                translate([-45, 35, -16]) {
                    cube([90, 40, 25]);
                }
                rotate([0, 0, 72]) {
                    translate([-45, 35, -16]) {
                        cube([90, 40, 25]);
                    }
                }
                rotate([0, 0, -72]) {
                    translate([-45, 35, -16]) {
                        cube([90, 40, 25]);
                    }
                }
            }
        }
    }

    translate([-5, -25, -15.5]) {
        cube([10, 20, 4]);
    }
}