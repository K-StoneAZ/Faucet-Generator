$fn=100;
pivot_cup_r = 0.6;
module top_cap()
{
    difference()
    {
        union()
        {
translate([33, -5, -24])
cube([7, 10, 62], center = false);
translate([24, -5, -24])
cube([9, 10, 10], center = false);

hull()
{
    // top left structure
    translate([25,-30,28])
        rotate([0,90,0])
            cube([11,20,8]);

    // main support column
    translate([37, -5, 17])
        cube([3, 2, 11], center = false);
}
hull()
{
    // bottom left structure
    translate([25,-30,-3])
        rotate([0,90,0])
            cube([11,20,8]);

    // main support column
    translate([37, -5, -14])
        cube([3, 2, 11], center = false);
}
// RIGHT TOP
hull()
{
    // top right structure
    translate([25,10,28])
        rotate([0,90,0])
            cube([11,20,8]);

    // main support column
    translate([37,3,17])
        cube([3,2,11], center = false);
}
// RIGHT BOTTOM
hull()
{
    // bottom right structure
    translate([25,10,-3])
        rotate([0,90,0])
            cube([11,20,8]);

    // main support column
    translate([37,3,-14])
        cube([3,2,11], center = false);
}
            
        }
    translate([33, 0, 7.75])
    sphere(r = pivot_cup_r);

    }
}
top_cap();