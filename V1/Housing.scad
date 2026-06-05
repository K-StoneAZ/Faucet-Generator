$fn = 100;

//housing top 38mm from crown

crown_pivot_z = 4;
pivot_r = 0.5;
pivot_cup_r = 0.6;

// heights
z0 = 4.5;
z1 = 28;
thick = 10;
width = 60;
length = 66;

// sizes
base_size = 0.8;
top_size  = 10;
x1 = 3;
//stator
rotor_x = 19;
rotor_y = 0;
rotor_z = 7;
rotor_r   = 12.5;
air_gap   = 0.5;

coil_r    = 2;
coil_len  = 20;

coil_center_r = rotor_r + air_gap + coil_r;

coil_angles = [0,90,180,270];

stator_wall = 2;

coil_z = 7;
    
// COIL
module coil_x()
{
    rotate([90,0,0])
        cylinder(h = coil_len, r = coil_r, center = true);
}

module coil_z()
{
    cylinder(h = coil_len, r = coil_r, center = true);
}

// GHOST COIL RING
module ghost_stator_coils()
{
    // TOP
    translate([rotor_x, 0, rotor_z + coil_center_r])
    color("orange",0.5)
    coil_x();

    // BOTTOM
    translate([rotor_x, 0, rotor_z - coil_center_r])
    color("orange",0.5)
    coil_x();

    // LEFT
    translate([rotor_x, -coil_center_r, rotor_z])
    color("orange",0.5)
    coil_z();

    // RIGHT
    translate([rotor_x, coil_center_r, rotor_z])
    color("orange",0.5)
    coil_z();
    
}

module pivot_support()
{
difference()
{
    union()
    {
// wedge (frustum) aligned on Z axis at origin
translate([0,0,z0])
linear_extrude(height = z1 - z0, scale = top_size / base_size)
square(base_size, center = true);
    hull ()
        {
        translate([0,0,5.5])
            cylinder(h=0.1,r = 0.8);
    translate([0,0,z0])
        sphere(r = pivot_r);
        }
 // top support block
    translate([0,0,z1+(thick/2 - 0.2)])
        cube([length, width, thick], center = true);
    
        }

    //pinion pivot cup
    translate([0.6, 0, 7.9])
        scale([1,1,1.2])
    sphere(r = pivot_cup_r);
    }
}
module stator()
{
 difference()
{
    //coil inner supports
    //top left
    translate([13,-21,28])
    rotate([0,90,0])
    color("red",0.2)
        cube([11,11,12]);
    // top face groove
    translate([14,-12,19.9])
    color("blue",0.5)
        cube([12,2.1,4.2]);
    // bottom face groove
    translate([14,-17.1,16.9])
    color("green",0.5)
        cube([12.1,4.2,2]);
}
//top right
difference()
{
    // support block
    translate([13,10,28])
    rotate([0,90,0])
    color("red",0.2)
        cube([11,11,12]);

    // top face groove
    translate([14,9.9,19.9])
    color("blue",0.5)
        cube([12,2.1,4.2]);

    // bottom face groove
    translate([14,12.9,16.9])
    color("green",0.5)
        cube([12.1,4.2,2]);
}
//bottom left
difference()
{
    // support block
    translate([13,-21,-3])
    rotate([0,90,0])
    color("red",0.2)
        cube([11,11,12]);

    // top face groove
    translate([14,-12,-10.1])
    color("blue",0.5)
        cube([12,2.1,4.2]);

    // bottom face groove
    translate([14,-17.1,-4.1])
    color("green",0.5)
        cube([12.1,4.2,2]);
}
//bottom right
difference()
{
    // support block
    translate([13,10,-3])
    rotate([0,90,0])
    color("red",0.2)
        cube([11,11,12]);

    // top face groove
    translate([14,9.9,-10.1])
    color("blue",0.5)
        cube([12,2.1,4.2]);

    // bottom face groove
    translate([14,12.9,-4.1])
    color("green",0.5)
        cube([12.1,4.2,2]);
}
//support walls
//Left
translate([13,-30,-14])
cube([12,9,42]);
//Right
translate([13,21,-14])
cube([12,9,42]);
//Bottom
translate([13,-30,-24])
cube([12,60,10]);
   
}
//BUILD/ Debug
module build_housing()
{
pivot_support();
stator();
ghost_stator_coils();
}
build_housing();
//pinion axle
%translate([0,0,7])    rotate([0,90,0])
    color("lightblue", 0.5)
    cylinder(h = 33, r = 0.5, center = false);

//mag rotor
%translate([13,0,7])    rotate([0,90,0])
    cylinder(h = 12, r = 12.5, center = false);
//pinion
%translate([6.5, 0, 7])
    color("red", 0.2)
    rotate([0,90,0])
    cylinder(h = 2, r = 2.6, center = false);
//crown
%translate([0, 0, 0.5])
    cylinder(h = 4, r = 8, center = false);
