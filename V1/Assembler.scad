$fn = 100;
use <BypassImpellerChamber.scad>;
use <ImpellerCoupler2.scad>;
use <ChamberLid.scad>;
use <CrownRotor.scad>;
use <PinionGear.scad>;
use <Housing.scad>;
use <top_cap.scad>;

intersection()
{
    union()
    {
        
        
translate([0,0,2.5])
    build_crown();

translate([0,0,0.75])
    rotate([180,0,0])
        build_lid();

translate([0,0,-8])        
build_impeller();
        
translate([0,0,-34.5])
    rotate([-90,-90,90])
// Bypass impeller chamber
        build();
    }

    translate([-50,0.05,-50])
        cube([150,50,150]);
}
