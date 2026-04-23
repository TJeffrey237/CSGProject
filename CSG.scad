// the base
sphere(r=10);

// creating the ring indent
difference() {
    cylinder(r1 = 10, r2 = 10, h = 77);
    translate([0, 0, 8])
     rotate_extrude() {
        translate([10, 0, 0])
        circle(r = 1);
    }
}

// the head
rotate([-90, 0, 0])
translate([0, -110, 0])
rotate_extrude(angle = 180) {
    translate([30, 0, 0])
    circle(r = 15);
}

// the ring on the head
rotate([-90, 0, 0])
translate([0, -97, 0])
 rotate_extrude() {
    translate([5, 0, 0])
    circle(r = 1);
}

// rounding the faces on the head
translate([30, 0, 110])
sphere(r=15);

translate([-30, 0, 110])
sphere(r=15);

// star eyes
eye_height = 90;

module star(p = 5, r1 = 4, r2 = 10) {
    s = [for(i=[0:p*2]) [
        (i % 2 == 0 ? r1 : r2)*cos(180*i/p),
        (i % 2 == 0 ? r1 : r2)*sin(180*i/p)
    ]];
    polygon(s);
}

union() {
    rotate([-90, 0, 0])
    translate([17, -eye_height, 11])
    scale([0.7, 0.7, 3])
    linear_extrude(height=2) star(5, 6, 10);
    mirror([1, 0, 0])
    rotate([-90, 0, 0])
    translate([17, -eye_height, 11])
    scale([0.7, 0.7, 3])
    linear_extrude(height=2) star(5, 6, 10);
}

// X decorations
module X(size = 10, depth = 3, thickness = 2) {
    rotate([0, 0, 45])
    cube([size, depth, thickness], center = true);
    rotate([0, 0, -45])
    cube([size, depth, thickness], center = true);
}

for(i=[1:1:3]) {
    translate([0, 9.5, 65 - 15 * i])
    rotate([90, 0, 0])
    X(10, 3, 3);
}