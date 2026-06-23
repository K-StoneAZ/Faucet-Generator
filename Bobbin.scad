// Bobbin.scad
$fn = 100;

// PARAMETERS
core_r = 1.5;
core_len = 20;
flange_r = 2.5;
flange_w = 2;


module core()
{
hull()
{
    translate([+1.5, 0, 0]) cylinder(r=1.5, h= core_len+flange_w*2);
    translate([-1.5, 0, 0]) cylinder(r=1.5, h=core_len+flange_w*2);
}
}

module flange()
{
    hull()
{
    translate([+1.5, 0, 0])
    cylinder(r = flange_r, h = flange_w);
    translate([-1.5, 0, 0])
       cylinder(r = flange_r, h = flange_w);
}
}
module wire_relief()
{
difference()
{
    union()
    {
    translate([0,-0.1,0])
    cube([7,3,2]);
    }
    translate([-1,1,-0.01])
    scale([1.9,0.6,1])
    cylinder(h=2,r=2.25);
    translate([8,1,-0.01])
    scale([1.9,0.6,1])
    cylinder(h=2,r=2.25);
}
}
module interface()
{
    translate([0,0,flange_w + core_len])
        cylinder(r = core_r, h = 12);
}

module build()
{
    difference()
    {
        union()
        {
            // bottom flange (datum face)
            color("red")
            flange();
    
            // core
            core();
    
            // top flange
            translate([0,0,flange_w + core_len])
            color("blue")
            flange();
    
            // shaft / spline stub
            interface();
        }
    translate([-3.5, 3.5 ,flange_w + core_len])
        rotate([90,0,0])
    wire_relief();
            translate([-3.5,-1.5 ,flange_w + core_len])
        rotate([90,0,0])
    wire_relief();
}
}

build();
