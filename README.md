# Popcorn Ceiling Access Panel - MakerWorld Customizer V2

Parametric OpenSCAD model for Bambu MakerWorld / MakerLab and desktop OpenSCAD.

## Contents

- `Popcorn_Ceiling_Panel_MakerWorld_V2.scad` - fully editable model with grouped OpenSCAD Customizer controls
- The editable `.scad` source is tracked in this repository. Sample STL exports are distributed separately in the V2 ZIP kit and are not currently committed here. Generate matching frame, cover and locator STLs directly from the source as described below.

## How to customize

1. Open MakerWorld MakerLab's parametric/OpenSCAD tool (if available for your account) and upload the `.scad` file. Or open the file in desktop OpenSCAD and use **Window > Customizer**.
2. Set `Opening_Width`, `Opening_Height` to the *actual measured* drywall opening in mm. Set `Opening_Clearance` to allow for rough-cut edges.
3. Select texture preset, density, height, random seed and optional small satellite clusters.
4. Choose `Cover_Attachment`: magnets, friction, or screws. For magnetic mode, use matching magnets in frame and cover (6 x 2 mm by default), with correct pole orientation.
5. Change `Output` to `frame`, `cover`, `locator` and render/export each as its own STL. In desktop OpenSCAD, press F6 then File > Export > Export as STL. The `assembly` output is **display-only**: do not export it as one printable object.
6. Slice each component in Bambu Studio and orient each print with its largest flat surface on the bed. Print a small test-fit first.

## Fit and construction

- Frame flange overlaps the ceiling surface, while its sleeve goes up into the cutout.
- The cover sits over the frame flange, so it is **low-profile, not completely flush** with the ceiling.
- The locator ring is a separate printed piece, designed to be glued to the underside of the cover; ensure its alignment inside the frame sleeve before bonding.
- `Locator_Clearance` affects the locator-ring fit, not the screw or magnet hold strength. For friction mode test different clearance values on a small fit coupon first.
- For screw mode, cover screw holes align to the flange holes, but their secure attachment requires a suitable backing, anchors or other mechanical fastening behind the ceiling. Do not assume screws grip bare plasterboard reliably after repeated opening.
- The frame itself must be attached mechanically to an appropriate substrate; magnets only retain the removable cover.
- Start with PLA and 0.16-0.20 mm layers for an indoor cosmetic prototype. The exact temperature/bed settings should follow your filament profile.
- Avoid printing textures facing the plate. Print the finished textured face upward.
- Fine/coarse bump meshes can take much longer to render than smooth covers. For faster tests, use a small panel or disable `Texture_Clusters`.

## Scope and safety

A decorative *non-rated* access panel. Not a listed electrical enclosure or a substitute for a fire-rated, smoke-rated, airtight, or code-required access assembly. Do not cut or disturb unknown ceiling coatings without first checking their material and safe handling requirements (including possible asbestos in older textured ceilings). Verify fastener suitability and the ceiling opening before installation.

## Validation

- OpenSCAD CLI export: 100 mm frame and smooth cover, 75 mm fine cover, and locator ring.
- A screw-mode rectangular frame also rendered successfully.
- MakerWorld's hosted customizer interface has **not** been verified from this environment. Test its parameter parsing before publishing.

## GitHub suggestion

Repository: `Ellis1717/acesss-panel-paramterizer`
Description: `OpenSCAD/MakerWorld customizer for 3D-printable ceiling access panels with adjustable sizes, popcorn textures, and removable covers.`
