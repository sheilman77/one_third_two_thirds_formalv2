import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10761
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,31,63,31,127],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10002052597258,[],[[570305479729900000,0,6,7],[374075560575100000,0,7,8],[1131374979800000,4,7,8],[2724379235760000000,32,8,200,1849,9245,3],[2280663620000000,1,0],[2280663620000000,1,1],[2280663620000000,1,2],[2280663620000000,1,3],[2280663620000000,1,4],[2280663620000000,1,5],[2280663620000000,1,6],[2280663620000000,1,7],[2280663620000000,1,8]]⟩
def wire : List Int := ([9,7,-8197431349685,15,0,0,0,546928444408,0,0,1,1,0,546700378046,0,1,0,228066362,2,1,0,546700378046,0,1,0,228066362,3,2,1,546472311684,0,2,2,456132724,1,456132724,5,2,1,546472311684,0,1,1,456132724,7,3,1,546244245322] ++ ([0,2,5,684199086,3,684199086,15,4,1,546016178960,0,1,7,912265448,31,5,1,546611753584,0,1,15,-2977873120,63,6,1,546383687222,0,1,31,1368398172,127,7,1,546979261846,0,1,63,-4169022368,159,6,1,534246296439,0,1,31,5777247540169,191,7] ++ [1,534018230077,0,2,159,1596464534,63,5789612997314,255,8,1,534613804701,0,2,191,-4764596992,127,98923657160,383,8,1,12365457145,0,1,127,8017666043359,511,9,1,0,0,2,383,111289114305,255,4811524242309]))
def view : Image := ⟨[0,1,2,3,5,7,15,31,63,127,159,191,255,383,511],15,511,-8197431349685,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,546928444408,0,4906950065773,[],[0,1,2,3,5,7,15,31,63,127,159,191,255,383,511]⟩] (HAppend.hAppend [⟨1,546700378046,0,4906721999411,[(0, 228066362)],[1,3,5,7,15,31,63,127,159,191,255,383,511]⟩] [⟨2,546700378046,0,4906721999411,[(0, 228066362)],[2,3,7,15,31,63,127,159,191,255,383,511]⟩])) (HAppend.hAppend [⟨3,546472311684,0,4906265866687,[(2, 456132724),(1, 456132724)],[3,7,15,31,63,127,159,191,255,383,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,546472311684,0,4906265866687,[(1, 456132724)],[5,7,15,31,63,127,159,191,255,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,546244245322,0,4905581667601,[(5, 684199086),(3, 684199086)],[7,15,31,63,127,159,191,255,383,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,546016178960,0,4904669402153,[(7, 912265448)],[15,31,63,127,159,191,255,383,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨7,546611753584,0,4907647275273,[(15, -2977873120)],[31,63,127,159,191,255,383,511]⟩] (List.replicate 31 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,546383687222,0,4906278877101,[(31, 1368398172)],[63,127,191,255,383,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨9,546979261846,0,4910447899469,[(63, -4169022368)],[127,255,383,511]⟩])) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨10,534246296439,0,4808356109851,[(31, 5777247540169)],[159,191,255,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨11,534018230077,0,4806759645317,[(159, 1596464534),(63, 5789612997314)],[191,255,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨12,534613804701,0,4811524242309,[(191, -4764596992),(127, 98923657160)],[255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨13,12365457145,0,111289114305,[(127, 8017666043359)],[383,511]⟩]) (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨14,0,0,0,[(383, 111289114305),(255, 4811524242309)],[511]⟩])))))).toArray,[3,5,7,15,31,63,127,159,191,255,383]⟩
def initial : Sparse.Cells := [(14, 12, 4273896788472),(13, 3, -549789420066),(12, 9, -38813899315158),(11, 6, -14479295154543),(10, 3, -7262643057048),(9, 3, -24602787550143),(8, 3, -24590280483039),(7, 3, -24594385677555),(6, 3, -24585452058195),(5, 3, -24588188854539),(4, 1, -8196747150599),(3, 2, -16393494301198),(2, 1, -8197203283323),(1, 1, -8197203283323),(0, 1, -8197431349685)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,71,[]⟩]
def batchB001 : List Choice := [⟨5,71,[]⟩]
def batchB002 : List Choice := [⟨7,44,[]⟩,⟨15,24,[]⟩,⟨31,10,[]⟩,⟨63,6,[]⟩,⟨127,3,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩]
def batchB010 : List Choice := [⟨383,5,[1,2,3,4]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 batchB010))⟩
end NOTTKernel.R10761

namespace NOTTKernel.R10761
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10761

namespace NOTTKernel.R10761
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10761

namespace NOTTKernel.R10761
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10761

namespace NOTTKernel.R10761
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10761

namespace NOTTKernel.R10761
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10761

namespace NOTTKernel.R10761
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10761

namespace NOTTKernel.R10761
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB010 : batchB010.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10761

namespace NOTTKernel.R10761
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 passB010))
end NOTTKernel.R10761

namespace NOTTKernel.R10761
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,31,63,31,127],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10761
