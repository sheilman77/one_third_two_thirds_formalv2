import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10177
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,7,31,55],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10007578665000,[],[[34100048410450000,7,3,4],[32949975794780000,7,4,5],[19686874503560000000,1,7],[1327257462246000000000,5,5,7],[9473331250000000,1,0],[9473331250000000,1,1],[9473331250000000,1,2],[9473331250000000,1,3],[9473331250000000,1,4],[9473331250000000,1,5],[9473331250000000,1,6]]⟩
def wire : List Int := (([8,7,-16228686927793,18,0,0,0,1975318782229,0,0,1,1,0,1974371449104,0,1,0,947333125,2,1,0,1974371449104,0,1,0,947333125,3,2,1,1973424115979,0,2,2,1894666250,1,1894666250,5,2,1,1973424115979,0,1,1,1894666250,7,3,1,4966262596722] ++ [0,2,5,-8978515442229,3,-8978515442229,15,4,1,707753719311,0,1,7,17034035509644,23,4,1,4261350876785,0,1,7,2819646879748,31,5,1,2841999374,0,2,23,21292544387055,15,3524558599685,39,4,1,5605797918583,0,1,7,-2558141287444,47,5,1,1347289041172,0,2,39,21292544387055]) ++ ([15,-3197676609305,55,5,1,4900886198646,0,2,39,3524558599685,23,-3197676609305,63,6,1,642377321235,0,3,55,25551053264466,47,4229470319622,31,-3837211931166,95,6,1,1894666249,0,1,31,5683998750,127,7,1,641429988110,0,2,95,-4476747253027,63,6631331875,183,6,1,4259456210536,0,1] ++ [55,3848579928660,191,7,1,947333125,0,2,183,29809562141877,63,4490009916770,255,8,1,0,0,2,191,7578665000,127,5131439904880]))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,39,47,55,63,95,127,183,191,255],18,255,-16228686927793,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1975318782229,0,12243297317078,[],[0,1,2,3,5,7,15,23,31,39,47,55,63,95,127,183,191,255]⟩] [⟨1,1974371449104,0,12242349983953,[(0, 947333125)],[1,3,5,7,15,23,31,39,47,55,63,95,127,183,191,255]⟩]) (HAppend.hAppend [⟨2,1974371449104,0,12242349983953,[(0, 947333125)],[2,3,7,15,23,31,39,47,55,63,95,127,183,191,255]⟩] [⟨3,1973424115979,0,12240455317703,[(2, 1894666250),(1, 1894666250)],[3,7,15,23,31,39,47,55,63,95,127,183,191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,1973424115979,0,12240455317703,[(1, 1894666250)],[5,7,15,23,31,39,47,55,63,95,127,183,191,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,4966262596722,0,21218970759932,[(5, -8978515442229),(3, -8978515442229)],[7,15,23,31,39,47,55,63,95,127,183,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,707753719311,0,4184935250288,[(7, 17034035509644)],[15,31,47,63,95,127,191,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨7,4261350876785,0,21952921037658,[(7, 2819646879748)],[23,31,55,63,95,127,183,191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨8,2841999374,0,660376650603,[(23, 21292544387055),(15, 3524558599685)],[31,63,95,127,191,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨9,5605797918583,0,30019603288447,[(7, -2558141287444)],[39,47,55,63,127,183,191,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,1347289041172,0,8727058901392,[(39, 21292544387055),(15, -3197676609305)],[47,63,127,191,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,4900886198646,0,30048641846236,[(39, 3524558599685),(23, -3197676609305)],[55,63,127,183,191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨12,642377321235,0,4497588581770,[(55, 25551053264466),(47, 4229470319622),(31, -3837211931166)],[63,127,191,255]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨13,1894666249,0,654692651853,[(31, 5683998750)],[95,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨14,641429988110,0,5131439904880,[(95, -4476747253027),(63, 6631331875)],[127,255]⟩]) (HAppend.hAppend (List.replicate 55 (default : Site)) [⟨15,4259456210536,0,29817140806877,[(55, 3848579928660)],[183,191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,947333125,0,7578665000,[(183, 29809562141877),(63, 4490009916770)],[191,255]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨17,0,0,0,[(191, 7578665000),(127, 5131439904880)],[255]⟩])))))).toArray,[3,5,7,15,23,31,39,47,55,63,95,127,183,191]⟩
def initial : Sparse.Cells := [(17, 48, 83666031723342),(16, 24, 68779219571436),(15, 6, -126369519903870),(14, 24, -108449633525214),(13, 6, -17179702102986),(12, 18, -64528811877816),(11, 6, -149460999475830),(10, 6, -53513876224032),(9, 3, -83287504974273),(8, 6, -17213806095486),(7, 3, -67154140472697),(6, 3, -24510974583009),(5, 3, -75613081111941),(4, 1, -16225844928418),(3, 2, -32451689856836),(2, 1, -16227739594668),(1, 1, -16227739594668),(0, 1, -16228686927793)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,11,[]⟩,⟨5,10,[]⟩,⟨7,9,[]⟩,⟨15,13,[]⟩,⟨23,5,[]⟩,⟨31,4,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨95,1,[]⟩,⟨127,0,[]⟩,⟨183,0,[]⟩,⟨191,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10177

namespace NOTTKernel.R10177
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10177

namespace NOTTKernel.R10177
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10177

namespace NOTTKernel.R10177
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10177

namespace NOTTKernel.R10177
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10177

namespace NOTTKernel.R10177
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10177

namespace NOTTKernel.R10177
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,7,31,55],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10177
