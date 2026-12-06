// UK Departure Board - slim case for the Elecrow CrowPanel Basic 7" (DIS08070H)
// Styled on the platform boards: a thin, plain flat black frame and a snap-fit front with no
// visible fixings. (Set front_text = true for the older raised headings and "Departures" strip.)
//
// One case (bezel + tray) with a back panel that snaps into the back:
//   "cover"      - the plain back cover, for standing it on a desk with the two feet
//   "wall_panel" - a flat spacer with two keyhole slots for hanging it on the wall
//
// Parts (set `part` below, or use the OpenSCAD Customizer):
//   "bezel" - front frame. Print FACE UP, no supports.
//   "tray"  - back shell. Print BACK DOWN, no supports.
//   "cover" - back cover. Print as exported (outer face down), no supports.
//   "foot"  - desk foot, print 2. Prints standing on its underside as exported.
//   "wall_panel" - back panel for the wall. Print as exported (wall side down), no supports.
//   "fit"   - 1 mm test frame to check the window lines up before the full print
//   "all"   - assembled preview (not for printing), with the panel set by `preview`
//
// Board layout (from a proven case for this board): 181 x 104 mm PCB, 1.6 mm thick, with the
// LCD module (about 165.4 x 100.6 mm) standing 5.8 mm proud of the PCB front and about 6 mm
// of parts behind it. USB-C sits on the LEFT short edge (seen from the front), centred,
// about 3 mm behind the PCB front. The PCB has M3 holes 3.5 mm in from each corner.
// Check these on your board before a full print - print the "fit" part first.
//
// Fonts: Inter Bold for the headings, DotGothic16 for the preview rows.
// Both SIL Open Font License, loaded from this folder.

/* [Part] */
part = "all"; // [all, bezel, tray, cover, wall_panel, foot, fit]
preview = "feet";   // [feet, wall] which back panel the "all" preview shows

/* [Board - measure yours] */
board_w = 181.0;    // PCB width
board_h = 104.0;    // PCB height
board_t = 13.5;     // total: LCD front to the tallest part on the back of the PCB
glass_t = 5.8;      // LCD module front to PCB front
pcb_t = 1.6;        // PCB thickness
aa_w = 153.84;      // lit (active) area width, from Elecrow spec
aa_h = 85.63;       // lit (active) area height, from Elecrow spec
aa_dx = 0.0;        // lit area centre offset from board centre, + = right (seen from front)
win_dx = -1.7;      // extra sideways shift for the bezel window only, + = right (seen from front)
aa_dy = 1.2;        // lit area centre offset from board centre, + = up (the lit area sits a little above centre)
clr = 0.4;          // clearance around the board, each side

/* [Case] */
wall = 1.8;         // outer walls (4 lines with a 0.4 mm nozzle; thinner side bezels)
back_t = 2.8;       // back panel (deep enough for the back cover rebate)
bezel_t = 3.0;      // front frame
gap_behind = 0.5;   // free space behind the board (take it up with thin foam pads)
front_text = false; // raised headings and "Departures" strip on the front frame (the screen shows its own headings now)
header_extra = front_text ? 6.0 : 0.0;  // room above the board: heading band (if any); magnets/screws add their own
footer_extra = front_text ? 10.0 : 0.0; // room below the board: "Departures" strip (if any); magnets/screws add their own
plug_room = 0.0;    // extra room below the board (v2.0 had 6 mm for a speaker plug; the board has no speaker now)
corner_r = 1.5;     // outer corner radius (the real boards are nearly square)
back_chamfer = 3.5; // bevel round the back edge so the case looks thinner from the side. Keep it under
                    // back_t + wall - 0.8, or the side walls lose their footing on the back panel
win_margin = 0.4;   // window oversize around the lit area, each side
win_chamfer = 1.0;  // bevel on the window edge
back_open = true;   // opening in the back, closed by the snap-on back cover
back_open_inset = 18; // solid ledge kept round the back opening
back_cover = true;  // rebate + snap ridges for the back cover
cover_t = 1.6;      // back cover thickness (sits flush in the rebate)
cover_rebate = 1.2; // how far the cover overlaps the opening, each side. The lip it sits against is
                    // bevelled underneath at 45 degrees, so it prints back down with nothing overhanging
