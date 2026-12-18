// ============================================================================
// Parametric Mountain Dulcimer Capo (v11.8.5 Heavy-Duty Heirloom Edition — 360-Deg Flush Insets, Filleted Edges, Quarter-Turn Tension Dial & M5x40)
// Compatible with OpenSCAD 2021.01+ & MakerWorld | Zero external libraries
// Configured : 2026-12-15 | Profile: Applecreek ACD200K | Theme: Walnut & Satin Gold
//
// HOW TO USE IN OPENSCAD:
// 1. Open this single .scad file in OpenSCAD (Window -> Customizer).
// 2. Pick your plate under [1. Print Plate & Preview Selection]:
// - calibration_kit (4-piece PETG test print — print first!)
// - frame_plate (PETG frame + reinforced grooved-arm shoe + optional jig)
// - frame_inlays (Exact-origin 360-deg flush inlays for capo_body + pressure_shoe matching frame_plate)
// - driver_plate (PETG thumb barrel + cap + 2x spool swivel caps + 1/4" wrench)
// - driver_inlays (Exact-origin ferrule, spiral, medallion dial & wrench inlays matching driver_plate)
// - print_plate (All-in-one single-spool PETG plate)
// - print_plate_inlays (Exact-origin flush inlays matching print_plate)
// - pullback_upgrade (Spare 1x grooved-arm shoe + 2x spool caps + 1/4" wrench)
// - assembled (Multi-color heirloom 3D preview with optional dulcimer ghost)
// 3. Press F6 (Render) -> File -> Export -> Export as 3MF (or STL).
// For multi-color AMS / dual-nozzle printing, drag the plate + its matching _inlays
// file into Bambu Studio together and click "Yes" to load as one multi-part object!
// ============================================================================

/* [1. Print Plate & Preview Selection] */
// Select which build plate or multi-color inlay set to render and export
part_select = "assembled"; // [assembled:Assembled Preview (Not for Printing), calibration_kit:1. Calibration Kit (4 pcs - PETG), frame_plate:2. Frame Plate (PETG Body + Shoe + Jig), frame_inlays:2b. Frame Flush Inlays (Front + Back Accent PETG - 0.80 mm Deep-Locked), driver_plate:3. Driver Plate (PETG Barrel + Caps + 1/4 in Wrench), driver_inlays:3b. Driver Tension Inlays (Accent PETG), print_plate:All-in-One Plate (Full Capo PETG), print_plate_inlays:All-in-One Flush Inlays (Accent PETG), pullback_upgrade:Spare Grooved-Arm Shoe + 2x Spool Caps + Wrench]
// Include auto-sized 1-inch tape cutting & 2x STACK jig on frame_plate / print_plate
include_cutting_jig = true;
// Show translucent reference dulcimer ghost (assembled preview only — never printed)
show_dulcimer_ref = true;

/* [2. Beauty, Luthier Arch & 360-Deg Multi-Color Insets] */
// Sculpted C1-tangent cosine luthier arch (+2.1 mm crown stiffness, 3-facet comfort fillet) vs classic flat bridge
bridge_style = "arched"; // [arched:Sculpted Luthier Arch, classic:Classic Flat Bridge]
// Front & rear bridge acoustic motif (0.4 mm nozzle verified, >=0.85 mm strokes)
front_motif = "hearts"; // [hearts:Twin Dulcimer Hearts, fhole:Acoustic F-Hole, note:Beamed Musical Note, none:Clean Minimal (Low Scallop)]
// Multi-color deep-locked 0.80 mm inlays (+0.30 mm buried anchor) vs single-color recessed engraving
inlay_mode = "multicolor"; // [multicolor:Deep-Locked Multi-Color Inlays (0.80 mm), recessed:Single-Color Recessed Engraving]
// Convert all visible depressions (sight lines, arrows, leg flutes, dish ring, shoe arm/chevron, barrel ferrules/spirals & 12-o'clock dial) into flush 360-deg insets (zero waste on dual-nozzle; uncheck for low-swap single-nozzle AMS)
enable_360_inlays = true;
// Add 0.95 mm deep-locked flush perimeter luthier purfling border with shoulder diamonds around arch, eyebrow scallop & legs
enable_purfling = true;
// Add mirror-smooth back (Z=0 build-plate) deep-locked 0.80 mm purfling & motif inlays for a finished two-sided heirloom look
enable_rear_inlays = true;
// Optional 1-3 character custom monogram on back (Z=0) bridge plaque (replaces rear motif when entered; leave blank for matching motif)
rear_monogram = "";
// Back plaque monogram typography: bespoke Luthier Calligraphic Script, Heirloom Graduated Crest, or Clean Bold Sans
monogram_style = "script"; // [script:Luthier Calligraphic Script, crest:Heirloom Graduated Crest, modern:Clean Bold Sans]
// Sculpted 22-deg helical spiral barrel flutes (support-free) vs classic straight flutes
barrel_flute_style = "helical"; // [helical:Helical Spiral Flutes (22 deg), straight:Classic Straight Flutes]
// Concentric medallion ring w/ quarter-turn tension clock dial & center diamond vs simple index dot on barrel_cap
barrel_cap_style = "medallion"; // [medallion:Concentric Medallion + Quarter-Turn Dial, dot:Simple Tension Dot]
// Include flush tension-index stripe on thumb_barrel (ideal for dual-nozzle; uncheck for 4-swap driver_plate on single-nozzle AMS)
barrel_index_stripe = true;

/* [3. HTML-Configured Dimensions & Fit (mm)] */
// Horizontal caliper width of wooden fretboard (mm)
fretboard_width = 36.00; // [26.00:0.01:55.00]
// Wood-only fretboard height from soundboard to wood top (mm)
fretboard_height = 19.00; // [14.00:0.01:30.00]
// Height from wooden fretboard top to top of strings (fret + action + string, mm)
fret_string_height = 4.00; // [1.00:0.01:5.00]
// Side clamping jaw cork or firm rubber tape thickness (mm)
cork_thickness = 1.50; // [0.50:0.01:3.50]
// Finished cut neoprene pad width sliced from 1" / 25 mm roll (mm)
neoprene_width = 6.40; // [4.00:0.01:9.00]
// Final neoprene pad thickness (enter combined total if 2x stacked, mm)
neoprene_thickness = 1.75; // [1.50:0.01:5.00]
// Global printer clearance offset (-0.10 Tight / 0.00 Standard / +0.10 Loose, mm)
fit_delta = 0.00; // [-0.20:0.01:0.20]

/* [Hidden] */
// Heirloom preview palette (Walnut & Satin Gold)
body_rgb = [0.29, 0.20, 0.13];
accent_rgb = [0.83, 0.61, 0.22];
shoe_rgb = [0.71, 0.36, 0.24];
cap_rgb = [0.23, 0.17, 0.14];

// Export mesh resolution & per-feature micro-trims configured in HTML
$fn = $preview ? 24 : 48;
trim_nut = 0.00;
trim_bolt = 0.00;
trim_shoe = 0.00;
trim_swivel = 0.00;

// Structural & ergonomic geometry configured in HTML (mm / deg)
sb_clearance_target = 3.50;
jaw_toe_in_deg = 1.50;
open_clearance = 5.00;
compress_margin = 3.00;
clearance = max(0.15, 0.25 + fit_delta + trim_shoe);
capo_depth = 18.00;
bridge_h = 16.0;              // v11.8.5 Heavy-Duty M5x40 (+2.0 mm over v11.8.4 -> 1.47x stiffer bridge, 18.1 mm arched crown!)
fixed_leg_w = 12.5;           // v11.8.5 Heavy-Duty M5x40 (+2.0 mm melody leg -> 1.74x stiffer over v11.8.4!)
screw_leg_w = 22.00;          // v11.8.5 Option A Heavy-Duty (22.0 mm uncut bass leg -> 1.68x stiffer net, 8.80 mm nut flanges; M5 x 40 mm DIN 933 bolt)
shoe_thick = 6.8;
shoe_h = 10.0;
shoe_dimple_depth = 3.25;     // Heavy-duty T-slot pocket (3.03 mm solid front thrust wall!)
shoe_lip_t = 1.55;            // 4-perimeter PETG pull-back retaining lips
arm_wall = 2.8;               // v11.8+ Heavy-Duty uncut rear guide arm
latch_arm_wall = 3.8;         // v11.8+ Heavy-Duty grooved front arm (2.90 mm solid backing wall!)
barrel_d = 14.80;
barrel_len = 16.00;
barrel_shank_seat = 5.5;      // v11.8.5 Option A (+1.0 mm deeper guided M5 bolt-head seat -> stiffer coaxial barrel coupling!)
swivel_total_h = 7.40;        // v11.8.5 Option A deep-thread spool (4.00 collar + 1.90 neck + 0.85 cone + 0.45 rim + 0.20 dome)
swivel_bore_depth = 3.00;     // v11.8.5 Option A (+0.60 mm = 3.75 M5-0.8 pitches, +25% pull-back thread engagement; 1.00 mm solid roof!)
swivel_collar_h = 4.00;       // v11.8.5 Option A (+0.60 mm collar preserves 1.00 mm / 5-layer roof below neck & 0.00 mm net bolt penalty!)
swivel_cb_depth = 2.65;       // v11.8.5 Full-retraction inner counterbore (clears +2.55 mm open swivel cap; 6.15 mm solid PETG before M5 nut!)
swivel_neck_d = 3.50;
swivel_head_d = 5.20;
swivel_cone_h = (swivel_head_d - swivel_neck_d) / 2;
swivel_neck_len = 1.90;
swivel_head_rim_h = 0.45;
swivel_nose_dome_h = 0.20;
glue_groove_d = 0.30;
bass_slope = 0.25;

// M5 Metric Hardware Tolerances (DIN 933 Full-Thread M5 x 40 mm Bolt / DIN 934 Nut, physically floored)
washer_thick = 1.00;
bolt_d = max(5.15, 5.40 + fit_delta + trim_bolt);
barrel_bore_d = max(5.10, 5.30 + fit_delta + trim_bolt);
nut_flat = max(8.05, 8.25 + fit_delta + trim_nut);
nut_thick = max(4.15, 4.40 + fit_delta + trim_nut);
head_flat = max(8.05, 8.20 + fit_delta + trim_bolt);
swivel_bore_d = min(5.00, max(4.55, 4.80 + fit_delta + trim_swivel));

// Auto-scaled jaw recesses (keeps >=55% pad proud across 0.5-3.5 mm tape)
pad_recess_fixed = min(0.85, cork_thickness * 0.45);
pad_recess_shoe  = min(0.65, cork_thickness * 0.35);
net_fixed_pad = cork_thickness - pad_recess_fixed;
net_shoe_pad  = cork_thickness - pad_recess_shoe;

// Sloped & crowned neoprene channel math (melody on left/pad_x0 -> bass on right/pad_x1)
neo_recess     = max(0.45, min(2.0, neoprene_thickness - 1.8));
crown_h        = min(0.45, max(0.15, neo_recess * 0.4));
neo_floor_w    = neoprene_width + 0.25;
neo_mouth_half = neo_floor_w / 2 + neo_recess + bass_slope;
rib_base_hw    = min(1.05, neo_floor_w * 0.28);
rib_top_hw     = max(0.35, rib_base_hw - crown_h);
pad_z          = capo_depth - neo_mouth_half - 1.8;
sim_pad_drop   = max(1.0, (neoprene_thickness - (neo_recess + bass_slope / 2) + crown_h) - 0.55);

// Core frame & floating shoe geometry (jaw_y0 adapts automatically for thick >3.5 mm neoprene)
jaw_travel = open_clearance + compress_margin;
jaw_y0     = -max(3.8, sim_pad_drop + 1.8); // -3.80 mm at default 1.75-3.2 mm neoprene
leg_drop   = max(14.0, min(21.0, fretboard_height + fret_string_height - sb_clearance_target));
screw_y    = -max(7.8, min(9.2, max(leg_drop - 8.0, -jaw_y0 + 3.9)));
eff_shoe_h = min(shoe_h, max(7.8, 2 * (-screw_y + jaw_y0)));
jaw_h      = leg_drop + jaw_y0 - 2.4;       // Shared by capo_body(), cut list & preview
swiv_off   = 1.6;
inner_span = fretboard_width + open_clearance + net_fixed_pad + net_shoe_pad + shoe_thick + swiv_off;

pad_x0         = max(1.5, net_fixed_pad + 0.3);
pad_x1         = inner_span - shoe_thick - net_shoe_pad - swiv_off - 0.4;
active_pad_len = pad_x1 - pad_x0;
y_rec_mel      = neo_recess;
y_rec_bas      = neo_recess + bass_slope;

// Extended 26.75 mm (+5.0 mm) grooved-arm guide travel (>=17.15 mm engagement at max compression on 22 mm bass leg!), bolt reach & clearances
rail_arm_len   = screw_leg_w + 4.75;  // v11.8.5+ (+5.0 mm extended arms = 26.75 mm on 22 mm leg -> 17.15 mm min overlap; cannot fall off track!)
max_lug_travel = rail_arm_len - 4.0;
req_travel     = jaw_travel + swiv_off;
sb_datum       = fretboard_height + fret_string_height;
extra_pad_lift = max(0.0, sim_pad_drop - 1.575);
leg_gap        = sb_datum - leg_drop;
barrel_gap     = sb_datum + screw_y - barrel_d / 2;
min_bolt_len   = barrel_shank_seat + screw_leg_w + req_travel + shoe_dimple_depth - swivel_total_h + swivel_bore_depth;
clamped_gap    = max(leg_gap, leg_gap + sim_pad_drop - 1.1); // Approx. gap when strings press down to fret crown

// Exact cut-list & jig dimensions (shared by console telemetry & cutting_jig)
fixed_cork_h = jaw_h - 0.4;
fixed_cork_w = capo_depth - 0.5;
shoe_cork_h  = (eff_shoe_h - 1.2) - 0.2;
shoe_cork_w  = (capo_depth + 2 * clearance + arm_wall + latch_arm_wall) - 2.8 - 0.5;
neo_cut_len  = max(8.0, active_pad_len - 0.4);
jig_trough_w = neoprene_width + 0.30;
jig_trough_l = neo_cut_len + 0.40;
jig_total_h  = 25.8 + 3 * 2.5 + jig_trough_w;

// Defensive Parameter, Kinematic & Soundboard Safety Guards
assert(fretboard_width >= 26 && fretboard_width <= 55, "fretboard_width out of dulcimer range (26-55 mm)");
assert(fretboard_height >= 14.0 && fretboard_height <= 30, "fretboard_height must be 14-30 mm for side-clamping");
assert(fret_string_height >= 1.0 && fret_string_height <= 5.0, "fret_string_height out of dulcimer range (1.0-5.0 mm)");
assert(cork_thickness >= 0.5 && cork_thickness <= 3.5, "cork_thickness must be 0.5-3.5 mm");
assert(neoprene_thickness >= 1.5 && neoprene_thickness <= 5.0, "neoprene_thickness must be 1.5-5.0 mm");
assert(neoprene_width >= 4.0 && (pad_z - neo_mouth_half >= 2.0), str("neoprene_width out of safe range for ", capo_depth, " mm capo_depth"));
assert(leg_gap >= 2.0, str("Conservative soundboard leg gap (", leg_gap, " mm) < 2.0 mm!"));
assert(barrel_gap + extra_pad_lift >= 1.5, str("Conservative barrel soundboard gap (", barrel_gap + extra_pad_lift, " mm) < 1.5 mm!"));
assert(max_lug_travel >= req_travel + 0.5, "Shoe guide arm travel too short for clamping range!");
assert(screw_y + eff_shoe_h / 2 <= jaw_y0 + 0.1, "Floating shoe top enters fret-end zone!");
assert(capo_depth - (capo_depth / 2 + nut_flat / 2 + (nut_thick - 1.2) / 2) >= 0.80, "Front face to M5 nut gable wall < 0.80 mm! Raise capo_depth or tighten trim_nut.");
assert(leg_drop + screw_y - nut_flat / sqrt(3) >= 0.80, "M5 nut bottom clearance above leg tip < 0.80 mm! Lower sb_clearance_target or neoprene_thickness.");
assert(len(rear_monogram) <= 3, "rear_monogram must be 0-3 characters (leave blank for matching acoustic motif)!");

// Console Build Summary & Cut List (mm)
echo("=== Dulcimer Capo v11.8.5 Heavy-Duty M5x40 (22x18 mm Leg, 16 mm Bridge, 12.5 mm Fixed Leg, 3.0 mm Swivel Bore) Summary ===");
echo(str("Fretboard: ", fretboard_width, " x ", fretboard_height, " mm (+", fret_string_height, " mm fret/strings) | Fit delta: ", fit_delta >= 0 ? "+" : "", fit_delta, " mm (nut ", trim_nut, ", bolt ", trim_bolt, ", shoe ", trim_shoe, ", swiv ", trim_swivel, ")"));
echo(str("Hardware: 1x M5 x ", ceil((min_bolt_len + washer_thick - 1e-6) / 5) * 5, " mm DIN 933 FULL-THREAD hex bolt (min ", min_bolt_len + washer_thick, " mm", washer_thick > 0 ? str(" incl. ", washer_thick, " mm washer") : ", no washer", ") + 1x M5 DIN 934 hex nut"));
echo(str("Clamping range (between jaw pads): ", fretboard_width - compress_margin, " to ", fretboard_width + open_clearance, " mm"));
echo(str("Soundboard gap -> Legs: ", leg_gap, " mm conservative (~", clamped_gap, " mm clamped on fret; feeler target: 3 mm passes, 4-5 mm stops) | Barrel: ", barrel_gap + extra_pad_lift, " mm"));
echo(str("CUT LIST [FIX] Fixed-leg pad (", cork_thickness, " mm): ", fixed_cork_h, " x ", fixed_cork_w, " mm"));
echo(str("CUT LIST [SHOE] Floating-shoe pad (", cork_thickness, " mm): ", shoe_cork_h, " x ", shoe_cork_w, " mm"));
echo(str("CUT LIST [PAD] Neoprene pad (", neoprene_thickness, " mm): ", neo_cut_len, " x ", neoprene_width, " mm | crown ", neoprene_thickness - y_rec_mel + crown_h, " mm (melody) -> ", neoprene_thickness - y_rec_bas + crown_h, " mm (bass)"));
echo(str("JIG BAY [2x STACK] Laminating trough: ", jig_trough_l, " x ", jig_trough_w, " x 2.5 mm deep | Swivel cap fits printed 1/4 in swivel_wrench or bit holder"));
echo("CALIBRATION KIT: 4 pieces (Fit Gauge + 2/3/4/5 mm Feeler Strip + M5 HW Block + Swivel Cap) | Slice at 0.20 mm layers for exact Z steps.");
if ($preview) {
  echo("Preview mode active ($fn=24). Press F6 for full-resolution 3MF/STL export.");
}

