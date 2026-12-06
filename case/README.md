# Departure board case: CrowPanel Basic 7"

A plain black frame styled on UK platform departure boards, with a snap-on front and no visible fixings. You print **one case** (front frame and tray), then either stand it on a desk with **two feet** or hang it on the wall with the **wall panel**. The back panels click into the back of the case, so you can swap them.

![The case on a desk](images/departure-board-case.jpg)

| Setup | Back panel | Size (W x H x D) |
|---|---|---|
| **Desk** | Back cover + 2 feet (leans back 12°) | 185 x 115 x 72 mm |
| **Wall** | Wall panel, hangs on two screws | 185 x 108 x 25 mm from the wall |

It fits the CrowPanel Basic 7" (hardware V3.0), and has been test printed and fitted on a real board.

| On its feet | Wall panel |
|---|---|
| ![On its feet, from behind](images/preview-feet_back.png) | ![Wall panel, from behind](images/preview-wall_back.png) |

## Files

**Case** (`stl/case/`), print once:

| File | Lay it on the plate | Notes |
|---|---|---|
| `tray.stl` | **back down** | Holds the board. USB-C comes out of the left side |
| `bezel.stl` | **face up** | Front frame, clicks into the tray |
| `fit.stl` | face up (optional) | 1 mm slice of the bezel, about 10 minutes. Lay it over the screen to check the window lines up |

**Back** (`stl/backs/`), print the one you need, or both:

| File | Lay it on the plate | Notes |
|---|---|---|
| `cover.stl` | as it loads (outer face down) | Back cover with vent slots, for the desk |
| `foot.stl` | as it loads (standing on its underside), **print 2** | Desk feet. The case slots into them |
| `wall_panel.stl` | as it loads (**wall side down**) | 5 mm spacer with two keyhole slots |

`stl/assembled/` has both setups put together, for looking at in a viewer, not for printing.

## Printing

Every file is already the right way up, so don't rotate it or use auto-orient. Tested on a Bambu Lab A1 with matte black PLA:

- **Profile:** 0.20 mm layers (0.20mm Standard on Bambu printers)
- **Walls:** 3
- **Infill:** 15%
- **Supports:** off. No part needs them
- **Elephant foot compensation:** about 0.15 mm, so the bezel clicks in cleanly
- **Filament:** about 120–130 g for the desk setup

Every part fits a 220 mm bed (the tray is 185 mm wide), but not a 180 mm bed such as the A1 mini.

## You'll also need

- **4x M3 x 6 mm pan head screws** to hold the board in the tray. Self-tapping screws for plastic are best, but ordinary M3 machine screws work too. Don't use countersunk screws, or anything longer than 8 mm.
- **2 small rubber or felt pads** for under the feet, so the board doesn't slide.
- **For the wall:** 2 screws (heads up to 8 mm across, shanks up to 4.5 mm, e.g. 4 x 30 mm) with wall plugs, and a left/right angled USB-C cable.

## Assembly

1. Put the board in the tray and fix it with the 4 screws. Turn them in by hand and stop as soon as the board is snug; the posts are plastic.
2. Press the bezel into the front evenly round the edges until it clicks. To take it off, lever it out gently with a flat screwdriver in the slot under the bottom edge.
3. Press the back cover or wall panel into the recess in the back until it clicks. To swap it, lever it out at the notch at one end.

**Desk:** slide the case into the two feet, with their centres about 26 mm in from each end, and stick a pad under each foot.

**Wall:** put two screws in the wall **110 mm apart** and level, with their heads standing out 3–4 mm. Run the angled USB-C cable down behind the case, in the gap the panel leaves, and drop the case onto the screws.

## Adjusting it

All the settings are in `departure-board-case.scad` (or the OpenSCAD Customizer):

- **Fit:** `snap_gap` (bezel) and `cover_gap` (back panels) are the gaps round each part. Make them bigger if a part is too tight, or smaller if it's loose, and reprint that part. For a firmer click with the same parts, raise `ridge_d` or `cover_ridge_d` and reprint the tray.
- **Window position:** the screen's lit area isn't centred on the board, so the window is moved to match: `win_dx` (sideways, + = right) and `aa_dy` (up and down, + = up). If a thin black strip shows on one side, move the window towards that side by about the strip's width.
- **Feet:** `tilt` is how far they lean the screen back (12°). `weight_pocket = true` adds a pocket underneath for 2p coins or M10 washers. It's off because it prints as a bridge.
- **Wall panel:** `wp_t` (thickness), `wp_kh_x` and `wp_kh_y` (keyhole positions).
- `front_text = true` adds raised **Time / Destination / Plat / Expt** headings to the frame.

## Board dimensions used

- **PCB:** 181 x 104 x 1.6 mm, with M3 holes 3.5 mm in from each corner.
- **LCD module:** about 165.4 x 100.6 mm, standing 5.8 mm proud of the PCB front.
- **Lit area:** 153.84 x 85.63 mm, sitting about 1.7 mm left of and 1.2 mm above the board's centre (seen from the front).
- **Rear clearance:** about 6 mm of parts on the back of the PCB.
- **USB-C:** on the **left short edge** seen from the front, centred, about 3 mm behind the PCB front.

## Versions

- **2.3:** first version tested on a real board. The window is moved to line up with the screen's lit area, and the bezel, back cover and wall panel fit more firmly (0.05 mm gaps instead of 0.2 mm).
- **2.2:** desk feet or wall panel only, with flat-bottomed feet whose floor follows the tilt under the case.
- **2.1 and earlier:** designs with a stand and a speaker pocket, from when the board had a built-in speaker.

The fonts (Inter Bold, DotGothic16) are licensed under the SIL Open Font License (`OFL-*.txt`).