cover_gap = 0.05;   // clearance round the back cover, each side (0.2 let it fall out)
cover_ridge_d = 0.4;
cover_groove_d = 0.6;
cable_notch_w = 0;  // notch in the bottom wall for the cable (0 = none)
usb_side = "left";  // [left, right, none] wall with the USB-C port, seen from the front
usb_mode = "wall";  // [bay, wall] bay: room inside for a right-angle plug, cable out of the back
                    // wall: opening in the side wall for a straight cable
bay_w = 8.5;        // room beside the board for the plug (added to both sides, so the case stays symmetrical)
                    // fits slim right-angle heads that stand up to about 8 mm off the port
bay_slot_w = bay_w; // cable/plug exit through the back, across
bay_slot_h = 16;    // cable/plug exit through the back, up and down
usb_y = 0;          // port centre height from board centre
usb_behind_pcb = 3.15; // port centre, measured back from the PCB front face
usb_w = 13;         // opening width (fits most USB-C plug bodies)
usb_h = 8;          // opening height
/* [Wall mount] */
wall_mount = false; // (old v1.2 layout, with usb_mode = "bay") two keyhole slots on the back, in the side bays, plus a cable channel out of the bottom
kh_y = 26;          // centre of the round entry hole, up from the board centre
kh_len = 9;         // how far the case drops onto the screws
kh_head_d = 8.6;    // entry hole / head channel: screw heads up to 8 mm
kh_shank_d = 4.6;   // slot width: screw shanks up to 4.5 mm (e.g. 4 x 30 mm wood screws)
kh_pocket = 3.4;    // room behind the slot for the screw head
kh_cap = 1.6;       // boss wall over the screw head
cable_ch_w = 6.0;   // cable channel: cables up to about 5.5 mm thick
cable_ch_h = 6.0;   // channel depth inside the tray, above the back panel
/* [Wall panel] */
wp_t = 5.0;         // how far the panel holds the case off the wall (room to tuck the cable behind)
wp_kh_x = 55;       // keyholes: this far either side of the middle
wp_kh_y = 14;       // keyholes: entry hole centre, up from the middle of the board
pcb_posts = true;   // posts under the PCB corner holes: screw the board down with 4x M3 x 6
pcb_hole_inset = 3.5; // hole centre from each PCB edge
post_d = 6.5;
post_pilot_d = 2.6;

/* [Fixing] */
fixing = "snap";    // [snap, magnets, screws]
// snap: the bezel drops into a raised rim on the tray and clicks over small ridges
snap_gap = 0.05;    // clearance between bezel edge and rim, each side (0.2 left the bezel loose)
ridge_d = 0.6;      // how far the ridges stand out from the rim (how firm the click is)
groove_d = 0.9;     // depth of the groove round the bezel edge the ridges click into
ridge_len = 30;     // length of each ridge
pry_w = 12;         // slot under the bottom edge to lever the bezel off with a screwdriver
// magnets: 4 pairs of 6 x 2 mm disc magnets, hidden, clean front like the real boards
magnet_d = 6.2;     // pocket diameter (6 mm magnets + fit)
magnet_depth = 2.2; // pocket depth in each part
// screws: 4x M3 x 10 countersunk self-tapping, visible on the front
screw_d = 3.4;
screw_head_d = 6.4;
pilot_d = 2.6;
block_w = 12;       // width of the corner blocks inside the tray

/* [Lettering] */
heading_font = "Inter:style=Bold";
heading_size = 4.8;
footer_text = "Departures"; // "" for none
footer_size = 6.0;
letter_h = 0.8;       // how far the lettering stands proud, for painting
show_expected = true;
expected_label = "Expt";  // "Expected" fits too, but sits tight against "Plat"
// Column positions in mm from the left edge of the lit area, from the firmware
// at 0.1923 mm per pixel: time x18, destination x130, platform right edge x610,
// expected right edge x784 (normal text size).
col_time = 18 * 0.1923;
col_dest = 130 * 0.1923;
col_plat_r = 610 * 0.1923;
col_exp_r = 784 * 0.1923;
preview_rows = true;  // draw sample departures in the "all" preview

