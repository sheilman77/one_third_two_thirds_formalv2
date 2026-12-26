import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10587
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,15,15,63,5],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10040837918815,[],[[27977348972070000,7,4,5],[16954790720300000,3,6,7,6],[35846606250640000,7,7,8],[344805657052600000,6,8],[45375465350000000,1,0],[45375465350000000,1,1],[45375465350000000,1,2],[45375465350000000,1,3],[45375465350000000,1,4],[45375465350000000,1,5],[45375465350000000,1,6],[45375465350000000,1,7],[45375465350000000,1,8]]⟩
def wire : List Int := (([9,7,-33465768184668,28,0,0,0,3488894489337,0,0,1,1,0,3484356942802,0,1,0,4537546535,2,1,0,3484356942802,0,1,0,4537546535,3,2,1,3479819396267,0,2,2,9075093070,1,9075093070,5,2,1,4691456055686,0,1,1,-2414198225768,7,3,1,4686918509151] ++ ([0,2,5,13612639605,3,-3621297338652,15,4,1,5393525926687,0,1,7,-2826429670144,31,5,1,1895876474245,0,1,15,17488247262210,47,5,1,8186723277359,0,1,15,-13965986753360,63,6,1,4689073824917,0,2,47,20985896714652,31,-16759184104032,79,5,1,5203672517580,0,1,15,949267045535] ++ [95,6,1,1706023065138,0,2,79,20985896714652,31,1139120454642,111,6,1,7996869868252,0,2,79,-16759184104032,47,1139120454642,127,7,1,4499220415810,0,3,111,24483546167094,95,-19552381454704,63,1328973863749,191,7,1,378456162162,0,1,63,30174323639285,255,8,1,188602753055,0,2,191,1518827272856])) ++ ([127,34484941302040,261,3,1,4502853302631,0,1,5,565808259165,263,4,1,4498315756096,0,2,261,18150186140,7,754411012220,271,5,1,5204923173632,0,2,263,-3533037087680,15,943013765275,287,6,1,1707273721190,0,2,271,20985896714652,31,1131616518330,303,6,1,7998120524304,0,2,271,-16759184104032] ++ ([47,1131616518330,319,7,1,4500471071862,0,3,303,24483546167094,287,-19552381454704,63,1320219271385,335,6,1,5015069764525,0,2,271,1139120454642,79,1131616518330,351,7,1,1517420312083,0,3,335,24483546167094,287,1328973863749,95,1320219271385,367,7,1,7808267115197,0,3,335,-19552381454704,303,1328973863749,111,1320219271385] ++ [383,8,1,4310617662755,0,4,367,27981195619536,351,-22345578805376,319,1518827272856,127,1508822024440,447,8,1,189853409107,0,2,319,34484941302040,191,1508822024440,511,9,1,0,0,3,447,1708680681963,383,38795558964795,255,1697424777495])))
def view : Image := ⟨[0,1,2,3,5,7,15,31,47,63,79,95,111,127,191,255,261,263,271,287,303,319,335,351,367,383,447,511],28,511,-33465768184668,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3488894489337,0,27685524478623,[],[0,1,2,3,5,7,15,31,47,63,79,95,111,127,191,255,261,263,271,287,303,319,335,351,367,383,447,511]⟩] (HAppend.hAppend [⟨1,3484356942802,0,27680986932088,[(0, 4537546535)],[1,3,5,7,15,31,47,63,79,95,111,127,191,255,261,263,271,287,303,319,335,351,367,383,447,511]⟩] [⟨2,3484356942802,0,27680986932088,[(0, 4537546535)],[2,3,7,15,31,47,63,79,95,111,127,191,255,263,271,287,303,319,335,351,367,383,447,511]⟩])) (HAppend.hAppend [⟨3,3479819396267,0,27671911839018,[(2, 9075093070),(1, 9075093070)],[3,7,15,31,47,63,79,95,111,127,191,255,263,271,287,303,319,335,351,367,383,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,4691456055686,0,31306821817275,[(1, -2414198225768)],[5,7,15,31,47,63,79,95,111,127,191,255,261,263,271,287,303,319,335,351,367,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,4686918509151,0,31293209177670,[(5, 13612639605),(3, -3621297338652)],[7,15,31,47,63,79,95,111,127,191,255,263,271,287,303,319,335,351,367,383,447,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,5393525926687,0,34119638847814,[(7, -2826429670144)],[15,31,47,63,79,95,111,127,191,255,271,287,303,319,335,351,367,383,447,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨7,1895876474245,0,16631391585604,[(15, 17488247262210)],[31,63,95,127,191,255,287,319,351,383,447,511]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,8186723277359,0,54376472404288,[(15, -13965986753360)],[47,63,111,127,191,255,303,319,367,383,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨9,4689073824917,0,33390575689636,[(47, 20985896714652),(31, -16759184104032)],[63,127,191,255,319,383,447,511]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨10,5203672517580,0,37615881339483,[(15, 949267045535)],[79,95,111,127,255,335,351,367,383,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨11,1706023065138,0,16629984624831,[(79, 20985896714652),(31, 1139120454642)],[95,127,255,351,383,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,7996869868252,0,60665912246629,[(79, -16759184104032),(47, 1139120454642)],[111,127,255,367,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨13,4499220415810,0,36182366079535,[(111, 24483546167094),(95, -19552381454704),(63, 1328973863749)],[127,255,383,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨14,378456162162,0,3216252050351,[(63, 30174323639285)],[191,255,447,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) (HAppend.hAppend [⟨15,188602753055,0,1697424777495,[(191, 1518827272856),(127, 34484941302040)],[255,511]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend [⟨16,4502853302631,0,34112250342411,[(5, 565808259165)],[261,263,271,287,303,319,335,351,367,383,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨17,4498315756096,0,34094100156271,[(261, 18150186140),(7, 754411012220)],[263,271,287,303,319,335,351,367,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨18,5204923173632,0,37627137243951,[(263, -3533037087680),(15, 943013765275)],[271,287,303,319,335,351,367,383,447,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨19,1707273721190,0,16641240529299,[(271, 20985896714652),(31, 1131616518330)],[287,319,351,383,447,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨20,7998120524304,0,60677168151097,[(271, -16759184104032),(47, 1131616518330)],[303,319,367,383,447,511]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨21,4500471071862,0,36193621984003,[(303, 24483546167094),(287, -19552381454704),(63, 1320219271385)],[319,383,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨22,5015069764525,0,40933526326513,[(271, 1139120454642),(79, 1131616518330)],[335,351,367,383,511]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨23,1517420312083,0,16449980159419,[(335, 24483546167094),(287, 1328973863749),(95, 1320219271385)],[351,383,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨24,7808267115197,0,66776754584331,[(335, -19552381454704),(303, 1328973863749),(111, 1320219271385)],[367,383,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨25,4310617662755,0,38795558964795,[(367, 27981195619536),(351, -22345578805376),(319, 1518827272856),(127, 1508822024440)],[383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨26,189853409107,0,1708680681963,[(319, 34484941302040),(191, 1508822024440)],[447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨27,0,0,0,[(447, 1708680681963),(383, 38795558964795),(255, 1697424777495)],[511]⟩]))))))).toArray,[3,5,7,15,31,47,63,79,95,111,127,191,255,261,263,271,287,303,319,335,351,367,383,447]⟩
def initial : Sparse.Cells := [(27, 152, 653716192818784),(26, 32, -19206602659088),(25, 96, -3129682517050572),(24, 26, -1421432214782172),(23, 26, -414896726283932),(22, 10, -377099594558784),(21, 26, -892184847848572),(20, 10, -547133487866187),(19, 10, -188555220088689),(18, 7, -272828077430715),(17, 4, -143036959373662),(16, 1, -35309620604736),(15, 24, -17184324574572),(14, 6, -32683160810196),(13, 18, -614343070838232),(12, 6, -322886372075961),(11, 6, -115288427573199),(10, 3, -115640209865553),(9, 6, -213729102645906),(8, 3, -160385971262238),(7, 3, -66023269215528),(6, 3, -118488011002158),(5, 3, -110008721991726),(4, 1, -35875428863901),(3, 2, -66904311090126),(2, 1, -33461230638133),(1, 1, -33461230638133),(0, 1, -33465768184668)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,4,[]⟩,⟨5,4,[]⟩,⟨7,3,[]⟩,⟨15,2,[]⟩,⟨31,5,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨79,0,[]⟩,⟨95,1,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨191,2,[1]⟩,⟨255,0,[]⟩,⟨261,0,[]⟩,⟨263,0,[]⟩,⟨271,0,[]⟩,⟨287,1,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨335,0,[]⟩,⟨351,0,[]⟩,⟨367,0,[]⟩,⟨383,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10587

namespace NOTTKernel.R10587
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10587

namespace NOTTKernel.R10587
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10587

namespace NOTTKernel.R10587
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10587

namespace NOTTKernel.R10587
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10587

namespace NOTTKernel.R10587
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10587

namespace NOTTKernel.R10587
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,15,15,63,5],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10587
