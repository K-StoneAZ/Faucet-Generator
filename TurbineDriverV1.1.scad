//TurbinDriverV1.1
$fn = 100;
use<V1/TopStatorV1.scad>
//parameters
rotor_r = 40;
rotor_mag_plate = 4;

blade_count = 13;
blade_depth = rotor_r;
blade_width = 4;
blade_thickness = 14;
bucket_r = 10;
hub_r = 4;

// blade geometry
inner_r = hub_r;
outer_r = rotor_r;
entry_angle = 25;
exit_angle  = 60;
steps   = 12;

//magnets
magnet_r = 5;
magnet_h = 2.1;
//magnet_ir = 16;
magnet_or = rotor_r;
magnet_count = 8;
magnet_center_r = 34;

pivot_point_r = 2.5;

module magnet_pockets()
{
    for (i = [0 : magnet_count - 1])
    {
        angle = i * 360 / magnet_count;

        rotate([0, 0, angle])
        translate([magnet_center_r, 0, rotor_mag_plate-magnet_h])
        color("magenta")
        cylinder(h = magnet_h+0.1, r = magnet_r + 0.1, center = false);
    }
}
module blade()
{
    for (i = [0 : steps-1])
    {
        t1 = i / steps;
        t2 = (i+1) / steps;

        a1 = entry_angle + (exit_angle - entry_angle) * t1;
        a2 = entry_angle + (exit_angle - entry_angle) * t2;

        r1 = inner_r + (outer_r - inner_r) * t1 - blade_width/2;
        r2 = inner_r + (outer_r - inner_r) * t2 - blade_width/2;

        p1 = [r1*cos(a1), r1*sin(a1), 0];
        p2 = [r2*cos(a2), r2*sin(a2), 0];

        hull()
        {
            translate(p1)
                cylinder(h=blade_thickness, r=blade_width/2, center=false);

            translate(p2)
                cylinder(h=blade_thickness, r=blade_width/2, center=false);
        }
    }
}
module blades()
{
        for (i = [0:blade_count-1])
    {
        rotate([0,0,i * 360/blade_count])
        //color("red")
        blade();
    }
}

module rotor()
{
        difference()
    {
   // SOLID BODY
        union()
        {
        // Bottom pivot 
        translate([0,0,pivot_point_r])
            sphere(r = pivot_point_r);

        // Bottom plate 
        translate([0,0,2.5])
            cylinder(h = rotor_mag_plate, r = rotor_r);
    // Blade core
        translate([0,0,5.5])
            blades();

        // Top plate 
        translate([0,0,18.5])
        cylinder(h = rotor_mag_plate, r = rotor_r);

    // Top pivot (embedded)
        translate([0,0,22.5])
            sphere(r = pivot_point_r);
    }
    // CUTS
    // Bottom magnet 
    translate([0,0,2.5 + rotor_mag_plate])
        mirror([0,0,1])
            magnet_pockets();
    // Top magnet pockets
    translate([0,0,18.5])
        magnet_pockets();
    }   
}
intersection()
{
    rotor();
    
translate([-100,0.1,-100])
    cube([200,100,200]);
}
//stator();