/* [Stand] */
tilt = 12;          // lean back, degrees
foot_w = 30;        // foot width (room for a 2p coin or M10 washer)
foot_len = 72;      // footprint depth
front_lip = 6;      // lip in front of the case
back_rest = 28;     // support behind the case
pad_recess = 0;     // recess under each foot for a rubber or felt pad (0 = none; a recess prints as a bridge)
weight_pocket = false; // pocket under each foot for 2p coins or M10 washers (prints as a bridge, so off)
weight_d = 26.5;    // its diameter: fits a stack of 2p coins (25.9 mm) or M10 washers
weight_depth = 4.5;

$fn = 48;
use <Inter-Bold.otf>
use <DotGothic16-Regular.ttf>
dot_font = "DotGothic16";

// ---------- derived ----------
in_w = board_w + 2 * clr + (usb_side != "none" && usb_mode == "bay" ? 2 * bay_w : 0);
// magnets and screws need corner blocks above and below the board, so they keep at least 6 mm
hdr_x = fixing == "snap" ? header_extra : max(header_extra, 6.0);
ftr_x = (fixing == "snap" ? footer_extra : max(footer_extra, 6.0)) + plug_room;
in_h = board_h + 2 * clr + hdr_x + ftr_x;
in_y0 = -(board_h / 2 + clr) - ftr_x;   // inner bottom (board centre = origin)
in_cy = in_y0 + in_h / 2;
out_w = in_w + 2 * wall;
out_h = in_h + 2 * wall;
out_y0 = in_y0 - wall;
out_top = out_y0 + out_h;
out_cy = out_y0 + out_h / 2;
tray_d = back_t + board_t + gap_behind;
case_d = tray_d + bezel_t;

win_w = aa_w + 2 * win_margin;
win_h = aa_h + 2 * win_margin;
aa_x0 = aa_dx - aa_w / 2;
win_top = aa_dy + win_h / 2;
win_bot = aa_dy - win_h / 2;

board_top = board_h / 2 + clr;
board_bot = -board_top;
// fixing points: centred in the corner blocks above and below the board
fix_pts = [for (sx = [-1, 1], top = [0, 1])
    [sx * (in_w / 2 - block_w / 2),
     top ? (board_top + out_top) / 2 : (board_bot + out_y0) / 2]];

module rrect(w, h, r, cx = 0, cy = 0) {
    translate([cx, cy]) offset(r) square([w - 2 * r, h - 2 * r], center = true);
}
module outline(grow = 0) rrect(out_w + 2 * grow, out_h + 2 * grow, max(0.5, corner_r + grow), 0, out_cy);

// ---------- bezel (z = 0 back face, z = bezel_t front face) ----------
cap_k = 0.505;   // half of Inter Bold's capital height, as a fraction of the text size
module lettering() {
  if (front_text) {
    // centre the capitals between the window's front edge and the bezel's own edge
    // (with the snap fit the rim round the bezel reads as a separate frame line)
    plate_top = fixing == "snap" ? in_y0 + in_h - snap_gap : out_top;
    hy = (win_top + win_chamfer + plate_top) / 2 - heading_size * cap_k;
    translate([0, hy]) {
        translate([aa_x0 + col_time, 0]) text("Time", size = heading_size, font = heading_font);
        translate([aa_x0 + col_dest, 0]) text("Destination", size = heading_size, font = heading_font);
        translate([aa_x0 + col_plat_r, 0]) text("Plat", size = heading_size, font = heading_font, halign = "right");
        if (show_expected)
            translate([aa_x0 + col_exp_r, 0]) text(expected_label, size = heading_size, font = heading_font, halign = "right");
    }
    if (footer_text != "")
        translate([aa_dx + win_dx, (win_bot - win_chamfer + (fixing == "snap" ? in_y0 + snap_gap : out_y0)) / 2 - footer_size * cap_k])
            text(footer_text, size = footer_size, font = heading_font, halign = "center", valign = "baseline");
  }
}

