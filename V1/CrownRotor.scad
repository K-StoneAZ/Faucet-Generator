$fn = 100;
crown_od = 16;
rotor_h = 3;
tooth_h = 1.5;
tooth_count = 30;
pivot_seat = 0.6;
pivot_base_r = 1.5;
pivot_tip_r = 0.5;
magnet_d = 5.2;
magnet_h = 2.1;
magnet_count = 4;
magnet_od = 14.2;


module pivot_post()
{
    hull()
    {
        // Tip sphere
                translate([0, 0, 0.5])
        sphere(r = 0.5);

        // Base
        translate([0, 0, 1.5])
            cylinder(
                h = 0.01,
                r = 1.5,
                center = false
            );
    }
}
module rotor()
{
    difference()
    {
        // Main rotor body
                translate([0, 0, 1.5])
        cylinder(
            h = rotor_h,
            r = crown_od / 2,
            center = false
        );

        // Magnet pockets
        for(i = [0:magnet_count-1])
        {
        rotate([0,0,i * (360/magnet_count)])
        translate([magnet_od/2 - magnet_d/2, 0, -0.01])
             cylinder( h = magnet_h + 0.01, r = magnet_d / 2,      center = false );
        }
    // RELIEF CUTS 
    tooth_angle = 360 / tooth_count;
    tooth_radius = crown_od / 2;
        for(i = [0:tooth_count-1])
        {
    rotate([0,0,(i + 0.5) * tooth_angle])
    translate([tooth_radius, 0, 4.5])
    rotate([0,90,0])
    cylinder(h = 3, r = 0.5, center = true);
        }
    
      // Pivot cup 
    translate([0, 0, 4.5])
        sphere(r = pivot_seat); 
    }
}
module crown()
{
tooth_radius = crown_od / 2 - 0.0;
tooth_angle = 360 / tooth_count;

    // ADD: teeth

    for(i = [0:tooth_count-1])
    {
        rotate([0,0,i * tooth_angle])
        translate([tooth_radius, 0, 4.5])
        {
            rotate([0,-90,0])
            translate([0, 0, tooth_h/2])
            scale([1.2, 0.7, 1])
                cylinder(h = tooth_h, r = 0.5, center = true);
        }
    }
}
module build_crown()
{
pivot_post();
rotor();
crown();
}
build_crown();
