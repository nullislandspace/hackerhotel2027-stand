module foot() {
    rotate([0, 0, 90]) {
        difference() {
            rotate([0, 90, 0]) {
                union() {
                    cylinder(d=15, h=60, $fn=60);
                    sphere(d=15, $fn=60);
                    translate([0, 0, 60]) {
                        sphere(d=15, $fn=60);
                    }
                }
            }
            translate([-20, -20, -20]) {
                cube([100, 40, 20]);
            }
        }
    }
}

module connector() {
    frictionspace = 0.1;
    difference() {
        minkowski() {
            cube([15, 35, 6]);
            sphere(d=4, $fn=60);
        }
        color("red") {
            translate([2.5, 25.1, 1]) {
               cube([10+frictionspace, 12, 4+frictionspace]); 
            }
        }
    }
}

//foot();
//connector();

difference() {
    union() {
        translate([0, 0, 0]) {
            foot();
        }

        translate([75, 0, 0]) {
            foot();
        }
        footlength = 65;
        translate([0, 25, 0]) {
            rotate([0, 33, 0]) {
                cylinder(d=10, h=footlength, $fn=60);
                translate([0, 0, footlength]) {
                    sphere(d=10, $fn=60);
                }
            }
        }
        translate([75, 25, 0]) {
            rotate([0, -33, 0]) {
                cylinder(d=10, h=footlength, $fn=60);
                translate([0, 0, footlength]) {
                    sphere(d=10, $fn=60);
                }
            }
        }
        translate([30, 26.2, 50]) {
            rotate([90-25, 0, 0]) {
                connector();
            }
        }
    }
    translate([-20, -20, -10]) {
        color("red") {
            cube([120, 100, 10]);
        }
    }
}