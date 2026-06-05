// Assembler1.scad
$fn = 100;
use <BypassImpellerChamber.scad>;
use <ImpellerCoupler2.scad>;
use <ChamberLid.scad>;
use <CrownRotor.scad>;
use <PinionGear.scad>;
use <Housing.scad>;
use <MagRotor.scad>;
use <top_cap.scad>;

intersection()
{
    union()
    {
translate([0,0,1.5])
    rotate([0,0,90])
    %top_cap();
        
translate([0,0,1.5])
    rotate([0,0,90])
    build_housing();
        
translate([0,0,9.25])
    %magrotor();
        
translate([0,7,9.25])
    rotate([0,0,90])
    %build_pinion();
        
translate([0,0,1.5])
    %build_crown();

translate([0,0,0.75])
    rotate([180,0,0])
    %build_lid();

translate([0,0,-7.5])
    build_impeller();
        
translate([0,0,-34.5])
    rotate([-90,-90,90])
// Bypass impeller chamber
    build();
    }

    translate([-500, 0.1, -500])
        cube([1000, 1000, 1000]);
}