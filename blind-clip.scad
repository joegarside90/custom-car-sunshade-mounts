// --- CUSTOM PARAMS ---
base_length = 40;    // Increased length to increase base size
base_width = 15;     // Increased width to increase base size
base_thickness = 2.0; // Solid foundation thickness

clip_height = 10;     // Total height from the base to the top of the clip
slot_width = 4.8;     // Adjust this to match the thickness of the blind edge
slot_depth = 8.5;     // How deep the blind sits in the clip
wall_thickness = 2.4; // Thickness of the clip walls holding the blind

/* [Render settings] */
$fn = 60; // Smooths out the rounded corners

// --- THE MODEL ---
union() {
    // 1. Build up the Base with rounded corners for print bed adhesion and better adhesion when fitting
    linear_extrude(height = base_thickness) {
        hull() {
            translate([-base_length/2 + 3, -base_width/2 + 3, 0]) circle(r=3);
            translate([base_length/2 - 3, -base_width/2 + 3, 0]) circle(r=3);
            translate([base_length/2 - 3, base_width/2 - 3, 0]) circle(r=3);
            translate([-base_length/2 + 3, base_width/2 - 3, 0]) circle(r=3);
        }
    }
    
    // 2. The Clip Body (with the channel cut out)
    translate([0, 0, base_thickness]) {
        difference() {
            // Main outer clip block (tapered slightly at the top for easy blind insertion)
            translate([-base_length/2, -(slot_width + 2*wall_thickness)/2, 0])
                cube([base_length, slot_width + 2*wall_thickness, clip_height - base_thickness]);
            
            // The cutout channel where the blind slides in
            translate([-base_length - 1, -slot_width/2, (clip_height - base_thickness) - slot_depth])
                cube([base_length * 2, slot_width, slot_depth + 1]);
            
            // Subtle inner bevel entry ramp at the top lips to guide the blind in easily
            translate([-base_length - 1, -slot_width/2 - 0.5, clip_height - base_thickness - 1.5])
                mirror([0,0,0]) rotate([45, 0, 0]) cube([base_length * 2, 2, 2]);
            translate([-base_length - 1, slot_width/2 + 0.5, clip_height - base_thickness - 1.5])
                mirror([0,1,0]) rotate([45, 0, 0]) cube([base_length * 2, 2, 2]);
        }
    }
}
