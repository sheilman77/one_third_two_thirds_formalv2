import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10826
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,1,0,3,3,15,23],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10003898074585,[],[[794663756800300000,0,1,2],[63126166680600000,0,3,4],[7110503825950000,8,1,2],[5685413219980000000,1,5],[1436227961930000000,1,6],[5568677980000000,1,0],[5568677980000000,1,1],[5568677980000000,1,2],[5568677980000000,1,3],[5568677980000000,1,4]]⟩
def wire : List Int := (([7,3,-7432783813777,17,0,0,0,714948457181,0,0,1,1,1,714391589383,0,1,0,556867798,3,2,1,2784338990,0,1,1,1423214500786,4,1,1,1425441971978,0,1,0,7236144053206,5,2,1,1424885104180,0,2,4,1113735596,1,6525650538409,7,3,1,713277853787] ++ [0,2,5,2134821751179,3,-2131480544391,11,3,1,2227471192,0,1,3,1670603394,15,4,1,712720985989,0,2,11,-2841974059188,7,2227471192,19,3,1,2227471192,0,1,3,632932270200,23,4,1,712720985989,0,2,19,-2841974059188,7,633489137998,27,4,1,1670603394,0,2]) ++ ([19,2227471192,11,2227471192,31,5,1,712164118191,0,3,27,-3552467573985,23,2784338990,15,2784338990,47,5,1,144179663991,0,1,15,2842706609990,63,6,1,143622796193,0,2,47,3341206788,31,3411247931988,87,5,1,569098189796,0,1,23,718113980965,95,6,1,568541321998,0,2] ++ [87,3341206788,31,861736777158,127,7,1,0,0,2,95,3979789253986,63,1005359573351]))
def view : Image := ⟨[0,1,3,4,5,7,11,15,19,23,27,31,47,63,87,95,127],17,127,-7432783813777,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,714948457181,0,2291809374524,[],[0,1,3,4,5,7,11,15,19,23,27,31,47,63,87,95,127]⟩] (HAppend.hAppend [⟨1,714391589383,0,2291252506726,[(0, 556867798)],[1,3,5,7,11,15,19,23,27,31,47,63,87,95,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨2,2784338990,0,868038005940,[(1, 1423214500786)],[3,7,11,15,19,23,27,31,47,63,87,95,127]⟩] [⟨3,1425441971978,0,5989570348096,[(0, 7236144053206)],[4,5,7,15,23,31,47,63,87,95,127]⟩]) (HAppend.hAppend [⟨4,1424885104180,0,5988456612500,[(4, 1113735596),(1, 6525650538409)],[5,7,15,23,31,47,63,87,95,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨5,713277853787,0,3853634861321,[(5, 2134821751179),(3, -2131480544391)],[7,15,23,31,47,63,87,95,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨6,2227471192,0,866367402546,[(3, 1670603394)],[11,15,27,31,47,63,95,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨7,712720985989,0,3851407390129,[(11, -2841974059188),(7, 2227471192)],[15,31,47,63,95,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨8,2227471192,0,866367402546,[(3, 632932270200)],[19,23,27,31,63,87,95,127]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨9,712720985989,0,4419391844329,[(19, -2841974059188),(7, 633489137998)],[23,31,63,87,95,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨10,1670603394,0,864139931354,[(19, 2227471192),(11, 2227471192)],[27,31,63,95,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨11,712164118191,0,4416607505339,[(27, -3552467573985),(23, 2784338990),(15, 2784338990)],[31,63,95,127]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,144179663991,0,1008700780139,[(15, 2842706609990)],[47,63,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨13,143622796193,0,1005359573351,[(47, 3341206788),(31, 3411247931988)],[63,127]⟩]) (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨14,569098189796,0,3983130460774,[(23, 718113980965)],[87,95,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,568541321998,0,3979789253986,[(87, 3341206788),(31, 861736777158)],[95,127]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨16,0,0,0,[(95, 3979789253986),(63, 1005359573351)],[127]⟩])))))).toArray,[1,3,4,5,7,11,15,19,23,27,31,47,63,87,95]⟩
def initial : Sparse.Cells := [(16, 28, 14550315229966),(15, 14, -43355101874964),(14, 4, -8418082816098),(13, 14, -11886666477788),(12, 4, -2444758967222),(11, 10, -43567751657598),(10, 2, -11378967074408),(9, 4, -11290538739958),(8, 1, -5376080174993),(7, 4, -13815585407182),(6, 1, -6007341841799),(5, 3, -4972951919771),(4, 2, -1102102432545),(3, 1, -196639760571),(2, 1, -6009012445193),(1, 1, -7432226945979),(0, 1, -7432783813777)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,65,[]⟩]
def batchB001 : List Choice := [⟨3,45,[]⟩,⟨4,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨11,13,[]⟩,⟨15,0,[]⟩,⟨19,10,[]⟩,⟨23,0,[]⟩,⟨27,4,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB001)⟩
end NOTTKernel.R10826

namespace NOTTKernel.R10826
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10826

namespace NOTTKernel.R10826
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10826

namespace NOTTKernel.R10826
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10826

namespace NOTTKernel.R10826
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10826

namespace NOTTKernel.R10826
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10826

namespace NOTTKernel.R10826
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB001)
end NOTTKernel.R10826

namespace NOTTKernel.R10826
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,1,0,3,3,15,23],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10826
