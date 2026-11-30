/*
Popcorn Ceiling Access Panel V2 - MakerWorld Parametric Model Maker
OpenSCAD Customizer compatible; no external libraries.
All dimensions are in millimetres. Export frame, cover and locator separately.
The locator is glued onto the underside of the cover after printing.
For an actual ceiling, mechanically fasten the frame to framing/appropriate anchors.
This is a NON fire-rated / NON airtight cosmetic cover, not an electrical box cover.
*/

/* [01 - Opening and size] */
// Exact width of the cut ceiling opening (mm)
Opening_Width = 150; // [75:1:240]
// Exact height of the cut ceiling opening (mm)
Opening_Height = 150; // [75:1:240]
// Border covering the drywall edge on every side (mm)
Frame_Overlap = 10; // [8:1:20]
// Gap across the opening between cut edge and frame sleeve (mm, total)
Opening_Clearance = 1.2; // [0.4:0.2:3]

/* [02 - Texture] */
// Ceiling finish for the removable cover
Texture_Style = "medium"; // [smooth:Smooth, fine:Fine popcorn, medium:Medium popcorn, coarse:Coarse popcorn, knockdown:Knockdown]
// Scales the raised texture profile (mm-scale multiplier)
Texture_Height = 1; // [0.3:0.1:2]
// Change for a different reproducible bump pattern
Texture_Seed = 21; // [1:1:99]
// Texture coverage, adjust density (percentage)
Texture_Density = 85; // [40:5:100]
// Add smaller satellite bumps for organic clustered appearance
Texture_Clusters = true;

/* [03 - Attachment] */
// Cover retention: magnets, friction locator, or visible cover screws
Cover_Attachment = "magnets"; // [magnets:6x2 mm magnets, friction:Friction fit, screws:Screw cover]
// Nominal magnet diameter (mm)
Magnet_Diameter = 6; // [5:0.5:8]
// Nominal magnet thickness (mm)
Magnet_Thickness = 2; // [1:0.5:3]
// Extra clearance around the magnet pocket (mm, diameter)
Magnet_Fit = 0.2; // [0:0.1:0.5]
// Clearance around locator per side (mm); for friction fit reduce towards 0.1
Locator_Clearance = 0.45; // [0.1:0.05:1]

/* [04 - Construction] */
// Thickness of removable cover (mm)
Cover_Thickness = 2.8; // [2.7:0.1:6]
// Thickness of frame front flange (mm)
Frame_Thickness = 2.8; // [2.7:0.1:6]
// Frame sleeve depth into opening (mm)
Sleeve_Depth = 12; // [5:1:25]
// Wall thickness of frame sleeve (mm)
Sleeve_Wall = 3.2; // [2:0.2:6]
// Locator insertion depth (mm)
Locator_Depth = 4.5; // [2:0.5:10]
// Thickness of locator ring wall (mm)
Locator_Wall = 2.4; // [1.6:0.2:4]
// Gap between outer cover edge and outer frame edge on each side (mm)
Cover_Edge_Gap = 0.4; // [0.2:0.1:1.5]
// Small edge cutout to help lift the cover with a fingernail
Finger_Notch = true;
// Notch radius (mm)
Notch_Radius = 6; // [4:1:10]
// Notch depth into cover edge (mm)
Notch_Depth = 1.5; // [0.8:0.1:3]

/* [05 - Export] */
// Select an individual print-ready object, or a visual assembly
Output = "cover"; // [frame:Frame, cover:Textured cover, locator:Glue-on locator, assembly:Assembled preview]
// Preview in OpenSCAD, use F6 to render for STL export
Show_Cutout_Guide = false;

/* [Hidden] */
$fn = 24;
fw = Opening_Width + 2*Frame_Overlap;
fh = Opening_Height + 2*Frame_Overlap;
sw = Opening_Width - Opening_Clearance;
sh = Opening_Height - Opening_Clearance;
iw = sw - 2*Sleeve_Wall;
ih = sh - 2*Sleeve_Wall;
cw = fw - 2*Cover_Edge_Gap;
ch = fh - 2*Cover_Edge_Gap;
lw = iw - 2*Locator_Clearance;
lh = ih - 2*Locator_Clearance;
md = Magnet_Diameter + Magnet_Fit;
pocket = Magnet_Thickness + 0.15;
mx = Opening_Width/2 + (Frame_Overlap - Opening_Clearance/2)/2;
my = Opening_Height/2 + (Frame_Overlap - Opening_Clearance/2)/2;
sx = Opening_Width/2 + (Frame_Overlap - Opening_Clearance/2)/2;
sy = Opening_Height/2 + (Frame_Overlap - Opening_Clearance/2)/2;

assert(Opening_Width >= 75 && Opening_Height >= 75, "Opening must be at least 75 mm");
assert(sw > 2*Sleeve_Wall + 20 && sh > 2*Sleeve_Wall + 20, "Sleeve walls too wide");
assert(Frame_Overlap > md/2 + 1, "Increase frame overlap for magnets");
assert(Notch_Depth <= Cover_Thickness, "Notch depth exceeds cover thickness");
assert(Cover_Thickness > pocket + 0.5 || Cover_Attachment != "magnets", "Increase cover thickness for magnets");
assert(Frame_Thickness > pocket + 0.5 || Cover_Attachment != "magnets", "Increase frame thickness for magnets");

