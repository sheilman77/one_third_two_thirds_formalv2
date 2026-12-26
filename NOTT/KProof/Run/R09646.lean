import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09646
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,63,31,159],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10090048595932,[],[[50000000000000000,7,6,7],[2500000000000000000000,5,7,8],[25000000000000000000,32,8,100,953,9530,5],[100053995480000000,1,0],[100053995480000000,1,1],[100053995480000000,1,2],[100053995480000000,1,3],[100053995480000000,1,4],[100053995480000000,1,5],[100053995480000000,1,6],[100053995480000000,1,7],[100053995480000000,1,8]]⟩
def wire : List Int := (([9,7,-22731959080218,20,0,0,0,2590048595932,0,0,1,1,0,2580043196384,0,1,0,10005399548,2,1,0,2580043196384,0,1,0,10005399548,3,2,1,2570037796836,0,2,2,20010799096,1,20010799096,5,2,1,2570037796836,0,1,1,20010799096,7,3,1,2560032397288] ++ [0,2,5,30016198644,3,30016198644,11,3,1,2560032397288,0,1,3,30016198644,15,4,1,2550026997740,0,2,11,40021598192,7,40021598192,21,3,1,2560032397288,0,1,5,30016198644,23,4,1,2550026997740,0,2,21,40021598192,7,40021598192,31,5,1,6282771598192,0,2]) ++ ([23,-18663723002260,15,-18663723002260,47,5,1,2540021598192,0,1,15,50026997740,63,6,1,6272766198644,0,2,47,-22396467602712,31,60032397288,127,7,1,20010799096,0,1,63,43769287796836,159,6,1,6272766198644,0,1,31,60032397288,191,7,1,6262760799096,0,2,159,70037796836,63,70037796836] ++ [255,8,1,10005399548,0,2,191,50022043196384,127,80043196384,415,7,1,6262760799096,0,1,159,70037796836,447,8,1,6252755399548,0,2,415,80043196384,191,80043196384,511,9,1,0,0,2,447,56274798595932,255,90048595932]))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,127,159,191,255,415,447,511],20,511,-22731959080218,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2590048595932,0,21692992979660,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,127,159,191,255,415,447,511]⟩] [⟨1,2580043196384,0,21682987580112,[(0, 10005399548)],[1,3,5,7,11,15,21,23,31,47,63,127,159,191,255,415,447,511]⟩]) (HAppend.hAppend [⟨2,2580043196384,0,21682987580112,[(0, 10005399548)],[2,3,7,11,15,23,31,47,63,127,159,191,255,415,447,511]⟩] [⟨3,2570037796836,0,21662976781016,[(2, 20010799096),(1, 20010799096)],[3,7,11,15,23,31,47,63,127,159,191,255,415,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2570037796836,0,21662976781016,[(1, 20010799096)],[5,7,15,21,23,31,47,63,127,159,191,255,415,447,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,2560032397288,0,21632960582372,[(5, 30016198644),(3, 30016198644)],[7,15,23,31,47,63,127,159,191,255,415,447,511]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,2560032397288,0,21632960582372,[(3, 30016198644)],[11,15,31,47,63,127,159,191,255,415,447,511]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨7,2550026997740,0,21592938984180,[(11, 40021598192),(7, 40021598192)],[15,31,47,63,127,159,191,255,415,447,511]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨8,2560032397288,0,25375710582372,[(5, 30016198644)],[21,23,31,63,127,159,191,255,415,447,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨9,2550026997740,0,25335688984180,[(21, 40021598192),(7, 40021598192)],[23,31,63,127,159,191,255,415,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,6282771598192,0,43999411986440,[(23, -18663723002260),(15, -18663723002260)],[31,63,127,159,191,255,415,447,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨11,2540021598192,0,21542911986440,[(15, 50026997740)],[47,63,127,191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,6272766198644,0,43939379589152,[(47, -22396467602712),(31, 60032397288)],[63,127,191,255,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨13,20010799096,0,170091792316,[(63, 43769287796836)],[127,255,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨14,6272766198644,0,50182129589152,[(31, 60032397288)],[159,191,255,415,447,511]⟩] (List.replicate 31 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,6262760799096,0,50112091792316,[(159, 70037796836),(63, 70037796836)],[191,255,447,511]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨16,10005399548,0,90048595932,[(191, 50022043196384),(127, 80043196384)],[255,511]⟩] (List.replicate 159 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,6262760799096,0,56354841792316,[(159, 70037796836)],[415,447,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨18,6252755399548,0,56274798595932,[(415, 80043196384),(191, 80043196384)],[447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨19,0,0,0,[(447, 56274798595932),(255, 90048595932)],[511]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,47,63,127,159,191,255,415,447]⟩
def initial : Sparse.Cells := [(19, 69, 673539089061498),(18, 32, -1333450220287680),(17, 9, -370490021035866),(16, 37, 202863956229870),(15, 23, -965521581536102),(14, 9, -371120361207390),(13, 14, 16757939499764),(12, 14, -596012089655940),(11, 5, -112909390434990),(10, 9, -371660652782982),(9, 4, -90527620338952),(8, 1, -22671926682930),(7, 5, -113159525423690),(6, 2, -45343853365860),(5, 3, -68015780048790),(4, 1, -22701942881574),(3, 2, -45403885763148),(2, 1, -22721953680670),(1, 1, -22721953680670),(0, 1, -22731959080218)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨127,0,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩,⟨415,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R09646

namespace NOTTKernel.R09646
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09646

namespace NOTTKernel.R09646
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09646

namespace NOTTKernel.R09646
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09646

namespace NOTTKernel.R09646
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09646

namespace NOTTKernel.R09646
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R09646

namespace NOTTKernel.R09646
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,63,31,159],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09646
