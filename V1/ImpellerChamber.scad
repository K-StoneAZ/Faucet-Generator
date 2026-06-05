//BypassImpellerChamber.scad
$fn = 100;
use<connector.scad>;

// GLOBAL

d       = 20;   // Y (front ↔ back)
len_a   = 200;   // pipe length (Z axis)
len_b   = 24;   // chamber length (X axis)
iface_len = 15;
web_w_x = 36;   // web length in +X
tip_z   = 30; 
tip_zy = 20;
root_z  = 150;

// Cutouts
pipe_id = 12;
outlet_id = 12;

inlet_id = 5;
inlet_start_x = 25;
inlet_start_y = 3.5;
inlet_start_z = 25;
inlet_end_x = 27;
inlet_end_y = 5;
inlet_end_z = 19;
end_sphere_d = 6;
nozzle_base_r = 2;
nozzle_tip_r = 0.75; // 1.5 d
nozzle_len = 10;
nozzle_tip_x = 29;
barb_face = 9.4;
barb_wall = 8;

chamber_id = 15.5;
chamber_depth = 9.5;
seat_id = 19.5;
seat_depth = 1.5;

outlet_sphere_d = 12;
outlet_x = 26.5;
outlet_y = 0;
outlet_z = -8;
wedge_angle = 35;
wedge_width = 20;
wedge_height = 20;
wedge_depth = 20;

// DERIVED
x_b_center = web_w_x + d/2;

// BUILD
module bypass()
{
difference(){
union() {
translate([16,0,0])
    cube([40,40,50], center=true);
    
// HOSE BARB (visual + mechanical connector)
translate([inlet_start_x, inlet_start_y, inlet_start_z+2])
    hose_barb();
    }
// subtraction

// Inlet Bore
hull() {
    translate([inlet_start_x,inlet_start_y, inlet_start_z])
        cylinder(d = inlet_id, h = 1, center = true);

    translate([inlet_end_x, inlet_end_y, inlet_end_z])
        sphere(d = inlet_id);
    }
// 2. End sphere (flow conditioning cavity)
translate([inlet_end_x, inlet_end_y, inlet_end_z])
    sphere(d = end_sphere_d);
// 3. Conical nozzle (acceleration section)
hull() {

    // Base of nozzle
translate([inlet_end_x, inlet_end_y, inlet_end_z])
    sphere(d = end_sphere_d);

    // Tip of nozzle
    translate([nozzle_tip_x, 5.5, 4])
        cylinder(
            r = nozzle_tip_r,
            h = 0.01
        );
    }

// IMPELLER CHAMBER BORE

translate([web_w_x - chamber_depth, 0, 0])
rotate([0,90,0])
    cylinder(
        d = chamber_id,
        h = chamber_depth + 0.01
    );

// CHAMBER TOP SEAT

translate([web_w_x - seat_depth, 0, 0])
rotate([0,90,0])
    cylinder(
        d = seat_id,
        h = seat_depth + 0.01
    );
// CHAMBER TOP SLOT

translate([34.5, -3, -16])
    cube([1.6, 6, 32]);

hull() {
 // CHAMBER TRANSITION
translate([26.5, 0, 0])
    sphere(d = 15.5);  
 // OUTLET
translate([19, 0, -12.5])
    cylinder(
        d = 3,
        h = 1,
        center = true
    ); 
    }
//step 1 valve A
hull(){
  translate([19, 0, -12.5])
    cylinder(
        d = 3,
        h = 1,
        center = true);


  translate([-1, 0, -60])
    cylinder(
        d = 1,
        h = 1,
        center = true);
    }
}
}
module pivot()
{
difference(){
union(){
color("lightblue")
    hull() {

    // Base anchor
    translate([17.5, 0, 0])
    rotate([0,90,0])
        cylinder(
        d = 5, h = 2,
        center = true
        );

    // Upper pivot post
    translate([26, 0, 0])
    rotate([0,90,0])
        cylinder(
            d = 3.5,
            h = 1,
            center = true
        );
    }
//support
color("red")
translate([25, 0, 0])
    cylinder(
        d = 2,
        h = 10,
        center = false
    );
color("orange")
translate([25, 0, 0])
rotate([-90, 0, 0])
    cylinder(
        d = 2,
        h = 10,
        center = false
    );
}
color("darkblue")
translate([26.5,0,0])
    sphere(r=0.6);
}
}

module build()
{
    bypass();
    pivot();
}
build();
