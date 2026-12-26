import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10484
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,63,63,15],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10035812770399,[],[[36890763564830000,7,6,7],[30730983457680000,7,7,8],[16189126488745000000,32,8,200,1849,9245,3],[39791967110000000,1,0],[39791967110000000,1,1],[39791967110000000,1,2],[39791967110000000,1,3],[39791967110000000,1,4],[39791967110000000,1,5],[39791967110000000,1,6],[39791967110000000,1,7],[39791967110000000,1,8]]⟩
def wire : List Int := (([9,7,-27268519219985,21,0,0,0,3273638068146,0,0,1,1,0,3269658871435,0,1,0,3979196711,2,1,0,3269658871435,0,1,0,3979196711,3,2,1,3265679674724,0,2,2,7958393422,1,7958393422,5,2,1,3265679674724,0,1,1,7958393422,7,3,1,3261700478013] ++ [0,2,5,11937590133,3,11937590133,15,4,1,4021539875143,0,1,7,-3039357588520,23,4,1,3257721281302,0,1,7,15916786844,31,5,1,4017560678432,0,2,23,-3799196985650,15,19895983555,47,5,1,4017560678432,0,1,15,19895983555,63,6,1,4930501410125,0,2,47,-5477644390158]) ++ ([31,-5477644390158,127,7,1,320525928528,0,1,63,32269828371179,191,7,1,4778681630289,0,1,63,1062738458852,255,8,1,168706148692,0,2,191,36879803852776,127,1214558238688,271,5,1,3852833726451,0,1,15,843530743460,287,6,1,3848854529740,0,2,271,23875180266,31,1012236892152,303,6] ++ ([1,3848854529740,0,2,271,23875180266,47,1012236892152,319,7,1,4761795261433,0,3,303,-6390585121851,287,-6390585121851,63,1180943040844,383,8,1,151819779836,0,2,319,36879803852776,127,1349649189536,447,8,1,4609975481597,0,2,319,1214558238688,191,1349649189536,511,9,1,0,0,3,447,41489779334373] ++ [383,1366378018524,255,1518355338228])))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,127,191,255,271,287,303,319,383,447,511],21,511,-27268519219985,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3273638068146,0,25748806170541,[],[0,1,2,3,5,7,15,23,31,47,63,127,191,255,271,287,303,319,383,447,511]⟩] [⟨1,3269658871435,0,25744826973830,[(0, 3979196711)],[1,3,5,7,15,23,31,47,63,127,191,255,271,287,303,319,383,447,511]⟩]) (HAppend.hAppend [⟨2,3269658871435,0,25744826973830,[(0, 3979196711)],[2,3,7,15,23,31,47,63,127,191,255,271,287,303,319,383,447,511]⟩] [⟨3,3265679674724,0,25736868580408,[(2, 7958393422),(1, 7958393422)],[3,7,15,23,31,47,63,127,191,255,271,287,303,319,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,3265679674724,0,25736868580408,[(1, 7958393422)],[5,7,15,23,31,47,63,127,191,255,271,287,303,319,383,447,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,3261700478013,0,25724930990275,[(5, 11937590133),(3, 11937590133)],[7,15,23,31,47,63,127,191,255,271,287,303,319,383,447,511]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,4021539875143,0,29528107172636,[(7, -3039357588520)],[15,31,47,63,127,191,255,271,287,303,319,383,447,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨7,3257721281302,0,25709014203431,[(7, 15916786844)],[23,31,63,127,191,255,287,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨8,4017560678432,0,29508211189081,[(23, -3799196985650),(15, 19895983555)],[31,63,127,191,255,287,319,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨9,4017560678432,0,29508211189081,[(15, 19895983555)],[47,63,127,191,255,303,319,383,447,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨10,4930501410125,0,34985855579239,[(47, -5477644390158),(31, -5477644390158)],[63,127,191,255,319,383,447,511]⟩] (List.replicate 63 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨11,320525928528,0,2716027208060,[(63, 32269828371179)],[127,255,383,511]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨12,4778681630289,0,38398159191004,[(63, 1062738458852)],[191,255,447,511]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,168706148692,0,1518355338228,[(191, 36879803852776),(127, 1214558238688)],[255,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨14,3852833726451,0,31879471929715,[(15, 843530743460)],[271,287,303,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨15,3848854529740,0,31855596749449,[(271, 23875180266),(31, 1012236892152)],[287,319,383,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨16,3848854529740,0,31855596749449,[(271, 23875180266),(47, 1012236892152)],[303,319,383,447,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨17,4761795261433,0,38246181871300,[(303, -6390585121851),(287, -6390585121851),(63, 1180943040844)],[319,383,447,511]⟩] (List.replicate 63 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,151819779836,0,1366378018524,[(319, 36879803852776),(127, 1349649189536)],[383,511]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨19,4609975481597,0,41489779334373,[(319, 1214558238688),(191, 1349649189536)],[447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨20,0,0,0,[(447, 41489779334373),(383, 1366378018524),(255, 1518355338228)],[511]⟩]))))))).toArray,[3,5,7,15,23,31,47,63,127,191,255,271,287,303,319,383,447]⟩
def initial : Sparse.Cells := [(20, 84, 324597913050501),(19, 33, -1124361663867756),(18, 33, 12468040081299),(17, 24, -851255344336659),(16, 6, -176005393371135),(15, 9, -266052455410254),(14, 3, -88321412654337),(13, 18, -5092051896747),(12, 9, -314402559965433),(11, 9, -33538750754490),(10, 9, -323967206095101),(9, 3, -90792316934052),(8, 6, -183876089649627),(7, 3, -81686181758625),(6, 3, -90852004884717),(5, 3, -81733932119157),(4, 1, -27256581629852),(3, 2, -54513163259704),(2, 1, -27264540023274),(1, 1, -27264540023274),(0, 1, -27268519219985)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨127,1,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩,⟨271,0,[]⟩,⟨287,0,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨383,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10484

namespace NOTTKernel.R10484
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10484

namespace NOTTKernel.R10484
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10484

namespace NOTTKernel.R10484
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10484

namespace NOTTKernel.R10484
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10484

namespace NOTTKernel.R10484
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10484

namespace NOTTKernel.R10484
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,63,63,15],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10484
