import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09675
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,63,63,255],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10015126006663,[],[[50000000000000000,7,6,7],[1458416666667000000000,5,7,8],[35415833333330000000,32,8,100,953,9530,5],[16806674070000000,1,0],[16806674070000000,1,1],[16806674070000000,1,2],[16806674070000000,1,3],[16806674070000000,1,4],[16806674070000000,1,5],[16806674070000000,1,6],[16806674070000000,1,7],[16806674070000000,1,8]]⟩
def wire : List Int := (([9,7,-32181740579056,17,0,0,0,3556709339996,0,0,1,1,0,3555028672589,0,1,0,1680667407,2,1,0,3555028672589,0,1,0,1680667407,3,2,1,3553348005182,0,2,2,3361334814,1,3361334814,5,2,1,3553348005182,0,1,1,3361334814,7,3,1,3551667337775] ++ [0,2,5,5042002221,3,5042002221,11,3,1,3551667337775,0,1,3,5042002221,15,4,1,3549986670368,0,2,11,6722669628,7,6722669628,21,3,1,3551667337775,0,1,5,5042002221,23,4,1,3549986670368,0,2,21,6722669628,7,6722669628,31,5,1,3548306002961,0,2]) ++ ([23,8403337035,15,8403337035,47,5,1,3548306002961,0,1,15,8403337035,63,6,1,6247792002221,0,2,47,-16196915995560,31,-16196915995560,127,7,1,3361334814,0,1,63,43711014671849,191,7,1,8329278001480,0,1,63,-14570401994813,255,8,1,2084847334073,0,2,191,49955445339256,127,-16651887994072] ++ [511,9,1,0,0,1,255,18763626006657]))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,127,191,255,511],17,511,-32181740579056,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3556709339996,0,29651046699979,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,127,191,255,511]⟩] (HAppend.hAppend [⟨1,3555028672589,0,29649366032572,[(0, 1680667407)],[1,3,5,7,11,15,21,23,31,47,63,127,191,255,511]⟩] [⟨2,3555028672589,0,29649366032572,[(0, 1680667407)],[2,3,7,11,15,23,31,47,63,127,191,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,3553348005182,0,29646004697758,[(2, 3361334814),(1, 3361334814)],[3,7,11,15,23,31,47,63,127,191,255,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,3553348005182,0,29646004697758,[(1, 3361334814)],[5,7,15,21,23,31,47,63,127,191,255,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨5,3551667337775,0,29640962695537,[(5, 5042002221),(3, 5042002221)],[7,15,23,31,47,63,127,191,255,511]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨6,3551667337775,0,29640962695537,[(3, 5042002221)],[11,15,31,47,63,127,191,255,511]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨7,3549986670368,0,29634240025909,[(11, 6722669628),(7, 6722669628)],[15,31,47,63,127,191,255,511]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨8,3551667337775,0,29640962695537,[(5, 5042002221)],[21,23,31,63,127,191,255,511]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨9,3549986670368,0,29634240025909,[(21, 6722669628),(7, 6722669628)],[23,31,63,127,191,255,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,3548306002961,0,29625836688874,[(23, 8403337035),(15, 8403337035)],[31,63,127,191,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨11,3548306002961,0,29625836688874,[(15, 8403337035)],[47,63,127,191,255,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,6247792002221,0,45822752684434,[(47, -16196915995560),(31, -16196915995560)],[63,127,191,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨13,3361334814,0,2111738012585,[(63, 43711014671849)],[127,255,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨14,8329278001480,0,68719071345913,[(63, -14570401994813)],[191,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨15,2084847334073,0,18763626006657,[(191, 49955445339256),(127, -16651887994072)],[255,511]⟩]) (HAppend.hAppend (List.replicate 255 (default : Site)) [⟨16,0,0,0,[(255, 18763626006657)],[511]⟩])))))).toArray,[3,5,7,11,15,21,23,31,47,63,127,191,255]⟩
def initial : Sparse.Cells := [(16, 28, 45703404719168),(15, 28, -479678123467228),(14, 14, -880933879816536),(13, 14, -64994046483268),(12, 14, -676948251889154),(11, 5, -160782652839755),(10, 9, -289408775111559),(9, 4, -128659735619944),(8, 1, -32171656574614),(7, 5, -160824669524930),(6, 2, -64343313149228),(5, 3, -96514969723842),(4, 1, -32176698576835),(3, 2, -64353397153670),(2, 1, -32180059911649),(1, 1, -32180059911649),(0, 1, -32181740579056)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨127,1,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R09675

namespace NOTTKernel.R09675
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09675

namespace NOTTKernel.R09675
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09675

namespace NOTTKernel.R09675
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09675

namespace NOTTKernel.R09675
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09675

namespace NOTTKernel.R09675
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R09675

namespace NOTTKernel.R09675
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,63,63,255],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09675
