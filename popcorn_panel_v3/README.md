# Popcorn Ceiling Access Panel V3 (MakerWorld / OpenSCAD)

A MakerWorld-compatible *parametric source design* with a cover whose **flat base face is flush with the frame face**. The raised popcorn texture extends above that plane like the surrounding ceiling's paint texture. No MakerWorld-hosted rendering or physical fit has yet been verified.

## What is new in V3

- True recessed cover: frame and cover are level at the base surface (both 3.6 mm by default).
- Recessed seat and optional 6 x 2 mm magnet pockets at four edge midpoints; use glue and confirm polarity before assembly.
- Adjustable clearance, opening dimensions, texture style, density, seed and small clustered bumps.
- Separate printable **fit_frame** and **fit_cover** calibration coupons.
- Four countersunk frame mounting holes at the flange corners. Fasteners must engage appropriate structural backing or engineered anchors. Do not assume bare drywall will securely hold repeated-access panels.

## Included examples

- `frame_100mm_v3.stl` and `cover_100mm_smooth_v3.stl` are matching parts for a **nominal 100 x 100 mm ceiling opening**. Magnetic retention configured.
- `cover_75mm_fine_v3.stl` illustrates the fine texture for a **75 x 75 mm opening**. It does **not** fit the 100 mm sample frame.
- `fit_frame_v3.stl` and `fit_cover_v3.stl` are mating test parts. Print these first for clearance and 6 mm magnet-pocket fit, before committing to the large model.

## OpenSCAD / MakerWorld

1. Open `Popcorn_Ceiling_Panel_MakerWorld_V3.scad` in desktop OpenSCAD (Window > Customizer), or import in MakerWorld's OpenSCAD-based model customizer if available.
2. Set `Opening_Width`/`Opening_Height` to your *measured* ceiling cutout. Leave at least the chosen `Frame_Overlap` around the opening.
3. Adjust `Cover_Gap` for your P1S tolerance, then print both fit coupons first. This gap is per edge.
4. Choose `Texture_Style` from smooth / fine / medium / coarse / knockdown and adjust density / height / seed. High texture density can cause long renders.
5. Choose `Part=frame`, press F6, then export STL. Repeat for `Part=cover`. Export the fit coupons using `fit_frame` and `fit_cover`. `assembly` is a visual preview only; not a print-ready single object.
6. Orient the textured cover face upward in Bambu Studio. Start with 0.16-0.20 mm layers, 3 walls, PLA as a cosmetic test, and ordinary filament manufacturer temperature settings.

## Important installation and safety notes

- A print does **not** automatically make a ceiling penetration code-compliant. This is a decorative, non-fire-rated, non-smoke-rated, non-airtight cover. Do not use in required-rated assemblies or as a substitute for an electrical access enclosure.
- On an older popcorn ceiling, **do not drill, cut, sand, or disturb unknown existing texture before proper asbestos assessment** where applicable. The model is not an instruction to create an opening without that check.
- Magnets retain only the cover; mechanically fix the frame with fasteners and suitable backing / anchors. Never rely on glue or magnets for frame retention above occupied space.
- The locator/seat region, texture and magnet tolerances are untested physically; verify on fit coupons. Magnets must be firmly secured to prevent falling out.
- Cover texture is procedurally randomized and *approximates*, but does not reproduce, a specific room's texture. A photograph and ruler can guide matching.

## Validation

Sample frame, smooth cover, fine cover and both calibration coupons were exported using OpenSCAD CLI and checked as watertight triangle meshes. Hosted MakerWorld support and real-world magnet retention remain unverified.
