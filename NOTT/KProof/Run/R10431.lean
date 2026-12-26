import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10431
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,47,63,47],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10014236156098,[],[[169853648721000000,2,4,5],[150645854698400000,4,6,7],[16993955041770000,7,7,8],[371221624554400000,32,6,2500,19701,9245,3],[12345094565165000000,32,8,200,1849,9245,3],[15817951220000000,1,0],[15817951220000000,1,1],[15817951220000000,1,2],[15817951220000000,1,3],[15817951220000000,1,4],[15817951220000000,1,5],[15817951220000000,1,6],[15817951220000000,1,7],[15817951220000000,1,8]]⟩
def wire : List Int := (([9,7,-26820179145547,21,0,0,0,3411309130514,0,0,1,1,0,3409727335392,0,1,0,1581795122,2,1,0,3409727335392,0,1,0,1581795122,3,2,1,3408145540270,0,2,2,3163590244,1,3163590244,5,2,1,3408145540270,0,1,1,3163590244,7,3,1,3406563745148] ++ [0,2,5,4745385366,3,4745385366,15,4,1,3404981950026,0,1,7,6327180488,23,4,1,7908975606,0,1,7,13594619078168,31,5,1,6327180484,0,2,23,7908975610,15,16993273847710,47,5,1,7332528064109,0,1,15,-19637730570415,63,6,1,4043543476788,0,2,47,19733907523926]) ++ ([31,-24223297777824,111,6,1,4786763478397,0,1,47,15274587514272,127,7,1,1497778891076,0,2,111,23022892111247,63,17820352099984,191,7,1,3316969789690,0,1,63,5086015809686,255,8,1,771205203978,0,2,191,20366116685696,127,5812589496784,303,6,1,6561322860131,0,1,47,4627231223868,319,7] ++ ([1,3272338272810,0,2,303,23022892111247,63,5398436427846,367,7,1,4015558274419,0,2,303,17820352099984,111,5398436427846,383,8,1,726573687098,0,3,367,26311876698568,319,20366116685696,127,6169641631824,447,8,1,2545764585712,0,2,319,5812589496784,191,6169641631824,511,9,1,0,0,3,447,22911881271408] ++ [383,6539163183882,255,6940846835802])))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,111,127,191,255,303,319,367,383,447,511],21,511,-26820179145547,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3411309130514,0,19917877962376,[],[0,1,2,3,5,7,15,23,31,47,63,111,127,191,255,303,319,367,383,447,511]⟩] [⟨1,3409727335392,0,19916296167254,[(0, 1581795122)],[1,3,5,7,15,23,31,47,63,111,127,191,255,303,319,367,383,447,511]⟩]) (HAppend.hAppend [⟨2,3409727335392,0,19916296167254,[(0, 1581795122)],[2,3,7,15,23,31,47,63,111,127,191,255,303,319,367,383,447,511]⟩] [⟨3,3408145540270,0,19913132577010,[(2, 3163590244),(1, 3163590244)],[3,7,15,23,31,47,63,111,127,191,255,303,319,367,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,3408145540270,0,19913132577010,[(1, 3163590244)],[5,7,15,23,31,47,63,111,127,191,255,303,319,367,383,447,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,3406563745148,0,19908387191644,[(5, 4745385366),(3, 4745385366)],[7,15,23,31,47,63,111,127,191,255,303,319,367,383,447,511]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,3404981950026,0,23299132985576,[(7, 6327180488)],[15,31,47,63,111,127,191,255,303,319,367,383,447,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨7,7908975606,0,6313768113476,[(7, 13594619078168)],[23,31,63,127,191,255,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨8,6327180484,0,6305859137866,[(23, 7908975610),(15, 16993273847710)],[31,63,127,191,255,319,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨9,7332528064109,0,50263064439616,[(15, -19637730570415)],[47,63,111,127,191,255,303,319,367,383,447,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨10,4043543476788,0,30529156915690,[(47, 19733907523926),(31, -24223297777824)],[63,127,191,255,319,383,447,511]⟩] (List.replicate 47 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨11,4786763478397,0,35731696926953,[(47, 15274587514272)],[111,127,255,367,383,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨12,1497778891076,0,12708804815706,[(111, 23022892111247),(63, 17820352099984)],[127,255,383,511]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,3316969789690,0,27306963521498,[(63, 5086015809686)],[191,255,447,511]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨14,771205203978,0,6940846835802,[(191, 20366116685696),(127, 5812589496784)],[255,511]⟩] (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨15,6561322860131,0,49928171980825,[(47, 4627231223868)],[303,319,367,383,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨16,3272338272810,0,26905279869578,[(303, 23022892111247),(63, 5398436427846)],[319,383,447,511]⟩]) (HAppend.hAppend (List.replicate 47 (default : Site)) (HAppend.hAppend [⟨17,4015558274419,0,32851039882450,[(303, 17820352099984),(111, 5398436427846)],[367,383,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,726573687098,0,6539163183882,[(367, 26311876698568),(319, 20366116685696),(127, 6169641631824)],[383,511]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨19,2545764585712,0,22911881271408,[(319, 5812589496784),(191, 6169641631824)],[447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨20,0,0,0,[(447, 22911881271408),(383, 6539163183882),(255, 6940846835802)],[511]⟩]))))))).toArray,[3,5,7,15,23,31,47,63,111,127,191,255,303,319,367,383,447]⟩
def initial : Sparse.Cells := [(20, 72, 109150290067536),(19, 21, -425782151287977),(18, 30, -133875178529682),(17, 6, -149290728790542),(16, 12, -302312059830621),(15, 3, -125444581622622),(14, 21, -154274565882675),(13, 9, -248747940105180),(12, 12, -158572749910167),(11, 3, -93502512751410),(10, 9, -294522082392354),(9, 3, -139326275294226),(8, 6, -69057743002962),(7, 3, -39648207889941),(6, 3, -80413083582981),(5, 3, -80432065124445),(4, 1, -26815433760181),(3, 2, -53630867520362),(2, 1, -26818597350425),(1, 1, -26818597350425),(0, 1, -26820179145547)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,16,[]⟩,⟨5,16,[]⟩,⟨7,12,[]⟩,⟨15,2,[]⟩,⟨23,6,[]⟩,⟨31,3,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨367,0,[]⟩,⟨383,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10431

namespace NOTTKernel.R10431
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10431

namespace NOTTKernel.R10431
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10431

namespace NOTTKernel.R10431
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10431

namespace NOTTKernel.R10431
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10431

namespace NOTTKernel.R10431
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10431

namespace NOTTKernel.R10431
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,47,63,47],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10431