// ============================================================================
// Helper Modules
// ============================================================================
module teardrop_2d(r) {
  hull() {
    circle(r = r, $fn = $preview ? 18 : 32);
    translate([0, r * 1.4142]) circle(r = 0.1, $fn = 8);
  }
}

// Zero-overhang (<=45 deg) nut-chute entry funnel: flares -0.8 mm on -Z and +-0.9 mm in X
module nut_entry_funnel(x_ctr, y_bot, funnel_h = 1.4) {
  w_in  = nut_thick / 2;
  w_out = w_in + 0.9;
  z_lo  = capo_depth / 2 - nut_flat / 2;
  z_hi  = capo_depth / 2 + nut_flat / 2;
  hull() {
    translate([x_ctr, y_bot - 0.1, 0])
      rotate([90, 0, 0])
        linear_extrude(height = 0.05)
          polygon([
            [-w_out, z_lo - 0.8],
            [ w_out, z_lo - 0.8],
            [ w_out, z_hi - 0.9],
            [ w_in,  z_hi],
            [-w_in,  z_hi],
            [-w_out, z_hi - 0.9]
          ]);
    translate([x_ctr, y_bot + funnel_h, 0])
      rotate([90, 0, 0])
        linear_extrude(height = 0.05)
          polygon([
            [-w_in, z_lo],
            [ w_in, z_lo],
            [ w_in, z_hi],
            [-w_in, z_hi]
          ]);
  }
}

// v11.8+ Raised +0.95 mm 45-deg Trapezoidal Guide Rib on +Z Face (ADDS stiffness; ZERO cut-in grooves on leg!)
// Prints 100% support-free on top of capo_body; back (-Z) leg face stays completely flat & uncut for maximum bending strength.
module shoe_guide_rib(x_inner, y_ctr) {
  rib_h       = 0.95;                // Protrudes z = capo_depth .. capo_depth + 0.95 mm (5 layers at 0.20 mm)
  rib_top_hw  = 0.45;                // 0.90 mm flat crest prints cleanly with 2 walls
  rib_base_hw = rib_top_hw + rib_h;  // 1.40 mm base half-width (2.80 mm base, exact 45-deg flanks)
  y_v         = y_ctr + 0.45;        // +0.45 mm poka-yoke offset (plus single-sided rib makes upside-down fit impossible!)
  x_start     = x_inner + 0.85;      // Clears +Z 0.80 mm inner edge fillet cleanly
  x_end       = x_inner + screw_leg_w - 1.00;  // Clears +Z 0.80 mm outer edge fillet cleanly
  nose_l      = 0.60;                // Tapered lead-in nose on fretboard (-X) side

  module rib_slice(x_pos, shrink_h = 0.0, shrink_w = 0.0) {
    h_loc = max(0.20, rib_h - shrink_h);
    tw    = max(0.15, rib_top_hw - shrink_w);
    bw    = max(tw + 0.20, rib_base_hw - shrink_w);
    translate([x_pos, 0, 0])
      rotate([90, 0, 90])
        linear_extrude(height = 0.02)
          polygon([
            [y_v - bw, capo_depth - 0.45],
            [y_v - bw, capo_depth],
            [y_v - tw, capo_depth + h_loc],
            [y_v + tw, capo_depth + h_loc],
            [y_v + bw, capo_depth],
            [y_v + bw, capo_depth - 0.45]
          ]);
  }

  // Tapered lead-in nose + main continuous raised guide rib
  hull() {
    rib_slice(x_start, 0.45, 0.35);
    rib_slice(x_start + nose_l, 0.0, 0.0);
  }
  hull() {
    rib_slice(x_start + nose_l);
    rib_slice(x_end - 0.02);
  }
}

module neo_channel_slice(x_pos, y_floor) {
  m_half = neo_floor_w / 2 + y_floor;
  translate([x_pos, 0, 0])
    rotate([90, 0, 90])
      linear_extrude(height = 0.02)
        polygon([
          [-0.2,    pad_z - m_half - 0.2],
          [y_floor, pad_z - neo_floor_w / 2],
          [y_floor, pad_z + neo_floor_w / 2],
          [-0.2,    pad_z + m_half + 0.2]
        ]);
}

module neo_crown_slice(x_pos, y_floor) {
  translate([x_pos, 0, 0])
    rotate([90, 0, 90])
      linear_extrude(height = 0.02)
        polygon([
          [y_floor + 0.35,    pad_z - rib_base_hw],
          [y_floor,           pad_z - rib_base_hw],
          [y_floor - crown_h, pad_z - rib_top_hw],
          [y_floor - crown_h, pad_z + rib_top_hw],
          [y_floor,           pad_z + rib_base_hw],
          [y_floor + 0.35,    pad_z + rib_base_hw]
        ]);
}

// ============================================================================
// Aesthetic & Multi-Color Inlay Helpers (v11.8.5 — 100% Support-Free)
// ============================================================================
// C1-tangent cosine luthier arch: meets r_out=3.0 shoulders with 0.00 mm step & 0 deg slope
function arch_y(x) =
  bridge_style == "arched"
    ? let(
        x0 = -fixed_leg_w + 3.0,
        x1 = inner_span + screw_leg_w - 3.0,
        t  = min(1.0, max(0.0, (x - x0) / (x1 - x0)))
      )
      (bridge_h - 0.7) + 2.8 * (0.5 - 0.5 * cos(360 * t))
    : bridge_h;

// 2D Acoustic Motifs (all strokes >= 0.85 mm for razor-sharp 0.4 mm nozzle printing)
module motif_heart_single_2d() {
  union() {
    hull() {
      translate([-1.00,  0.85]) circle(r = 1.15, $fn = $preview ? 14 : 28);
      translate([ 0.00, -1.75]) circle(r = 0.42, $fn = $preview ? 10 : 20);
    }
    hull() {
      translate([ 1.00,  0.85]) circle(r = 1.15, $fn = $preview ? 14 : 28);
      translate([ 0.00, -1.75]) circle(r = 0.42, $fn = $preview ? 10 : 20);
    }
  }
}

module motif_hearts_2d() {
  translate([-5.2, 0]) rotate([0, 0, -18]) motif_heart_single_2d();
  polygon([[0, 1.35], [1.15, 0], [0, -1.35], [-1.15, 0]]);
  translate([ 5.2, 0]) rotate([0, 0,  18]) motif_heart_single_2d();
}

module motif_fhole_2d() {
  pts = [
    [-7.6, -0.85, 0.95], [-6.3, -1.35, 0.50], [-4.4, -1.20, 0.56],
    [-2.2, -0.55, 0.72], [ 0.0,  0.00, 0.80], [ 2.2,  0.55, 0.72],
    [ 4.4,  1.20, 0.56], [ 6.3,  1.35, 0.50], [ 7.6,  0.85, 0.95]
  ];
  union() {
    for (i = [0 : len(pts) - 2]) {
      hull() {
        translate([pts[i][0],   pts[i][1]])   circle(r = pts[i][2],   $fn = $preview ? 12 : 24);
        translate([pts[i+1][0], pts[i+1][1]]) circle(r = pts[i+1][2], $fn = $preview ? 12 : 24);
      }
    }
    // Classic angled f-hole center crossbar
    rotate([0, 0, -24]) square([1.00, 3.20], center = true);
  }
}

module motif_note_2d() {
  union() {
    // Twin tilted note heads
    translate([-3.6, -1.15]) rotate([0, 0, 20]) scale([1.28, 0.90]) circle(r = 0.95, $fn = $preview ? 14 : 28);
    translate([ 2.6, -0.75]) rotate([0, 0, 20]) scale([1.28, 0.90]) circle(r = 0.95, $fn = $preview ? 14 : 28);
    // Twin vertical stems (0.96 mm wide -> >=0.80 mm even at purfling scale)
    translate([-2.94, -1.15]) square([0.96, 2.85]);
    translate([ 3.26, -0.75]) square([0.96, 2.80]);
    // Bold tilted top beam (1.05 mm thick)
    hull() {
      translate([-2.46, 1.50]) circle(d = 1.05, $fn = 16);
      translate([ 3.74, 1.90]) circle(d = 1.05, $fn = 16);
    }
    // Subtle flanking horizontal accent wings
    for (sx = [-1, 1])
      hull() {
        translate([sx * 6.5, 0.0]) circle(d = 0.90, $fn = 12);
        translate([sx * 9.3, 0.0]) circle(d = 0.90, $fn = 12);
      }
  }
}

// Smooth C1 eyebrow scallop transition factor (0 at shoulders -> 1 across central span)
function scallop_blend(x) =
  let(
    x_lo = 1.6,
    x_hi = inner_span - 1.6,
    rw   = min(5.5, (x_hi - x_lo) / 3.0)
  )
  (x <= x_lo || x >= x_hi) ? 0.0 :
  (x < x_lo + rw) ? (0.5 - 0.5 * cos(180 * (x - x_lo) / rw)) :
  (x > x_hi - rw) ? (0.5 - 0.5 * cos(180 * (x_hi - x) / rw)) : 1.0;

function front_bevel_d() = (bridge_style == "arched") ? 2.4 : 2.6;
function front_sc_y0()   = (front_motif != "none" || bridge_style == "arched" || enable_purfling) ? (bridge_h - 4.6) : (bridge_h - 10.0);
function front_sc_dz()   = (front_motif != "none" || bridge_style == "arched" || enable_purfling) ? 3.0 : 4.0;

// Exact zero-step eyebrow scallop lower edge on front face (+Z): starts tangent to 3-facet 45-deg plane (0.7313*bv_d)
function eyebrow_cut_y0(x) =
  let(
    sb  = scallop_blend(x),
    y_s = arch_y(x) - 0.7313 * front_bevel_d()
  )
  y_s + sb * (front_sc_y0() - y_s);

// Smooth upper edge of the flat +Z front plaque (exact continuous lower boundary of 3-facet bevel & eyebrow scallop)
function front_plaque_top_y(x) =
  min(arch_y(x) - front_bevel_d(), eyebrow_cut_y0(x));

// Smooth polyline stroke helper for luthier purfling binding lines (width w = 0.95 mm -> 2 solid 0.4 mm walls!)
module stroke_polyline_2d(pts, w = 0.95) {
  if (len(pts) >= 2) {
    for (i = [0 : len(pts) - 2]) {
      hull() {
        translate(pts[i])   circle(d = w, $fn = $preview ? 8 : 14);
        translate(pts[i+1]) circle(d = w, $fn = $preview ? 8 : 14);
      }
    }
  }
}

// Front (+Z) Flush Perimeter Luthier Purfling Border (0.95 mm bold line + shoulder diamonds; clears 0.80 mm fillets)
module capo_front_purfling_2d() {
  pw    = 0.95;
  x_l   = -fixed_leg_w + 1.65;
  x_li  = -2.55;  // >=0.58 mm solid wall to bottom corner & cork glue-key V-grooves even at 0 deg toe-in & max 3.5 mm cork
  x_ri  = inner_span + 1.65;
  x_r   = inner_span + screw_leg_w - 1.65;
  y_bot = -leg_drop + 2.60;
  y_low = 1.60;   // >=0.345 mm flat shelf above 0.78 mm lower fret-crown fillet & >=0.605 mm solid wall on buried +0.30 mm flange
  y_b0  = -0.60;  // Cleanly frames upper screw-leg escutcheon well above sliding shoe arms & raised +Z rib
  n_top = $preview ? 20 : 36;

  // 1. Continuous upper arch & curved eyebrow purfling trace from fixed-leg shoulder to screw-leg shoulder
  top_pts = [
    for (i = [0 : n_top])
      let(px = x_l + (i / n_top) * (x_r - x_l))
      [px, front_plaque_top_y(px) - 0.68]
  ];
  stroke_polyline_2d(top_pts, pw);

  // 2. Fixed melody-side leg outer, bottom & inner purfling loop
  stroke_polyline_2d([
    [x_l,  front_plaque_top_y(x_l) - 0.68],
    [x_l,  y_bot],
    [x_li, y_bot],
    [x_li, y_low]
  ], pw);

  // 3. Lower horizontal bridge binding bar connecting fixed leg to screw-leg escutcheon
  stroke_polyline_2d([
    [x_li, y_low],
    [x_ri, y_low]
  ], pw);

  // 4. Far bass screw-leg escutcheon frame (clean upper face; stays above raised +Z rib & shoe arms!)
  stroke_polyline_2d([
    [x_r,  front_plaque_top_y(x_r) - 0.68],
    [x_r,  y_b0],
    [x_ri, y_b0],
    [x_ri, y_low]
  ], pw);

  // 5. Subtle luthier corner accent diamonds nested cleanly inside the arch shoulders (>=1.05 mm visible, >=0.45 mm buried gap!)
  for (dx_sh = [[-fixed_leg_w / 2, front_plaque_top_y(-fixed_leg_w / 2) - 3.55],
                [inner_span + screw_leg_w / 2, front_plaque_top_y(inner_span + screw_leg_w / 2) - 3.55]]) {
    translate(dx_sh)
      polygon([[0, 1.35], [1.15, 0], [0, -1.35], [-1.15, 0]]);
  }
}

function rear_purfling_top_y(x) =
  let(
    y_sh    = (bridge_style == "arched") ? (bridge_h - 0.7) : bridge_h,
    dish_r  = (bridge_style == "arched") ? 36.0 : 32.0,
    dish_d  = (bridge_style == "arched") ? 1.0  : 1.2,
    dish_xc = (inner_span - shoe_thick) / 2,
    y_dtop  = arch_y(dish_xc),
    ya      = arch_y(x),
    dx      = x - dish_xc,
    yd      = (abs(dx) < dish_r * 0.92) ? ((y_dtop + dish_r - dish_d) - sqrt(max(0.01, dish_r * dish_r - dx * dx))) : ya,
    // Concentric r_in=1.45 shoulder arc inside r_out=3.0 corner -> >=0.775 mm solid outer wall even on buried +0.30 mm flange!
    cx_l    = -fixed_leg_w + 3.0,
    cx_r    = inner_span + screw_leg_w - 3.0,
    r_in    = 1.45,
    y_cl    = (x < cx_l) ? ((y_sh - 3.0) + sqrt(max(0.0, r_in * r_in - (cx_l - x) * (cx_l - x)))) : 999,
    y_cr    = (x > cx_r) ? ((y_sh - 3.0) + sqrt(max(0.0, r_in * r_in - (x - cx_r) * (x - cx_r)))) : 999
  )
  min(min(ya, yd) - 1.55, min(y_cl, y_cr));

// ============================================================================
// Stylized Heirloom Luthier Calligraphic Monogram Engine (Zero External Fonts!)
// 100% Identical across OpenSCAD (Win/Mac/Linux), MakerWorld & WebGL 3D Studio
// Variable-width hull-swept pen-nib strokes (>=0.62 mm min width for 0.4 mm nozzle)
// ============================================================================
function mono_upper(c) =
  let(lo = "abcdefghijklmnopqrstuvwxyz", hi = "ABCDEFGHIJKLMNOPQRSTUVWXYZ", idx = search(c, lo))
  (len(idx) > 0) ? hi[idx[0]] : c;

