$fn = 100;


// PARAMETERS

pipe_id = 12;

chamber_id = 16;
ball_d = 14;

body_od = 24;
length = 80;

// pocket offset
pocket_offset = 13;


// MAIN FLOW (ALWAYS 12 mm)
module flow()
{
    cylinder(d = pipe_id, h = length, center = true);

}
// BODY
module body()
{
    
    difference()
    {
        union(){
            pocket();
        cylinder(d = body_od, h = length-0.1, center = true);
        }
        flow();

    }
}
// SEAT CHAMBER (NOT PIPE)
module seat_chamber()
{
    translate([0,0,0])
        cylinder(d = chamber_id, h = 6, center = true);
}
// BALL
module ball()
{
    translate([0,0,2])
        sphere(d = ball_d);
    translate([pocket_offset, 0, -7.5])
        sphere(d = ball_d);
}
// POCKET
module pocket()
{
    translate([pocket_offset,0,-6.5])
    rotate([0,125,0])
    cylinder(
    d = body_od,
    h = 24,
    center = true);
    translate([2,0,-23])
    rotate([0,37,0])
        cylinder(
    d = body_od,
    h = 49,
    center = false);
}
// TRANSFER GATE
module transfer_gate()
{
    hull()
    {
        // pocket cap
        translate([31,0,16])
            sphere(d = ball_d + 0.2);        
        translate([pocket_offset, 0, -7.5])
            sphere(d = ball_d + 0.2);
    }
        hull()
    {
        // pocket anchor
        translate([pocket_offset, 0, -7.5])
            sphere(d = ball_d + 0.5);

        // chamber anchor
        translate([0, 0, 0])
            sphere(d = ball_d+0.2);
    }
    hull()
    {
    // chamber anchor 1
        translate([0, 0, 0])
            sphere(d = ball_d+0.2);
    // Chamber Seat
        translate([0,0,2])
            sphere(d=ball_d);
    }
}
// ASSEMBLY
intersection()
{
difference()
{
    union()
    {
        body();
        //pocket();
    }
    
    //seat_chamber();
    transfer_gate();
}
translate([0,50,0])
    cube([100, 100, 100], center = true);
}
%ball();
