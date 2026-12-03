/*
Popcorn Ceiling Access Panel V3
Recessed base-flush cover with optional irregular popcorn finish.
OpenSCAD / MakerWorld Customizer; millimetres, no external dependencies.

Important: cosmetic non-fire-rated, non-airtight panel only.
Mechanically secure the frame to suitable backing / anchors.
Mounting holes alone do not make drywall a structural attachment.
*/

/* [1 Opening] */
Opening_Width = 150; // [75:1:230]
Opening_Height = 150; // [75:1:230]
Frame_Overlap = 9; // [7:1:16]
Opening_Clearance = 1.2; // [0.6:0.2:3]
Cover_Gap = 0.4; // [0.2:0.05:0.9]

/* [2 Surface] */
Texture_Style = "medium"; // [smooth:Smooth,fine:Fine popcorn,medium:Medium popcorn,coarse:Coarse popcorn,knockdown:Knockdown]
Texture_Density = 72; // [30:5:100]
Texture_Height = 0.8; // [0.3:0.1:1.5]
Texture_Seed = 17; // [1:1:99]
Texture_Clusters = true;

/* [3 Retention] */
Retention = "magnets"; // [magnets:Magnetic,friction:Friction,none:No retention - fit test]
Magnet_Diameter = 6; // [5:0.5:8]
Magnet_Thickness = 2; // [1:0.5:2.5]
Magnet_Diameter_Clearance = 0.2; // [0:0.05:0.5]

/* [4 Print & fit] */
Frame_Face_Thickness = 3.6; // [3.2:0.2:6]
Cover_Thickness = 3.6; // [3.2:0.2:6]
Sleeve_Depth = 12; // [6:1:22]
Sleeve_Wall = 3.2; // [2.4:0.2:5]
Seat_Width = 8.5; // [7:0.5:13]
Seat_Depth = 3.0; // [2.8:0.2:5]
Notch = true;
Notch_Radius = 5; // [3:1:7]

/* [5 Output] */
Part = "cover"; // [frame:Frame,cover:Cover,fit_frame:Fit frame coupon,fit_cover:Fit cover coupon,assembly:Assembly preview]

/* [Hidden] */
$fn=32;
e=0.02;
fw=Opening_Width+2*Frame_Overlap;
fh=Opening_Height+2*Frame_Overlap;
sw=Opening_Width-Opening_Clearance;
sh=Opening_Height-Opening_Clearance;
apw=sw-2*Sleeve_Wall;
aph=sh-2*Sleeve_Wall;
cw=apw-2*Cover_Gap;
ch=aph-2*Cover_Gap;
pockd=Magnet_Thickness+0.15;
pockdia=Magnet_Diameter+Magnet_Diameter_Clearance;
seatInnerW=apw-2*Seat_Width;
seatInnerH=aph-2*Seat_Width;
magX=apw/2-Seat_Width/2;
magY=aph/2-Seat_Width/2;

assert(apw>45 && aph>45,"Opening too small for sleeve/seat");
assert(Seat_Width>pockdia+1,"Seat width insufficient for magnet pockets");
assert(Cover_Thickness>pockd+0.8,"Cover too thin for magnet pocket");
assert(Seat_Depth>pockd+0.6,"Seat too thin for magnet pocket");
assert(Frame_Overlap>=7,"Insufficient mounting flange overlap");

module rect(w,h,t,z=0){translate([-w/2,-h/2,z])cube([w,h,t]);}
module ring(outerw,outerh,innerw,innerh,t,z=0){difference(){rect(outerw,outerh,t,z);rect(innerw,innerh,t+2*e,z-e);}}
module magnet_sites(){
 translate([magX,0,0])children();
 translate([-magX,0,0])children();
 translate([0,magY,0])children();
 translate([0,-magY,0])children();
}
module screw_sites(){
 // Four countersunk holes through the visible outer overlap region.
 // Anchors/backing must be provided independently.
 for(x=[-Opening_Width/2-Frame_Overlap/2,Opening_Width/2+Frame_Overlap/2],
     y=[-Opening_Height/2-Frame_Overlap/2,Opening_Height/2+Frame_Overlap/2])
     translate([x,y,0])children();
}
module frame(){
 difference(){
   union(){
     // Face ring, with aperture flush to removable cover
     ring(fw,fh,apw,aph,Frame_Face_Thickness);
     // Sleeve behind ceiling
     ring(sw,sh,apw,aph,Sleeve_Depth,-Sleeve_Depth);
     // Recessed stop / magnet seat. Its top is z=0.
     ring(apw,aph,seatInnerW,seatInnerH,Seat_Depth,-Seat_Depth);
   }
   if(Retention=="magnets") magnet_sites()
     translate([0,0,-pockd-e]) cylinder(d=pockdia,h=pockd+2*e);
   screw_sites(){
     translate([0,0,-e]) cylinder(d=3.3,h=Frame_Face_Thickness+2*e);
     translate([0,0,Frame_Face_Thickness-1.9]) cylinder(d1=3.3,d2=6.8,h=1.9+e);
   }
 }
}

