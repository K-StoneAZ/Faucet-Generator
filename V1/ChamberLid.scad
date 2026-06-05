// ChamberLid.scad
$fn = 100;

// PARAMETERS
lid_d = 19.5;
lid_r = lid_d/2;
lid_h = 1.5;

flange_x = 30;   // -15 to +15
flange_y = 6;    // -3 to +3
flange_h = 1.5;

// BASE CYLINDER
// Starts at Z = 0
module build_lid()
{
cylinder(h = lid_h, r = lid_r, center = true);

// FLANGE (single cube)
// Centered in X/Y

translate([0, 0, 0])
cube([flange_x, flange_y, flange_h], center = true);
// CONE PIVOT to Rotor
hull()
    {// move to top surface
    translate([0, 0, lid_h/2])
        cylinder(h = 0.1, r = 1, center = false);
    translate([0,0, lid_h/2+1])
        sphere(0.5);
    }    
    
difference(){
    union(){
//Pivot cup to upper magnetic coupling
translate([0, 0, -0.5 - lid_h/2])
cylinder(h = 1, r =1.5, center = false);
    }
    // Sphere
    translate([0,0,-(lid_h/2 + 0.5)])
        sphere(r = 0.6);
}
}
build_lid();
    
    