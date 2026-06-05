// eductor_inline.scad
$fn = 100;
use<connector.scad>;

// PARAMETERS

main_id   = 12.7;   // 1/2" pipe ID
socket_od = 18;     // slip socket body ID allowance
wall      = 3.5;

body_len  = 70;

throat_id = 8;

suction_id = 5;
suction_od = 10;

// BODY

module eductor_inline()
{
    difference()
    {
        union()
        {
// Main structural body
            cylinder(d = socket_od + wall*2, h = body_len);

// Suction boss
            translate([0,0,body_len/2])
                rotate([0,90,0])
                    cylinder(d = suction_od + wall*2, h = 18);
            
translate([16,0,body_len/2])
rotate([0,90,0])
translate([0,0,4])
hose_barb();       
        }
   // MAIN FLOW (straight axis)
        
    // inlet bore
    translate([0,0,-0.1])
    cylinder(d = main_id, h = 15.2);
        
    // VENTURI SHAPING
        
        // contraction
        translate([0,0,15])
            cylinder(d1 = main_id, d2 = throat_id, h = 12.1);

        // throat
        translate([0,0,27])
            cylinder(d = throat_id, h = 12.1);

        // expansion
        translate([0,0,39.])
            cylinder(d1 = throat_id, d2 = main_id, h = 20.1);
        
    // outlet bore
    translate([0,0,59])
        cylinder(d = main_id, h = body_len - 58);

    // SUCTION PORT
        translate([-1,0,body_len/2])
            rotate([0,90,0])
                cylinder(d = suction_id, h = 25);
    }
}
intersection()
{
    eductor_inline();

    translate([-100,-0.1,-100])
        cube([200,20,200]);
}