function mono_callig_strokes(c) =
  (c == "A") ? [[[-0.98,-0.88,0.10],[-0.88,-0.97,0.10],[-0.74,-1.00,0.11],[-0.60,-0.82,0.11],[-0.46,-0.52,0.11],[-0.30,-0.08,0.11],[-0.14,0.38,0.12],[-0.02,0.74,0.12],[0.06,1.00,0.13]],[[0.06,1.00,0.14],[0.17,0.66,0.14],[0.30,0.22,0.15],[0.42,-0.20,0.15],[0.54,-0.58,0.15],[0.65,-0.83,0.14],[0.76,-0.98,0.13],[0.89,-0.93,0.11],[1.00,-0.84,0.10]],[[-0.64,-0.22,0.10],[-0.41,-0.16,0.10],[-0.12,-0.12,0.11],[0.20,-0.17,0.11],[0.46,-0.24,0.11]]] :
  (c == "B") ? [[[-0.86,0.90,0.10],[-0.71,0.99,0.12],[-0.56,0.98,0.14],[-0.54,0.55,0.14],[-0.56,0.00,0.15],[-0.55,-0.54,0.15],[-0.58,-0.96,0.14],[-0.74,-0.99,0.12],[-0.90,-0.92,0.10]],[[-0.68,0.92,0.11],[-0.29,0.98,0.12],[0.16,1.00,0.13],[0.47,0.89,0.14],[0.68,0.72,0.14],[0.72,0.49,0.14],[0.64,0.26,0.13],[0.41,0.12,0.12],[0.12,0.04,0.11],[-0.18,0.03,0.10],[-0.42,0.04,0.10]],[[0.06,0.04,0.11],[0.36,-0.03,0.13],[0.68,-0.14,0.14],[0.82,-0.35,0.15],[0.84,-0.58,0.15],[0.69,-0.80,0.14],[0.44,-0.98,0.13],[0.08,-1.02,0.12],[-0.28,-1.00,0.12],[-0.49,-0.97,0.11],[-0.62,-0.94,0.11]]] :
  (c == "C") ? [[[0.74,0.62,0.13],[0.61,0.80,0.12],[0.42,0.98,0.12],[0.12,1.03,0.12],[-0.20,0.98,0.13],[-0.50,0.79,0.14],[-0.74,0.52,0.15],[-0.83,0.18,0.15],[-0.82,-0.18,0.15],[-0.70,-0.53,0.14],[-0.50,-0.82,0.14],[-0.20,-0.96,0.13],[0.14,-1.00,0.13],[0.50,-0.88,0.11],[0.78,-0.74,0.10]]] :
  (c == "D") ? [[[-0.88,0.88,0.10],[-0.72,0.98,0.12],[-0.56,0.98,0.14],[-0.54,0.55,0.15],[-0.56,0.00,0.15],[-0.55,-0.54,0.15],[-0.58,-0.96,0.14],[-0.74,-0.99,0.12],[-0.90,-0.92,0.10]],[[-0.64,0.96,0.11],[-0.26,0.99,0.12],[0.18,0.98,0.13],[0.51,0.82,0.14],[0.76,0.58,0.15],[0.84,0.24,0.15],[0.82,-0.12,0.15],[0.69,-0.48,0.14],[0.48,-0.78,0.14],[0.18,-0.93,0.13],[-0.14,-1.00,0.12],[-0.41,-0.99,0.11],[-0.62,-0.96,0.11]]] :
  (c == "E") ? [[[0.78,0.78,0.12],[0.54,0.89,0.12],[0.22,1.00,0.12],[-0.17,1.02,0.13],[-0.52,0.94,0.14],[-0.62,0.68,0.14],[-0.64,0.34,0.15],[-0.66,-0.03,0.15],[-0.64,-0.40,0.15],[-0.59,-0.72,0.14],[-0.46,-0.96,0.14],[-0.12,-1.02,0.13],[0.26,-1.00,0.12],[0.59,-0.88,0.11],[0.84,-0.76,0.10]],[[-0.58,0.04,0.11],[-0.31,0.07,0.11],[0.02,0.08,0.12],[0.31,0.04,0.11],[0.54,0.00,0.10]]] :
  (c == "F") ? [[[-0.84,0.78,0.10],[-0.64,0.88,0.11],[-0.36,0.98,0.13],[-0.01,0.99,0.13],[0.34,0.96,0.13],[0.63,0.91,0.12],[0.84,0.86,0.11]],[[-0.36,0.94,0.14],[-0.40,0.57,0.14],[-0.44,0.10,0.15],[-0.47,-0.38,0.14],[-0.52,-0.78,0.14],[-0.68,-0.93,0.12],[-0.82,-0.98,0.10]],[[-0.46,0.04,0.11],[-0.22,0.07,0.11],[0.08,0.08,0.12],[0.35,0.04,0.11],[0.56,0.00,0.10]]] :
  (c == "G") ? [[[0.74,0.64,0.13],[0.61,0.81,0.12],[0.40,0.98,0.12],[0.09,1.03,0.12],[-0.24,0.98,0.13],[-0.53,0.78,0.14],[-0.76,0.50,0.15],[-0.84,0.16,0.15],[-0.82,-0.20,0.15],[-0.68,-0.55,0.14],[-0.46,-0.84,0.14],[-0.14,-0.98,0.13],[0.20,-1.00,0.13],[0.51,-0.86,0.13],[0.74,-0.64,0.14],[0.80,-0.32,0.14],[0.74,-0.04,0.14],[0.45,-0.01,0.12],[0.16,-0.04,0.11]]] :
  (c == "H") ? [[[-0.88,0.88,0.10],[-0.73,0.98,0.12],[-0.58,0.98,0.14],[-0.56,0.55,0.15],[-0.58,0.00,0.15],[-0.58,-0.51,0.14],[-0.62,-0.92,0.14],[-0.76,-0.99,0.12],[-0.90,-0.96,0.10]],[[0.88,0.96,0.10],[0.73,1.00,0.12],[0.58,0.94,0.14],[0.55,0.52,0.15],[0.56,0.00,0.15],[0.54,-0.53,0.15],[0.56,-0.94,0.14],[0.72,-0.96,0.12],[0.88,-0.88,0.10]],[[-0.58,0.02,0.10],[-0.32,0.07,0.11],[0.00,0.10,0.12],[0.31,0.07,0.11],[0.56,0.02,0.10]]] :
  (c == "I") ? [[[-0.64,0.88,0.10],[-0.36,0.94,0.11],[0.00,1.00,0.12],[0.36,0.97,0.11],[0.64,0.92,0.10]],[[0.04,0.96,0.14],[0.02,0.53,0.14],[0.00,0.00,0.15],[-0.02,-0.53,0.14],[-0.04,-0.96,0.14]],[[-0.64,-0.92,0.10],[-0.36,-0.97,0.11],[0.00,-1.00,0.12],[0.36,-0.94,0.11],[0.64,-0.88,0.10]]] :
  (c == "J") ? [[[-0.42,0.92,0.10],[-0.14,0.96,0.12],[0.20,1.00,0.13],[0.52,0.96,0.12],[0.76,0.92,0.10]],[[0.34,0.96,0.14],[0.35,0.55,0.14],[0.34,0.06,0.15],[0.31,-0.34,0.14],[0.24,-0.68,0.14],[0.07,-0.89,0.13],[-0.14,-1.00,0.13],[-0.41,-0.95,0.12],[-0.64,-0.84,0.12],[-0.72,-0.68,0.11],[-0.74,-0.54,0.11]]] :
  (c == "K") ? [[[-0.88,0.88,0.10],[-0.73,0.98,0.12],[-0.58,0.98,0.14],[-0.56,0.55,0.15],[-0.58,0.00,0.15],[-0.57,-0.53,0.15],[-0.60,-0.94,0.14],[-0.74,-0.99,0.12],[-0.88,-0.94,0.10]],[[0.82,0.96,0.11],[0.65,0.85,0.11],[0.42,0.68,0.12],[0.14,0.45,0.12],[-0.14,0.22,0.12],[-0.38,0.05,0.11],[-0.56,-0.06,0.11]],[[-0.14,0.14,0.13],[0.04,-0.06,0.14],[0.26,-0.32,0.15],[0.46,-0.63,0.14],[0.64,-0.88,0.14],[0.82,-0.91,0.12],[0.96,-0.88,0.10]]] :
  (c == "L") ? [[[-0.78,0.88,0.10],[-0.62,0.98,0.12],[-0.46,0.98,0.14],[-0.45,0.57,0.15],[-0.48,0.06,0.15],[-0.54,-0.42,0.15],[-0.54,-0.82,0.14],[-0.37,-0.96,0.14],[-0.12,-1.00,0.13],[0.17,-1.00,0.12],[0.46,-0.96,0.12],[0.70,-0.87,0.11],[0.88,-0.78,0.10]]] :
  (c == "M") ? [[[-1.02,-0.86,0.10],[-0.91,-0.97,0.11],[-0.78,-0.98,0.12],[-0.71,-0.62,0.12],[-0.66,-0.12,0.12],[-0.60,0.47,0.12],[-0.56,0.96,0.13]],[[-0.56,0.96,0.14],[-0.42,0.64,0.14],[-0.26,0.24,0.15],[-0.11,-0.14,0.14],[0.00,-0.44,0.13]],[[0.00,-0.44,0.11],[0.12,-0.12,0.11],[0.28,0.28,0.12],[0.44,0.66,0.12],[0.56,0.96,0.13]],[[0.56,0.96,0.14],[0.62,0.53,0.14],[0.68,0.00,0.15],[0.71,-0.52,0.14],[0.76,-0.92,0.14],[0.90,-0.94,0.12],[1.02,-0.86,0.10]]] :
  (c == "N") ? [[[-0.96,-0.86,0.10],[-0.81,-0.97,0.11],[-0.66,-0.96,0.12],[-0.62,-0.52,0.12],[-0.62,0.04,0.12],[-0.60,0.57,0.13],[-0.58,0.98,0.13]],[[-0.58,0.98,0.14],[-0.39,0.67,0.14],[-0.16,0.28,0.15],[0.03,-0.04,0.15],[0.22,-0.34,0.15],[0.42,-0.69,0.14],[0.58,-0.96,0.14]],[[0.58,-0.96,0.12],[0.60,-0.52,0.12],[0.62,0.02,0.12],[0.62,0.54,0.12],[0.66,0.94,0.13],[0.81,0.96,0.11],[0.96,0.88,0.10]]] :
  (c == "O") ? [[[0.00,1.00,0.11],[0.27,0.93,0.12],[0.56,0.78,0.14],[0.72,0.42,0.15],[0.80,0.00,0.15],[0.72,-0.42,0.15],[0.56,-0.78,0.14],[0.30,-0.95,0.12],[0.00,-1.00,0.11],[-0.30,-0.95,0.12],[-0.56,-0.78,0.14],[-0.72,-0.42,0.15],[-0.80,0.00,0.15],[-0.72,0.42,0.15],[-0.56,0.78,0.14],[-0.27,0.93,0.12],[0.00,1.00,0.11]]] :
  (c == "P") ? [[[-0.86,0.88,0.10],[-0.70,0.98,0.12],[-0.54,0.98,0.14],[-0.52,0.55,0.15],[-0.54,0.00,0.15],[-0.53,-0.53,0.15],[-0.56,-0.94,0.14],[-0.72,-0.98,0.12],[-0.88,-0.92,0.10]],[[-0.60,0.94,0.11],[-0.24,0.99,0.12],[0.18,1.00,0.13],[0.52,0.88,0.14],[0.76,0.68,0.15],[0.80,0.40,0.14],[0.72,0.12,0.14],[0.48,-0.04,0.13],[0.16,-0.14,0.12],[-0.21,-0.14,0.11],[-0.52,-0.12,0.11]]] :
  (c == "Q") ? [[[0.00,1.00,0.11],[0.27,0.93,0.12],[0.56,0.78,0.14],[0.72,0.42,0.15],[0.80,0.00,0.15],[0.72,-0.42,0.15],[0.56,-0.78,0.14],[0.30,-0.95,0.12],[0.00,-1.00,0.11],[-0.30,-0.95,0.12],[-0.56,-0.78,0.14],[-0.72,-0.42,0.15],[-0.80,0.00,0.15],[-0.72,0.42,0.15],[-0.56,0.78,0.14],[-0.27,0.93,0.12],[0.00,1.00,0.11]],[[0.12,-0.46,0.11],[0.30,-0.66,0.12],[0.54,-0.88,0.14],[0.78,-0.98,0.12],[0.98,-1.04,0.10]]] :
  (c == "R") ? [[[-0.88,0.88,0.10],[-0.72,0.98,0.12],[-0.56,0.98,0.14],[-0.54,0.55,0.15],[-0.56,0.00,0.15],[-0.55,-0.53,0.15],[-0.58,-0.94,0.14],[-0.74,-0.98,0.12],[-0.90,-0.92,0.10]],[[-0.62,0.94,0.11],[-0.25,0.99,0.12],[0.18,1.00,0.13],[0.50,0.88,0.14],[0.72,0.70,0.15],[0.76,0.44,0.14],[0.68,0.18,0.14],[0.43,0.02,0.13],[0.12,-0.08,0.12],[-0.24,-0.09,0.11],[-0.54,-0.06,0.10]],[[0.04,-0.06,0.13],[0.20,-0.27,0.14],[0.40,-0.52,0.15],[0.55,-0.77,0.14],[0.70,-0.96,0.14],[0.88,-0.93,0.12],[1.02,-0.84,0.10]]] :
  (c == "S") ? [[[0.68,0.68,0.12],[0.55,0.84,0.12],[0.34,1.00,0.12],[0.02,1.02,0.12],[-0.30,0.96,0.12],[-0.53,0.79,0.13],[-0.66,0.58,0.14],[-0.61,0.37,0.14],[-0.46,0.18,0.14],[-0.18,0.06,0.15],[0.14,-0.04,0.15],[0.44,-0.17,0.15],[0.68,-0.32,0.15],[0.74,-0.54,0.14],[0.68,-0.76,0.14],[0.47,-0.91,0.13],[0.18,-1.00,0.12],[-0.15,-1.00,0.12],[-0.46,-0.94,0.12],[-0.66,-0.79,0.12],[-0.78,-0.64,0.12]]] :
  (c == "T") ? [[[-0.96,0.80,0.10],[-0.77,0.89,0.11],[-0.48,0.98,0.13],[-0.06,0.97,0.13],[0.38,0.94,0.13],[0.72,0.96,0.12],[0.96,0.98,0.10]],[[0.04,0.94,0.14],[0.02,0.52,0.15],[0.00,0.00,0.15],[-0.02,-0.52,0.14],[-0.04,-0.94,0.14]],[[-0.38,-0.96,0.10],[-0.21,-0.97,0.11],[0.00,-0.98,0.12],[0.20,-0.96,0.11],[0.36,-0.94,0.10]]] :
  (c == "U") ? [[[-0.88,0.92,0.10],[-0.74,0.99,0.12],[-0.60,0.96,0.14],[-0.59,0.54,0.15],[-0.60,0.02,0.15],[-0.59,-0.40,0.15],[-0.52,-0.74,0.14],[-0.30,-0.93,0.13],[-0.04,-1.00,0.12],[0.24,-0.93,0.12],[0.48,-0.74,0.13],[0.58,-0.38,0.13],[0.62,0.06,0.13],[0.62,0.56,0.13],[0.64,0.96,0.13],[0.77,0.99,0.11],[0.90,0.92,0.10]]] :
  (c == "V") ? [[[-0.94,0.92,0.10],[-0.82,0.99,0.12],[-0.66,0.96,0.14],[-0.49,0.54,0.15],[-0.32,0.00,0.15],[-0.14,-0.54,0.14],[0.00,-0.98,0.13]],[[0.00,-0.98,0.12],[0.15,-0.52,0.12],[0.34,0.04,0.12],[0.51,0.56,0.12],[0.68,0.96,0.12],[0.84,0.97,0.11],[0.96,0.88,0.10]]] :
  (c == "W") ? [[[-1.04,0.92,0.10],[-0.94,1.00,0.12],[-0.82,0.96,0.13],[-0.72,0.49,0.14],[-0.62,-0.08,0.14],[-0.53,-0.59,0.14],[-0.46,-0.98,0.13]],[[-0.46,-0.98,0.11],[-0.35,-0.59,0.11],[-0.22,-0.12,0.11],[-0.10,0.25,0.12],[0.00,0.52,0.12]],[[0.00,0.52,0.13],[0.10,0.19,0.14],[0.22,-0.22,0.14],[0.34,-0.64,0.14],[0.44,-0.98,0.13]],[[0.44,-0.98,0.11],[0.54,-0.56,0.12],[0.66,-0.02,0.12],[0.76,0.53,0.12],[0.86,0.96,0.12],[0.97,0.97,0.11],[1.06,0.88,0.10]]] :
  (c == "X") ? [[[-0.92,0.90,0.10],[-0.78,0.99,0.12],[-0.58,0.98,0.14],[-0.30,0.55,0.15],[0.00,0.00,0.15],[0.30,-0.55,0.15],[0.58,-0.98,0.14],[0.79,-0.98,0.12],[0.94,-0.88,0.10]],[[0.90,0.92,0.10],[0.76,0.99,0.11],[0.56,0.96,0.12],[0.29,0.54,0.12],[0.00,0.00,0.12],[-0.29,-0.54,0.12],[-0.56,-0.96,0.12],[-0.77,-0.97,0.11],[-0.92,-0.88,0.10]]] :
  (c == "Y") ? [[[-0.94,0.92,0.10],[-0.81,0.97,0.12],[-0.64,0.96,0.14],[-0.47,0.73,0.14],[-0.30,0.44,0.15],[-0.13,0.18,0.14],[0.00,-0.02,0.13]],[[0.94,0.90,0.10],[0.81,0.96,0.11],[0.64,0.96,0.12],[0.48,0.73,0.12],[0.32,0.44,0.12],[0.14,0.18,0.12],[0.00,-0.02,0.12]],[[0.00,-0.02,0.14],[0.02,-0.48,0.14],[0.00,-0.94,0.14],[-0.16,-1.01,0.12],[-0.32,-0.98,0.10]]] :
  (c == "Z") ? [[[-0.78,0.82,0.10],[-0.56,0.90,0.11],[-0.26,0.98,0.12],[0.06,0.98,0.13],[0.36,0.96,0.13],[0.59,0.96,0.13],[0.76,0.96,0.13]],[[0.76,0.96,0.14],[0.42,0.53,0.14],[0.00,0.00,0.15],[-0.42,-0.53,0.14],[-0.76,-0.96,0.14]],[[-0.76,-0.96,0.13],[-0.53,-0.97,0.13],[-0.22,-0.98,0.12],[0.11,-0.98,0.12],[0.42,-0.96,0.12],[0.68,-0.88,0.11],[0.86,-0.80,0.10]]] :
  (c == "0") ? [[[0.00,1.00,0.11],[0.24,0.91,0.12],[0.50,0.74,0.14],[0.64,0.40,0.14],[0.70,0.00,0.15],[0.64,-0.40,0.14],[0.50,-0.74,0.14],[0.27,-0.93,0.12],[0.00,-1.00,0.11],[-0.27,-0.93,0.12],[-0.50,-0.74,0.14],[-0.64,-0.40,0.14],[-0.70,0.00,0.15],[-0.64,0.40,0.14],[-0.50,0.74,0.14],[-0.24,0.91,0.12],[0.00,1.00,0.11]],[[-0.42,-0.56,0.10],[0.42,0.56,0.10]]] :
  (c == "1") ? [[[-0.44,0.58,0.10],[-0.19,0.89,0.12],[0.06,0.98,0.14],[0.09,0.04,0.14],[0.06,-0.94,0.14]],[[-0.46,-0.96,0.10],[-0.23,-0.96,0.11],[0.06,-0.96,0.12],[0.33,-0.95,0.11],[0.54,-0.94,0.10]]] :
  (c == "2") ? [[[-0.68,0.58,0.12],[-0.52,0.78,0.12],[-0.28,0.98,0.13],[0.03,1.01,0.13],[0.34,0.96,0.13],[0.56,0.80,0.14],[0.70,0.58,0.14],[0.67,0.35,0.14],[0.52,0.10,0.13],[0.21,-0.18,0.13],[-0.14,-0.46,0.13],[-0.52,-0.74,0.13],[-0.72,-0.96,0.13],[-0.35,-1.01,0.13],[0.16,-0.98,0.13],[0.53,-0.91,0.12],[0.80,-0.84,0.10]]] :
  (c == "3") ? [[[-0.62,0.68,0.11],[-0.43,0.83,0.12],[-0.18,0.98,0.12],[0.14,1.00,0.13],[0.44,0.94,0.14],[0.61,0.77,0.14],[0.68,0.56,0.14],[0.59,0.34,0.14],[0.42,0.16,0.13],[0.14,0.09,0.12],[-0.12,0.06,0.11]],[[-0.08,0.06,0.11],[0.21,-0.00,0.13],[0.52,-0.12,0.14],[0.69,-0.34,0.15],[0.74,-0.58,0.15],[0.60,-0.81,0.14],[0.36,-0.98,0.13],[0.03,-1.02,0.13],[-0.30,-0.98,0.12],[-0.55,-0.83,0.12],[-0.72,-0.68,0.11]]] :
  (c == "4") ? [[[0.44,-0.96,0.14],[0.44,0.96,0.14]],[[0.44,0.96,0.12],[-0.24,0.34,0.12],[-0.74,-0.28,0.12],[-0.04,-0.35,0.12],[0.80,-0.28,0.12]]] :
  (c == "5") ? [[[0.70,0.96,0.12],[0.08,1.01,0.12],[-0.56,0.96,0.13],[-0.73,0.54,0.13],[-0.66,0.12,0.13],[-0.24,0.11,0.13],[0.24,0.16,0.14],[0.54,0.00,0.14],[0.72,-0.22,0.15],[0.73,-0.49,0.14],[0.64,-0.74,0.14],[0.42,-0.90,0.13],[0.14,-1.00,0.13],[-0.17,-1.00,0.12],[-0.46,-0.94,0.12],[-0.64,-0.80,0.12],[-0.76,-0.66,0.11]]] :
  (c == "6") ? [[[0.60,0.74,0.12],[0.40,0.89,0.12],[0.14,1.00,0.12],[-0.16,0.92,0.13],[-0.44,0.72,0.14],[-0.62,0.34,0.15],[-0.72,-0.08,0.15],[-0.67,-0.47,0.14],[-0.52,-0.80,0.14],[-0.23,-0.96,0.13],[0.10,-1.00,0.13],[0.43,-0.87,0.14],[0.68,-0.66,0.14],[0.72,-0.40,0.14],[0.64,-0.14,0.14],[0.43,0.03,0.13],[0.14,0.12,0.12],[-0.25,0.04,0.11],[-0.58,-0.08,0.11]]] :
  (c == "7") ? [[[-0.78,0.82,0.10],[-0.53,0.90,0.11],[-0.18,0.98,0.13],[0.36,1.03,0.13],[0.76,0.96,0.14],[0.55,0.52,0.14],[0.18,-0.02,0.15],[-0.07,-0.56,0.14],[-0.26,-0.98,0.14]]] :
  (c == "8") ? [[[0.00,0.04,0.13],[-0.29,0.17,0.13],[-0.58,0.34,0.14],[-0.61,0.56,0.14],[-0.52,0.78,0.13],[-0.29,0.93,0.12],[0.00,1.00,0.12],[0.30,0.93,0.12],[0.54,0.78,0.13],[0.62,0.56,0.14],[0.58,0.34,0.14],[0.33,0.18,0.13],[0.00,0.04,0.13],[-0.38,-0.12,0.14],[-0.68,-0.30,0.14],[-0.72,-0.55,0.14],[-0.62,-0.78,0.14],[-0.34,-0.93,0.13],[0.00,-1.00,0.12],[0.34,-0.93,0.13],[0.62,-0.78,0.14],[0.72,-0.55,0.14],[0.68,-0.30,0.14],[0.34,-0.10,0.14],[0.00,0.04,0.13]]] :
  (c == "9") ? [[[0.60,0.10,0.12],[0.27,-0.01,0.12],[-0.12,-0.08,0.12],[-0.43,0.03,0.13],[-0.66,0.22,0.14],[-0.71,0.47,0.14],[-0.64,0.72,0.14],[-0.40,0.90,0.13],[-0.10,1.00,0.12],[0.23,0.93,0.13],[0.52,0.74,0.14],[0.67,0.39,0.15],[0.72,-0.02,0.15],[0.62,-0.43,0.14],[0.44,-0.78,0.14],[0.15,-0.95,0.13],[-0.16,-1.00,0.12],[-0.42,-0.88,0.12],[-0.62,-0.74,0.12]]] :
  (c == ".") ? [[[0.00,-0.80,0.17]]] :
  (c == "-") ? [[[-0.58,0.00,0.12],[-0.32,0.03,0.12],[0.00,0.06,0.12],[0.32,0.03,0.12],[0.58,0.00,0.12]]] :
  (c == "&") ? [[[0.84,-0.86,0.11],[0.54,-0.63,0.12],[0.16,-0.32,0.14],[-0.19,0.04,0.14],[-0.46,0.38,0.14],[-0.51,0.63,0.14],[-0.44,0.82,0.13],[-0.21,0.94,0.12],[0.06,0.98,0.12],[0.29,0.89,0.13],[0.44,0.72,0.13],[0.40,0.50,0.13],[0.22,0.26,0.13],[-0.18,0.02,0.13],[-0.56,-0.22,0.14],[-0.68,-0.49,0.14],[-0.66,-0.74,0.14],[-0.44,-0.91,0.13],[-0.14,-1.00,0.13],[0.17,-0.93,0.13],[0.46,-0.78,0.13],[0.64,-0.54,0.12],[0.76,-0.32,0.11]]] :
  [[[-0.58,0.00,0.12],[-0.32,0.03,0.12],[0.00,0.06,0.12],[0.32,0.03,0.12],[0.58,0.00,0.12]]];

