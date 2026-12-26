import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R03802
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,2,15,79],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10015734171695,[],[[27912452618330000,7,4,5],[340745706110300000,4,5,6],[322144354976000000000,5,3,6],[30872794775890000000,1,7],[393840615960000000000,5,6,7],[19667714620000000,1,0],[19667714620000000,1,1],[19667714620000000,1,2],[19667714620000000,1,3],[19667714620000000,1,4],[19667714620000000,1,5],[19667714620000000,1,6]]⟩
def wire : List Int := (([8,2,-26715665775461,27,0,0,0,3101046877821,0,0,1,1,0,3421224461335,0,1,0,-320177583514,2,1,1,4040906990236,0,1,0,-939860112415,3,2,1,4361084573750,0,2,2,-640355167028,1,-1879720224830,5,2,1,3419257689873,0,1,1,3933542924,7,3,1,4359117802288] ++ ([0,2,5,-2819580337245,3,5900314386,9,2,1,2774968979921,0,1,1,1292510962828,11,3,1,3714829092336,0,2,9,-2819580337245,3,1938766444242,13,3,1,2773002208459,0,2,9,5900314386,5,1938766444242,15,4,1,4354765810883,0,3,13,-6327054409696,11,-2559746874188,7,17407965620,23,4] ++ [1,872141759165,0,1,7,13947904172492,31,5,1,867789767760,0,2,23,21759957025,15,17434880215615,34,2,1,3174665545456,0,1,2,1732482889560,35,3,1,3494843128970,0,2,34,-960532750542,3,2598724334340,39,4,1,3492876357508,0,2,35,7867085848,7,3464965779120,43,4,1,2848587647556])) ++ ([0,2,35,2585021925656,11,3464965779120,47,5,1,3488524366103,0,3,43,-3199683592735,39,21759957025,15,4331207223900,55,5,1,5900314385,0,2,39,17434880215615,23,4331207223900,63,6,1,1548322980,0,3,55,26111948430,47,20921856258738,31,5197448668680,79,5,1,7046656349532,0,1,15,-13459452693245] ++ ([95,6,1,3559680306409,0,2,79,20921856258738,31,-16151343231894,111,6,1,6180414904752,0,2,79,5197448668680,47,-16151343231894,127,7,1,2693438861629,0,3,111,24408832301861,95,6063690113460,63,-18843233770543,207,6,1,4353217487903,0,1,79,16160633169774,223,7,1,866241444780,0,2,207,24408832301861] ++ [95,18854072031403,239,7,1,3486976043123,0,2,207,6063690113460,111,18854072031403,255,8,1,0,0,3,239,27895808344984,223,6929931558240,127,21547510893032])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,79,95,111,127,207,223,239,255],27,255,-26715665775461,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3101046877821,0,17873676089476,[],[0,1,2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,79,95,111,127,207,223,239,255]⟩] (HAppend.hAppend [⟨1,3421224461335,0,18193853672990,[(0, -320177583514)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,79,95,111,127,207,223,239,255]⟩] [⟨2,4040906990236,0,20375045614669,[(0, -939860112415)],[2,3,7,11,15,23,31,34,35,39,43,47,55,63,79,95,111,127,207,223,239,255]⟩])) (HAppend.hAppend [⟨3,4361084573750,0,21015400781697,[(2, -640355167028),(1, -1879720224830)],[3,7,11,15,23,31,35,39,43,47,55,63,79,95,111,127,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,3419257689873,0,18189920130066,[(1, 3933542924)],[5,7,13,15,23,31,39,47,55,63,79,95,111,127,207,223,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,4359117802288,0,21009500467311,[(5, -2819580337245),(3, 5900314386)],[7,15,23,31,39,47,55,63,79,95,111,127,207,223,239,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨6,2774968979921,0,19015451911474,[(1, 1292510962828)],[9,11,13,15,31,43,47,63,79,95,111,127,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,3714829092336,0,22776859132596,[(9, -2819580337245),(3, 1938766444242)],[11,15,31,43,47,63,79,95,111,127,207,223,239,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,2773002208459,0,19009551597088,[(9, 5900314386),(5, 1938766444242)],[13,15,31,47,63,79,95,111,127,207,223,239,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,4354765810883,0,25336606006784,[(13, -6327054409696),(11, -2559746874188),(7, 17407965620)],[15,31,47,63,79,95,111,127,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,872141759165,0,7061596294819,[(7, 13947904172492)],[23,31,55,63,95,127,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨11,867789767760,0,7901725791169,[(23, 21759957025),(15, 17434880215615)],[31,63,95,127,223,255]⟩] (List.replicate 2 (default : Site)))) (HAppend.hAppend [⟨12,3174665545456,0,19212603621840,[(2, 1732482889560)],[34,35,39,43,47,55,63,111,127,239,255]⟩] (HAppend.hAppend [⟨13,3494843128970,0,20173136372382,[(34, -960532750542),(3, 2598724334340)],[35,39,43,47,55,63,111,127,239,255]⟩] (List.replicate 3 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,3492876357508,0,20165269286534,[(35, 7867085848),(7, 3464965779120)],[39,47,55,63,111,127,239,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨15,2848587647556,0,20426449788492,[(35, 2585021925656),(11, 3464965779120)],[43,47,63,111,127,239,255]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨16,3488524366103,0,23626133381227,[(43, -3199683592735),(39, 21759957025),(15, 4331207223900)],[47,63,111,127,239,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨17,5900314385,0,2730389070919,[(39, 17434880215615),(23, 4331207223900)],[55,63,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨18,1548322980,0,2704277122489,[(55, 26111948430),(47, 20921856258738),(31, 5197448668680)],[63,127,255]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨19,7046656349532,0,46705859848381,[(15, -13459452693245)],[79,95,111,127,207,223,239,255]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,3559680306409,0,25784003589643,[(79, 20921856258738),(31, -16151343231894)],[95,127,223,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨21,6180414904752,0,45956343194893,[(79, 5197448668680),(47, -16151343231894)],[111,127,239,255]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨22,2693438861629,0,21547510893032,[(111, 24408832301861),(95, 6063690113460),(63, -18843233770543)],[127,255]⟩] (List.replicate 79 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨23,4353217487903,0,31338763860101,[(79, 16160633169774)],[207,223,239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨24,866241444780,0,6929931558240,[(207, 24408832301861),(95, 18854072031403)],[223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨25,3486976043123,0,27895808344984,[(207, 6063690113460),(111, 18854072031403)],[239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨26,0,0,0,[(239, 27895808344984),(223, 6929931558240),(127, 21547510893032)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,79,95,111,127,207,223,239]⟩
def initial : Sparse.Cells := [(26, 150, 217108883679902),(25, 36, -793861418570204),(24, 27, -168700155189423),(23, 8, -218450215833284),(22, 87, -1886320242746159),(21, 28, -1151834740523884),(20, 19, -503747966367684),(19, 8, -347735281191476),(18, 40, -275665601640719),(17, 9, -83134725967583),(16, 20, -522652184043968),(15, 6, -142644433088176),(14, 6, -155530207287216),(13, 3, -78897571718887),(12, 1, -25923042998316),(11, 11, -145722759695278),(10, 3, -45207421645757),(9, 8, -240059659645516),(8, 2, -50830575453570),(7, 3, -81896824483617),(6, 1, -25743332396147),(5, 3, -87051134163233),(4, 1, -27031909816051),(3, 2, -57211444638709),(2, 1, -27655525887876),(1, 1, -27035843358975),(0, 1, -26715665775461)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,28,[]⟩,⟨3,26,[]⟩,⟨5,37,[]⟩]
def batchB003 : List Choice := [⟨7,26,[]⟩,⟨9,10,[]⟩,⟨11,8,[]⟩,⟨13,7,[]⟩,⟨15,6,[]⟩,⟨23,22,[]⟩,⟨31,4,[]⟩]
def batchB010 : List Choice := [⟨34,9,[]⟩,⟨35,8,[]⟩,⟨39,6,[]⟩,⟨43,3,[]⟩,⟨47,2,[]⟩,⟨55,5,[]⟩,⟨63,1,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨207,0,[]⟩,⟨223,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB003 batchB010))⟩
end NOTTKernel.R03802

namespace NOTTKernel.R03802
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R03802

namespace NOTTKernel.R03802
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R03802

namespace NOTTKernel.R03802
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R03802

namespace NOTTKernel.R03802
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03802

namespace NOTTKernel.R03802
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03802

namespace NOTTKernel.R03802
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB010 : batchB010.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03802

namespace NOTTKernel.R03802
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB003 passB010))
end NOTTKernel.R03802

namespace NOTTKernel.R03802
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,2,15,79],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R03802
