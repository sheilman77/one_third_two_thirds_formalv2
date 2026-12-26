import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07195
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,21,47,95],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10005151546944,[],[[784504154526800000,0,3,4],[125714902341600000,0,5,6],[44890471565750000000,26,8,20,177],[5723941050000000,1,0],[5723941050000000,1,1],[5723941050000000,1,2],[5723941050000000,1,3],[5723941050000000,1,4],[5723941050000000,1,5],[5723941050000000,1,6],[5723941050000000,1,7],[5723941050000000,1,8]]⟩
def wire : List Int := (([9,1,-11015778308483,23,0,0,0,902960978260,0,0,1,1,1,902388584155,0,1,0,572394105,2,1,1,902388584155,0,1,0,572394105,3,2,1,901816190050,0,2,2,1144788210,1,1144788210,5,2,1,901816190050,0,1,1,1144788210,7,3,1,901243795945] ++ [0,2,5,1717182315,3,1717182315,11,3,1,901243795945,0,1,3,1717182315,15,4,1,900671401840,0,2,11,2289576420,7,2289576420,21,3,1,901243795945,0,1,5,7846758727583,23,4,1,900671401840,0,2,21,2289576420,7,7847331121688,31,5,1,900099007735,0,2]) ++ ([23,2861970525,15,2861970525,47,5,1,900099007735,0,1,15,2861970525,63,6,1,899526613630,0,2,47,3434364630,31,3434364630,85,4,1,900671401840,0,1,21,1259438599836,87,5,1,900099007735,0,2,85,2861970525,23,1260010993941,95,6,1,899526613630,0,2,87,3434364630] ++ ([31,1260583388046,127,7,1,898954219525,0,2,95,4006758735,63,4006758735,175,6,1,899526613630,0,1,47,3434364630,191,7,1,898954219525,0,2,175,4006758735,63,4006758735,255,8,1,898381825420,0,2,191,4579152840,127,4579152840,351,7,1,1144788210,0,1,95,6288672777940] ++ [383,8,1,572394105,0,2,351,4579152840,127,7187054603360,511,9,1,0,0,2,383,5151546945,255,8085436428780])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,85,87,95,127,175,191,255,351,383,511],23,511,-11015778308483,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,902960978260,0,7208233185245,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,85,87,95,127,175,191,255,351,383,511]⟩] [⟨1,902388584155,0,7207660791140,[(0, 572394105)],[1,3,5,7,11,15,21,23,31,47,63,85,87,95,127,175,191,255,351,383,511]⟩]) (HAppend.hAppend [⟨2,902388584155,0,7207660791140,[(0, 572394105)],[2,3,7,11,15,23,31,47,63,87,95,127,175,191,255,351,383,511]⟩] (HAppend.hAppend [⟨3,901816190050,0,7206516002930,[(2, 1144788210),(1, 1144788210)],[3,7,11,15,23,31,47,63,87,95,127,175,191,255,351,383,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,901816190050,0,7206516002930,[(1, 1144788210)],[5,7,15,21,23,31,47,63,85,87,95,127,175,191,255,351,383,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,901243795945,0,7204798820615,[(5, 1717182315),(3, 1717182315)],[7,15,23,31,47,63,87,95,127,175,191,255,351,383,511]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,901243795945,0,7204798820615,[(3, 1717182315)],[11,15,31,47,63,95,127,175,191,255,351,383,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,900671401840,0,7202509244195,[(11, 2289576420),(7, 2289576420)],[15,31,47,63,95,127,175,191,255,351,383,511]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨8,901243795945,0,7204798820615,[(5, 7846758727583)],[21,23,31,63,85,87,95,127,191,255,351,383,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,900671401840,0,7202509244195,[(21, 2289576420),(7, 7847331121688)],[23,31,63,87,95,127,191,255,351,383,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,900099007735,0,7199647273670,[(23, 2861970525),(15, 2861970525)],[31,63,95,127,191,255,351,383,511]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨11,900099007735,0,7199647273670,[(15, 2861970525)],[47,63,127,175,191,255,383,511]⟩] (List.replicate 15 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨12,899526613630,0,7196212909040,[(47, 3434364630),(31, 3434364630)],[63,127,191,255,383,511]⟩] (List.replicate 21 (default : Site))) (HAppend.hAppend [⟨13,900671401840,0,6304699812880,[(21, 1259438599836)],[85,87,95,127,255,351,383,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨14,900099007735,0,6301837842355,[(85, 2861970525),(23, 1260010993941)],[87,95,127,255,351,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,899526613630,0,6298403477725,[(87, 3434364630),(31, 1260583388046)],[95,127,255,351,383,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨16,898954219525,0,7192206150305,[(95, 4006758735),(63, 4006758735)],[127,255,383,511]⟩] (List.replicate 47 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨17,899526613630,0,8094022340355,[(47, 3434364630)],[175,191,255,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨18,898954219525,0,8090015581620,[(175, 4006758735),(63, 4006758735)],[191,255,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨19,898381825420,0,8085436428780,[(191, 4579152840),(127, 4579152840)],[255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 95 (default : Site)) (HAppend.hAppend [⟨20,1144788210,0,9730699785,[(95, 6288672777940)],[351,383,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨21,572394105,0,5151546945,[(351, 4579152840),(127, 7187054603360)],[383,511]⟩] (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨22,0,0,0,[(383, 5151546945),(255, 8085436428780)],[511]⟩]))))))).toArray,[1,2,3,5,7,11,15,21,23,31,47,63,85,87,95,127,175,191,255,351,383]⟩
def initial : Sparse.Cells := [(22, 89, 49513074514137),(21, 42, 35088494465448),(20, 14, 22194266674504),(19, 47, -365807297075661),(18, 19, -177615108016245),(17, 5, -55018790161390),(16, 28, -188407409242896),(15, 14, -65847152216656),(14, 5, -9525009141120),(13, 1, -1907863798749),(12, 14, -122672446270820),(11, 5, -55035961984540),(10, 9, -67684565391100),(9, 4, -12660051288660),(8, 1, -3167302398585),(7, 5, -55050271837165),(6, 2, -22024687887706),(5, 3, -33037031831559),(4, 1, -11014061126168),(3, 2, -22028122252336),(2, 1, -11015205914378),(1, 1, -11015205914378),(0, 1, -11015778308483)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,47,[]⟩,⟨2,39,[]⟩]
def batchB002 : List Choice := [⟨3,29,[]⟩,⟨5,22,[]⟩,⟨7,15,[]⟩,⟨11,18,[]⟩]
def batchB006 : List Choice := [⟨15,11,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨31,2,[]⟩,⟨47,4,[]⟩,⟨63,2,[]⟩,⟨85,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨175,2,[]⟩,⟨191,1,[]⟩,⟨255,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB002 batchB006))⟩
end NOTTKernel.R07195

namespace NOTTKernel.R07195
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07195

namespace NOTTKernel.R07195
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07195

namespace NOTTKernel.R07195
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07195

namespace NOTTKernel.R07195
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07195

namespace NOTTKernel.R07195
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07195

namespace NOTTKernel.R07195
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB006 : batchB006.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07195

namespace NOTTKernel.R07195
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB002 passB006))
end NOTTKernel.R07195

namespace NOTTKernel.R07195
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,21,47,95],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07195