// Render one calligraphic glyph scaled to half-height h_sc with italic shear slant
module mono_callig_char_2d(c, h_sc = 3.25, slant = 0.18) {
  cu      = mono_upper(c);
  strokes = mono_callig_strokes(cu);
  w_sc    = h_sc * 0.96;
  r_min   = 0.31; // Guarantees >= 0.62 mm stroke width for razor-sharp 0.4 mm nozzle printing!
  for (st = strokes) {
    if (len(st) == 1) {
      translate([(st[0][0] + slant * st[0][1]) * w_sc, st[0][1] * h_sc])
        circle(r = max(r_min, st[0][2] * h_sc), $fn = $preview ? 10 : 18);
    } else {
      for (i = [0 : len(st) - 2]) {
        p0 = st[i];
        p1 = st[i + 1];
        hull() {
          translate([(p0[0] + slant * p0[1]) * w_sc, p0[1] * h_sc])
            circle(r = max(r_min, p0[2] * h_sc), $fn = $preview ? 8 : 14);
          translate([(p1[0] + slant * p1[1]) * w_sc, p1[1] * h_sc])
            circle(r = max(r_min, p1[2] * h_sc), $fn = $preview ? 8 : 14);
        }
      }
    }
  }
}

// Delicate Luthier Acanthus Scroll & Faceted Diamond Wing Flourish (sx = -1 left, +1 right)
module mono_luthier_flourish_2d(sx = 1) {
  scale([sx, 1]) {
    polygon([[0, 1.05], [0.92, 0], [0, -1.05], [-0.92, 0]]);
    hull() {
      translate([1.15, 0]) circle(r = 0.36, $fn = $preview ? 8 : 14);
      translate([3.65, 0]) circle(r = 0.31, $fn = $preview ? 8 : 14);
    }
    for (sy = [-1, 1]) {
      c_pts = [[1.55, 0.0, 0.35], [2.35, sy * 0.55, 0.34], [3.35, sy * 1.15, 0.33], [3.95, sy * 0.90, 0.31], [3.55, sy * 0.42, 0.31]];
      for (i = [0 : len(c_pts) - 2]) {
        hull() {
          translate([c_pts[i][0],   c_pts[i][1]])   circle(r = c_pts[i][2],   $fn = $preview ? 8 : 14);
          translate([c_pts[i+1][0], c_pts[i+1][1]]) circle(r = c_pts[i+1][2], $fn = $preview ? 8 : 14);
        }
      }
    }
    translate([4.55, 0]) circle(r = 0.42, $fn = $preview ? 10 : 16);
  }
}

// Complete Stylized Rear Monogram (rendered upright on Z=0 bed face via mirror([1,0,0]))
module rear_monogram_2d() {
  n_ch = len(rear_monogram);
  if (monogram_style == "script") {
    h_sc  = (n_ch == 1) ? 3.55 : ((n_ch == 2) ? 3.35 : 3.05);
    step  = (n_ch == 2) ? 7.20 : 6.45;
    dx_fl = (n_ch == 1) ? 6.15 : ((n_ch == 2) ? 9.50 : 12.00);
    mirror([1, 0, 0]) {
      for (i = [0 : n_ch - 1]) {
        cx = (i - (n_ch - 1) / 2) * step;
        translate([cx, 0]) mono_callig_char_2d(rear_monogram[i], h_sc, 0.18);
      }
      for (sx = [-1, 1])
        translate([sx * dx_fl, 0]) mono_luthier_flourish_2d(sx);
    }
  } else if (monogram_style == "crest") {
    mirror([1, 0, 0]) {
      if (n_ch == 3) {
        translate([-6.40, 0]) mono_callig_char_2d(rear_monogram[0], 2.55, 0.06);
        translate([ 0.00, 0]) mono_callig_char_2d(rear_monogram[1], 3.65, 0.06);
        translate([ 6.40, 0]) mono_callig_char_2d(rear_monogram[2], 2.55, 0.06);
        for (sx = [-1, 1]) {
          translate([sx * 3.45, 0]) polygon([[0, 0.68], [0.58, 0], [0, -0.68], [-0.58, 0]]);
          translate([sx * 11.15, 0]) mono_luthier_flourish_2d(sx);
        }
      } else if (n_ch == 2) {
        translate([-3.65, 0]) mono_callig_char_2d(rear_monogram[0], 3.35, 0.06);
        translate([ 3.65, 0]) mono_callig_char_2d(rear_monogram[1], 3.35, 0.06);
        polygon([[0, 0.72], [0.60, 0], [0, -0.72], [-0.60, 0]]);
        for (sx = [-1, 1])
          translate([sx * 8.85, 0]) mono_luthier_flourish_2d(sx);
      } else {
        mono_callig_char_2d(rear_monogram[0], 3.70, 0.06);
        for (sx = [-1, 1])
          translate([sx * 5.85, 0]) mono_luthier_flourish_2d(sx);
      }
    }
  } else {
    mono_sz = (n_ch <= 2) ? 6.8 : 5.8;
    mono_dx = (n_ch == 1) ? 6.2 : ((n_ch == 2) ? 9.5 : 12.2);
    mirror([1, 0, 0])
      text(
        rear_monogram,
        size = mono_sz,
        font = "Liberation Sans:style=Bold",
        halign = "center",
        valign = "center",
        spacing = 1.08,
        $fn = $preview ? 12 : 24
      );
    for (sx = [-1, 1])
      translate([sx * mono_dx, 0])
        polygon([[0, 1.45], [1.25, 0], [0, -1.45], [-1.25, 0]]);
  }
}

// Rear (Z=0) Bed-Side Mirror-Smooth Luthier Inlays (0.80 mm deep-locked w/ +0.30 mm buried flange & bold ~1.5x motifs)
module capo_rear_inlay_2d() {
  pw       = 0.95;
  x_l      = -fixed_leg_w + 1.75;
  x_li     = -2.55;  // >=0.58 mm solid wall to bottom corner & cork glue-key V-grooves even at 0 deg toe-in & max 3.5 mm cork
  x_ri     = inner_span + 1.75;
  x_r      = inner_span + screw_leg_w - 1.75;
  y_bot    = -leg_drop + 2.60;
  y_low    = 1.60;
  y_b0     = -0.60;
  motif_xc = (pad_x0 + pad_x1) / 2;
  fix_cx   = -fixed_leg_w / 2;
  r_sc     = (front_motif == "note") ? 1.48 : 1.55;
  r_yc     = (bridge_style == "arched") ? 8.10 : 7.35;
  n_top    = $preview ? 20 : 36;

  // 1. Rear perimeter purfling border OR matching fixed-leg pinstripes + balancing diamond
  // Explicit 4-6 segment sampling on [x_l..cx_l] & [cx_r..x_r] preserves smooth r_in=1.45 concentric shoulder arcs (<0.01 mm chord error!)
  if (enable_purfling) {
    n_arc = $preview ? 4 : 6;
    cx_l  = -fixed_leg_w + 3.0;
    cx_r  = inner_span + screw_leg_w - 3.0;
    r_top_pts = concat(
      [for (i = [0 : n_arc - 1])
        let(px = x_l + (i / n_arc) * (cx_l - x_l))
        [px, rear_purfling_top_y(px)]],
      [for (i = [0 : n_top])
        let(px = cx_l + (i / n_top) * (cx_r - cx_l))
        [px, rear_purfling_top_y(px)]],
      [for (i = [1 : n_arc])
        let(px = cx_r + (i / n_arc) * (x_r - cx_r))
        [px, rear_purfling_top_y(px)]]
    );
    stroke_polyline_2d(r_top_pts, pw);
    stroke_polyline_2d([
      [x_l,  rear_purfling_top_y(x_l)],
      [x_l,  y_bot],
      [x_li, y_bot],
      [x_li, y_low],
      [x_ri, y_low]
    ], pw);
    stroke_polyline_2d([
      [x_r,  rear_purfling_top_y(x_r)],
      [x_r,  y_b0],
      [x_ri, y_b0],
      [x_ri, y_low]
    ], pw);
    // Matching luthier shoulder accent diamonds on back face
    for (dx_sh = [[-fixed_leg_w / 2, rear_purfling_top_y(-fixed_leg_w / 2) - 3.05],
                  [inner_span + screw_leg_w / 2, rear_purfling_top_y(inner_span + screw_leg_w / 2) - 3.05]]) {
      translate(dx_sh)
        polygon([[0, 1.35], [1.15, 0], [0, -1.35], [-1.15, 0]]);
    }
  } else if (leg_drop >= 14.0) {
    for (lx = [fix_cx - 1.75, fix_cx + 1.75]) {
      hull() {
        translate([lx, -leg_drop + 3.6]) circle(d = 1.15, $fn = 14);
        translate([lx, 1.4])             circle(d = 1.15, $fn = 14);
      }
    }
    translate([fix_cx, 5.8])
      polygon([[0, 1.95], [1.70, 0], [0, -1.95], [-1.70, 0]]);
  }

  // 2. Custom 1-3 character stylized heirloom rear monogram (Luthier Script / Heirloom Crest / Bold Sans) OR matching ~1.5x acoustic motif
  if (len(rear_monogram) > 0) {
    translate([motif_xc, r_yc])
      rear_monogram_2d();
  } else if (front_motif == "hearts") {
    translate([motif_xc, r_yc]) scale([r_sc, r_sc]) mirror([1, 0, 0]) motif_hearts_2d();
  } else if (front_motif == "fhole") {
    translate([motif_xc, r_yc]) scale([r_sc, r_sc]) mirror([1, 0, 0]) motif_fhole_2d();
  } else if (front_motif == "note") {
    translate([motif_xc, r_yc]) scale([r_sc, r_sc]) mirror([1, 0, 0]) motif_note_2d();
  }
}

// Complete flat +Z front-face inlay pattern for capo_body (shared by pocket cut & deep-locked flush inlay solid)
module capo_front_inlay_2d() {
  motif_xc = (pad_x0 + pad_x1) / 2;
  m_sc     = (front_motif == "note")
               ? (enable_purfling ? 1.38 : 1.48)
               : (front_motif == "fhole")
                   ? (enable_purfling ? 1.48 : 1.58)
                   : (enable_purfling ? 1.45 : 1.55);
  m_yc     = (front_motif == "note") ? 5.95 : 6.08;
  fix_cx   = -fixed_leg_w / 2;

  // 1. Centered bold ~1.45x-1.55x acoustic bridge motif (6.0+ mm tall, 2x bonding area)
  if (front_motif == "hearts") {
    translate([motif_xc, m_yc]) scale([m_sc, m_sc]) motif_hearts_2d();
  } else if (front_motif == "fhole") {
    translate([motif_xc, m_yc]) scale([m_sc, m_sc]) motif_fhole_2d();
  } else if (front_motif == "note") {
    translate([motif_xc, m_yc]) scale([m_sc, m_sc]) motif_note_2d();
  }

  // 2. Perimeter 0.95 mm luthier purfling border OR bold fixed-leg pinstripes + balancing diamond
  if (enable_purfling) {
    capo_front_purfling_2d();
  } else if (leg_drop >= 14.0) {
    for (lx = [fix_cx - 1.75, fix_cx + 1.75]) {
      hull() {
        translate([lx, -leg_drop + 3.6]) circle(d = 1.15, $fn = 14);
        translate([lx, 1.4])             circle(d = 1.15, $fn = 14);
      }
    }
    translate([fix_cx, 5.8])
      polygon([[0, 1.95], [1.70, 0], [0, -1.95], [-1.70, 0]]);
  }
}

// ============================================================================
// Shared Outer Sculpted Shell of capo_body (Full-Perimeter Z=0 Chamfer, Smooth +Z Circular Fillets,
// 3-Facet Luthier Arch Bevel & Curved Eyebrow Scallop — Shared by capo_body() & 360-Deg Insets!)
// ============================================================================
module capo_body_2d() {
  r_out     = 3.0;
  r_bot     = 2.0;
  r_fil_fix = 2.0;  // Heavy-Duty melody-leg root fillet
  r_fil_scr = 3.0;  // Heavy-Duty bass-leg root fillet (clears shoe top at jaw_y0=-3.8 mm!)
  toe_x_bot = jaw_h * sin(jaw_toe_in_deg);
  toe_y_bot = jaw_y0 - jaw_h * cos(jaw_toe_in_deg);
  x_bl      = -fixed_leg_w;
  x_br      = inner_span + screw_leg_w;
  y_sh      = (bridge_style == "arched") ? (bridge_h - 0.7) : bridge_h;
  dish_r    = (bridge_style == "arched") ? 36.0 : 32.0;
  dish_d    = (bridge_style == "arched") ? 1.0  : 1.2;
  dish_xc   = (inner_span - shoe_thick) / 2;
  y_dish_top = arch_y(dish_xc);

  difference() {
    union() {
      // Top bridge beam (C1-tangent sculpted luthier arch or classic flat; 16.0 mm base / 18.1 mm arched crown)
      hull() {
        translate([x_bl + r_out, y_sh - r_out]) circle(r = r_out);
        translate([x_br - r_out, y_sh - r_out]) circle(r = r_out);
        translate([x_bl, 0]) square([x_br - x_bl, 0.4]);
      }
      if (bridge_style == "arched") {
        n_arch = $preview ? 24 : 48;
        polygon(concat(
          [[x_bl + r_out, 0.2]],
          [for (i = [0 : n_arch])
            let(px = (x_bl + r_out) + (i / n_arch) * ((x_br - r_out) - (x_bl + r_out)))
            [px, arch_y(px)]],
          [[x_br - r_out, 0.2]]
        ));
      }
      // Fixed left (melody-side) 12.5 mm leg with parametric jaw_toe_in_deg toe-in
      hull() {
        translate([-fixed_leg_w + r_bot,     -leg_drop + r_bot]) circle(r = r_bot);
        translate([toe_x_bot - r_bot - 1.2,  -leg_drop + r_bot]) circle(r = r_bot);
        translate([toe_x_bot,                toe_y_bot])         circle(r = 0.05, $fn = 8);
        translate([-fixed_leg_w, 0])                             square([fixed_leg_w, 1.0]);
        translate([0, jaw_y0])                                   circle(r = 0.05, $fn = 8);
      }
      // Right (far bass-side) 22.0 mm M5 screw leg
      hull() {
        translate([inner_span + r_bot,               -leg_drop + r_bot]) circle(r = r_bot);
        translate([inner_span + screw_leg_w - r_bot, -leg_drop + r_bot]) circle(r = r_bot);
        translate([inner_span, 0])                                       square([screw_leg_w, 1.0]);
      }
      // Internal corner reinforcing fillets (2.0 mm fixed / 3.0 mm bass leg)
      translate([-0.2, -r_fil_fix])
        difference() {
          square([r_fil_fix + 0.2, r_fil_fix + 0.2]);
          translate([r_fil_fix + 0.2, 0]) circle(r = r_fil_fix);
        }
      translate([inner_span - r_fil_scr, -r_fil_scr])
        difference() {
          square([r_fil_scr + 0.2, r_fil_scr + 0.2]);
          circle(r = r_fil_scr);
        }
    }

    // Concave ergonomic thumb-press dish blended into arch crown
    translate([dish_xc, y_dish_top + dish_r - dish_d])
      circle(r = dish_r, $fn = $preview ? 48 : 96);
  }
}

