//ImpellerCoupler2.scad
// Fluid driven rotor
$fn = 100;
blade_h     = 4;
blade_len   = 5;
blade_width = 2;
base_r = 0.85;

blade_count = 6;

rotor_d = 14.5;
rotor_r = 7.25;

offset = 2.25;

shaft_height = blade_h;
shaft_base_r = 2.5;
shaft_tip_sphere_r = 0.5;

spacer_thickness = 1;

carrier_thickness = 2;
magnet_dia = 5.2;
magnet_depth = 2.1;
magnet_r = rotor_r * 0.6;

module magnet_carrier()
{
    //Magnetic power takeoff
    difference()
    {
        // Base disc
        cylinder(h = carrier_thickness,
                 r = rotor_r,
                 center = false);

        // Magnet pockets
        for(i = [0:3])
        {
            rotate([0,0,i * 90])
                translate([magnet_r, 0, 0])   cylinder(h = magnet_depth, r = magnet_dia/2, center = false);
        }
    }
}

module rotor_spacer()
{
    translate([0, 0, blade_h])
        cylinder(h = spacer_thickness,
    r = rotor_r, center = false);
}
module shaft()
{
    hull()
    {
        // Bottom pivot sphere (below origin)
        translate([0, 0, -7])
            sphere(r = shaft_tip_sphere_r);

        // Top “base” of shaft
        translate([0, 0, shaft_height])
            cylinder(h = 0.01, r = shaft_base_r, center = false);
    }
}

module blade_blank()
{
    translate([offset, -blade_width/2, 0])
        cube([blade_len, blade_width, blade_h]);
}
module blade_cutter()
{
    hull()
    {
    // ROOT DISCHARGE
            translate([offset, 1, 0.0])
                scale([1, 0.65, 0.8])
                sphere(r = base_r);

            translate([4.1, 0.5, 1.0])
                scale([1.0, 0.7, 0.9])
                sphere(r = base_r);
    }

    // ZONE B: MID SKEW / FLOW TURNING
    hull()
    {
    translate([4.1, 0.5, 1.0])
                scale([1.0, 0.7, 0.9])
                sphere(r = base_r);

    translate([6.0, 0.2, 1.5])
                scale([1.0, 0.9, 1.5])
                sphere(r = base_r);
    }

        // ZONE C: TIP IMPACT
    hull()
    {
            translate([6.0, 0.2, 1.5])
                scale([1.0, 0.9, 1.5])
                sphere(r = base_r);
            translate([offset + blade_len, blade_width/2, blade_h/2])
                scale([2, 1, blade_h / 2])
                sphere(r = base_r);
    }
}
module blade()
{
    difference()
    {
        blade_blank();

        blade_cutter();
    }
}
module rotor_blades()
{
    for(i = [0 : blade_count - 1])
    {
        rotate([0,0,i * 360/blade_count])
            blade();
    }
}
module build_impeller()
{
difference(){
union()
{
    shaft();
    rotor_blades();
    rotor_spacer();
        translate([0,0,blade_h + spacer_thickness])  magnet_carrier();
}
//Upper pivot cup
    translate([0, 0, blade_h + spacer_thickness+carrier_thickness])
    color("red",0.5)
    sphere(r = 0.6);
}
}
build_impeller();