module bezel(t = bezel_t, decor = true) {
    difference() {
        if (fixing == "snap") {
            linear_extrude(t) rrect(in_w - 2 * snap_gap, in_h - 2 * snap_gap, 0.6, 0, in_cy);
        } else linear_extrude(t) outline();
        if (fixing == "snap" && t >= 2) snap_groove(t);
        // window, widening slightly towards the front (no overhang face up)
        hull() {
            translate([aa_dx + win_dx, aa_dy, -0.01]) linear_extrude(0.01) square([win_w, win_h], center = true);
            translate([aa_dx + win_dx, aa_dy, t]) linear_extrude(0.02)
                square([win_w + 2 * win_chamfer, win_h + 2 * win_chamfer], center = true);
        }
        for (p = fix_pts) translate([p[0], p[1], 0]) {
            if (fixing == "magnets") translate([0, 0, -0.01]) cylinder(d = magnet_d, h = magnet_depth);
            else if (fixing == "screws") {
                translate([0, 0, -0.1]) cylinder(d = screw_d, h = t + 1);
                translate([0, 0, t - (screw_head_d - screw_d) / 2 + 0.01])
                    cylinder(d1 = screw_d, d2 = screw_head_d, h = (screw_head_d - screw_d) / 2);
            }
        }
    }
    if (decor) translate([0, 0, t - 0.01]) linear_extrude(letter_h) lettering();
}

// ---------- tray (z = 0 back face, open front at z = tray_d) ----------
shell_h = tray_d + (fixing == "snap" ? bezel_t : 0);   // with snap the rim rises round the bezel
module tray_shell() {
    hull() {    // body with a bevelled back edge
        translate([0, 0, back_chamfer]) linear_extrude(shell_h - back_chamfer) outline();
        linear_extrude(0.01) outline(-back_chamfer);
    }
}
// ---------- snap fit ----------
// V-groove round the bezel edge at mid thickness (45 degree faces, prints face up without support)
module vgroove(w, h, t, g, cx = 0, cy = 0) {
    zc = t / 2;
    module slice(inset, z) translate([cx, cy, z]) linear_extrude(0.01) square([w - 2 * inset, h - 2 * inset], center = true);
    difference() {
        translate([cx, cy, zc - g]) linear_extrude(2 * g) square([w + 2, h + 2], center = true);
        hull() { slice(0, zc - g - 0.01); slice(g, zc); }
        hull() { slice(g, zc); slice(0, zc + g); }
    }
}
module snap_groove(t) vgroove(in_w - 2 * snap_gap, in_h - 2 * snap_gap, t, groove_d, 0, in_cy);
// matching ridges on the inside of the rim
module ridge(len, d = ridge_d) hull() {
    translate([-len / 2, -0.01, -d]) cube([len, 0.01, 2 * d]);
    translate([-len / 2, 0, 0]) cube([len, d, 0.01]);
}
module snap_ridges() {
    zc = tray_d + bezel_t / 2;
    in_top = in_y0 + in_h;
    for (x = [-in_w / 4, in_w / 4]) {
        translate([x, in_y0, zc]) ridge(ridge_len);
        translate([x, in_top, zc]) rotate([0, 0, 180]) ridge(ridge_len);
    }
    translate([-in_w / 2, in_cy, zc]) rotate([0, 0, -90]) ridge(ridge_len);
    translate([in_w / 2, in_cy, zc]) rotate([0, 0, 90]) ridge(ridge_len);
}

// ---------- back cover ----------
open_w = board_w - 2 * back_open_inset;
open_h = board_h - 2 * back_open_inset;
rb_w = open_w + 2 * cover_rebate;      // rebate in the back face
rb_h = open_h + 2 * cover_rebate;
cv_w = rb_w - 2 * cover_gap;
cv_h = rb_h - 2 * cover_gap;
module cover_ridges() {                 // inside the rebate walls, at mid cover thickness
    zc = cover_t / 2;
    for (x = [-rb_w / 4, rb_w / 4]) {
        translate([aa_dx + x, -rb_h / 2, zc]) ridge(20, cover_ridge_d);
        translate([aa_dx + x, rb_h / 2, zc]) rotate([0, 0, 180]) ridge(20, cover_ridge_d);
    }
    translate([aa_dx - rb_w / 2, 0, zc]) rotate([0, 0, -90]) ridge(16, cover_ridge_d);
    translate([aa_dx + rb_w / 2, 0, zc]) rotate([0, 0, 90]) ridge(16, cover_ridge_d);
}
// Back cover, in tray coordinates: outer face at z = 0. Print it exactly as exported (outer face down).
module back_cover() {
    vx = 46;                            // vent slots start this far either side of the middle
    difference() {
        translate([aa_dx, 0, 0]) linear_extrude(cover_t) rrect(cv_w, cv_h, 1);
        vgroove(cv_w, cv_h, cover_t, cover_groove_d, aa_dx, 0);
        // vent slots in two groups, a plain panel between them
        for (sx = [-1, 1]) for (i = [0 : 4])
            translate([aa_dx + sx * (vx + i * 5), 0, -1]) linear_extrude(cover_t + 2)
                rrect(2.4, cv_h - 16, 1.1);
    }
}