// Filleted & Chamfered Outer Shell of capo_body (100% support-free, instant CSG!)
module capo_body_outer_shell() {
  x_bl     = -fixed_leg_w;
  x_br     = inner_span + screw_leg_w;
  bv_d     = front_bevel_d();
  bv_r     = bv_d / 0.801;
  sc_y_top = (bridge_style == "arched") ? (bridge_h + 2.8) : (bridge_h + 0.6);
  sc_dz_m  = front_sc_dz();
  c_bot    = 0.40;  // Full-perimeter Z=0 45-deg comfort chamfer (exact 2 x 0.20 mm layers -> zero layer aliasing!)
  r_top    = 0.80;  // Full-perimeter +Z quarter-round comfort fillet (exact 4 x 0.20 mm layers reaching 0.78 mm full radius!)
  cb_ins   = [0.40, 0.20];
  ft_ins   = [0.08, 0.22, 0.45, 0.78];

  module bevel_tangent_slice(px, th) {
    py  = arch_y(px);
    y_c = (py - bv_r) + (bv_r - (bv_r + 0.5) * sin(th)) / cos(th);
    z_c = (capo_depth - bv_r) + (bv_r - (bv_r + 0.8) * cos(th)) / sin(th);
    translate([px, 0, 0])
      rotate([90, 0, 90])
        linear_extrude(height = 0.02)
          polygon([
            [py + 0.8, capo_depth + 0.5],
            [y_c,      capo_depth + 0.5],
            [py + 0.8, z_c]
          ]);
  }

  module eyebrow_scallop_slice(px) {
    sb  = scallop_blend(px);
    dz0 = 0.7313 * bv_d;
    y0  = eyebrow_cut_y0(px);
    dz  = dz0 + sb * (sc_dz_m - dz0);
    translate([px, 0, 0])
      rotate([90, 0, 90])
        linear_extrude(height = 0.02)
          polygon([
            [sc_y_top, capo_depth - dz],
            [sc_y_top, capo_depth + 0.5],
            [y0,       capo_depth + 0.5],
            [y0 + dz,  capo_depth - dz]
          ]);
  }

  difference() {
    union() {
      // 1. Full-perimeter Z=0..0.40 mm 45-deg comfort chamfer (2 exact 0.20 mm layers -> zero elephant's-foot lip!)
      for (i = [0 : len(cb_ins) - 1]) {
        z0 = i * 0.20;
        translate([0, 0, z0])
          linear_extrude(height = 0.215)
            offset(r = -cb_ins[i])
              capo_body_2d();
      }
      // 2. Full-width main vertical core
      translate([0, 0, c_bot - 0.01])
        linear_extrude(height = (capo_depth - c_bot - r_top) + 0.02)
          capo_body_2d();
      // 3. Full-perimeter +Z smooth quarter-round comfort fillet (4 exact 0.20 mm layers -> 0.78 mm full radius!)
      for (i = [0 : len(ft_ins) - 1]) {
        z0 = (capo_depth - r_top) + i * 0.20;
        dz = (i == len(ft_ins) - 1) ? (capo_depth - z0) : 0.215;
        translate([0, 0, z0])
          linear_extrude(height = dz)
            offset(r = -ft_ins[i])
              capo_body_2d();
      }
    }

    // 4. Front (+Z) Multi-Stage 3-Facet Pseudo-Fillet Arch Bevel (22.5 / 45 / 67.5 deg)
    for (th = [22.5, 45.0, 67.5]) {
      if (bridge_style == "arched") {
        n_bv = $preview ? 16 : 26;
        for (i = [0 : n_bv - 1]) {
          bx0 = (x_bl - 1.0) + (i / n_bv) * ((x_br + 1.0) - (x_bl - 1.0));
          bx1 = (x_bl - 1.0) + ((i + 1) / n_bv) * ((x_br + 1.0) - (x_bl - 1.0));
          hull() {
            bevel_tangent_slice(bx0, th);
            bevel_tangent_slice(bx1, th);
          }
        }
      } else {
        hull() {
          bevel_tangent_slice(x_bl - 1.0, th);
          bevel_tangent_slice(x_br + 1.0, th);
        }
      }
    }

    // 5. Curved "Eyebrow" Scalloped Upper-Fret Bridge Relief (smooth C1 cosine shoulder ramps)
    n_sc  = $preview ? 18 : 30;
    sc_x0 = 1.6;
    sc_x1 = inner_span - 1.6;
    for (i = [0 : n_sc - 1]) {
      sx0 = sc_x0 + (i / n_sc) * (sc_x1 - sc_x0);
      sx1 = sc_x0 + ((i + 1) / n_sc) * (sc_x1 - sc_x0);
      hull() {
        eyebrow_scallop_slice(sx0);
        eyebrow_scallop_slice(sx1);
      }
    }
  }
}

// Exact top silhouette Y(x) combining luthier arch AND concave thumb dish (guarantees uniform 0.80 mm inset depth everywhere!)
function capo_top_surf_y(x) =
  let(
    dish_r  = (bridge_style == "arched") ? 36.0 : 32.0,
    dish_d  = (bridge_style == "arched") ? 1.0  : 1.2,
    dish_xc = (inner_span - shoe_thick) / 2,
    y_dtop  = arch_y(dish_xc),
    ya      = arch_y(x),
    dx      = x - dish_xc,
    yd      = (abs(dx) < dish_r * 0.92) ? ((y_dtop + dish_r - dish_d) - sqrt(max(0.01, dish_r * dish_r - dx * dx))) : ya
  )
  min(ya, yd);

// All 360-Degree Surface Features of capo_body (Continuous Wrap-Over Sight Lines, 3 Side-Binding Stripes,
// Top Play-Side Chevrons, Uniform-Depth Contoured Thumb-Dish Oval Ring & Outer Bass 12-O'Clock Tension Reference Dot!)
// Used BOTH to subtract pockets from capo_body() AND intersected with capo_body_outer_shell() for 0.000 mm flush insets!
module capo_body_360_insets_raw(ov = 0.25) {
  y_sh       = (bridge_style == "arched") ? (bridge_h - 0.7) : bridge_h;
  dish_xc    = (inner_span - shoe_thick) / 2;
  in_d       = 0.80;  // 0.80 mm solid opaque inset depth (4 layers / 2 walls)

  // 1. Top bridge fret-sight inlays (45-deg support-free trapezoidal ribs over pad_z; meets melody-leg wrap-over arc seamlessly!)
  for (x_seg = [[-fixed_leg_w + 3.0, 1.5], [inner_span - 1.5, inner_span + screw_leg_w - 2.8]]) {
    if (bridge_style == "arched") {
      n_sg = 6;
      for (si = [0 : n_sg - 1]) {
        sx0 = x_seg[0] + (si / n_sg) * (x_seg[1] - x_seg[0]);
        sx1 = x_seg[0] + ((si + 1) / n_sg) * (x_seg[1] - x_seg[0]);
        sy0 = arch_y(sx0);
        sy1 = arch_y(sx1);
        hull() {
          translate([sx0, 0, 0]) rotate([90, 0, 90]) linear_extrude(height = 0.02)
            polygon([[sy0 + ov, pad_z - 0.65], [sy0 - in_d, pad_z - 0.45], [sy0 - in_d, pad_z + 0.45], [sy0 + ov, pad_z + 0.65]]);
          translate([sx1, 0, 0]) rotate([90, 0, 90]) linear_extrude(height = 0.02)
            polygon([[sy1 + ov, pad_z - 0.65], [sy1 - in_d, pad_z - 0.45], [sy1 - in_d, pad_z + 0.45], [sy1 + ov, pad_z + 0.65]]);
        }
      }
    } else {
      translate([x_seg[0], 0, 0])
        rotate([90, 0, 90])
          linear_extrude(height = x_seg[1] - x_seg[0])
            polygon([[bridge_h + ov, pad_z - 0.65], [bridge_h - in_d, pad_z - 0.45], [bridge_h - in_d, pad_z + 0.45], [bridge_h + ov, pad_z + 0.65]]);
    }
  }

  // 2a. Continuous 90-deg wrap-over shoulder corner arc around top-left r_out=3.0 mm radius (zero gap!)
  translate([-fixed_leg_w + 3.0, y_sh - 3.0, pad_z])
    rotate([0, 0, 90])
      rotate_extrude(angle = 90, $fn = $preview ? 16 : 32)
        polygon([
          [3.0 - in_d, -0.45],
          [3.0 + ov,   -0.65],
          [3.0 + ov,    0.65],
          [3.0 - in_d,  0.45]
        ]);

  // 2b. Fixed melody-leg vertical fret-sight inlay on -X face (joins corner arc seamlessly at y_sh - 3.0!)
  translate([-fixed_leg_w, -leg_drop + 3.2, pad_z])
    rotate([-90, 0, 0])
      linear_extrude(height = (y_sh - 2.98) - (-leg_drop + 3.2))
        polygon([[-ov, -0.65], [in_d, -0.45], [in_d, 0.45], [-ov, 0.65]]);

  // 3. 3 Flush side-binding inlay stripes on fixed melody-leg -X face (converts old grip flutes into flush marquetry!)
  flute_z_lo  = 1.7;
  flute_z_hi  = pad_z - 1.5;
  flute_z_ctr = (flute_z_lo + flute_z_hi) / 2;
  flute_step  = min(2.0, (flute_z_hi - flute_z_lo - 1.2) / 2);
  if (flute_step >= 1.3) {
    for (fi = [-1 : 1]) {
      translate([-fixed_leg_w, -leg_drop + 3.4, flute_z_ctr + fi * flute_step])
        rotate([-90, 0, 0])
          linear_extrude(height = 3.2 - (-leg_drop + 3.4))
            polygon([[-ov, -0.52], [in_d, -0.34], [in_d, 0.34], [-ov, 0.52]]);
    }
  }

  // 4. Top play-side inlaid chevrons (▲ pointing +Z toward fretting hand, contoured to arch slope)
  arr_hw = 2.1;
  arr_z0 = max(1.6, pad_z - 2.0 - arr_hw);
  for (ax = [-2.5, inner_span + 6.0]) {
    ay_loc = arch_y(ax);
    a_ang  = atan2(arch_y(ax + 0.5) - arch_y(ax - 0.5), 1.0);
    translate([ax, ay_loc + ov, 0])
      rotate([0, 0, a_ang])
        rotate([90, 0, 0])
          linear_extrude(height = in_d + ov)
            polygon([
              [-arr_hw, arr_z0],
              [ arr_hw, arr_z0],
              [ 0.0,    arr_z0 + arr_hw]
            ]);
  }

  // 5. Uniform-Depth (0.80 mm everywhere!) Contoured Luthier Oval Accent Ring hugging exact capo_top_surf_y(x)!
  z_lo_d   = 1.55;
  z_hi_d   = capo_depth - front_sc_dz() - 1.15;
  z_ring_c = (z_lo_d + z_hi_d) / 2;
  rz_c     = min(3.75, (z_hi_d - z_lo_d) / 2 - 1.00);
  rx_c     = min(6.60, (inner_span - 12.0) / 2);
  if (rz_c >= 1.8 && rx_c >= 3.5) {
    n_ov = $preview ? 24 : 44;
    for (i = [0 : n_ov - 1]) {
      a0  = (i / n_ov) * 360;
      a1  = ((i + 1) / n_ov) * 360;
      px0 = dish_xc + rx_c * cos(a0);
      pz0 = z_ring_c + rz_c * sin(a0);
      px1 = dish_xc + rx_c * cos(a1);
      pz1 = z_ring_c + rz_c * sin(a1);
      py0 = capo_top_surf_y(px0);
      py1 = capo_top_surf_y(px1);
      hull() {
        translate([px0, py0 - in_d, pz0]) rotate([-90, 0, 0]) cylinder(d = 0.92, h = in_d + ov, $fn = 10);
        translate([px1, py1 - in_d, pz1]) rotate([-90, 0, 0]) cylinder(d = 0.92, h = in_d + ov, $fn = 10);
      }
    }
  }

  // 6. Quarter-Turn Tension Clock 12-O'Clock Reference Dot on outer +X bass screw leg face!
  y_ref_dot = min(y_sh - 3.6, screw_y + barrel_d / 2 + 1.6);
  translate([inner_span + screw_leg_w - in_d, y_ref_dot, capo_depth / 2])
    rotate([0, 90, 0])
      cylinder(d = 1.65, h = in_d + ov, $fn = $preview ? 14 : 24);
}

// Exact-origin Deep-Locked 0.80 mm Front + Back + Optional 360-Deg Flush Inlay Solids for capo_body!
module capo_body_inlays() {
  inlay_vis_t  = 0.40;
  inlay_bur_t  = 0.40;
  inlay_anchor = 0.30;
  inlay_tot_t  = inlay_vis_t + inlay_bur_t;

  // Front (+Z): unified manifold T-section
  union() {
    translate([0, 0, capo_depth - inlay_tot_t])
      linear_extrude(height = inlay_bur_t + 0.02)
        offset(r = inlay_anchor, $fn = $preview ? 8 : 14)
          capo_front_inlay_2d();
    translate([0, 0, capo_depth - inlay_vis_t])
      linear_extrude(height = inlay_vis_t)
        capo_front_inlay_2d();
  }

  // Back (Z=0): unified manifold T-section
  if (enable_rear_inlays) {
    union() {
      linear_extrude(height = inlay_vis_t + 0.02)
        capo_rear_inlay_2d();
      translate([0, 0, inlay_vis_t])
        linear_extrude(height = inlay_bur_t)
          offset(r = inlay_anchor, $fn = $preview ? 8 : 14)
            capo_rear_inlay_2d();
    }
  }

  // 360-Deg Flush Edge & Surface Insets (exact boolean intersection w/ filleted capo_body_outer_shell!)
  if (enable_360_inlays) {
    intersection() {
      capo_body_outer_shell();
      capo_body_360_insets_raw(0.25);
    }
  }
}

// ============================================================================
// Part 1: Main Capo Frame (Single-Material PETG, Far-Bass M5 x 40 mm Screw)
// ============================================================================
module capo_body() {
  nut_corner_r = nut_flat / sqrt(3);
  nut_x_center = inner_span + screw_leg_w / 2;
  y_sh         = (bridge_style == "arched") ? (bridge_h - 0.7) : bridge_h;

