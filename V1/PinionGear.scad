$fn = 100;
// PINION GEAR
// Target ratio: 3 : 1
// PARAMETERS
pinion_teeth      = 10;

pinion_od         = 5.2;
pinion_h          = 2.0;

tooth_h           = 2;
tooth_r           = 0.45;

pivot_tip_r = 0.5;
pivot_base_r = 1.8;
pivot_cup_r = 0.6;

shaft_cntr = 3;
shaft_len = 17;

// derived
pinion_r = pinion_od / 2;
tooth_angle = 360 / pinion_teeth;
// MAIN BODY
module pinion_body()
{
        cylinder(
            h = pinion_h,
            r = pinion_r,
            center = false
        );
    translate([
        -shaft_cntr/2,
        -shaft_cntr/2,
        pinion_h
    ])
    cube([
        shaft_cntr,
        shaft_cntr,
        shaft_len
    ]);
    
}
module upper_pivot()
{
    hull()
    {
        // square shaft top
        translate([0,0,pinion_h + shaft_len])
        cube([shaft_cntr, shaft_cntr, 0.1], center = true);

        // upper pivot tip
        translate([0,0,pinion_h + shaft_len + 6.5])
        sphere(r = pivot_tip_r);
    }
}
module pinion_pivot()
{
    union()
    {
        hull(){
        // shaft
        cylinder(
            h = 0.1,
            r = pivot_base_r,
            center = false
        );

        // tip sphere at bottom
        translate([0,0,-6.5])
        sphere(r = pivot_tip_r);
        }
    }
}
// TEETH
module pinion_teeth_set()
{
    for(i = [0:pinion_teeth-1])
    {
        rotate([0,0,i * tooth_angle])

        translate([pinion_r,0,pinion_h/2])

        scale([2,0.75,1])

        cylinder(
            h = tooth_h,
            r = tooth_r,
            center = true
        );
    }
}
//Build
module build_pinion()
{
    union()
    {
        rotate([0,90,0])
        pinion_body();
        rotate([0,90,0])
        pinion_teeth_set();
        rotate([0,90,0])
        pinion_pivot();
        rotate([0,90,0])
        upper_pivot();
    }
}
build_pinion();

