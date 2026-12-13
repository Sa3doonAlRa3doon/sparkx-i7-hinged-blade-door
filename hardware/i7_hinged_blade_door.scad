// SPARKX i7 pusher door. Looking at the printer: hinge left, key right.
// Existing white side plates and blade are reused. Dimensions are millimeters.
part = "plate"; // [plate, door, hinge, keeper, key, closed, open]
min_gap = 56;
max_gap = 70;
preview_gap = 66;
$fn = 48;

eps = 0.04;
hinge_x = -30;
lock_x = 23.4;
pin_y = 36;
door_t = 5.8;
seat_t = 5.8;
shaft_d = 5.2;
shaft_clear = 5.8;
foot_half = 4.25;
foot_width = 3.1;
foot_top = -6.55;
foot_t = 2.35;
blade_back_stop = 20;
blade_drop = 6.8;
blade_bolt_y = 35.5;
detent_r = 5.8;
hinge_near = min_gap / 2 + hinge_x - 0.25;
hinge_far = max_gap / 2 + hinge_x + 0.25;
keeper_near = min_gap / 2 - lock_x - 0.25;
keeper_far = max_gap / 2 - lock_x + 0.25;

assert(min_gap >= 56 && max_gap <= 70 && max_gap >= min_gap);

module bracket_wall() {
    difference() {
        union() {
            translate([0,-5,-18]) cube([5.2,24.1,27]);
            translate([0,18.8,-seat_t]) cube([5.2,24.2,seat_t]);
            hull() {
                translate([0,18.8,-12.2]) cube([5.2,11,0.8]);
                translate([0,18.8,-seat_t]) cube([5.2,11,0.8]);
            }
        }
        for (y = [0,14.5]) {
            hull() for (z = [-14.5,5])
                translate([-eps,y,z]) rotate([0,90,0]) cylinder(d=3.7,h=5.2+2*eps);
        }
    }
}

module hinge_bracket() {
    difference() {
        union() {
            bracket_wall();
            translate([-7,28.5,-seat_t]) cube([17,14.5,seat_t]);
        }
        hull() for (x=[hinge_near,hinge_far])
            translate([x,pin_y,-seat_t-eps]) cylinder(d=3.7,h=seat_t+2*eps);
        // One M3 nut slides in from the outer end. A second nut jams underneath.
        translate([-7-eps,pin_y-2.93,-4.45])
            cube([hinge_far+3.5+7+eps,5.86,2.85]);
    }
}

module keeper_bracket() {
    difference() {
        union() {
            bracket_wall();
            translate([0,27.2,-seat_t]) cube([17.2,15.8,seat_t]);
            translate([-2,31,-seat_t]) cube([2+eps,11.5,seat_t]);
            // Rear stop makes the keyholes line up as the door closes.
            translate([1,27.2,-eps]) cube([15,1.28,1.9+eps]);
        }
        hull() for (x=[keeper_near,keeper_far])
            translate([x,pin_y,-seat_t-eps]) cylinder(d=shaft_clear,h=seat_t+2*eps);
        translate([keeper_near-foot_half-0.25,pin_y-1.8,-seat_t-eps])
            cube([keeper_far-keeper_near+2*(foot_half+0.25),3.6,seat_t+2*eps]);
    }
}

module door_bar() {
    difference() {
        union() {
            hull() {
                translate([hinge_x,pin_y,0]) cylinder(r=5.75,h=door_t);
                translate([lock_x,pin_y,0]) cylinder(r=7.3,h=door_t);
                translate([-10,28.5,0]) cube([20,15,door_t]);
            }
            translate([-9.25,29,-blade_drop])
                cube([18.5,14.5,blade_drop+eps]);
            translate([-6.5,blade_back_stop+1.9,-blade_drop])
                cube([13,7.3,blade_drop+eps]);
            // The rear of the existing 34 mm blade tab butts against this lip.
            translate([-5.2,blade_back_stop,-10.6]) cube([10.4,2.15,7.6]);
        }
        translate([hinge_x,pin_y,-eps]) cylinder(d=3.65,h=door_t+2*eps);
        translate([lock_x,pin_y,-eps]) cylinder(d=shaft_clear,h=door_t+2*eps);
        translate([lock_x-foot_half-0.25,pin_y-1.8,-eps])
            cube([2*(foot_half+0.25),3.6,door_t+2*eps]);
        for (point=[[detent_r,0],[0,detent_r]])
            translate([lock_x+point.x,pin_y+point.y,door_t-0.62])
                cylinder(d=2.45,h=0.62+eps);
        for (x=[-5,5]) {
            translate([x,blade_bolt_y,-blade_drop-eps])
                cylinder(d=3.65,h=door_t+blade_drop+2*eps);
            translate([x,blade_bolt_y,-blade_drop+4.2])
                cylinder(d=6.6,h=door_t+blade_drop-4.2+eps);
        }
    }
}

module turn_key() {
    union() {
        translate([-foot_half,-foot_width/2,foot_top-foot_t])
            cube([2*foot_half,foot_width,foot_t+eps]);
        translate([0,0,foot_top]) cylinder(d=shaft_d,h=door_t-foot_top+eps);
        translate([0,0,door_t]) cylinder(r=6.65,h=2.2);
        translate([detent_r,0,door_t-0.45]) cylinder(d1=1.1,d2=2.1,h=0.45+eps);
        hull() for (x=[-6.2,6.2])
            translate([x,0,door_t+2.1]) cylinder(d=4.8,h=4.1);
    }
}

module print_hinge() {
    // Deck top on the bed. The upright will print vertically.
    translate([0,0,9]) rotate([180,0,0]) hinge_bracket();
}

module print_keeper() {
    translate([0,0,9]) rotate([180,0,0]) keeper_bracket();
}

module print_door() {
    translate([0,0,door_t]) rotate([180,0,0]) door_bar();
}

module print_key() {
    translate([0,0,foot_t-foot_top]) turn_key();
}

module model_output() {
    if (part=="door") print_door();
    else if (part=="hinge") print_hinge();
    else if (part=="keeper") print_keeper();
    else if (part=="key") print_key();
    else if (part=="closed" || part=="open") {
        translate([-preview_gap/2,0,0]) hinge_bracket();
        translate([preview_gap/2,0,0]) mirror([1,0,0]) keeper_bracket();
        if (part=="open") translate([hinge_x,pin_y,0]) rotate([0,0,90])
            translate([-hinge_x,-pin_y,0]) door_bar();
        else {
            door_bar();
            translate([lock_x,pin_y,0]) rotate([0,0,90]) turn_key();
        }
    }
    else {
        translate([0,56,0]) print_door();
        translate([-27,0,0]) print_hinge();
        translate([12,0,0]) print_keeper();
        translate([-3,-15,0]) print_key();
    }
}

// With +Y towards the viewer, the viewer's right is -X.
mirror([1,0,0]) model_output();
