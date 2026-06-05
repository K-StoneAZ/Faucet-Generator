//MagRotor.scad
$fn = 150;

rotor_radius = 12.5;
rotor_height = 12;
shaft_size = 3;

shaft_z_start = -0.1;
shaft_z_end   = 12.1;

pocket_height = 11.1;
pocket_width  = 5.2;
pocket_depth  = 2.1;

pocket_z_start = 1.0;
pocket_z_end   = 12.1;

module pocket(){
  translate([
    -pocket_width / 2,
    8.5, pocket_z_start
    ])
    cube([
        pocket_width,
        pocket_depth,
        pocket_height
  ]);  
}

//Biuld
module magrotor()
{
    translate([0,13,0])
    rotate([-90,90,0])
difference()
{
    // ROTOR CYLINDER
    
    cylinder(
        r = rotor_radius,
        h = rotor_height
    );
    // CENTER SHAFT
    translate([
        -shaft_size / 2,
        -shaft_size / 2,
        shaft_z_start
    ])
        cube([
            shaft_size,
            shaft_size,
            shaft_z_end - shaft_z_start
        ]);

    // 8 MAGNET POCKETS
    
    for(i = [0:7])
    {
        rotate([0,0,i * 45])
            pocket();
    }
}
}

magrotor();