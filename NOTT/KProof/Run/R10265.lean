import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10265
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,15,15,239],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10069816286971,[],[[3125000000000000,28,4,7,3],[1875000000000000,28,5,7,3],[25000000000000000000,32,8,200,1849,9245,3],[77573652190000000,1,0],[77573652190000000,1,1],[77573652190000000,1,2],[77573652190000000,1,3],[77573652190000000,1,4],[77573652190000000,1,5],[77573652190000000,1,6],[77573652190000000,1,7],[77573652190000000,1,8]]⟩
def wire : List Int := (([9,7,-37062594095206,25,0,0,0,5069816286971,0,0,1,1,0,5062058921752,0,1,0,7757365219,2,1,0,5062058921752,0,1,0,7757365219,3,2,1,5054301556533,0,2,2,15514730438,1,15514730438,5,2,1,5054301556533,0,1,1,15514730438,7,3,1,5046544191314] ++ ([0,2,5,23272095657,3,23272095657,15,4,1,5038786826095,0,1,7,31029460876,23,4,1,1913786826095,0,1,7,12531029460876,31,5,1,1906029460876,0,2,23,38786826095,15,15663786826095,47,5,1,3156029460876,0,1,15,9413786826095,63,6,1,23272095657,0,2,47,18796544191314] ++ [31,11296544191314,79,5,1,5031029460876,0,1,15,38786826095,95,6,1,1898272095657,0,2,79,18796544191314,31,46544191314,111,6,1,3148272095657,0,2,79,11296544191314,47,46544191314,127,7,1,15514730438,0,3,111,21929301556533,95,13179301556533,63,54301556533,143,5,1,10031029460876,0,1])) ++ ([15,-24961213173905,159,6,1,6898272095657,0,2,143,18796544191314,31,-29953455808686,175,6,1,8148272095657,0,2,143,11296544191314,47,-29953455808686,191,7,1,5015514730438,0,3,175,21929301556533,159,13179301556533,63,-34945698443467,207,6,1,10023272095657,0,2,143,46544191314,79,-29953455808686,223,7,1,6890514730438] ++ ([0,3,207,21929301556533,159,54301556533,95,-34945698443467,239,7,1,8140514730438,0,3,207,13179301556533,175,54301556533,111,-34945698443467,255,8,1,5007757365219,0,4,239,25062058921752,223,15062058921752,191,62058921752,127,-39937941078248,495,8,1,3132757365219,0,1,239,40062058921752,511,9,1,0,0,2] ++ [495,28194816286971,255,45069816286971])))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,79,95,111,127,143,159,175,191,207,223,239,255,495,511],25,511,-37062594095206,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,5069816286971,0,29099081434855,[],[0,1,2,3,5,7,15,23,31,47,63,79,95,111,127,143,159,175,191,207,223,239,255,495,511]⟩] [⟨1,5062058921752,0,29091324069636,[(0, 7757365219)],[1,3,5,7,15,23,31,47,63,79,95,111,127,143,159,175,191,207,223,239,255,495,511]⟩]) (HAppend.hAppend [⟨2,5062058921752,0,29091324069636,[(0, 7757365219)],[2,3,7,15,23,31,47,63,79,95,111,127,143,159,175,191,207,223,239,255,495,511]⟩] (HAppend.hAppend [⟨3,5054301556533,0,29075809339198,[(2, 15514730438),(1, 15514730438)],[3,7,15,23,31,47,63,79,95,111,127,143,159,175,191,207,223,239,255,495,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,5054301556533,0,29075809339198,[(1, 15514730438)],[5,7,15,23,31,47,63,79,95,111,127,143,159,175,191,207,223,239,255,495,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,5046544191314,0,29052537243541,[(5, 23272095657),(3, 23272095657)],[7,15,23,31,47,63,79,95,111,127,143,159,175,191,207,223,239,255,495,511]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨6,5038786826095,0,32146507782665,[(7, 31029460876)],[15,31,47,63,79,95,111,127,143,159,175,191,207,223,239,255,495,511]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,1913786826095,0,16521507782665,[(7, 12531029460876)],[23,31,63,95,127,159,191,223,255,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨8,1906029460876,0,16482720956570,[(23, 38786826095),(15, 15663786826095)],[31,63,95,127,159,191,223,255,511]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨9,3156029460876,0,23982720956570,[(15, 9413786826095)],[47,63,111,127,175,191,239,255,495,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨10,23272095657,0,5186176765256,[(47, 18796544191314),(31, 11296544191314)],[63,127,191,255,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨11,5031029460876,0,37107720956570,[(15, 38786826095)],[79,95,111,127,207,223,239,255,495,511]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨12,1898272095657,0,18311176765256,[(79, 18796544191314),(31, 46544191314)],[95,127,223,255,511]⟩] (List.replicate 15 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨13,3148272095657,0,27061176765256,[(79, 11296544191314),(47, 46544191314)],[111,127,239,255,495,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨14,15514730438,0,5131875208723,[(111, 21929301556533),(95, 13179301556533),(63, 54301556533)],[127,255,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨15,10031029460876,0,77107720956570,[(15, -24961213173905)],[143,159,175,191,207,223,239,255,495,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨16,6898272095657,0,58311176765256,[(143, 18796544191314),(31, -29953455808686)],[159,191,223,255,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨17,8148272095657,0,67061176765256,[(143, 11296544191314),(47, -29953455808686)],[175,191,239,255,495,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨18,5015514730438,0,45131875208723,[(175, 21929301556533),(159, 13179301556533),(63, -34945698443467)],[191,255,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨19,10023272095657,0,81436176765256,[(143, 46544191314),(79, -29953455808686)],[207,223,239,255,495,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨20,6890514730438,0,60131875208723,[(207, 21929301556533),(159, 54301556533),(95, -34945698443467)],[223,255,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨21,8140514730438,0,68256875208723,[(207, 13179301556533),(175, 54301556533),(111, -34945698443467)],[239,255,495,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨22,5007757365219,0,45069816286971,[(239, 25062058921752),(223, 15062058921752),(191, 62058921752),(127, -39937941078248)],[255,511]⟩] (List.replicate 239 (default : Site)))) (HAppend.hAppend [⟨23,3132757365219,0,28194816286971,[(239, 40062058921752)],[495,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨24,0,0,0,[(495, 28194816286971),(255, 45069816286971)],[511]⟩]))))))).toArray,[3,5,7,15,23,31,47,63,79,95,111,127,143,159,175,191,207,223,239,255,495]⟩
def initial : Sparse.Cells := [(24, 108, 804940632682092),(23, 18, -279599921051796),(22, 90, -3479249605258980),(21, 18, -1000716981643332),(20, 24, -1206789308857776),(19, 6, -386398136553642),(18, 24, -931164308857776),(17, 6, -324523136553642),(16, 9, -446472204830463),(15, 3, -185838700850763),(14, 24, -196164308857776),(13, 6, -159523136553642),(12, 9, -191472204830463),(11, 3, -110838700850763),(10, 9, -95847204830463),(9, 3, -82713700850763),(8, 6, -137302401701526),(7, 3, -73455061329048),(6, 3, -110955061329048),(5, 3, -111048149711676),(4, 1, -37039321999549),(3, 2, -74078643999098),(2, 1, -37054836729987),(1, 1, -37054836729987),(0, 1, -37062594095206)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,22,[]⟩,⟨5,24,[]⟩,⟨7,25,[]⟩,⟨15,16,[]⟩]
def batchB004 : List Choice := [⟨23,22,[]⟩,⟨31,12,[]⟩,⟨47,6,[]⟩,⟨63,4,[]⟩,⟨79,4,[]⟩,⟨95,2,[]⟩,⟨111,2,[]⟩,⟨127,1,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨207,0,[]⟩,⟨223,0,[]⟩,⟨239,0,[]⟩,⟨255,0,[]⟩,⟨495,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB004)⟩
end NOTTKernel.R10265

namespace NOTTKernel.R10265
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10265

namespace NOTTKernel.R10265
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10265

namespace NOTTKernel.R10265
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10265

namespace NOTTKernel.R10265
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10265

namespace NOTTKernel.R10265
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10265

namespace NOTTKernel.R10265
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB004)
end NOTTKernel.R10265

namespace NOTTKernel.R10265
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,15,15,239],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10265