pcb_back = tray_d - glass_t - pcb_t;   // height of the PCB back face in the tray
post_pts = [for (sx = [-1, 1], sy = [-1, 1])
    [sx * (board_w / 2 - pcb_hole_inset), sy * (board_h / 2 - pcb_hole_inset)]];
bay_x = board_w / 2 + clr + bay_w / 2;   // side bay centre
// keyhole centre, out from the middle: halfway between the back cover recess and the start of the bevel
kh_x = ((out_w / 2 - back_chamfer) + (rb_w / 2)) / 2;
kh_boss_h = back_t + kh_pocket + kh_cap;
module keyhole_boss() {
    y0 = kh_y - kh_head_d / 2 - 2;
    bw = kh_head_d + 2.4;
    translate([-bw / 2, y0, back_t - 0.01]) cube([bw, kh_len + kh_head_d + 4, kh_boss_h - back_t + 0.01]);
}
module keyhole_cut() {
    translate([0, kh_y, -1]) cylinder(d = kh_head_d, h = back_t + kh_pocket + 1);                // entry
    hull() for (y = [kh_y, kh_y + kh_len]) translate([0, y, -1]) cylinder(d = kh_shank_d, h = back_t + 2); // slot
    hull() for (y = [kh_y, kh_y + kh_len]) translate([0, y, back_t]) cylinder(d = kh_head_d, h = kh_pocket); // head channel
}
mount_ok = wall_mount && usb_side != "none" && usb_mode == "bay";   // the keyholes live in the side bays
module tray() {
    difference() {
        union() {
            tray_body();
            if (mount_ok) for (sx = [-1, 1]) translate([sx * kh_x, 0, 0]) keyhole_boss();
        }
        if (pcb_posts) for (p = post_pts) translate([p[0], p[1], pcb_back - 7]) cylinder(d = post_pilot_d, h = 8);
        if (mount_ok) {
            for (sx = [-1, 1]) translate([sx * kh_x, 0, 0]) keyhole_cut();
            // cable channel: from the plug exit straight down and out of the bottom wall, open to the back
            sx = usb_side == "left" ? -1 : 1;
            translate([sx * bay_x - cable_ch_w / 2, out_y0 - 1, -1]) cube([cable_ch_w, usb_y - out_y0 + 1, back_t + cable_ch_h + 1]);
        }
    }
}
module tray_body() {
    union() {
    if (pcb_posts) for (p = post_pts) translate([p[0], p[1], back_t - 0.01]) cylinder(d = post_d, h = pcb_back - back_t + 0.01);   // from the back panel (lower, they stuck out of the bevel)
    if (fixing == "snap") snap_ridges();
    if (back_open && back_cover) cover_ridges();
    difference() {
        tray_shell();
        difference() {
            // pocket for the board and the header/footer zones
            translate([0, in_cy, back_t]) linear_extrude(shell_h) rrect(in_w, in_h, 0.8);
            // keep solid corner blocks above and below the board for the fixings
            for (sx = [-1, 1]) {
                translate([sx * (in_w / 2 - block_w / 2) - block_w / 2, board_top, 0]) cube([block_w, hdr_x + 0.01, tray_d]);
                translate([sx * (in_w / 2 - block_w / 2) - block_w / 2, in_y0 - 0.01, 0]) cube([block_w, ftr_x + 0.01, tray_d]);
            }
        }
        if (back_open) translate([aa_dx, 0, -1]) linear_extrude(back_t + 2)
            rrect(open_w, open_h, 4);
        if (back_open && back_cover) {
            translate([aa_dx, 0, -1]) linear_extrude(cover_t + 1) rrect(rb_w, rb_h, 1.2);
            // 45 degree bevel from the recess in to the opening (no flat ledge hanging over the recess)
            hull() {
                translate([aa_dx, 0, cover_t - 0.01]) linear_extrude(0.01) rrect(rb_w, rb_h, 1.2);
                translate([aa_dx, 0, cover_t + cover_rebate]) linear_extrude(0.01) rrect(open_w, open_h, 1);
            }
            // screwdriver notch to lift the cover off (right-hand end, seen from behind it is on the left)
            hull() {   // roof sloped at 45 degrees so it prints back down
                translate([aa_dx + rb_w / 2 - 1, -5, -1]) cube([3, 10, cover_t + 0.6]);
                translate([aa_dx + rb_w / 2 - 1, -5, -1]) cube([0.01, 10, cover_t + 3.6]);
            }
        }
        if (fixing == "snap") translate([-pry_w / 2, out_y0 - 1, tray_d - 0.2]) cube([pry_w, wall + 2, 1.4]);
        if (cable_notch_w > 0) translate([-cable_notch_w / 2, out_y0 - 1, back_t])
            cube([cable_notch_w, wall + 2, 8]);
        if (usb_side != "none" && usb_mode == "bay") {
            // exit for the right-angle plug's cable through the back panel, inside the bay
            sx = usb_side == "left" ? -1 : 1;
            translate([sx * (board_w / 2 + clr + bay_w / 2), usb_y, back_t / 2])
                cube([bay_slot_w, bay_slot_h, back_t + 2], center = true);
        }
        if (usb_side != "none" && usb_mode == "wall") {
            uz = tray_d - glass_t - usb_behind_pcb;      // port centre height in the tray
            sx = usb_side == "left" ? -1 : 1;
            translate([sx * (in_w / 2 + wall / 2), usb_y, uz])
                cube([wall + 4, usb_w, usb_h], center = true);
        }
        for (p = fix_pts) translate([p[0], p[1], 0]) {
            if (fixing == "magnets") translate([0, 0, tray_d - magnet_depth]) cylinder(d = magnet_d, h = magnet_depth + 1);
            else if (fixing == "screws") translate([0, 0, tray_d - 9]) cylinder(d = pilot_d, h = 10);
        }
    }
}
}

