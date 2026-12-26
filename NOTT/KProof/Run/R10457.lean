import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10457
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,63,31,3],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10042412416229,[],[[37734753034800000,7,6,7],[31599430862260000,7,7,8],[306658161029500000,6,8],[47124906920000000,1,0],[47124906920000000,1,1],[47124906920000000,1,2],[47124906920000000,1,3],[47124906920000000,1,4],[47124906920000000,1,5],[47124906920000000,1,6],[47124906920000000,1,7],[47124906920000000,1,8]]⟩
def wire : List Int := (([9,7,-30125607004846,26,0,0,0,3108994026521,0,0,1,1,0,3104281535829,0,1,0,4712490692,2,1,0,3104281535829,0,1,0,4712490692,3,2,1,4170164988976,0,2,2,-2131766906294,1,-2131766906294,5,2,1,3099569045137,0,1,1,9424981384,7,3,1,4165452498284] ++ ([0,2,5,-3197650359441,3,14137472076,15,4,1,4160740007592,0,1,7,18849962768,23,4,1,4160740007592,0,1,7,18849962768,31,5,1,5093924803580,0,2,23,-4665923979940,15,-4665923979940,47,5,1,4156027516900,0,1,15,23562453460,63,6,1,5089212312888,0,2,47,-5599108775928] ++ [31,28274944152,127,7,1,373127232037,0,1,63,33012595565957,159,6,1,4917340676061,0,1,31,1059504765114,191,7,1,4912628185369,0,2,159,32987434844,63,1236088892633,255,8,1,196543104518,0,2,191,37728680646808,127,1412673020152,259,3,1,3973621884458,0,1,3,589629313554,263,4])) ++ ([1,3968909393766,0,2,259,18849962768,7,786172418072,271,5,1,3964196903074,0,2,263,23562453460,15,982715522590,279,5,1,3964196903074,0,2,263,23562453460,23,982715522590,287,6,1,4897381699062,0,3,279,-5599108775928,271,-5599108775928,31,1179258627108,303,6,1,3959484412382,0,2,271,28274944152] ++ ([47,1179258627108,319,7,1,4892669208370,0,3,303,-6532293571916,287,32987434844,63,1375801731626,383,8,1,176584127519,0,2,319,37728680646808,127,1572344836144,415,7,1,4720797571543,0,2,287,1236088892633,159,1375801731626,447,8,1,4716085080851,0,3,415,37699925536,319,1412673020152,191,1572344836144,511,9] ++ [1,0,0,3,447,42444765727659,383,1589257147671,255,1768887940662])))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,127,159,191,255,259,263,271,279,287,303,319,383,415,447,511],26,511,-30125607004846,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3108994026521,0,27433988302707,[],[0,1,2,3,5,7,15,23,31,47,63,127,159,191,255,259,263,271,279,287,303,319,383,415,447,511]⟩] (HAppend.hAppend [⟨1,3104281535829,0,27429275812015,[(0, 4712490692)],[1,3,5,7,15,23,31,47,63,127,159,191,255,259,263,271,279,287,303,319,383,415,447,511]⟩] [⟨2,3104281535829,0,28499871755854,[(0, 4712490692)],[2,3,7,15,23,31,47,63,127,159,191,255,259,263,271,279,287,303,319,383,415,447,511]⟩])) (HAppend.hAppend [⟨3,4170164988976,0,30631638662148,[(2, -2131766906294),(1, -2131766906294)],[3,7,15,23,31,47,63,127,159,191,255,259,263,271,279,287,303,319,383,415,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,3099569045137,0,27419850830631,[(1, 9424981384)],[5,7,15,23,31,47,63,127,159,191,255,263,271,279,287,303,319,383,415,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,4165452498284,0,30617501190072,[(5, -3197650359441),(3, 14137472076)],[7,15,23,31,47,63,127,159,191,255,263,271,279,287,303,319,383,415,447,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨6,4160740007592,0,30598651227304,[(7, 18849962768)],[15,31,47,63,127,159,191,255,271,287,303,319,383,415,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨7,4160740007592,0,31536548513984,[(7, 18849962768)],[23,31,63,127,159,191,255,279,287,319,383,415,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨8,5093924803580,0,36202472493924,[(23, -4665923979940),(15, -4665923979940)],[31,63,127,159,191,255,287,319,383,415,447,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨9,4156027516900,0,30575088773844,[(15, 23562453460)],[47,63,127,191,255,303,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨10,5089212312888,0,36174197549772,[(47, -5599108775928),(31, 28274944152)],[63,127,191,255,319,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) (HAppend.hAppend [⟨11,373127232037,0,3161601983815,[(63, 33012595565957)],[127,255,383,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨12,4917340676061,0,39530556022314,[(31, 1059504765114)],[159,191,255,415,447,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨13,4912628185369,0,39497568587470,[(159, 32987434844),(63, 1236088892633)],[191,255,447,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) (HAppend.hAppend [⟨14,196543104518,0,1768887940662,[(191, 37728680646808),(127, 1412673020152)],[255,511]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨15,3973621884458,0,32856331582943,[(3, 589629313554)],[259,263,271,279,287,303,319,383,415,447,511]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨16,3968909393766,0,32837481620175,[(259, 18849962768),(7, 786172418072)],[263,271,279,287,303,319,383,415,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,3964196903074,0,32813919166715,[(263, 23562453460),(15, 982715522590)],[271,287,303,319,383,415,447,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨18,3964196903074,0,33751816453395,[(263, 23562453460),(23, 982715522590)],[279,287,319,383,415,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨19,4897381699062,0,39350925229323,[(279, -5599108775928),(271, -5599108775928),(31, 1179258627108)],[287,319,383,415,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨20,3959484412382,0,32785644222563,[(271, 28274944152),(47, 1179258627108)],[303,319,383,447,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨21,4892669208370,0,39317937794479,[(303, -6532293571916),(287, 32987434844),(63, 1375801731626)],[319,383,447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨22,176584127519,0,1589257147671,[(319, 37728680646808),(127, 1572344836144)],[383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨23,4720797571543,0,42482465653195,[(287, 1236088892633),(159, 1375801731626)],[415,447,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨24,4716085080851,0,42444765727659,[(415, 37699925536),(319, 1412673020152),(191, 1572344836144)],[447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨25,0,0,0,[(447, 42444765727659),(383, 1589257147671),(255, 1768887940662)],[511]⟩]))))))).toArray,[3,5,7,15,23,31,47,63,127,159,191,255,259,263,271,279,287,303,319,383,415,447]⟩
def initial : Sparse.Cells := [(25, 160, 717046081162330),(24, 85, -3010404299329440),(23, 28, -994373301172862),(22, 51, 1640041772212),(21, 42, -1556487622128548),(20, 11, -347274628994303),(19, 22, -812724316110286),(18, 8, -253379673888572),(17, 8, -253379673888572),(16, 5, -158716014822991),(15, 2, -63326064213788),(14, 24, -5500173238566),(13, 15, -543516413331582),(12, 6, -217097751090258),(11, 9, -40628026790472),(10, 9, -337741386884085),(9, 3, -97658930540271),(8, 6, -223454779680942),(7, 3, -97729617900651),(6, 3, -97729617900651),(5, 3, -97786167788955),(4, 1, -30111469532770),(3, 2, -64505322840896),(2, 1, -30120894514154),(1, 1, -30120894514154),(0, 1, -30125607004846)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨127,1,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩,⟨259,0,[]⟩,⟨263,0,[]⟩,⟨271,0,[]⟩,⟨279,0,[]⟩,⟨287,0,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨383,0,[]⟩,⟨415,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10457

namespace NOTTKernel.R10457
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10457

namespace NOTTKernel.R10457
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10457

namespace NOTTKernel.R10457
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10457

namespace NOTTKernel.R10457
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10457

namespace NOTTKernel.R10457
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10457

namespace NOTTKernel.R10457
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,63,31,3],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10457
