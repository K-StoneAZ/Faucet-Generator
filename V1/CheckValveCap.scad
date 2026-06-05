//CheckValveCap.scad
$fn = 100;
//Parameters
cap_od = 34;
cap_id = 24.2;
cap_h = 15;
cap_i_depth = 10;
cap_comp_pad_d = 13.5;
cap_comp_pad_h = 10;

module cap_body()
{

    cylinder(d = cap_od, h = cap_h, center = false);   
}

module cap_core()
{
    translate([0,0,-0.1])
        cylinder(d = cap_id, h = cap_i_depth+0.1, center = false);   
}

module comp_pad()
{
    translate([0,0,cap_h - cap_comp_pad_h])
        cylinder(d = cap_comp_pad_d, h = cap_comp_pad_h, center = false);
}

module build_cap()
{
    difference()
    {
    cap_body();
    cap_core();
    }
    union()
    {
    comp_pad();
    }   
}
intersection()
{
build_cap();
    translate([0,50,0])
    cube([100, 100, 100], center = true);
}