// ---------- stand foot (2D profile in X/Y, extruded to foot_w) ----------
sd = case_d + 0.6;                  // slot width (case depth + clearance)
lip = 3.5;                          // wall either side of the slot
base = 4;                           // material under the case
lift = (sd + 2 * lip) * sin(tilt);
module tilted() translate([lip + 2, lift]) rotate(-tilt) children();
module foot_profile() {
    // floor under the case: only as far back as the slot, so its top follows the tilt (running it to the
    // back of the foot raised the floor at the back of the slot, and the case sat high and rocked)
    hull() {
        square([lip + 2 + (sd + 2 * lip) * cos(tilt), 3]);
        tilted() square([sd + 2 * lip, base]);
    }
    tilted() square([lip, base + front_lip]);
    hull() {
        tilted() translate([lip + sd, 0]) square([lip, base + back_rest]);
        translate([foot_len - 3, 0]) square([3, 3]);
    }
}
// weight pocket position along the foot: under the braced back rest, where it is thickest
weight_x = lip + 2 + (sd + 2 * lip) * cos(tilt) + 1 + weight_d / 2;   // just behind the slot
module foot() {
    difference() {
        linear_extrude(foot_w) foot_profile();
        // pad recess over most of the underside
        if (pad_recess > 0) translate([3, -0.01, 2.5]) cube([foot_len - 6, pad_recess + 0.01, foot_w - 5]);
        // weight pocket, opens into the pad recess so the pad hides it
        if (weight_pocket) translate([weight_x, -0.01, foot_w / 2]) rotate([-90, 0, 0]) cylinder(d = weight_d, h = weight_depth + pad_recess);
    }
}
// feet print standing on their underside (pad recess and weight pocket face the bed)
module foot_print() rotate([90, 0, 0]) translate([0, 0, -foot_w]) foot();

