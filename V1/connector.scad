//connector.scad
// 1/4 inch hose connector
$fn = 100;
barb_face = 9.4;
barb_wall = 8;
module hose_barb()
{
    difference()
    {
        union()
        {
    // SEATING COLLAR
            translate([0,0,-4])
                cylinder(d=14, h=4);
hull()
{
    // Base anchor (larger footprint into cube)
    translate([0,0,-2])
        cylinder(d=13.0, h=0.1);

    // End of root transition
    translate([0,0,8])
        cylinder(d=8, h=0.1);
}
// CONTINUOUS CORE SPINE
            translate([0,0,0])
                cylinder(d=barb_wall, h=25);

            // Barb 1
            translate([0,0,10.5])
                cylinder(d1=barb_wall, d2=barb_face, h=0.5);

            translate([0,0,11.0])
                cylinder(d1=barb_face, d2=barb_wall, h=1.8);
            
             // Barb 2
            translate([0,0,13.5])
                cylinder(d1=barb_wall, d2=barb_face, h=0.5);

            translate([0,0,14.0])
                cylinder(d1=barb_face, d2=barb_wall, h=1.8);

            // Barb 3
            translate([0,0,16.5])
                cylinder(d1=barb_wall, d2=barb_face, h=0.5);

            translate([0,0,17.0])
                cylinder(d1=barb_face, d2=barb_wall, h=1.8);
     
            // Barb 4
            translate([0,0,19.5])
                cylinder(d1=barb_wall, d2=barb_face, h=0.5);

            translate([0,0,20.0])
                cylinder(d1=barb_face, d2=barb_wall, h=1.8);

            // Straight section
            translate([0,0,25])
                cylinder(d=8, h=1);

            // Lead-in tip
            translate([0,0,26])
                cylinder(d1=8, d2=6.8, h=4);
        }

        // Flow bore
        translate([0,0,-10])
            cylinder(d=5, h=50);
    }
}

hose_barb();
