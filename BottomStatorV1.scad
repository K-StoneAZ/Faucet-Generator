//BottomStatorV1
use<V1/TurbineDriverV1.1.scad>
$fn=100;
//parameters
rotor_thickness = 4;
air_gap = 0.5;
z_offset = 2;
stator_od = 90;
stator_thickness = 5.5;

stator_z = z_offset;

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
chamber_h = 2;

standoff_h = stator_thickness;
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
    cylinder(r=chamber_ir+2, h=chamber_h+0.1);    
}

module standoff_pin()
{
    difference()
    {
    translate([0,0,z_offset])
    cylinder(r=pin_r, h=standoff_h);
        
    translate([0,0,z_offset-0.01])
        cylinder(r=m3_r, h=standoff_h+0.02+z_offset);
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
    translate([0,0,stator_z-0.5])
        sphere(r = pivot_cup_r);
}
module b_stator()
{
    difference()
{
union()
{
chamber();
standoff_pins();
stator_body();   
pcb_standoffs();

%pcb_cut();    
}
    pockets();
    backer_plate();
    pcb_cut();
    chamber_cut();
    pivot_cup();
}
}
intersection()
{
b_stator();
translate([-100,0,-100])
    cube([200,100,200]);
}