  difference() {
    capo_body_outer_shell();

    // 1. 360-Deg Flush Inset Pockets (multicolor + enable_360_inlays) OR classic recessed sight/flute/arrow markings
    if (inlay_mode == "multicolor" && enable_360_inlays) {
      capo_body_360_insets_raw(0.25);
    } else {
      for (x_seg = [[-fixed_leg_w + 2.8, 1.5], [inner_span - 1.5, inner_span + screw_leg_w - 2.8]]) {
        if (bridge_style == "arched") {
          n_sg = 6;
          for (si = [0 : n_sg - 1]) {
            sx0 = x_seg[0] + (si / n_sg) * (x_seg[1] - x_seg[0]);
            sx1 = x_seg[0] + ((si + 1) / n_sg) * (x_seg[1] - x_seg[0]);
            sy0 = arch_y(sx0);
            sy1 = arch_y(sx1);
            hull() {
              translate([sx0, 0, 0]) rotate([90, 0, 90]) linear_extrude(height = 0.02)
                polygon([[sy0 + 0.35, pad_z - 1.0], [sy0 - 0.85, pad_z], [sy0 + 0.35, pad_z + 1.0]]);
              translate([sx1, 0, 0]) rotate([90, 0, 90]) linear_extrude(height = 0.02)
                polygon([[sy1 + 0.35, pad_z - 1.0], [sy1 - 0.85, pad_z], [sy1 + 0.35, pad_z + 1.0]]);
            }
          }
        } else {
          translate([x_seg[0], 0, 0])
            rotate([90, 0, 90])
              linear_extrude(height = x_seg[1] - x_seg[0])
                polygon([[bridge_h + 0.3, pad_z - 1.0], [bridge_h - 0.85, pad_z], [bridge_h + 0.3, pad_z + 1.0]]);
        }
      }
      translate([-fixed_leg_w, -leg_drop + 3.4, pad_z])
        rotate([-90, 0, 0])
          linear_extrude(height = (y_sh - 3.4) - (-leg_drop + 3.4))
            polygon([[-0.2, -0.9], [0.75, 0], [-0.2, 0.9]]);

      flute_z_lo  = 1.6;
      flute_z_hi  = pad_z - 1.5;
      flute_z_ctr = (flute_z_lo + flute_z_hi) / 2;
      flute_step  = min(2.0, (flute_z_hi - flute_z_lo - 1.2) / 2);
      if (flute_step >= 1.3) {
        for (fi = [-1 : 1]) {
          translate([-fixed_leg_w, -leg_drop + 3.4, flute_z_ctr + fi * flute_step])
            rotate([-90, 0, 0])
              linear_extrude(height = 3.2 - (-leg_drop + 3.4))
                polygon([[-0.10, -0.58], [0.40, -0.14], [0.40, 0.14], [-0.10, 0.58]]);
        }
      }

      arr_hw = 2.1;
      arr_z0 = max(1.6, pad_z - 2.0 - arr_hw);
      for (ax = [-2.5, inner_span + 6.0]) {
        ay_loc = arch_y(ax);
        a_ang  = atan2(arch_y(ax + 0.5) - arch_y(ax - 0.5), 1.0);
        translate([ax, ay_loc + 0.1, 0])
          rotate([0, 0, a_ang])
            rotate([90, 0, 0])
              linear_extrude(height = 0.70)
                polygon([[-arr_hw, arr_z0], [arr_hw, arr_z0], [0.0, arr_z0 + arr_hw]]);
      }

      // 12-o'clock tactile reference dimple on outer +X bass screw leg face
      y_ref_dot = min(y_sh - 3.6, screw_y + barrel_d / 2 + 1.6);
      translate([inner_span + screw_leg_w - 0.45, y_ref_dot, capo_depth / 2])
        rotate([0, 90, 0])
          cylinder(d = 1.65, h = 0.65, $fn = $preview ? 14 : 24);
    }

    // 2. Front (+Z) inlays: 0.80 mm deep-locked T-pocket w/ +0.30 mm buried anchor (multicolor) or clean 0.45 mm recessed engraving
    if (inlay_mode == "multicolor") {
      translate([0, 0, capo_depth - 0.80])
        linear_extrude(height = 0.42)
          offset(r = 0.30, $fn = $preview ? 8 : 14)
            capo_front_inlay_2d();
      translate([0, 0, capo_depth - 0.40])
        linear_extrude(height = 0.60)
          capo_front_inlay_2d();
    } else {
      translate([0, 0, capo_depth - 0.45])
        linear_extrude(height = 0.65)
          capo_front_inlay_2d();
    }

    // 3. Back (Z=0) inlays: 0.80 mm deep-locked T-pocket w/ +0.30 mm buried anchor (multicolor) or clean 0.40 mm recessed engraving
    if (enable_rear_inlays) {
      if (inlay_mode == "multicolor") {
        translate([0, 0, -0.10])
          linear_extrude(height = 0.52)
            capo_rear_inlay_2d();
        translate([0, 0, 0.40])
          linear_extrude(height = 0.40)
            offset(r = 0.30, $fn = $preview ? 8 : 14)
              capo_rear_inlay_2d();
      } else {
        translate([0, 0, -0.10])
          linear_extrude(height = 0.50)
            capo_rear_inlay_2d();
      }
    }

    // 4. Melody-to-bass sloped (bass_slope) neoprene channel & 0.3 mm glue-key V-grooves
    hull() {
      neo_channel_slice(pad_x0, y_rec_mel);
      neo_channel_slice(pad_x1 - 0.02, y_rec_bas);
    }

    bed_w = (neo_floor_w / 2 - 0.15) - (rib_base_hw + 0.10);
    if (bed_w > 0.4 && active_pad_len > 6.0) {
      n_g = floor((active_pad_len - 4.0) / 4.0) + 1;
      gx0 = pad_x0 + (active_pad_len - (n_g - 1) * 4.0) / 2;
      for (i = [0 : n_g - 1], z_bed = [pad_z - neo_floor_w / 2 + 0.15, pad_z + rib_base_hw + 0.10]) {
        gx    = gx0 + i * 4.0;
        y_loc = y_rec_mel + ((gx - pad_x0) / active_pad_len) * bass_slope;
        translate([gx, y_loc, z_bed])
          linear_extrude(height = bed_w)
            polygon([
              [-glue_groove_d, -0.05],
              [ glue_groove_d, -0.05],
              [ 0.0,            glue_groove_d]
            ]);
      }
    }

    // 5. Fixed-leg jaw pad recess + 0.3 mm glue-key V-grooves
    translate([0, jaw_y0, -0.2])
      rotate([0, 0, jaw_toe_in_deg])
        linear_extrude(height = capo_depth + 0.4) {
          translate([-pad_recess_fixed, -jaw_h])
            square([pad_recess_fixed + 1.5, jaw_h]);

          for (gy = [-1.6 : -2.5 : -(jaw_h - 1.5)])
            polygon([
              [-pad_recess_fixed + 0.05, gy - glue_groove_d],
              [-pad_recess_fixed + 0.05, gy + glue_groove_d],
              [-pad_recess_fixed - glue_groove_d, gy]
            ]);
        }

    // 6. M5 Bore, Deep Swivel Counterbore, Bottom-Entry Nut Slot & Zero-Overhang Funnel
    translate([inner_span - 0.5, screw_y, capo_depth / 2])
      rotate([90, 0, 90])
        linear_extrude(height = screw_leg_w + 1.0)
          teardrop_2d(bolt_d / 2);

    // v11.8.5 Full-retraction 2.65 mm swivel counterbore (clears deep swivel_cap +2.55 mm; leaves 6.15 mm solid PETG before M5 nut!)
    translate([inner_span - 0.2, screw_y, capo_depth / 2])
      rotate([90, 0, 90])
        linear_extrude(height = swivel_cb_depth + 0.2)
          teardrop_2d(3.85);

    translate([nut_x_center - nut_thick / 2, screw_y, capo_depth / 2])
      rotate([90, 0, 90])
        linear_extrude(height = nut_thick) {
          circle(r = nut_corner_r, $fn = 6);
          translate([-(leg_drop + screw_y + 1.0), -nut_flat / 2])
            square([leg_drop + screw_y + 1.0 + nut_corner_r / 2, nut_flat]);
        }

    nut_entry_funnel(nut_x_center, -leg_drop, min(1.4, max(0.5, (leg_drop + screw_y - nut_corner_r) - 0.2)));

    roof_h = (nut_thick - 1.2) / 2;
    translate([nut_x_center, screw_y + nut_corner_r / 2, capo_depth / 2 + nut_flat / 2])
      rotate([90, 0, 0])
        linear_extrude(height = leg_drop + screw_y + nut_corner_r / 2 + 1.0)
          polygon([
            [-nut_thick / 2, -0.1],
            [ nut_thick / 2, -0.1],
            [ 0.6,           roof_h],
            [-0.6,           roof_h]
          ]);
  }

  // 7. v11.8+ Raised +0.95 mm 45-deg guide rib on +Z face (unioned — zero leg weakening!)
  shoe_guide_rib(inner_span, screw_y);

  // Sloped 45-deg neoprene crowning rib
  hull() {
    neo_crown_slice(pad_x0 - 0.15, y_rec_mel);
    neo_crown_slice(pad_x1 + 0.13, y_rec_bas);
  }

  // Snug 0.35 mm anti-rattle M5 nut crush rib with bottom entry taper
  translate([nut_x_center, screw_y - nut_corner_r * 0.35, capo_depth / 2 - nut_flat / 2])
    rotate([90, 0, 0])
      union() {
        cylinder(r = 0.35, h = 2.4, center = true, $fn = 12);
        translate([0, 0, 1.18])
          cylinder(r1 = 0.35, r2 = 0.05, h = 0.52, $fn = 12);
      }
}

// ============================================================================
// Part 2: Reinforced Styled Grooved-Arm (3.8/2.8 mm) Active Pull-Back Shoe (Filleted + Flush Insets)
// ============================================================================
module pressure_shoe_inlays_raw(ov = 0.25) {
  arm_offset = capo_depth / 2 + clearance;
  half_w_neg = arm_offset + latch_arm_wall;
  arm_len    = rail_arm_len;
  z_ctr      = eff_shoe_h / 2;
  in_d       = 0.65;  // Leaves >=2.25 mm solid PETG wall behind 45-deg V-groove floor!

  // 1. Flush orientation chevron ("^") on front (-Y local, +Z assembled) face of shoe pad block
  translate([3.4, -half_w_neg + in_d, z_ctr + 0.3])
    rotate([90, 0, 0])
      linear_extrude(height = in_d + ov)
        polygon([
          [-1.45, -0.72],
          [ 0.00,  0.72],
          [ 1.45, -0.72],
          [ 0.95, -1.20],
          [ 0.00, -0.22],
          [-0.95, -1.20]
        ]);

  // 2. Slender 0.85 mm flush luthier pinstripe along the thickened 3.8 mm front guide arm
  ps_x0 = shoe_thick + 1.8;
  ps_x1 = shoe_thick + arm_len - 2.6;
  if (ps_x1 > ps_x0 + 4.0) {
    translate([0, -half_w_neg + in_d, 0])
      rotate([90, 0, 0])
        linear_extrude(height = in_d + ov)
          polygon([
            [ps_x0,        z_ctr],
            [ps_x0 + 0.70, z_ctr + 0.425],
            [ps_x1 - 0.70, z_ctr + 0.425],
            [ps_x1,        z_ctr],
            [ps_x1 - 0.70, z_ctr - 0.425],
            [ps_x0 + 0.70, z_ctr - 0.425]
          ]);
  }
}

module pressure_shoe_2d() {
  arm_offset = capo_depth / 2 + clearance;
  half_w_pos = arm_offset + arm_wall;
  half_w_neg = arm_offset + latch_arm_wall;
  arm_len    = rail_arm_len;
  r_pad      = 1.4;
  r_arm_root = 1.10;
  r_tip_pos  = 1.25;  // Smoothly rounded outer tip corner on 2.8 mm rear arm
  r_tip_neg  = 1.65;  // Smoothly rounded outer tip corner on 3.8 mm front arm

  union() {
    hull() {
      translate([r_pad, -half_w_neg + r_pad]) circle(r = r_pad);
      translate([r_pad,  half_w_pos - r_pad]) circle(r = r_pad);
      translate([shoe_thick - 0.5, -half_w_neg]) square([0.5, half_w_neg + half_w_pos]);
    }
    // Styled 2.8 mm rear guide arm with smoothly rounded outer tip
    hull() {
      translate([shoe_thick - 0.5, arm_offset]) square([0.6, arm_wall]);
      translate([shoe_thick + arm_len - 0.5, arm_offset]) square([0.5, arm_wall - r_tip_pos]);
      translate([shoe_thick + arm_len - r_tip_pos, half_w_pos - r_tip_pos]) circle(r = r_tip_pos, $fn = $preview ? 14 : 28);
    }
    // Styled 3.8 mm front guide arm with smoothly rounded outer tip
    hull() {
      translate([shoe_thick - 0.5, -half_w_neg]) square([0.6, latch_arm_wall]);
      translate([shoe_thick + arm_len - 0.5, -arm_offset - (latch_arm_wall - r_tip_neg)]) square([0.5, latch_arm_wall - r_tip_neg]);
      translate([shoe_thick + arm_len - r_tip_neg, -half_w_neg + r_tip_neg]) circle(r = r_tip_neg, $fn = $preview ? 14 : 28);
    }
    // 1.10 mm internal arm-root fillets (eliminates 90-deg stress concentration at arm junction)
    for (my = [0, 1])
      mirror([0, my, 0])
        translate([shoe_thick - 0.1, arm_offset - r_arm_root])
          difference() {
            square([r_arm_root + 0.1, r_arm_root + 0.1]);
            translate([r_arm_root + 0.1, 0]) circle(r = r_arm_root, $fn = $preview ? 16 : 32);
          }
  }
}

module pressure_shoe_outer_shell() {
  c_bot  = 0.40;  // Exact 2 x 0.20 mm bed-side comfort chamfer
  r_top  = 0.60;  // Exact 3 x 0.20 mm top quarter-round comfort fillet (reaches 0.56 mm full radius!)
  cb_ins = [0.40, 0.20];
  ft_ins = [0.12, 0.30, 0.56];
  union() {
    for (i = [0 : len(cb_ins) - 1]) {
      translate([0, 0, i * 0.20]) linear_extrude(height = 0.215) offset(r = -cb_ins[i]) pressure_shoe_2d();
    }
    translate([0, 0, c_bot - 0.01])
      linear_extrude(height = (eff_shoe_h - c_bot - r_top) + 0.02)
        pressure_shoe_2d();
    for (i = [0 : len(ft_ins) - 1]) {
      z0 = (eff_shoe_h - r_top) + i * 0.20;
      dz = (i == len(ft_ins) - 1) ? (eff_shoe_h - z0) : 0.215;
      translate([0, 0, z0]) linear_extrude(height = dz) offset(r = -ft_ins[i]) pressure_shoe_2d();
    }
  }
}

module pressure_shoe_inlays() {
  if (enable_360_inlays) {
    intersection() {
      pressure_shoe_outer_shell();
      pressure_shoe_inlays_raw(0.25);
    }
  }
}

module pressure_shoe() {
  arm_offset = capo_depth / 2 + clearance;
  half_w_pos = arm_offset + arm_wall;
  half_w_neg = arm_offset + latch_arm_wall;
  arm_len    = rail_arm_len;

  z_ctr      = eff_shoe_h / 2;
  z_rail     = z_ctr + 0.45;
  g_clr      = min(0.38, max(0.12, 0.20 + fit_delta + trim_shoe));
  rib_h_nom  = 0.95;
  rib_base_hw = 1.40;
  tip_clr    = 0.20;
  y_g_open   = -(arm_offset - 0.20);
  y_g_floor  = -(capo_depth / 2 + rib_h_nom + tip_clr);
  dz_g_open  = (rib_base_hw + g_clr) - (clearance - 0.20);
  dz_g_floor = (rib_base_hw + g_clr) - (rib_h_nom + tip_clr);
  x_rail0    = shoe_thick + 0.20;
  x_rail1    = shoe_thick + arm_len;
  flare_l    = 0.65;

  thrust_x    = shoe_thick - shoe_dimple_depth;
  lip_x0      = shoe_thick - shoe_lip_t;
  slot_clr    = min(0.55, max(0.30, 0.45 + fit_delta + trim_shoe));
  head_slot_w = swivel_head_d + slot_clr;
  neck_slot_w = swivel_neck_d + slot_clr;
  detent_z    = max(1.05, z_ctr - neck_slot_w / 2 - 0.55);
  detent_p    = 0.28;

  module v_arm_groove_slice(x_pos, extra_w = 0.0, extra_d = 0.0) {
    translate([x_pos, 0, 0])
      rotate([90, 0, 90])
        linear_extrude(height = 0.02)
          polygon([
            [y_g_open,            z_rail - (dz_g_open + extra_w)],
            [y_g_floor - extra_d, z_rail - max(0.20, dz_g_floor + extra_w * 0.5)],
            [y_g_floor - extra_d, z_rail + max(0.20, dz_g_floor + extra_w * 0.5)],
            [y_g_open,            z_rail + (dz_g_open + extra_w)]
          ]);
  }

  union() {
    difference() {
      pressure_shoe_outer_shell();

      hull() {
        v_arm_groove_slice(x_rail0);
        v_arm_groove_slice(x_rail1 - flare_l);
      }
      hull() {
        v_arm_groove_slice(x_rail1 - flare_l, 0.0, 0.0);
        v_arm_groove_slice(x_rail1 + 0.15, 0.35, 0.18);
      }

      translate([-0.2, -half_w_neg - 1.0, -0.2])
        rotate([-90, 0, 0])
          linear_extrude(height = half_w_neg + half_w_pos + 2.0)
            polygon([[0, 0], [1.0, 0], [0, -1.0]]);

      translate([-0.2, -half_w_neg - 1.0, 1.2])
        cube([pad_recess_shoe + 0.2, half_w_neg + half_w_pos + 2.0, eff_shoe_h]);

      sy_lim = floor((shoe_cork_w / 2 - 1.5) / 3.0) * 3.0;
      translate([0, 0, 1.2])
        linear_extrude(height = eff_shoe_h) {
          for (sy = [-sy_lim : 3.0 : sy_lim])
            if (abs(sy) > 1.5)
              polygon([
                [pad_recess_shoe - 0.05, sy - glue_groove_d],
                [pad_recess_shoe - 0.05, sy + glue_groove_d],
                [pad_recess_shoe + glue_groove_d, sy]
              ]);
        }

      // Flush inlay pockets for chevron + front-arm pinstripe (or recessed chevron in single-color / low-swap mode)
      if (inlay_mode == "multicolor" && enable_360_inlays) {
        pressure_shoe_inlays_raw(0.25);
      } else {
        translate([3.4, -half_w_neg + 0.45, z_ctr + 0.3])
          rotate([90, 0, 0])
            linear_extrude(height = 0.65)
              polygon([
                [-1.4,  -0.70],
                [ 0.0,   0.70],
                [ 1.4,  -0.70],
                [ 0.95, -1.15],
                [ 0.0,  -0.20],
                [-0.95, -1.15]
              ]);
      }

      translate([thrust_x, 0, z_ctr])
        rotate([0, 90, 0])
          linear_extrude(height = lip_x0 - thrust_x + 0.02)
            hull() {
              circle(d = head_slot_w, $fn = $preview ? 24 : 40);
              translate([z_ctr + 0.1, -head_slot_w / 2])
                square([0.2, head_slot_w]);
            }

      translate([lip_x0 - 0.05, 0, z_ctr])
        rotate([0, 90, 0])
          linear_extrude(height = shoe_lip_t + 0.25)
            hull() {
              circle(d = neck_slot_w, $fn = $preview ? 20 : 36);
              translate([z_ctr + 0.1, -neck_slot_w / 2])
                square([0.2, neck_slot_w]);
            }

      translate([lip_x0 - 0.05, 0, 0])
        rotate([0, 90, 0])
          linear_extrude(height = shoe_lip_t + 0.25)
            polygon([
              [ 0.10, -(neck_slot_w / 2 + 0.45)],
              [ 0.10,  (neck_slot_w / 2 + 0.45)],
              [-0.40,  (neck_slot_w / 2 - 0.05)],
              [-0.40, -(neck_slot_w / 2 - 0.05)]
            ]);
    }

    for (sy_sign = [-1, 1]) {
      translate([lip_x0 + 0.05, sy_sign * (neck_slot_w / 2 + 0.04), detent_z])
        rotate([0, 90, 0])
          linear_extrude(height = shoe_lip_t - 0.10)
            polygon([
              [-detent_p, 0],
              [ 0,       -sy_sign * detent_p],
              [ detent_p, 0],
              [ 0,        sy_sign * 0.06]
            ]);
    }
  }
}

// ============================================================================
// Part 3: Fountain-Pen Hourglass Barrel (5.5 mm Shank, Ferrule Rings & Spiral Insets) + Quarter-Turn Medallion Cap + Deep Swivel Cap + Inlaid Wrench
// ============================================================================
module thumb_barrel_profile_solid() {
  r_max   = barrel_d / 2;
  z_lo    = 3.8;
  z_hi    = max(z_lo + 2.0, barrel_len - 2.2);
  z_span  = z_hi - z_lo;
  waist_d = min(0.65, max(0.20, (r_max - head_flat / sqrt(3)) - 1.35));

  rotate_extrude($fn = $preview ? 32 : 64)
    polygon([
      [0,                      0.0],
      [5.20,                   0.0],
      [5.60,                   0.4],
      [6.30,                   1.4],
      [r_max,                  2.5],
      [r_max,                  z_lo],
      [r_max - waist_d * 0.70, z_lo + 0.24 * z_span],
      [r_max - waist_d,        z_lo + 0.50 * z_span],
      [r_max - waist_d * 0.70, z_lo + 0.76 * z_span],
      [r_max,                  z_hi],
      [r_max,                  barrel_len - 1.15],
      [r_max - 0.55,           barrel_len - 0.45],
      [r_max - 1.20,           barrel_len],
      [0,                      barrel_len]
    ]);
}

// Raw 360-deg barrel inlay geometry: twin fountain-pen ferrule bands, 9 spiral marquetry ribs & bold index stripe
module thumb_barrel_inlays_raw() {
  r_max   = barrel_d / 2;
  waist_d = min(0.65, max(0.20, (r_max - head_flat / sqrt(3)) - 1.35));
  z_fer0  = 2.65;
  z_fer1  = max(z_fer0 + 3.0, barrel_len - 2.40);
  fer_h   = 0.95;
  tw_tot  = (barrel_flute_style == "helical") ? 22.0 : 0.0;
  tw_rate = tw_tot / (barrel_len - 1.0);
  r_in_safe = max(head_flat / sqrt(3) + 0.85, (r_max - waist_d) - 0.70);
  r_rad     = max(1.8, r_max - r_in_safe + 0.75);

