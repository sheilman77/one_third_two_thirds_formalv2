import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09317
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,15,47,239],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10004411791828,[],[[874462731942600000,0,4,5],[12553726805740000000,32,8,100,997,9970,5],[4901990920000000,1,0],[4901990920000000,1,1],[4901990920000000,1,2],[4901990920000000,1,3],[4901990920000000,1,4],[4901990920000000,1,5],[4901990920000000,1,6],[4901990920000000,1,7],[4901990920000000,1,8]]⟩
def wire : List Int := (([9,7,-15462206767846,23,0,0,0,1259784472402,0,0,1,1,0,1259294273310,0,1,0,490199092,2,1,0,1259294273310,0,1,0,490199092,3,2,1,1258804074218,0,2,2,980398184,1,980398184,5,2,1,1258804074218,0,1,1,980398184,7,3,1,1258313875126] ++ [0,2,5,1470597276,3,1470597276,11,3,1,1258313875126,0,1,3,1470597276,15,4,1,1257823676034,0,2,11,1960796368,7,1960796368,21,3,1,1258313875126,0,1,5,1470597276,23,4,1,1257823676034,0,2,21,1960796368,7,1960796368,31,5,1,1257333476942,0,2]) ++ ([23,2450995460,15,2450995460,47,5,1,1257333476942,0,1,15,8747078314886,63,6,1,1256843277850,0,2,47,2941194552,31,2941194552,79,5,1,1257333476942,0,1,15,2450995460,95,6,1,1256843277850,0,2,79,2941194552,31,2941194552,111,6,1,1256843277850,0,2,79,8747568513978] ++ ([47,2941194552,127,7,1,1256353078758,0,3,111,3431393644,95,3431393644,63,3431393644,175,6,1,1256843277850,0,1,47,2941194552,191,7,1,1256353078758,0,2,175,3431393644,63,3431393644,239,7,1,1256353078758,0,2,175,3431393644,111,3431393644,255,8,1,1255862879666,0,3] ++ [239,3921592736,191,3921592736,127,3921592736,495,8,1,490199092,0,1,239,10046903037328,511,9,1,0,0,2,495,4411791828,255,11302765916994])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,79,95,111,127,175,191,239,255,495,511],23,511,-15462206767846,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1259784472402,0,11320413084306,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,79,95,111,127,175,191,239,255,495,511]⟩] [⟨1,1259294273310,0,11319922885214,[(0, 490199092)],[1,3,5,7,11,15,21,23,31,47,63,79,95,111,127,175,191,239,255,495,511]⟩]) (HAppend.hAppend [⟨2,1259294273310,0,11319922885214,[(0, 490199092)],[2,3,7,11,15,23,31,47,63,79,95,111,127,175,191,239,255,495,511]⟩] (HAppend.hAppend [⟨3,1258804074218,0,11318942487030,[(2, 980398184),(1, 980398184)],[3,7,11,15,23,31,47,63,79,95,111,127,175,191,239,255,495,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,1258804074218,0,11318942487030,[(1, 980398184)],[5,7,15,21,23,31,47,63,79,95,111,127,175,191,239,255,495,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,1258313875126,0,11317471889754,[(5, 1470597276),(3, 1470597276)],[7,15,23,31,47,63,79,95,111,127,175,191,239,255,495,511]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,1258313875126,0,11317471889754,[(3, 1470597276)],[11,15,31,47,63,79,95,111,127,175,191,239,255,495,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,1257823676034,0,11315511093386,[(11, 1960796368),(7, 1960796368)],[15,31,47,63,79,95,111,127,175,191,239,255,495,511]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨8,1258313875126,0,11317471889754,[(5, 1470597276)],[21,23,31,63,95,127,191,255,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,1257823676034,0,11315511093386,[(21, 1960796368),(7, 1960796368)],[23,31,63,95,127,191,255,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,1257333476942,0,11313060097926,[(23, 2450995460),(15, 2450995460)],[31,63,95,127,191,255,511]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨11,1257333476942,0,10057687417352,[(15, 8747078314886)],[47,63,111,127,175,191,239,255,495,511]⟩] (List.replicate 15 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨12,1256843277850,0,11310118903374,[(47, 2941194552),(31, 2941194552)],[63,127,191,255,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨13,1257333476942,0,11313060097926,[(15, 2450995460)],[79,95,111,127,239,255,495,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨14,1256843277850,0,11310118903374,[(79, 2941194552),(31, 2941194552)],[95,127,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨15,1256843277850,0,10054746222800,[(79, 8747568513978),(47, 2941194552)],[111,127,239,255,495,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨16,1256353078758,0,11306687509730,[(111, 3431393644),(95, 3431393644),(63, 3431393644)],[127,255,511]⟩] (List.replicate 47 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨17,1256843277850,0,10054746222800,[(47, 2941194552)],[175,191,239,255,495,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨18,1256353078758,0,11306687509730,[(175, 3431393644),(63, 3431393644)],[191,255,511]⟩] (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨19,1256353078758,0,10051314829156,[(175, 3431393644),(111, 3431393644)],[239,255,495,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨20,1255862879666,0,11302765916994,[(239, 3921592736),(191, 3921592736),(127, 3921592736)],[255,511]⟩] (List.replicate 239 (default : Site)))) (HAppend.hAppend [⟨21,490199092,0,4411791828,[(239, 10046903037328)],[495,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨22,0,0,0,[(495, 4411791828),(255, 11302765916994)],[511]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,47,63,79,95,111,127,175,191,239,255,495]⟩
def initial : Sparse.Cells := [(22, 87, 101787861891840),(21, 15, 50145737452260),(20, 72, -762223198461408),(19, 15, -100557808107660),(18, 19, -206074869477870),(17, 5, -33536426337440),(16, 38, -455872875552870),(15, 10, -67072852674880),(14, 14, -216326776216796),(13, 5, -77274268907330),(12, 14, -172603639619666),(11, 5, -33551132310200),(10, 9, -139093684033194),(9, 4, -61829219107704),(8, 1, -15459265573294),(7, 5, -77286523884630),(6, 2, -30918531146588),(5, 3, -46377796719882),(4, 1, -15460736170570),(3, 2, -30921472341140),(2, 1, -15461716568754),(1, 1, -15461716568754),(0, 1, -15462206767846)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,31,[]⟩,⟨5,26,[]⟩,⟨7,16,[]⟩,⟨11,14,[]⟩]
def batchB004 : List Choice := [⟨15,8,[]⟩,⟨21,7,[]⟩,⟨23,6,[]⟩,⟨31,4,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨79,2,[]⟩,⟨95,2,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨239,0,[]⟩,⟨255,0,[]⟩,⟨495,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB004)⟩
end NOTTKernel.R09317

namespace NOTTKernel.R09317
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09317

namespace NOTTKernel.R09317
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09317

namespace NOTTKernel.R09317
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09317

namespace NOTTKernel.R09317
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09317

namespace NOTTKernel.R09317
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09317

namespace NOTTKernel.R09317
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB004)
end NOTTKernel.R09317

namespace NOTTKernel.R09317
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,15,47,239],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09317
