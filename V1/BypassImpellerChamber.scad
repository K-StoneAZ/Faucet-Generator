//BypassImpellerChamber.scad
$fn = 100;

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
inlet_start_x = 0;
inlet_start_y = 3.5;
inlet_start_z = 60;
inlet_end_x = 27;
inlet_end_y = 5;
inlet_end_z = 17;
end_sphere_d = 5;
nozzle_base_r = 2;
nozzle_tip_r = 0.75; // 1.5 d
nozzle_len = 10;
nozzle_tip_x = 29;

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
translate([0,0,-(len_a - 2*iface_len)/2])
    cylinder(d=20, h=len_a - 2*iface_len);

// Water Supply
translate([0,0,len_a/2-iface_len-0.01])
    cylinder(d=15.9, h=iface_len+0.01);
// Water discharge  
translate([0,0,-len_a/2-0.01])
    cylinder(d=15.9, h=iface_len+0.01);
    
    // WEB
    // Build trapezoid in X–Z, extrude in Y
    rotate([90,0,0])
        linear_extrude(height = d, center = true)
            polygon(points=[
  // LEFT face (X = 0)
            [0, -root_z/2],
            [0,  root_z/2],
 // RIGHT face (X = web_w_x)
            [web_w_x, tip_z/2], [web_w_x, -tip_z/2]
            ]);
    }
// subtraction
    
// Venturi outlet controller
//Downstream
translate([0,0,-100])
    cylinder(d=12, h=35);
    
//Diverging
hull() {
    translate([0,0,-65.5])
        sphere(d=12);

    translate([0,0,-55.5])
        sphere(d=8);
}
//Throat
translate([0,0,-50.5])
    cylinder(d=8, h=15, center=true);
//Converging
hull() {
    translate([0,0,-42.5])
        sphere(d=8);

    translate([0,0,-33])
        sphere(d=12);
}
//Upstream
translate([0,0,35])
    cylinder(d=12, h=136, center=true);

// Inlet Bore Nozzle supply
hull() {
    translate([inlet_start_x,inlet_start_y, inlet_start_z])
        sphere(d = inlet_id);

    translate([inlet_end_x, inlet_end_y, inlet_end_z])
        sphere(d = inlet_id);
    }
// 2. End sphere (flow conditioning cavity)
translate([inlet_end_x, inlet_end_y, inlet_end_z])
    sphere(d = end_sphere_d);
// 3. Conical nozzle (accelerator power section)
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


  translate([0, 0, -60])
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
    translate([19, 0, 0])
    rotate([0,90,0])
        cylinder(
            d = 3.5,
            h = 1,
            center = true
        );
    }
}
color("darkblue")
translate([19.5,0,0])
    sphere(r=0.6);
}
}
module build()
{
    bypass();
    pivot();
}
intersection()
{
    union(){
build();
    }
    translate([-500, 0.1, -500])
        cube([1000, 1000, 1000]);
}