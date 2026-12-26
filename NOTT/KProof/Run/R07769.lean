import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07769
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,15,63,95],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10021793302234,[],[[47503954371390000,7,5,6],[1246022903842000000000,5,6,8],[24960456286100000,26,7,20000,163707],[175218626664850000000,26,8,20,177],[24214780260000000,1,0],[24214780260000000,1,1],[24214780260000000,1,2],[24214780260000000,1,3],[24214780260000000,1,4],[24214780260000000,1,5],[24214780260000000,1,6],[24214780260000000,1,7],[24214780260000000,1,8]]⟩
def wire : List Int := (([9,1,-33655909509255,20,0,0,0,4025374961252,0,0,1,1,1,4022953483226,0,1,0,2421478026,2,1,1,4022953483226,0,1,0,2421478026,3,2,1,4020532005200,0,2,2,4842956052,1,4842956052,5,2,1,4020532005200,0,1,1,4842956052,7,3,1,4018110527174] ++ [0,2,5,7264434078,3,7264434078,15,4,1,6442422738891,0,1,7,-9697248846868,23,4,1,4015689049148,0,1,7,9685912104,31,5,1,6440001260865,0,2,23,-12121561058585,15,12107390130,47,5,1,508895037826,0,1,15,29667638505325,63,6,1,506473559800,0,2,47,14528868156]) ++ ([31,35601166206390,79,5,1,8698350890320,0,1,15,-11279640757145,95,6,1,8695929412294,0,2,79,14528868156,31,-13535568908574,111,6,1,2764823189255,0,2,79,35601166206390,47,-13535568908574,127,7,1,2762401711229,0,3,111,16950346182,95,41534693907455,63,-15791497060003,191,7,1,4842956052,0,1] ++ [63,3511414226236,255,8,1,2260771107481,0,2,191,-18047425211432,127,4013044829984,351,7,1,6435158304813,0,1,95,15825397752367,383,8,1,501630603748,0,2,351,47468221608520,127,18086168859848,511,9,1,0,0,2,383,4514675433732,255,20346939967329]))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,79,95,111,127,191,255,351,383,511],20,511,-33655909509255,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,4025374961252,0,25810376376902,[],[0,1,2,3,5,7,15,23,31,47,63,79,95,111,127,191,255,351,383,511]⟩] [⟨1,4022953483226,0,25807954898876,[(0, 2421478026)],[1,3,5,7,15,23,31,47,63,79,95,111,127,191,255,351,383,511]⟩]) (HAppend.hAppend [⟨2,4022953483226,0,25807954898876,[(0, 2421478026)],[2,3,7,15,23,31,47,63,79,95,111,127,191,255,351,383,511]⟩] [⟨3,4020532005200,0,25803111942824,[(2, 4842956052),(1, 4842956052)],[3,7,15,23,31,47,63,79,95,111,127,191,255,351,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,4020532005200,0,25803111942824,[(1, 4842956052)],[5,7,15,23,31,47,63,79,95,111,127,191,255,351,383,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,4018110527174,0,25795847508746,[(5, 7264434078),(3, 7264434078)],[7,15,23,31,47,63,79,95,111,127,191,255,351,383,511]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,6442422738891,0,35493096355614,[(7, -9697248846868)],[15,31,47,63,79,95,111,127,191,255,351,383,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨7,4015689049148,0,29290534129938,[(7, 9685912104)],[23,31,63,95,127,191,255,351,383,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨8,6440001260865,0,41412095188523,[(23, -12121561058585),(15, 12107390130)],[31,63,95,127,191,255,351,383,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨9,508895037826,0,5825457850289,[(15, 29667638505325)],[47,63,111,127,191,255,383,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨10,506473559800,0,5810928982133,[(47, 14528868156),(31, 35601166206390)],[63,127,191,255,383,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨11,8698350890320,0,58218960846152,[(15, -11279640757145)],[79,95,111,127,255,351,383,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,8695929412294,0,64135538201035,[(79, 14528868156),(31, -13535568908574)],[95,127,255,351,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨13,2764823189255,0,22617794639762,[(79, 35601166206390),(47, -13535568908574)],[111,127,255,383,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨14,2762401711229,0,22600844293580,[(111, 16950346182),(95, 41534693907455),(63, -15791497060003)],[127,255,383,511]⟩] (List.replicate 63 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,4842956052,0,2299514755897,[(63, 3511414226236)],[191,255,511]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨16,2260771107481,0,20346939967329,[(191, -18047425211432),(127, 4013044829984)],[255,511]⟩] (List.replicate 95 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,6435158304813,0,51982897042252,[(95, 15825397752367)],[351,383,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨18,501630603748,0,4514675433732,[(351, 47468221608520),(127, 18086168859848)],[383,511]⟩] (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨19,0,0,0,[(383, 4514675433732),(255, 20346939967329)],[511]⟩]))))))).toArray,[1,2,3,5,7,15,23,31,47,63,79,95,111,127,191,255,351,383]⟩
def initial : Sparse.Cells := [(19, 66, 155274794001096),(18, 33, -22299556439814),(17, 9, -369835391467260),(16, 33, -642858957794103),(15, 9, -62998994725245),(14, 24, -513746212085586),(13, 6, -138670991789814),(12, 9, -512263971238563),(11, 3, -163854810735336),(10, 9, -94601722761369),(9, 3, -41012972947926),(8, 6, -267239333656251),(7, 3, -100895084186985),(6, 3, -130015888463901),(5, 3, -100924141923297),(4, 1, -33648645075177),(3, 2, -67297290150354),(2, 1, -33653488031229),(1, 1, -33653488031229),(0, 1, -33655909509255)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,20,[]⟩,⟨2,19,[]⟩,⟨3,18,[]⟩,⟨5,18,[]⟩]
def batchB004 : List Choice := [⟨7,17,[]⟩,⟨15,15,[]⟩,⟨23,6,[]⟩,⟨31,5,[]⟩,⟨47,13,[]⟩,⟨63,4,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨191,1,[]⟩,⟨255,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB004)⟩
end NOTTKernel.R07769

namespace NOTTKernel.R07769
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07769

namespace NOTTKernel.R07769
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07769

namespace NOTTKernel.R07769
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07769

namespace NOTTKernel.R07769
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07769

namespace NOTTKernel.R07769
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07769

namespace NOTTKernel.R07769
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB004)
end NOTTKernel.R07769

namespace NOTTKernel.R07769
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,15,63,95],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07769
