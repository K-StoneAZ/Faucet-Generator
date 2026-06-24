//TurbineChamberV1
$fn = 100;
use <TurbinDriverV1.scad>

//parameters
turbine_r = 34;
turbine_h = 28;
chamber_h = 40;
chamber_interface_r = 36;
chamber_w = 80;
clearence = 0.5;
pipe_len = 45;
pipe_id = 12.7;
pipe_od = 18;
jet_sphere_r =4.2;
pivot_base_r = 10;
pivot_point_r = 2.5;
pivot_cup_r = 2.6;

//pivot cup
module pivot_cup()
{
   sphere(r = pivot_cup_r); 
}
//pivot point
module pivot_point()
{
        union()
        {
            hull(){
        translate([0,0,16])
            sphere(r=pivot_point_r);
        translate([0,0,20])
                cylinder(h= 0.1, r= pivot_base_r);
        }
            hull(){
        translate([0,0,20])
                cylinder(h= 0.1, r= pivot_base_r);
        translate([0,0,24])
            sphere(r=pivot_point_r);
        }
    }    
}

//drain shaping
module outlet_pipe()
{
        translate([36,0,-10])
        rotate([0,90,0])
            cylinder( h = pipe_len-1, d = pipe_od, center = false);
}
//outlet core
module outlet_core()
{
        translate([35.9,0,-10])
    rotate([0,90,0])
        cylinder(h = pipe_len, d = pipe_id, center = false);
        hull()
    {
        // turbine exit 
        translate([4,0,-2])
        scale([1,2,1])

            sphere(r=6);

        // displacement 
        translate([36,0,-10])
        rotate([0,90,0])
            cylinder( h = 0.1, d = pipe_id, center = false);
    }
}
module supply_pipe()
{
    translate([-pipe_len*2+10, pipe_od+5,pipe_od/2+1])
    rotate([0,90,0])
    cylinder(h=pipe_len, d = pipe_od, center = false);
}
module supply_core()
{
        hull()
    {
        translate([-pipe_len*2+9.9, pipe_od+5,pipe_od/2+1])
        rotate([0,90,0])
        cylinder(h = 0.1, d = pipe_id);
        translate ([0, pipe_od+7,pipe_od/2-3.3])
        rotate([0,90,0])
        sphere(r = jet_sphere_r);
    }
}
//Inlet pipe & upper chamber
module inlet()
{
    difference()
    {
        union()
        {
        translate([0,0,-1])
        cylinder(h = 4, r = chamber_interface_r);
        translate([-chamber_w/2, -chamber_w/2, 1])
        cube([chamber_w,  chamber_w, chamber_h/2]);
        supply_pipe();
        }
    translate([0,0,-2])
        cylinder(h=20.5,r=turbine_r+clearence);
        supply_core();
    }
}

//Outlet pipe & lower chamber
module outlet()
{
    difference()
    {
        union()
        {
            outlet_pipe();
            translate([0,0,-3.1])
            color("lightblue")
                cylinder(h = 4, r = chamber_interface_r);

            translate([-chamber_w/2,-chamber_w/2,-chamber_h/2+1])
                cube([chamber_w,chamber_w,chamber_h/2-0.1]);
        }
        //interface cavity
            translate([0,0,-1.1])
            color("lightblue")
                cylinder(h = 2.1, r = chamber_interface_r+0.1);
        // turbine cavity
        translate([0,0,-1])
        scale([2.04,2.04,0.45])
            sphere(d=turbine_r);
        //pivot cup
        translate([0,0,-7.5])
    sphere(r = pivot_cup_r);
        outlet_core();
    }
}

intersection()
{
    union()
    {
    inlet();
    pivot_point();
    %assembly();
        //color("orange", 0.2)
    outlet();
    }

    translate([-200, 0.1, -200])
        cube([400, 400, 400]);
}

