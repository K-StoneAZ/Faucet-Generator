//V1Assembly.scad
use<V1/TopStatorV1.scad>
use<V1/TurbineDriverV1.1.scad>
use<V1/BottomStatorV1.scad>
$fn=100;
module stators()
{
    stator();
        translate([0,0,2])
        rotate([0,180,0])
    b_stator();
        translate([0,0,-2])
    rotor();
}
intersection()
{
stators();

translate([-100,0.1,-100])
    cube([200,100,200]);
}