// Restrict bumps to inside the cover footprint; seed makes pattern reproducible.
module popcorn(){
  spacing=Texture_Style=="fine"?7:Texture_Style=="medium"?11:Texture_Style=="coarse"?16:12;
  rlo=Texture_Style=="fine"?0.9:Texture_Style=="medium"?1.8:Texture_Style=="coarse"?2.8:2.0;
  rhi=Texture_Style=="fine"?2.0:Texture_Style=="medium"?3.7:Texture_Style=="coarse"?5.8:4.0;
  squash=Texture_Style=="knockdown"?0.18:0.40;
  nx=floor((cw-3)/spacing); ny=floor((ch-3)/spacing);
  intersection(){
    rect(cw,ch,rhi*Texture_Height+2,Cover_Thickness-e);
    union() for(ix=[0:nx],iy=[0:ny]){
      k=Texture_Seed*971+ix*6197+iy*127;
      xx=-(nx*spacing)/2+ix*spacing+rands(-0.34,0.34,1,k)[0]*spacing;
      yy=-(ny*spacing)/2+iy*spacing+rands(-0.34,0.34,1,k+1)[0]*spacing;
      rr=rands(rlo,rhi,1,k+2)[0];
      if(rands(0,100,1,k+3)[0]<Texture_Density){
         translate([xx,yy,Cover_Thickness-0.35])
           scale([1,1,squash*Texture_Height]) sphere(r=rr,$fn=10);
         if(Texture_Clusters) for(j=[0:1]){
           angle=rands(0,360,1,k+11+j)[0];
           radial=rands(rr*0.55,rr*1.2,1,k+15+j)[0];
           small=rands(rr*0.22,rr*0.43,1,k+20+j)[0];
           translate([xx+cos(angle)*radial,yy+sin(angle)*radial,Cover_Thickness-0.25])
             scale([1,1,squash*Texture_Height])sphere(r=small,$fn=8);
         }
      }
    }
  }
}
module cover(){
 difference(){
   union(){
     rect(cw,ch,Cover_Thickness);
     if(Texture_Style!="smooth")popcorn();
   }
   if(Retention=="magnets")magnet_sites()
     translate([0,0,-e])cylinder(d=pockdia,h=pockd+e);
   if(Notch)
     // Edge relief to pick up the cover; only cuts its upper corner.
     translate([cw/2-1.2,0,Cover_Thickness-1.2])
       cylinder(r=Notch_Radius,h=1.25+e,$fn=36);
 }
}

// Small mechanically equivalent opening/cover sample; fast and inexpensive to print.
// This prints two objects side-by-side for checking fit and magnet-pocket diameter.
module fit_test(which){
  couponW=44;
  couponGap=Cover_Gap;
  couponCover=couponW-2*couponGap;
  if(which=="frame")difference(){
    rect(54,54,Frame_Face_Thickness+Seat_Depth,-Seat_Depth);
    rect(couponW,couponW,Frame_Face_Thickness+0.2,-0.05);
    rect(couponW-2*Seat_Width,couponW-2*Seat_Width,Seat_Depth+0.2,-Seat_Depth-0.1);
    if(Retention=="magnets")
      translate([couponW/2-Seat_Width/2,0,-pockd-e])cylinder(d=pockdia,h=pockd+2*e);
  }
  if(which=="cover")difference(){
    rect(couponCover,couponCover,Cover_Thickness);
    if(Retention=="magnets")
      translate([couponW/2-Seat_Width/2,0,-e])cylinder(d=pockdia,h=pockd+e);
  }
}
module assembly(){
 color("lightgray")frame();
 color("ivory")cover();
}
if(Part=="frame")frame();
else if(Part=="cover")cover();
else if(Part=="fit_frame")fit_test("frame");
else if(Part=="fit_cover")fit_test("cover");
else assembly();