  // 1. Optional flush tension-index stripe along +X omitted flute #0
  if (barrel_index_stripe) {
    st_z0 = enable_360_inlays ? (z_fer0 + fer_h - 0.05) : 2.8;
    st_z1 = enable_360_inlays ? (z_fer1 + 0.05) : (barrel_len - 1.5);
    st_h  = max(3.0, st_z1 - st_z0);
    translate([0, 0, st_z0])
      rotate([0, 0, -tw_rate * (st_z0 - 1.5)])
        linear_extrude(height = st_h, twist = tw_rate * st_h, slices = (tw_tot != 0) ? ($preview ? 10 : 22) : 1)
          translate([r_in_safe, -0.78])
            square([r_rad, 1.56]);
  }

  // 2. Full 360-deg Fountain-Pen Ferrule Rings + 9 Spiral Marquetry Inlay Ribs
  if (enable_360_inlays) {
    for (zf = [z_fer0, z_fer1]) {
      translate([0, 0, zf])
        difference() {
          cylinder(r = r_max + 0.6, h = fer_h, $fn = $preview ? 28 : 56);
          translate([0, 0, -0.1])
            cylinder(r = max(head_flat / sqrt(3) + 0.85, r_max - 0.72), h = fer_h + 0.2, $fn = $preview ? 28 : 56);
        }
    }
    rib_z0 = z_fer0 + fer_h - 0.05;
    rib_z1 = z_fer1 + 0.05;
    rib_h  = max(3.0, rib_z1 - rib_z0);
    translate([0, 0, rib_z0])
      rotate([0, 0, -tw_rate * (rib_z0 - 1.5)])
        linear_extrude(height = rib_h, twist = tw_rate * rib_h, slices = (tw_tot != 0) ? ($preview ? 10 : 22) : 1)
          for (i = [1 : 9])
            rotate([0, 0, i * 36])
              translate([r_in_safe, -0.52])
                square([r_rad, 1.04]);
  }
}

module thumb_barrel() {
  r_max     = barrel_d / 2;
  pry_x_end = -max(head_flat / 2 + 0.70, 5.0);
  pry_w     = max(1.0, (r_max + 0.6) + pry_x_end);

  difference() {
    difference() {
      thumb_barrel_profile_solid();

      // In single-color or low-swap AMS mode (enable_360_inlays=false), carve classic 9 sculpted helical/straight flutes
      if (!(inlay_mode == "multicolor" && enable_360_inlays)) {
        flute_depth = min(1.10, max(0.45, (r_max - head_flat / sqrt(3)) - 1.05));
        flute_h     = barrel_len - 1.0;
        flute_tw    = (barrel_flute_style == "helical") ? 22.0 : 0.0;
        translate([0, 0, 1.5])
          linear_extrude(height = flute_h, twist = flute_tw, slices = (flute_tw != 0) ? ($preview ? 10 : 24) : 1)
            for (i = [1 : 9])
              rotate([0, 0, i * 36])
                translate([r_max + (1.50 - flute_depth), 0])
                  circle(d = 3.0, $fn = $preview ? 14 : 24);
      }
    }

    translate([0, 0, -0.5])
      cylinder(d = barrel_bore_d, h = barrel_len + 1.0, $fn = $preview ? 18 : 32);
    translate([0, 0, -0.05])
      cylinder(d1 = barrel_bore_d + 0.60, d2 = barrel_bore_d, h = 0.35, $fn = $preview ? 18 : 32);

    translate([0, 0, barrel_shank_seat])
      rotate([0, 0, 30])
        cylinder(r = head_flat / sqrt(3), h = barrel_len - barrel_shank_seat + 0.5, $fn = 6);

    translate([-(r_max + 0.6), -1.6, barrel_len - 1.1])
      cube([pry_w, 3.2, 1.5]);

    if (inlay_mode == "multicolor" && (barrel_index_stripe || enable_360_inlays)) {
      thumb_barrel_inlays_raw();
    }
  }
}

// Exact-origin flush ferrule, +0.10 mm micro-tactile spiral marquetry & tension-index inlays
module thumb_barrel_inlay() {
  r_max   = barrel_d / 2;
  waist_d = min(0.65, max(0.20, (r_max - head_flat / sqrt(3)) - 1.35));
  z_lo    = 3.8;
  z_hi    = max(z_lo + 2.0, barrel_len - 2.2);
  z_span  = z_hi - z_lo;
  r_bump  = enable_360_inlays ? 0.10 : 0.0;

  intersection() {
    union() {
      thumb_barrel_profile_solid();
      // Subtle +0.10 mm tactile crown strictly between the two ferrule rings (ferrules stay dead-flush!)
      if (enable_360_inlays) {
        rotate_extrude($fn = $preview ? 32 : 64)
          polygon([
            [0,                               3.65],
            [r_max + r_bump,                  3.65],
            [r_max - waist_d * 0.70 + r_bump, z_lo + 0.24 * z_span],
            [r_max - waist_d + r_bump,        z_lo + 0.50 * z_span],
            [r_max - waist_d * 0.70 + r_bump, z_lo + 0.76 * z_span],
            [r_max + r_bump,                  max(3.75, barrel_len - 2.45)],
            [0,                               max(3.75, barrel_len - 2.45)]
          ]);
      }
    }
    thumb_barrel_inlays_raw();
  }
}

// 2D Face Pattern for barrel_cap (Concentric Medallion w/ Quarter-Turn Clock-Dial Ticks + Center Diamond, or Simple Dot)
module barrel_cap_face_2d() {
  cap_d   = min(11.4, barrel_d - 2.4);
  z0_r    = (cap_d - 1.2) / 2;
  pip_ang = (barrel_flute_style == "helical") ? (22.0 * (barrel_len - 1.5) / (barrel_len - 1.0)) : 0.0;
  if (barrel_cap_style == "medallion") {
    r_out = z0_r - 0.95;
    r_in  = r_out - 0.85;
    pip_x = (r_out + r_in) / 2;
    union() {
      difference() {
        circle(r = r_out, $fn = $preview ? 24 : 44);
        circle(r = r_in,  $fn = $preview ? 24 : 44);
      }
      // Primary 12-o'clock helix-aligned tension-index pip on ring crown
      rotate([0, 0, pip_ang]) translate([pip_x, 0]) circle(r = 0.88, $fn = $preview ? 14 : 24);
      // Quarter-turn repeatable tension "clock dial" ticks at +90, +180, +270 deg!
      for (qa = [90, 180, 270]) {
        rotate([0, 0, pip_ang + qa])
          translate([r_in, -0.32])
            square([(r_out - r_in) + 0.32, 0.64]);
      }
      d_r = min(1.05, max(0.55, r_in - 0.35));
      polygon([[0, d_r], [d_r, 0], [0, -d_r], [-d_r, 0]]);
    }
  } else {
    dot_x = z0_r - 1.85;
    rotate([0, 0, pip_ang]) translate([dot_x, 0]) circle(r = 1.05, $fn = $preview ? 16 : 28);
  }
}

// Snug thumb-press plug with gentle flange-rooted crush ribs + aligned Z=0 medallion clock-dial inlay
module barrel_cap() {
  plug_h    = max(3.5, barrel_len - barrel_shank_seat - 3.8);
  cap_d     = min(11.4, barrel_d - 2.4);
  plug_flat = head_flat - 0.26;

  difference() {
    union() {
      cylinder(d1 = cap_d - 1.2, d2 = cap_d, h = 0.82, $fn = $fn);
      translate([0, 0, 0.80]) cylinder(d = cap_d, h = 1.00, $fn = $fn);

      rotate([0, 0, 30]) {
        translate([0, 0, 1.78])
          cylinder(r = plug_flat / sqrt(3), h = plug_h - 0.76, $fn = 6);
        translate([0, 0, 1.8 + plug_h - 0.82])
          cylinder(r1 = plug_flat / sqrt(3), r2 = (plug_flat - 1.2) / sqrt(3), h = 0.82, $fn = 6);
        for (i = [0 : 2])
          rotate([0, 0, i * 120 + 30])
            translate([plug_flat / 2 - 0.05, 0, 1.78]) {
              cylinder(r = 0.20, h = plug_h - 1.18, $fn = 12);
              translate([0, 0, plug_h - 1.20])
                cylinder(r1 = 0.20, r2 = 0.05, h = 0.42, $fn = 12);
            }
      }
    }
    if (inlay_mode == "multicolor") {
      translate([0, 0, -0.10])
        linear_extrude(height = 0.52)
          barrel_cap_face_2d();
      translate([0, 0, 0.40])
        linear_extrude(height = 0.40)
          offset(r = 0.25, $fn = $preview ? 8 : 14)
            barrel_cap_face_2d();
    } else {
      translate([0, 0, -0.05])
        linear_extrude(height = 0.45)
          barrel_cap_face_2d();
    }
  }
}

module barrel_cap_inlay() {
  union() {
    linear_extrude(height = 0.42)
      barrel_cap_face_2d();
    translate([0, 0, 0.40])
      linear_extrude(height = 0.40)
        offset(r = 0.25, $fn = $preview ? 8 : 14)
          barrel_cap_face_2d();
  }
}

// 1/4" Hex Bit-Driver Mushroom-Spool Swivel Cap (v11.8.5 Deep 3.00 mm Bore = 3.75 M5 Pitches, 100% Support-Free)
module swivel_cap() {
  cap_od     = 7.16;
  z_neck_top = swivel_collar_h + swivel_neck_len;
  z_cone_top = z_neck_top + swivel_cone_h;
  z_rim_top  = z_cone_top + swivel_head_rim_h;
  rib_mid_h  = max(1.00, swivel_bore_depth - 0.95);

  union() {
    difference() {
      union() {
        cylinder(d = cap_od, h = 0.45, $fn = $preview ? 24 : 36);
        translate([0, 0, 0.43])
          cylinder(d = cap_od, h = swivel_collar_h - 0.43, $fn = 6);
        translate([0, 0, swivel_collar_h - 0.02])
          cylinder(d1 = swivel_neck_d + 0.24, d2 = swivel_neck_d, h = 0.12, $fn = $preview ? 24 : 36);
        translate([0, 0, swivel_collar_h + 0.08])
          cylinder(d = swivel_neck_d, h = swivel_neck_len - 0.06, $fn = $preview ? 24 : 36);
        translate([0, 0, z_neck_top])
          cylinder(d1 = swivel_neck_d, d2 = swivel_head_d, h = swivel_cone_h + 0.02, $fn = $preview ? 24 : 40);
        translate([0, 0, z_cone_top])
          cylinder(d = swivel_head_d, h = swivel_head_rim_h + 0.02, $fn = $preview ? 24 : 40);
        translate([0, 0, z_rim_top])
          cylinder(d1 = swivel_head_d, d2 = 2.40, h = swivel_nose_dome_h, $fn = $preview ? 24 : 40);
      }
      translate([0, 0, -0.1])
        cylinder(d = swivel_bore_d, h = swivel_bore_depth + 0.1, $fn = $preview ? 18 : 32);
      translate([0, 0, -0.05])
        cylinder(d1 = swivel_bore_d + 0.36, d2 = swivel_bore_d, h = 0.30, $fn = $preview ? 18 : 32);
    }
    for (i = [0 : 2])
      rotate([0, 0, i * 120])
        translate([swivel_bore_d / 2, 0, 0.25]) {
          cylinder(r1 = 0.04, r2 = 0.22, h = 0.50, $fn = 12);
          translate([0, 0, 0.48])
            cylinder(r = 0.22, h = rib_mid_h, $fn = 12);
          translate([0, 0, 0.48 + rib_mid_h - 0.02])
            cylinder(r1 = 0.22, r2 = 0.04, h = 0.20, $fn = 12);
        }
  }
}

// Slim Double-Ended 1/4" Holding Wrench for swivel_cap (Filleted Edges + Flush "1/4" Inlay!)
module swivel_wrench_2d() {
  head_r   = 6.10;
  handle_w = 7.60;
  cc_len   = 38.0;
  union() {
    circle(r = head_r, $fn = $preview ? 24 : 40);
    translate([cc_len, 0]) circle(r = head_r, $fn = $preview ? 24 : 40);
    translate([0, -handle_w / 2]) square([cc_len, handle_w]);
    hull() {
      circle(r = head_r * 0.86, $fn = $preview ? 20 : 32);
      translate([8.0, 0]) circle(r = handle_w / 2, $fn = 20);
    }
    hull() {
      translate([cc_len, 0]) circle(r = head_r * 0.86, $fn = $preview ? 20 : 32);
      translate([cc_len - 8.0, 0]) circle(r = handle_w / 2, $fn = 20);
    }
  }
}

module swivel_wrench_inlay() {
  wrench_t = 2.40;
  cc_len   = 38.0;
  if (enable_360_inlays) {
    translate([cc_len / 2, 0, wrench_t - 0.60])
      linear_extrude(height = 0.60)
        text(
          "1/4",
          size = 4.2,
          font = "Liberation Sans:style=Bold",
          halign = "center",
          valign = "center",
          $fn = $preview ? 10 : 18
        );
  }
}

module swivel_wrench() {
  wrench_t  = 2.40;
  head_r    = 6.10;
  cc_len    = 38.0;
  cap_flats = 7.16 * sqrt(3) / 2;
  jaw_w     = max(6.32, cap_flats + 0.24 + fit_delta);
  hex_r     = jaw_w / sqrt(3);

  difference() {
    union() {
      linear_extrude(height = 0.215) offset(r = -0.20) swivel_wrench_2d();
      translate([0, 0, 0.19]) linear_extrude(height = wrench_t - 0.38) swivel_wrench_2d();
      translate([0, 0, wrench_t - 0.20]) linear_extrude(height = 0.20) offset(r = -0.20) swivel_wrench_2d();
    }

    translate([0, 0, -0.2])
      linear_extrude(height = wrench_t + 0.4) {
        union() {
          circle(r = hex_r, $fn = 6);
          translate([-(head_r + 1.0), -jaw_w / 2])
            square([head_r + 1.0, jaw_w]);
          polygon([
            [-(head_r + 0.5), -(jaw_w / 2 + 0.90)],
            [-(head_r - 0.5), -jaw_w / 2],
            [-(head_r - 0.5),  jaw_w / 2],
            [-(head_r + 0.5),  (jaw_w / 2 + 0.90)]
          ]);
        }
      }
    hull() {
      translate([0, 0, -0.05])
        linear_extrude(height = 0.02)
          offset(r = 0.30) {
            circle(r = hex_r, $fn = 6);
            translate([-(head_r + 0.6), -jaw_w / 2])
              square([head_r + 0.6, jaw_w]);
          }
      translate([0, 0, 0.25])
        linear_extrude(height = 0.02) {
          circle(r = hex_r, $fn = 6);
          translate([-(head_r + 0.6), -jaw_w / 2])
            square([head_r + 0.6, jaw_w]);
        }
    }

    translate([cc_len, 0, -0.2])
      linear_extrude(height = wrench_t + 0.4)
        circle(r = hex_r, $fn = 6);
    translate([cc_len, 0, -0.05])
      cylinder(r1 = hex_r + 0.28, r2 = hex_r, h = 0.35, $fn = 6);
    translate([cc_len, 0, wrench_t - 0.25])
      cylinder(r1 = hex_r, r2 = hex_r + 0.28, h = 0.30, $fn = 6);

    txt_d = (inlay_mode == "multicolor" && enable_360_inlays) ? 0.60 : 0.30;
    translate([cc_len / 2, 0, wrench_t - txt_d])
      linear_extrude(height = txt_d + 0.20)
        text(
          "1/4",
          size = 4.2,
          font = "Liberation Sans:style=Bold",
          halign = "center",
          valign = "center",
          $fn = $preview ? 10 : 18
        );
  }
}

// ============================================================================
// Part 4: 1-Inch Tape Cutting Jig + 2-Layer Neoprene Laminating Trough
// ============================================================================
module cutting_jig() {
  plate_t    = 2.0;
  rail_h     = 2.0;
  rail_w     = 2.5;
  r_crn      = 1.25;  // Shared corner radius keeps base, rails & bay 100% flush
  tape_w     = 25.8;
  card_cut_h = tape_w + 2 * rail_w;
  trough_d   = 2.5;
  y_trough0  = card_cut_h;
  total_h    = jig_total_h;

  x_pad0  = 4.0;
  x_fix0  = x_pad0 + neo_cut_len + 5.0;
  x_sh0   = x_fix0 + fixed_cork_w + 5.0;
  card_w  = x_sh0 + shoe_cork_w + 4.0;
  y_win0  = rail_w;

  module blade_window(x0, w, h) {
    translate([x0, y_win0, -0.2])
      cube([w, h, plate_t + 0.4]);
    for (cx = [x0 + 0.1, x0 + w - 0.1])
      translate([cx, y_win0 + h + 0.1, -0.2])
        cylinder(d = 1.4, h = plate_t + 0.4, $fn = 16);
    for (cx = [x0, x0 + w])
      translate([cx, y_win0, -0.2])
        cylinder(d = 1.1, h = plate_t + rail_h + 0.4, $fn = 16);
  }

