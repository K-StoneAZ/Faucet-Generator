use<connector.scad>;
$fn = 100;
// parameters
main_id   = 12.7;
socket_od = 18;
wall      = 3.5;

body_len  = 70;

branch_id = 5;
branch_od = 10;

branch_angle = 45;

module y_tap()
{
    difference()
    {
        union()
    {
        // MAIN BODY (solid outer shell)
        cylinder(d = socket_od + wall*2, h = body_len);

        // BRANCH SOLID (just a physical lump first)
        translate([0,0,body_len/3])
            rotate([0,45,0])
            {
                cylinder(d = branch_od + wall*2, h = 45);
    // hose barb 
    translate([0,0,47])
        hose_barb();
            }
        }

        // MAIN BORE
        translate([0,0,-0.1])
            cylinder(d = main_id, h = body_len + 2);

// BRANCH FLOW CORE 
        translate([0,0,body_len/3])
            rotate([0, branch_angle, 0])
                cylinder(d = branch_id, h = 45.1);
    }
}
intersection()
{
    y_tap();

    translate([-100,-0.1,-100])
        cube([200,20,200]);
}