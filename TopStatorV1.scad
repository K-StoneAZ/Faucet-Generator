//TopStatorV1
use<V1/TurbineDriverV1.1.scad>
use<V1/BottomStatorV1.scad>
$fn=100;
//parameters
rotor_thickness = 4;
air_gap = 0.5;
z_offset = 18.5;
stator_od = 90;
stator_thickness = 5.5;

stator_z = rotor_thickness/2 + air_gap + z_offset;

coil_ir = 27;
coil_count = 8;
coil_length = 24;// tangential
coil_width  = 7;// radial
coil_thickness = 5;
wire_depth = 10;
wire_width = 4;
coil_step = 360 / coil_count;
gap_angle = coil_step / 2;

pivot_cup_r = 2.6;
pivot_cup_depth = 1;
pivot_point_r = 2.5;

chamber_or = stator_od/2;
chamber_ir = 41;
chamber_h = stator_z;

pipe_od = 20;
pipe_id = 12.7;
pipe_len = 50;

standoff_h = 7.5+z_offset;
over_lap = 3;
pin_r = 6;
pin_count = 4;
pin_center_r = 48;

m3_r = 1.7;

pcb_standoff_h = 10;
pcb_margin = 3;
pcb_pin_center_r = 24;
pcb_bottom = stator_z+stator_thickness+pcb_standoff_h - 2;

module chamber()
{
        cylinder(r=chamber_or, h= chamber_h);

}
module chamber_cut()
{    
    translate([0,0,-0.1])    
        cylinder(r=chamber_ir, h=chamber_h+0.1);
    // Female seal pocket

    translate([0,0,-0.01])
difference()
{
    cylinder(r=45.2,h=2.1);

    cylinder(r=42.8,h=2.1);
}
}
module inlet_pipe()
{
    translate([-65, 30, 11])
        rotate([0, 90, 0])   // align along +X
            cylinder(h = pipe_len, r = pipe_od/2, center = false);
}
module inlet_pipe_bore()
{
    hull()
    {
        translate([-65.1,30,11])
        rotate([0,90,0])
        cylinder(h=0.1,r=pipe_id/2);

        translate([-15,32,10])
        rotate([0,90,0])
        cylinder(h=0.1,r=pipe_id/2-2.2);
    }
}
module outlet_pipe()
{
    translate([48, -30, 11])
        rotate([0, 90, 0])   // align along +X
            cylinder(h = pipe_len, r = pipe_od/2, center = false);    
}
module outlet_pipe_bore()
{
        translate([47.9, -30, 11])
        rotate([0, 90, 0])   // align along +X
            cylinder(h = pipe_len+0.2, r = pipe_id/2, center = false); 
}
module outlet_transition()
{
    hull()
    {
        translate([0,0,0])
            chamber();

        translate([55, -30, 11])
            rotate([0,90,0])
            cylinder(r = pipe_od/2, h = 0.1);
    }
}
module chamber_outlet()
{
    hull()
    {
        translate([0, 0, 4.5])
            cylinder(r = chamber_ir, h = 12);

        translate([49, -30, 11])
            rotate([0,90,0])
            cylinder(r = pipe_id/2, h = 0.1);
    }    
}
module standoff_pin()
{
    cylinder(r=pin_r, h=standoff_h);
}
module standoff_pin_cut()
{
        for(i = [0:pin_count-1])
    {
        rotate([0,0,i*360/pin_count])
            translate([pin_center_r,0,0])
    translate([0,0,-0.01])
        cylinder(r=m3_r, h=standoff_h+0.02);
    }    
}
module standoff_pins()
{
    for(i = [0:pin_count-1])
    {
        rotate([0,0,i*360/pin_count])
            translate([pin_center_r,0,0])
        standoff_pin();
    }
}
module stator_body()
{
    translate([0,0,stator_z])
        cylinder(d = stator_od, h = stator_thickness);
}
module pocket()
{
    // coil pocket
    translate([ coil_ir + coil_width/2, -coil_length/2,stator_z + 0.5 ])
    cube([ coil_width, coil_length, stator_thickness ]);

    // wire trench 
    rotate([0,0,gap_angle])
    translate([ coil_ir-wire_depth/2+2 , -coil_width/2+1.5, stator_z+stator_thickness/2+0.1])
    cube([ wire_depth, wire_width,stator_thickness/2 ]);  
}

module pockets()
{
    for(i=[0:coil_count-1])
    {
        rotate([0,0,i*360/coil_count])
            pocket();
    }
}

module backer_plate()
{
    translate([0,0,stator_z + stator_thickness - 0.5])
    difference()
    {
        // outer boundary
        cylinder(r = 39.5, h = 2.1, center = false);

        // inner relief
        cylinder(r = coil_ir+3.5, h = 2.1, center = false);
    }
}
module pcb_standoff()
{
    translate([0,0,-1])
    cylinder(r = pin_r, h = pcb_standoff_h);
}
module pcb_standoffs()
{
    for(i = [0:pin_count-1])
    {
        rotate([0,0,i*360/pin_count])
            translate([pcb_pin_center_r,0,stator_z + stator_thickness])
                pcb_standoff();
    }
}
module pcb_cut()
{
    translate([0,0,pcb_bottom-1])
    cylinder(r=pcb_pin_center_r+3, h= 2.1);
}
module pivot_cup()
{
    translate([0,0, stator_z-0.5])
        sphere(r = pivot_cup_r);
}
module stator()
{
    difference()
{
union()
{
standoff_pins();
chamber();
inlet_pipe();
outlet_pipe();
stator_body();
outlet_transition();   
pcb_standoffs();

%pcb_cut();    
}
    pockets();
    backer_plate();
    pcb_cut();
    chamber_cut();
    inlet_pipe_bore();
    outlet_pipe_bore();
    chamber_outlet();
    standoff_pin_cut();
    pivot_cup();

}
}
module stators()
{
    %stator();
        translate([0,0,2])
        rotate([0,180,0])
    b_stator();
        translate([0,0,-2])
    rotor();
}
//intersection()
//{
//stators();
//
//translate([-100,0.1,-100])
//    cube([200,100,200]);
//}
stators();

