import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R02174
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,2,15,15],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10003268290593,[],[[225044320069400000,0,1,2],[632735684256700000,0,2,3],[111133676580600000,0,5,6],[1237091971340000000,1,5],[1880877911120000000,1,6],[4668986560000000,1,0],[4668986560000000,1,1],[4668986560000000,1,2],[4668986560000000,1,3],[4668986560000000,1,4]]⟩
def wire : List Int := (([7,2,-5726356978493,21,0,0,0,314131481526,0,0,1,1,0,313664582870,0,1,0,466898656,2,1,1,313664582870,0,1,0,466898656,3,2,1,313197684214,0,2,2,933797312,1,933797312,5,2,1,313197684214,0,1,1,2251376998006,7,3,1,312730785558] ++ [0,2,5,1400695968,3,1400695968,9,2,1,313197684214,0,1,1,6328290639879,11,3,1,312730785558,0,2,9,1400695968,3,6328757538535,13,3,1,312730785558,0,2,9,2251843896662,5,1400695968,15,4,1,312263886902,0,3,13,1867594624,11,1867594624,7,1867594624,18,2]) ++ ([1,313197684214,0,1,2,933797312,19,3,1,312730785558,0,2,18,1400695968,3,1400695968,23,4,1,312263886902,0,2,19,1867594624,7,1867594624,27,4,1,312263886902,0,2,19,6329224437191,11,1867594624,31,5,1,311796988246,0,3,27,2334493280,23,2334493280,15,2334493280] ++ ([47,5,1,188554689768,0,1,15,618545985670,63,6,1,188087791112,0,2,47,2801391936,31,742255182804,79,5,1,124176095790,0,1,15,2051775721366,95,6,1,123709197134,0,2,79,2801391936,31,2239863512478,111,6,1,466898656,0,2,79,742255182804,47,1128526746672,127,7] ++ [1,0,0,3,111,3268290592,95,865964379938,63,1316614537784])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,47,63,79,95,111,127],21,127,-5726356978493,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,314131481526,0,1755010009494,[],[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,47,63,79,95,111,127]⟩] [⟨1,313664582870,0,1754543110838,[(0, 466898656)],[1,3,5,7,9,11,13,15,19,23,27,31,47,63,79,95,111,127]⟩]) (HAppend.hAppend [⟨2,313664582870,0,1754543110838,[(0, 466898656)],[2,3,7,11,15,18,19,23,27,31,47,63,79,95,111,127]⟩] [⟨3,313197684214,0,1753609313526,[(2, 933797312),(1, 933797312)],[3,7,11,15,19,23,27,31,47,63,79,95,111,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,313197684214,0,1753609313526,[(1, 2251376998006)],[5,7,13,15,23,31,47,63,79,95,111,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,312730785558,0,1752208617558,[(5, 1400695968),(3, 1400695968)],[7,15,23,31,47,63,79,95,111,127]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,313197684214,0,1753609313526,[(1, 6328290639879)],[9,11,13,15,27,31,47,63,79,95,111,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,312730785558,0,1752208617558,[(9, 1400695968),(3, 6328757538535)],[11,15,27,31,47,63,79,95,111,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨8,312730785558,0,1752208617558,[(9, 2251843896662),(5, 1400695968)],[13,15,31,47,63,79,95,111,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨9,312263886902,0,1750341022934,[(13, 1867594624),(11, 1867594624),(7, 1867594624)],[15,31,47,63,79,95,111,127]⟩] (HAppend.hAppend (List.replicate 2 (default : Site)) [⟨10,313197684214,0,2064472504460,[(2, 933797312)],[18,19,23,27,31,63,95,127]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨11,312730785558,0,2063071808492,[(18, 1400695968),(3, 1400695968)],[19,23,27,31,63,95,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨12,312263886902,0,2061204213868,[(19, 1867594624),(7, 1867594624)],[23,31,63,95,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,312263886902,0,2061204213868,[(19, 6329224437191),(11, 1867594624)],[27,31,63,95,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨14,311796988246,0,2058869720588,[(27, 2334493280),(23, 2334493280),(15, 2334493280)],[31,63,95,127]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨15,188554689768,0,1131795037264,[(15, 618545985670)],[47,63,111,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨16,188087791112,0,1316614537784,[(47, 2801391936),(31, 742255182804)],[63,127]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨17,124176095790,0,745523473396,[(15, 2051775721366)],[79,95,111,127]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,123709197134,0,865964379938,[(79, 2801391936),(31, 2239863512478)],[95,127]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨19,466898656,0,3268290592,[(79, 742255182804),(47, 1128526746672)],[111,127]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨20,0,0,0,[(111, 3268290592),(95, 865964379938),(63, 1316614537784)],[127]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,18,19,23,27,31,47,63,79,95,111]⟩
def initial : Sparse.Cells := [(20, 72, 39468655929004),(19, 16, 8903335165868),(18, 28, 5409411448248),(17, 8, 2701458807814),(16, 28, -36008593030800),(15, 8, -8764379077754),(14, 20, -42111728744614),(13, 6, 3634013103804),(12, 6, -32079684750904),(11, 3, -17170666759671),(10, 1, -5724956282525),(9, 8, -13712746963114),(8, 2, -618867929159),(7, 3, 1811403768030),(6, 1, 602400560042),(5, 3, -14920223558977),(4, 1, -3474513081831),(3, 2, -11449912565050),(2, 1, -5725890079837),(1, 1, -5725890079837),(0, 1, -5726356978493)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,90,[44,45,46,56,86]⟩]
def batchB001 : List Choice := [⟨3,34,[14]⟩,⟨5,39,[10,24,29,35]⟩]
def batchB003 : List Choice := [⟨7,50,[1,2,3,8,11,16,19,22,25,28,31,34,35,41,44,47,49]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨18,14,[10]⟩,⟨19,8,[]⟩,⟨23,14,[1,2,8,11]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩]
def batchB013 : List Choice := [⟨47,0,[]⟩,⟨63,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB003 batchB013))⟩
end NOTTKernel.R02174

namespace NOTTKernel.R02174
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R02174

namespace NOTTKernel.R02174
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R02174

namespace NOTTKernel.R02174
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R02174

namespace NOTTKernel.R02174
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02174

namespace NOTTKernel.R02174
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02174

namespace NOTTKernel.R02174
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02174

namespace NOTTKernel.R02174
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB013 : batchB013.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02174

namespace NOTTKernel.R02174
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB003 passB013))
end NOTTKernel.R02174

namespace NOTTKernel.R02174
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,2,15,15],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R02174