module rect3(w,h,d,z=0) { translate([-w/2,-h/2,z]) cube([w,h,d]); }
module magnet_sites() {
    translate([mx,0,0]) children();
    translate([-mx,0,0]) children();
    translate([0,my,0]) children();
    translate([0,-my,0]) children();
}
module screw_sites() {
    for(x=[-sx,sx],y=[-sy,sy]) translate([x,y,0]) children();
}

module frame() {
    difference() {
        union() {
            difference() { rect3(fw,fh,Frame_Thickness); rect3(iw,ih,Frame_Thickness+0.2,-0.1); }
            difference() { rect3(sw,sh,Sleeve_Depth+0.01,-Sleeve_Depth); rect3(iw,ih,Sleeve_Depth+0.2,-Sleeve_Depth-0.1); }
        }
        if(Cover_Attachment=="magnets") magnet_sites()
            translate([0,0,Frame_Thickness-pocket]) cylinder(d=md,h=pocket+0.1);
        if(Cover_Attachment=="screws") screw_sites()
            translate([0,0,-0.1]) cylinder(d=2.8,h=Frame_Thickness+0.2);
        // Additional mounting holes concealed by the cover, through flange only.
        if(Cover_Attachment!="screws") screw_sites()
            translate([0,0,-0.1]) cylinder(d=3.2,h=Frame_Thickness+0.2);
    }
}

// Deterministic pseudorandom texture: no external dependencies.
module bumps() {
    spacing = Texture_Style=="fine" ? 7 : Texture_Style=="medium" ? 11 : Texture_Style=="coarse" ? 17 : 13;
    rmin = Texture_Style=="fine" ? 1.0 : Texture_Style=="medium" ? 1.9 : Texture_Style=="coarse" ? 3.1 : 2.1;
    rmax = Texture_Style=="fine" ? 2.4 : Texture_Style=="medium" ? 4.2 : Texture_Style=="coarse" ? 6.8 : 4.8;
    flatten = Texture_Style=="knockdown" ? 0.25 : Texture_Style=="fine" ? 0.45 : 0.52;
    nx=ceil((cw-3)/spacing)+1;
    ny=ceil((ch-3)/spacing)+1;
    intersection() {
        rect3(cw,ch,rmax*Texture_Height+2,Cover_Thickness-0.02);
        union() for(ix=[0:nx-1],iy=[0:ny-1]) {
            k=ix*10009+iy*101+Texture_Seed*313;
            x=-(nx-1)*spacing/2 + ix*spacing + rands(-0.35,0.35,1,k)[0]*spacing;
            y=-(ny-1)*spacing/2 + iy*spacing + rands(-0.35,0.35,1,k+1)[0]*spacing;
            r=rands(rmin,rmax,1,k+2)[0];
            active=rands(0,100,1,k+3)[0] < Texture_Density;
            if(active && abs(x)<cw/2+1 && abs(y)<ch/2+1) {
                translate([x,y,Cover_Thickness-0.35])
                    scale([1,1,flatten*Texture_Height]) sphere(r=r,$fn=10);
                if(Texture_Clusters) for (j=[0:1]) {
                    theta = rands(0,360,1,k+11+j)[0];
                    dr = rands(r*0.55,r*1.35,1,k+20+j)[0];
                    small = rands(r*0.20,r*0.45,1,k+30+j)[0];
                    translate([x+dr*cos(theta),y+dr*sin(theta),Cover_Thickness-0.22])
                        scale([1,1,flatten*Texture_Height]) sphere(r=small,$fn=8);
                }
            }
        }
    }
}
module cover() {
    difference() {
        union() {
            rect3(cw,ch,Cover_Thickness);
            if(Texture_Style!="smooth") bumps();
        }
        if(Cover_Attachment=="magnets") magnet_sites()
            translate([0,0,-0.01]) cylinder(d=md,h=pocket+0.02);
        if(Cover_Attachment=="screws") screw_sites() {
            translate([0,0,-0.1]) cylinder(d=3.4,h=Cover_Thickness+7);
            // Countersink from the textured/top face.
            translate([0,0,Cover_Thickness-1.25]) cylinder(d1=3.4,d2=6.3,h=1.26);
        }
        if(Finger_Notch)
            // A shallow semi-circle opening on right edge; not a through-hole.
            translate([cw/2-0.8,0,Cover_Thickness-Notch_Depth])
                cylinder(r=Notch_Radius,h=Notch_Depth+0.1,$fn=36);
    }
}
module locator() {
    difference() {
        rect3(lw,lh,Locator_Depth);
        rect3(lw-2*Locator_Wall,lh-2*Locator_Wall,Locator_Depth+0.2,-0.1);
    }
}
module assembly() {
    color("gainsboro") frame();
    color("ivory") translate([0,0,Frame_Thickness]) cover();
    color("silver") translate([0,0,Frame_Thickness-Locator_Depth]) locator();
    if(Show_Cutout_Guide) color([0.5,0.5,0.5,0.15])
        difference() { rect3(fw+25,fh+25,12,-12); rect3(Opening_Width,Opening_Height,12.2,-12.1); }
}
if(Output=="frame") frame();
else if(Output=="cover") cover();
else if(Output=="locator") locator();
else assembly();