  difference() {
    union() {
      linear_extrude(height = plate_t)
        hull() {
          for (px = [r_crn, card_w - r_crn], py = [r_crn, total_h - r_crn])
            translate([px, py]) circle(r = r_crn, $fn = 16);
        }

      translate([0, 0, plate_t - 0.05])
        linear_extrude(height = rail_h + 0.05)
          hull() {
            translate([r_crn,          r_crn]) circle(r = r_crn, $fn = 16);
            translate([card_w - r_crn, r_crn]) circle(r = r_crn, $fn = 16);
          }

      translate([0, card_cut_h - rail_w, plate_t - 0.05])
        linear_extrude(height = rail_h + 0.05)
          hull() {
            translate([r_crn,          r_crn]) circle(r = r_crn, $fn = 16);
            translate([card_w - r_crn, r_crn]) circle(r = r_crn, $fn = 16);
            translate([r_crn,          total_h - (card_cut_h - rail_w) - r_crn]) circle(r = r_crn, $fn = 16);
            translate([card_w - r_crn, total_h - (card_cut_h - rail_w) - r_crn]) circle(r = r_crn, $fn = 16);
          }
    }

    blade_window(x_pad0, neo_cut_len,  neoprene_width);
    blade_window(x_fix0, fixed_cork_w, fixed_cork_h);
    blade_window(x_sh0,  shoe_cork_w,  shoe_cork_h);

    z_trough_floor = (plate_t + rail_h) - trough_d;
    translate([x_pad0, y_trough0, z_trough_floor])
      cube([jig_trough_l, jig_trough_w, trough_d + 0.4]);

    for (cx = [x_pad0, x_pad0 + jig_trough_l], cy = [y_trough0, y_trough0 + jig_trough_w])
      translate([cx, cy, z_trough_floor])
        cylinder(d = 1.2, h = trough_d + 0.4, $fn = 14);

    translate([x_pad0 + jig_trough_l / 2, y_trough0 + jig_trough_w / 2, -0.2])
      cylinder(d = min(5.0, jig_trough_w - 1.2), h = plate_t + rail_h + 0.4, $fn = 20);

    for (lbl = [
      ["PAD",  x_pad0 + neo_cut_len  / 2, 22.5],
      ["FIX",  x_fix0 + fixed_cork_w / 2, 22.5],
      ["SHOE", x_sh0  + shoe_cork_w  / 2, 22.5]
    ]) {
      translate([lbl[1], lbl[2], -0.05])
        linear_extrude(height = 0.50)
          mirror([1, 0, 0])
            text(
              lbl[0],
              size = 4.0,
              font = "Liberation Sans:style=Bold",
              halign = "center",
              valign = "center",
              $fn = $preview ? 10 : 18
            );
    }

    x_lbl_stack = ((x_pad0 + jig_trough_l + 2.0) + (card_w - 2.0)) / 2;
    translate([x_lbl_stack, y_trough0 + jig_trough_w / 2, plate_t + rail_h - 0.45])
      linear_extrude(height = 0.60)
        text(
          "2x STACK",
          size = 3.8,
          font = "Liberation Sans:style=Bold",
          halign = "center",
          valign = "center",
          $fn = $preview ? 10 : 18
        );
  }
}

// ============================================================================
// Part 5: 4-Piece Calibration Kit (Fit Gauge + 4-Step Feeler + M5 Block + Cap)
// ============================================================================
module calibration_fit_gauge() {
  g_w     = fretboard_width + 0.25;
  g_h     = 3.2;
  leg_w   = 6.0;  // Symmetric 6.0 mm legs (smooth outer edges; use 4-step feeler strip for gap)
  sim_pad = sim_pad_drop;

  linear_extrude(height = g_h) {
    difference() {
      union() {
        translate([-leg_w, 0])         square([g_w + 2 * leg_w, 6.5]);
        translate([-leg_w, -leg_drop]) square([leg_w, leg_drop + 0.5]);
        translate([g_w,    -leg_drop]) square([leg_w, leg_drop + 0.5]);
        translate([2.5,    -sim_pad])  square([g_w - 5.0, sim_pad + 0.2]);
      }
      // Inner fret-clearance notches marking top of jaw cork pads
      translate([-1.2,      jaw_y0 - 0.45]) square([1.5, 0.9]);
      translate([g_w - 0.3, jaw_y0 - 0.45]) square([1.5, 0.9]);
      // Centered 3.2 mm hanging hole
      translate([g_w / 2, 3.25]) circle(d = 3.2, $fn = 20);
    }
  }
}

// 4-Step Tactile Go/No-Go Soundboard Clearance Feeler Strip (2.0 / 3.0 / 4.0 / 5.0 mm)
module calibration_feeler_strip() {
  f_len  = 56.0;  // 12 mm x 3 steps + 20 mm (5 mm step + handle)
  f_wid  = 11.0;
  r_crn  = 1.5;
  cham_b = 0.30;  // 45-deg Z=0 bottom chamfer prevents sharp first-layer lip on glossy soundboards

  module feeler_base_2d() {
    hull() {
      for (px = [r_crn, f_len - r_crn], py = [r_crn, f_wid - r_crn])
        translate([px, py]) circle(r = r_crn, $fn = 16);
    }
  }

  difference() {
    union() {
      // Smooth chamfered Z=0..0.30 mm gliding base
      hull() {
        linear_extrude(height = 0.01)
          offset(r = -cham_b) feeler_base_2d();
        translate([0, 0, cham_b])
          linear_extrude(height = 0.01)
            feeler_base_2d();
      }
      // Exact 2.0, 3.0, 4.0, and 5.0 mm flat Z-height steps clipped to rounded outline
      intersection() {
        linear_extrude(height = 6.0)
          feeler_base_2d();
        union() {
          translate([ 0, -1, cham_b - 0.02]) cube([12.02, f_wid + 2, 2.0 - (cham_b - 0.02)]);
          translate([12, -1, cham_b - 0.02]) cube([12.02, f_wid + 2, 3.0 - (cham_b - 0.02)]);
          translate([24, -1, cham_b - 0.02]) cube([12.02, f_wid + 2, 4.0 - (cham_b - 0.02)]);
          translate([36, -1, cham_b - 0.02]) cube([21.00, f_wid + 2, 5.0 - (cham_b - 0.02)]);
        }
      }
    }

    // Debossed (0.40 mm recessed) numerals keep every top measurement plateau dead-flat
    for (st = [
      ["2",  6.0, 2.0],
      ["3", 18.0, 3.0],
      ["4", 30.0, 4.0],
      ["5", 42.0, 5.0]
    ]) {
      translate([st[1], f_wid / 2, st[2] - 0.40])
        linear_extrude(height = 0.60)
          text(
            st[0],
            size = 5.2,
            font = "Liberation Sans:style=Bold",
            halign = "center",
            valign = "center",
            $fn = $preview ? 10 : 18
          );
    }

    // 3.2 mm hanging hole on the 5 mm handle end (clips together with Fit Gauge)
    translate([50.0, f_wid / 2, -0.2])
      cylinder(d = 3.2, h = 6.0, $fn = 20);
  }
}

module calibration_hw_block() {
  blk_x        = screw_leg_w;
  blk_y        = 30.0;
  by_c         = 10.0;
  nut_corner_r = nut_flat / sqrt(3);
  blk_nut_x    = blk_x / 2;  // v11.8.5 True neutral-axis nut placement (matches capo_body 1:1!)

  difference() {
    linear_extrude(height = capo_depth)
      hull() {
        for (px = [2.0, blk_x - 2.0], py = [2.0, blk_y - 2.0])
          translate([px, py]) circle(r = 2.0, $fn = 20);
      }

    // Exact -Z anti-elephant's-foot sliding-edge chamfers (parity with capo_body)
    translate([0, -0.5, 0])
      rotate([-90, 0, 0])
        linear_extrude(height = blk_y + 1.0) {
          polygon([
            [-0.20, -0.65],
            [ 0.65,  0.20],
            [-0.20,  0.20]
          ]);
          polygon([
            [blk_x + 0.20, -0.65],
            [blk_x - 0.65,  0.20],
            [blk_x + 0.20,  0.20]
          ]);
        }

    translate([-0.5, by_c, capo_depth / 2])
      rotate([90, 0, 90])
        linear_extrude(height = blk_x + 1.0)
          teardrop_2d(bolt_d / 2);

    // v11.8.5 Full-retraction 2.65 mm inner swivel counterbore (matches capo_body 1:1!)
    translate([-0.2, by_c, capo_depth / 2])
      rotate([90, 0, 90])
        linear_extrude(height = swivel_cb_depth + 0.2)
          teardrop_2d(3.85);

    translate([blk_nut_x - nut_thick / 2, by_c, capo_depth / 2])
      rotate([90, 0, 90])
        linear_extrude(height = nut_thick) {
          circle(r = nut_corner_r, $fn = 6);
          translate([-(by_c + 1.0), -nut_flat / 2])
            square([by_c + 1.0 + nut_corner_r / 2, nut_flat]);
        }

    nut_entry_funnel(blk_nut_x, 0.0);

    roof_h = (nut_thick - 1.2) / 2;
    translate([blk_nut_x, by_c + nut_corner_r / 2, capo_depth / 2 + nut_flat / 2])
      rotate([90, 0, 0])
        linear_extrude(height = by_c + nut_corner_r / 2 + 1.0)
          polygon([
            [-nut_thick / 2, -0.1],
            [ nut_thick / 2, -0.1],
            [ 0.6,           roof_h],
            [-0.6,           roof_h]
          ]);

    translate([blk_x / 2, 23.5, capo_depth - 4.2])
      rotate([0, 0, 30])
        cylinder(r = head_flat / sqrt(3), h = 4.5, $fn = 6);
    translate([blk_x / 2, 23.5, -0.5])
      cylinder(d = barrel_bore_d, h = capo_depth + 1.0, $fn = $preview ? 18 : 32);
  }

  shoe_guide_rib(0.0, by_c);

  translate([blk_nut_x, by_c - nut_corner_r * 0.35, capo_depth / 2 - nut_flat / 2])
    rotate([90, 0, 0])
      union() {
        cylinder(r = 0.35, h = 2.4, center = true, $fn = 12);
        translate([0, 0, 1.18])
          cylinder(r1 = 0.35, r2 = 0.05, h = 0.52, $fn = 12);
      }
}

module render_calibration_kit() {
  calibration_fit_gauge();
  translate([-6.0, -max(leg_drop, 15.0) - 17.0, 0])
    calibration_feeler_strip();
  translate([fretboard_width + 16, -15, 0])
    calibration_hw_block();
  translate([fretboard_width + 23, 24, 0])
    swivel_cap();
}

// ============================================================================
// Reference Dulcimer Ghost (Preview Only - Never Exported on Print Plates)
// Anchored to compressed neoprene pad datum (-sim_pad_drop) for accurate gap preview
// ============================================================================
module dulcimer_reference_ghost() {
  x_fb0      = net_fixed_pad;
  y_str_top  = -sim_pad_drop;
  y_fb_top   = y_str_top - fret_string_height;
  y_sb       = y_fb_top - fretboard_height;
  fret_crown = min(1.0, max(0.5, fret_string_height - 0.75));

  color("Sienna", 0.28)
    translate([x_fb0, y_sb, -16])
      cube([fretboard_width, fretboard_height, capo_depth + 36]);

  color("BurlyWood", 0.22)
    translate([x_fb0 - 20, y_sb - 1.5, -16])
      cube([max(fretboard_width + 58, inner_span + screw_leg_w + barrel_len + 32), 1.5, capo_depth + 36]);

  color("Silver", 0.65)
    translate([x_fb0, y_fb_top + fret_crown - 0.6, pad_z + 1.8])
      rotate([0, 90, 0])
        cylinder(d = 1.2, h = fretboard_width, $fn = 16);

  strings = [
    [x_fb0 + fretboard_width - 4.2, 0.70],  // Wound bass (far side)
    [x_fb0 + fretboard_width / 2,   0.42],  // Middle
    [x_fb0 + 4.2,                   0.32]   // Melody (near side)
  ];
  for (st = strings)
    color("LightSteelBlue", 0.75)
      translate([st[0], y_str_top - st[1] / 2, -16])
        cylinder(d = st[1], h = capo_depth + 36, $fn = 12);
}

// ============================================================================
// Scene Layouts (6 Print Plates + 3 Exact-Origin Multi-Color Inlay Plates)
// ============================================================================
module render_driver_plate() {
  thumb_barrel();
  translate([18, 0, 0]) barrel_cap();
  translate([31, 0, 0]) swivel_cap();
  translate([42, 0, 0]) swivel_cap();
  translate([0, 16, 0]) swivel_wrench();
}

// Exact-origin flush multi-color inlays for driver_plate (load together with driver_plate in Bambu Studio!)
module render_driver_inlays() {
  if (inlay_mode == "recessed") {
    echo("NOTE: inlay_mode is 'recessed' -- *_inlays plates are only needed for 'multicolor' mode.");
  }
  if (barrel_index_stripe || enable_360_inlays) {
    thumb_barrel_inlay();
  }
  translate([18, 0, 0]) barrel_cap_inlay();
  if (enable_360_inlays) {
    translate([0, 16, 0]) swivel_wrench_inlay();
  }
}

// PETG structural plate (capo_body + pressure_shoe + optional cutting_jig; no duplicate driver parts)
module render_frame_plate() {
  capo_body();

  translate([inner_span + screw_leg_w + 12, -4, 0])
    pressure_shoe();

  if (include_cutting_jig) {
    translate([-fixed_leg_w, -max(leg_drop, 15.5) - jig_total_h - 6.0, 0])
      cutting_jig();
  }
}

// Exact-origin 360-deg flush multi-color inlays for frame_plate (capo_body + pressure_shoe — load together in Bambu Studio!)
module render_frame_inlays() {
  if (inlay_mode == "recessed") {
    echo("NOTE: inlay_mode is 'recessed' -- *_inlays plates are only needed for 'multicolor' mode.");
  }
  capo_body_inlays();
  if (enable_360_inlays) {
    translate([inner_span + screw_leg_w + 12, -4, 0])
      pressure_shoe_inlays();
  }
}

// Complete single-spool plate (frame_plate + driver_plate)
module render_print_plate() {
  render_frame_plate();

  translate([inner_span + screw_leg_w + 20, 24, 0])
    render_driver_plate();
}

// Exact-origin flush multi-color inlays for print_plate (load together with print_plate in Bambu Studio!)
module render_print_plate_inlays() {
  render_frame_inlays();

  translate([inner_span + screw_leg_w + 20, 24, 0])
    render_driver_inlays();
}

module render_assembled_kit(show_ref = show_dulcimer_ref) {
  demo_travel   = open_clearance + 0.5 + swiv_off;
  shoe_x_pos    = inner_span - shoe_thick - demo_travel;
  shoe_pad_yctr = (arm_wall - latch_arm_wall) / 2;

  color(body_rgb)
    capo_body();
  if (inlay_mode == "multicolor") {
    color(accent_rgb)
      capo_body_inlays();
  }

  // Fixed-leg pad preview
  color("Tan", 0.90)
    translate([0, jaw_y0, 0.25])
      rotate([0, 0, jaw_toe_in_deg])
        translate([-pad_recess_fixed, -jaw_h + 0.2, 0])
          cube([cork_thickness, jaw_h - 0.4, capo_depth - 0.5]);

  // Sloped & crowned neoprene string pad preview
  color("DimGray", 0.92)
    hull() {
      translate([pad_x0, 0, 0]) rotate([90, 0, 90]) linear_extrude(height = 0.02)
        polygon([
          [y_rec_mel - neoprene_thickness,           pad_z - neoprene_width / 2],
          [y_rec_mel - crown_h - neoprene_thickness, pad_z - rib_top_hw],
          [y_rec_mel - crown_h - neoprene_thickness, pad_z + rib_top_hw],
          [y_rec_mel - neoprene_thickness,           pad_z + neoprene_width / 2],
          [y_rec_mel,                                pad_z + neoprene_width / 2],
          [y_rec_mel,                                pad_z - neoprene_width / 2]
        ]);
      translate([pad_x1 - 0.02, 0, 0]) rotate([90, 0, 90]) linear_extrude(height = 0.02)
        polygon([
          [y_rec_bas - neoprene_thickness,           pad_z - neoprene_width / 2],
          [y_rec_bas - crown_h - neoprene_thickness, pad_z - rib_top_hw],
          [y_rec_bas - crown_h - neoprene_thickness, pad_z + rib_top_hw],
          [y_rec_bas - neoprene_thickness,           pad_z + neoprene_width / 2],
          [y_rec_bas,                                pad_z + neoprene_width / 2],
          [y_rec_bas,                                pad_z - neoprene_width / 2]
        ]);
    }

  // Floating shoe + flush shoe insets + centered shoe pad preview
  translate([shoe_x_pos, screw_y - eff_shoe_h / 2, capo_depth / 2])
    rotate([-90, 0, 0]) {
      color(shoe_rgb) pressure_shoe();
      if (inlay_mode == "multicolor" && enable_360_inlays) {
        color(accent_rgb) pressure_shoe_inlays();
      }
      color("Tan", 0.90)
        translate([pad_recess_shoe - cork_thickness, shoe_pad_yctr - shoe_cork_w / 2, 1.25])
          cube([cork_thickness, shoe_cork_w, shoe_cork_h]);
    }

  // Hourglass fluted barrel + cap + mushroom-spool 1/4" bit-driver swivel cap
  drv_offset = max(0.5, ceil((min_bolt_len + washer_thick - 1e-6) / 5) * 5 - min_bolt_len + compress_margin - 0.5);
  cap_base_x = (inner_span - demo_travel) - shoe_dimple_depth + swivel_total_h;

  if (washer_thick > 0) {
    color("Silver", 0.85)
      translate([inner_span + screw_leg_w + max(0.05, drv_offset - washer_thick - 0.15), screw_y, capo_depth / 2])
        rotate([0, 90, 0])
          difference() {
            cylinder(d = 10.0, h = washer_thick, $fn = 24);
            translate([0, 0, -0.1]) cylinder(d = 5.3, h = washer_thick + 0.2, $fn = 20);
          }
  }
  translate([inner_span + screw_leg_w + drv_offset, screw_y, capo_depth / 2])
    rotate([0, 90, 0]) {
      color(accent_rgb) thumb_barrel();
      if (inlay_mode == "multicolor" && (barrel_index_stripe || enable_360_inlays)) {
        color(body_rgb) thumb_barrel_inlay();
      }
      translate([0, 0, barrel_len + 1.8]) rotate([180, 0, 0]) {
        color(cap_rgb) barrel_cap();
        if (inlay_mode == "multicolor") {
          color(accent_rgb) barrel_cap_inlay();
        }
      }
    }
  color(cap_rgb)
    translate([cap_base_x, screw_y, capo_depth / 2])
      rotate([0, -90, 0]) swivel_cap();

  if (show_ref) {
    dulcimer_reference_ghost();
  }
}

// ============================================================================
// Scene Dispatch (6 Print Plates + 3 Multi-Color Inlay Plates)
// ============================================================================
if (part_select == "assembled") {
  render_assembled_kit(show_dulcimer_ref);
} else if (part_select == "print_plate") {
  render_print_plate();
} else if (part_select == "print_plate_inlays") {
  render_print_plate_inlays();
} else if (part_select == "frame_plate") {
  render_frame_plate();
} else if (part_select == "frame_inlays") {
  render_frame_inlays();
} else if (part_select == "driver_plate") {
  render_driver_plate();
} else if (part_select == "driver_inlays") {
  render_driver_inlays();
} else if (part_select == "calibration_kit") {
  render_calibration_kit();
} else if (part_select == "pullback_upgrade") {
  pressure_shoe();
  translate([shoe_thick + rail_arm_len + 8.5, -5, 0]) swivel_cap();
  translate([shoe_thick + rail_arm_len + 8.5,  6, 0]) swivel_cap();
  translate([6.1, -(capo_depth / 2 + clearance + latch_arm_wall) - 9.0, 0]) swivel_wrench();
}