// ---------- wall panel ----------
// The cover part snaps into the back like the plain cover; behind it a 5 mm spacer with two keyhole
// slots holds the case off the wall, leaving room to run the USB cable down behind it.
module wall_panel() {
    difference() {
        union() {
            translate([aa_dx, 0, 0]) linear_extrude(cover_t) rrect(cv_w, cv_h, 1);
            translate([aa_dx, 0, -wp_t]) linear_extrude(wp_t + 0.01) rrect(cv_w, cv_h, 1);
        }
        vgroove(cv_w, cv_h, cover_t, cover_groove_d, aa_dx, 0);
        // vents right through
        for (sx = [-1, 1]) for (i = [0 : 4])
            translate([aa_dx + sx * (24 + i * 5), -8, -wp_t - 1]) linear_extrude(wp_t + cover_t + 2) rrect(2.4, cv_h - 32, 1.1);
        // keyholes: drop the case onto two screws (heads up to 8 mm, shanks up to 4.5 mm)
        // (1.6 mm skin on the wall side with the slot in it, the screw head runs in a channel behind)
        skin = wp_t - kh_pocket;
        for (sx = [-1, 1]) translate([sx * wp_kh_x, wp_kh_y, -wp_t]) {
            translate([0, 0, -1]) cylinder(d = kh_head_d, h = wp_t + 1);                                   // entry
            hull() for (y = [0, kh_len]) translate([0, y, -1]) cylinder(d = kh_shank_d, h = skin + 1.01);   // slot
            hull() for (y = [0, kh_len]) translate([0, y, skin]) cylinder(d = kh_head_d, h = kh_pocket);    // head channel
        }
    }
}
module wall_panel_print() translate([0, 0, wp_t]) wall_panel();
module wall_preview() rotate([90, 0, 0]) translate([0, -out_cy, 0]) case_body();

// ---------- preview ----------
module sample_rows() {
    px = 0.1923;
    rows = [["11:32", "London Paddington", "10", "On time"],
            ["11:33", "Castle Cary", "8", "On time"],
            ["11:34", "Gatwick Airport", "4", "On time"],
            ["11:39", "Basingstoke", "2", "11:42"]];
    for (i = [0 : len(rows) - 1]) {
        y = aa_dy + aa_h / 2 - (24 + i * 84) * px;
        r = rows[i];
        translate([aa_x0 + 18 * px, y]) text(r[0], size = 4.4, font = dot_font, valign = "top");
        translate([aa_x0 + 130 * px, y]) text(r[1], size = 4.4, font = dot_font, valign = "top");
        translate([aa_x0 + 610 * px, y]) text(r[2], size = 4.4, font = dot_font, halign = "right", valign = "top");
        translate([aa_x0 + 784 * px, y]) text(r[3], size = 4.4, font = dot_font, halign = "right", valign = "top");
    }
}
module case_body() {
    color("#161616") render() tray();
    if (preview == "wall") color("#1b1b1b") wall_panel();
    else if (preview == "feet") color("#1b1b1b") back_cover();
    color("#1e1e1e") translate([0, 0, tray_d]) bezel(decor = false);
    color("#f4f4f4") translate([0, 0, tray_d + bezel_t - 0.01]) linear_extrude(letter_h) lettering();
    color("#070707") translate([aa_dx, aa_dy, tray_d - 0.1]) linear_extrude(0.1) square([aa_w + 4, aa_h + 4], center = true);
    if (preview_rows) color("#ffb000") translate([0, 0, tray_d - 0.05]) linear_extrude(0.06) sample_rows();
}
module on_stand() {
    // world: x = across, y = front to back, z = up
    multmatrix([[0, 0, 1, 0], [1, 0, 0, 0], [0, 1, 0, 0], [0, 0, 0, 1]]) {
        tilted() multmatrix([[0, 0, -1, lip + 0.3 + case_d], [0, 1, 0, base - out_y0], [1, 0, 0, 0], [0, 0, 0, 1]])
            case_body();
        for (sx = [-1, 1]) color("#222") translate([0, 0, sx * (out_w / 2 - 26) - foot_w / 2]) foot();
    }
}

if (part == "bezel") bezel();
else if (part == "fit") bezel(t = 1.0, decor = false);
else if (part == "tray") tray();
else if (part == "foot") foot_print();
else if (part == "cover") back_cover();
else if (part == "wall_panel") wall_panel_print();
else if (part == "all") { if (preview == "wall") wall_preview(); else on_stand(); }
