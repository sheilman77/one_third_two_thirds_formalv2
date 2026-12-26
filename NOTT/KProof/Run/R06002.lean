import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06002
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,23,31,13,415],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10073750054480,[],[[25000000000000000,7,7,8],[2500000000000000000000,5,8,9],[2500000000000000,12,5,8],[2500000000000000000,27,10450],[73750054480000000,1,0],[73750054480000000,1,1],[73750054480000000,1,2],[73750054480000000,1,3],[73750054480000000,1,4],[73750054480000000,1,5],[73750054480000000,1,6],[73750054480000000,1,7],[73750054480000000,1,8],[73750054480000000,1,9]]⟩
def wire : List Int := ((([10,6,-20159800383807,39,0,0,0,2573750054480,-15000000000000,0,1,1,0,2566375049032,-15000000000000,1,0,7375005448,2,1,1,2566375049032,0,1,0,7375005448,3,2,1,2559000043584,0,2,2,14750010896,1,14750010896,5,2,1,2559000043584,-15000000000000,1,1,14750010896,7,3,1,2551625038136] ++ [0,2,5,22125016344,3,22125016344,9,2,1,2559000043584,-15000000000000,1,1,14750010896,11,3,1,2551625038136,0,2,9,22125016344,3,22125016344,13,3,1,5673000038136,-15000000000000,2,9,-9341999983656,5,-9341999983656,15,4,1,5665625032688,0,3,13,29500021792,11,-12455999978208,7,-12455999978208,23,4]) ++ ([1,2544250032688,0,1,7,29500021792,31,5,1,5658250027240,0,2,23,-15569999972760,15,36875027240,39,4,1,44250032688,0,1,7,10029500021792,47,5,1,3158250027240,0,2,39,-15569999972760,15,12536875027240,55,5,1,36875027240,0,2,39,36875027240,23,12536875027240,63,6,1,3150875021792] ++ [0,3,55,-18683999967312,47,44250032688,31,15044250032688,87,5,1,2536875027240,0,1,23,36875027240,95,6,1,5650875021792,0,2,87,-18683999967312,31,44250032688,119,6,1,29500021792,0,2,87,15044250032688,55,44250032688,127,7,1,3143500016344,0,3,119,-21797999961864,95,17551625038136,63,51625038136])) ++ (([159,6,1,2529500021792,0,1,31,18772500032688,191,7,1,22125016344,0,2,159,17551625038136,63,21901250038136,223,7,1,2522125016344,0,2,159,51625038136,95,21901250038136,255,8,1,14750010896,0,3,223,20059000043584,191,59000043584,127,25030000043584,269,4,1,5665625032688,-15000000000000,1,13,29500021792] ++ [271,5,1,5658250027240,0,2,269,36875027240,15,36875027240,287,6,1,5650875021792,0,2,271,44250032688,31,44250032688,303,6,1,3150875021792,0,2,271,15044250032688,47,44250032688,319,7,1,3143500016344,0,3,303,51625038136,287,17551625038136,63,51625038136,351,7,1,5643500016344,0,2]) ++ ([287,51625038136,95,51625038136,383,8,1,3136125010896,0,3,351,20059000043584,319,59000043584,127,59000043584,415,7,1,2522125016344,0,2,287,21901250038136,159,51625038136,447,8,1,14750010896,0,3,415,20059000043584,319,25030000043584,191,59000043584,479,8,1,2514750010896,0,3,415,59000043584,351,25030000043584] ++ ([223,59000043584,511,9,1,7375005448,0,4,479,22566375049032,447,66375049032,383,28158750049032,255,66375049032,927,8,1,2514750010896,0,1,415,59000043584,959,9,1,7375005448,0,2,927,22566375049032,447,66375049032,991,9,1,2507375005448,0,2,927,66375049032,479,66375049032,1023,10,1,0] ++ [0,3,991,25073750054480,959,73750054480,511,73750054480]))))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,159,191,223,255,269,271,287,303,319,351,383,415,447,479,511,927,959,991,1023],39,1023,-20159800383807,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2573750054480,-15000000000000,13527000299640,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,159,191,223,255,269,271,287,303,319,351,383,415,447,479,511,927,959,991,1023]⟩] [⟨1,2566375049032,-15000000000000,13519625294192,[(0, 7375005448)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,159,191,223,255,269,271,287,303,319,351,383,415,447,479,511,927,959,991,1023]⟩]) (HAppend.hAppend [⟨2,2566375049032,0,13519625294192,[(0, 7375005448)],[2,3,7,11,15,23,31,39,47,55,63,87,95,119,127,159,191,223,255,271,287,303,319,351,383,415,447,479,511,927,959,991,1023]⟩] [⟨3,2559000043584,0,13504875283296,[(2, 14750010896),(1, 14750010896)],[3,7,11,15,23,31,39,47,55,63,87,95,119,127,159,191,223,255,271,287,303,319,351,383,415,447,479,511,927,959,991,1023]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2559000043584,-15000000000000,13504875283296,[(1, 14750010896)],[5,7,13,15,23,31,39,47,55,63,87,95,119,127,159,191,223,255,269,271,287,303,319,351,383,415,447,479,511,927,959,991,1023]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,2551625038136,0,13482750266952,[(5, 22125016344),(3, 22125016344)],[7,15,23,31,39,47,55,63,87,95,119,127,159,191,223,255,271,287,303,319,351,383,415,447,479,511,927,959,991,1023]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,2559000043584,-15000000000000,22247625283296,[(1, 14750010896)],[9,11,13,15,31,47,63,95,127,159,191,223,255,269,271,287,303,319,351,383,415,447,479,511,927,959,991,1023]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,2551625038136,0,22225500266952,[(9, 22125016344),(3, 22125016344)],[11,15,31,47,63,95,127,159,191,223,255,271,287,303,319,351,383,415,447,479,511,927,959,991,1023]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨8,5673000038136,-15000000000000,34711000266952,[(9, -9341999983656),(5, -9341999983656)],[13,15,31,47,63,95,127,159,191,223,255,269,271,287,303,319,351,383,415,447,479,511,927,959,991,1023]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨9,5665625032688,0,34681500245160,[(13, 29500021792),(11, -12455999978208),(7, -12455999978208)],[15,31,47,63,95,127,159,191,223,255,271,287,303,319,351,383,415,447,479,511,927,959,991,1023]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,2544250032688,0,15953250245160,[(7, 29500021792)],[23,31,55,63,87,95,119,127,159,191,223,255,287,319,351,383,415,447,479,511,927,959,991,1023]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,5658250027240,0,36523250217920,[(23, -15569999972760),(15, 36875027240)],[31,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511,927,959,991,1023]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨12,44250032688,0,3453250245160,[(7, 10029500021792)],[39,47,55,63,119,127,191,255,303,319,383,447,511,959,1023]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,3158250027240,0,22144625217920,[(39, -15569999972760),(15, 12536875027240)],[47,63,127,191,255,303,319,383,447,511,959,1023]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨14,36875027240,0,3416375217920,[(39, 36875027240),(23, 12536875027240)],[55,63,119,127,191,255,319,383,447,511,959,1023]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,3150875021792,0,22100375185232,[(55, -18683999967312),(47, 44250032688),(31, 15044250032688)],[63,127,191,255,319,383,447,511,959,1023]⟩] (List.replicate 23 (default : Site))) (HAppend.hAppend [⟨16,2536875027240,0,18416375217920,[(23, 36875027240)],[87,95,119,127,223,255,351,383,479,511,991,1023]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨17,5650875021792,0,42100375185232,[(87, -18683999967312),(31, 44250032688)],[95,127,223,255,351,383,479,511,991,1023]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨18,29500021792,0,3372125185232,[(87, 15044250032688),(55, 44250032688)],[119,127,255,383,511,1023]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨19,3143500016344,0,25170125147096,[(119, -21797999961864),(95, 17551625038136),(63, 51625038136)],[127,255,383,511,1023]⟩] (List.replicate 31 (default : Site)))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,2529500021792,0,17750750185232,[(31, 18772500032688)],[159,191,223,255,415,447,479,511,927,959,991,1023]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨21,22125016344,0,199125147096,[(159, 17551625038136),(63, 21901250038136)],[191,255,447,511,959,1023]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨22,2522125016344,0,20199125147096,[(159, 51625038136),(95, 21901250038136)],[223,255,479,511,991,1023]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨23,14750010896,0,140125103512,[(223, 20059000043584),(191, 59000043584),(127, 25030000043584)],[255,511,1023]⟩] (HAppend.hAppend (List.replicate 13 (default : Site)) [⟨24,5665625032688,-15000000000000,40302875245160,[(13, 29500021792)],[269,271,287,303,319,351,383,415,447,479,511,927,959,991,1023]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨25,5658250027240,0,40266000217920,[(269, 36875027240),(15, 36875027240)],[271,287,303,319,351,383,415,447,479,511,927,959,991,1023]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨26,5650875021792,0,42100375185232,[(271, 44250032688),(31, 44250032688)],[287,319,351,383,415,447,479,511,927,959,991,1023]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨27,3150875021792,0,25221750185232,[(271, 15044250032688),(47, 44250032688)],[303,319,383,447,511,959,1023]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨28,3143500016344,0,25170125147096,[(303, 51625038136),(287, 17551625038136),(63, 51625038136)],[319,383,447,511,959,1023]⟩] (List.replicate 31 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨29,5643500016344,0,47670125147096,[(287, 51625038136),(95, 51625038136)],[351,383,479,511,991,1023]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨30,3136125010896,0,28232500103512,[(351, 20059000043584),(319, 59000043584),(127, 59000043584)],[383,511,1023]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨31,2522125016344,0,20199125147096,[(287, 21901250038136),(159, 51625038136)],[415,447,479,511,927,959,991,1023]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨32,14750010896,0,140125103512,[(415, 20059000043584),(319, 25030000043584),(191, 59000043584)],[447,511,959,1023]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨33,2514750010896,0,22640125103512,[(415, 59000043584),(351, 25030000043584),(223, 59000043584)],[479,511,991,1023]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨34,7375005448,0,73750054480,[(479, 22566375049032),(447, 66375049032),(383, 28158750049032),(255, 66375049032)],[511,1023]⟩]) (HAppend.hAppend (List.replicate 415 (default : Site)) (HAppend.hAppend [⟨35,2514750010896,0,22640125103512,[(415, 59000043584)],[927,959,991,1023]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨36,7375005448,0,73750054480,[(927, 22566375049032),(447, 66375049032)],[959,1023]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨37,2507375005448,0,25073750054480,[(927, 66375049032),(479, 66375049032)],[991,1023]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨38,0,0,0,[(991, 25073750054480),(959, 73750054480),(511, 73750054480)],[1023]⟩])))))))).toArray,[2,3,5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,159,191,223,255,269,271,287,303,319,351,383,415,447,479,511,927,959,991]⟩
def initial : Sparse.Cells := [(38, 801, 6969156382582233),(37, 124, -1316239467192228),(36, 173, 1170947326014069),(35, 32, -365057981005728),(34, 504, 3955374730121912),(33, 92, -959411992266468),(32, 141, 804522423537261),(31, 32, -366945982400416),(30, 156, -2808531329277924),(29, 35, -1147843508094205),(28, 70, -1285687016188410),(27, 21, -392934805657379),(26, 21, -672934805657379),(25, 10, -312861253020870),(24, 2, -88900350658654),(23, 115, 432932103416915),(22, 25, -324035505781575),(21, 39, 60866415980743),(20, 11, -154505302963389),(19, 51, -1084204811794413),(18, 9, -67544327424591),(17, 14, -476715578771586),(16, 3, -60147525906261),(15, 28, -590931157543172),(14, 6, -52795051812522),(13, 11, -231002803322957),(12, 3, -30258150987981),(11, 11, -361002803322957),(10, 3, -60258150987981),(9, 8, -254329652634616),(8, 2, -88959350702238),(7, 3, -60346651053357),(6, 1, -35137675367463),(5, 3, -60346651053357),(4, 1, -35137675367463),(3, 2, -40275350734926),(2, 1, -20152425378359),(1, 1, -35152425378359),(0, 1, -35159800383807)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,73,[]⟩]
def batchB001 : List Choice := [⟨3,54,[]⟩]
def batchB002 : List Choice := [⟨5,94,[]⟩]
def batchB003 : List Choice := [⟨7,36,[]⟩,⟨9,2,[]⟩,⟨11,0,[]⟩,⟨13,1,[]⟩,⟨15,0,[]⟩,⟨23,10,[]⟩,⟨31,0,[]⟩,⟨39,13,[]⟩,⟨47,0,[]⟩,⟨55,4,[]⟩,⟨63,0,[]⟩,⟨87,2,[]⟩,⟨95,0,[]⟩,⟨119,1,[]⟩,⟨127,0,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨269,0,[]⟩,⟨271,0,[]⟩,⟨287,0,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨415,0,[]⟩]
def batchB030 : List Choice := [⟨447,0,[]⟩,⟨479,0,[]⟩,⟨511,0,[]⟩,⟨927,0,[]⟩,⟨959,0,[]⟩,⟨991,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 (HAppend.hAppend batchB003 batchB030)))⟩
end NOTTKernel.R06002

namespace NOTTKernel.R06002
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06002

namespace NOTTKernel.R06002
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06002

namespace NOTTKernel.R06002
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06002

namespace NOTTKernel.R06002
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06002

namespace NOTTKernel.R06002
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06002

namespace NOTTKernel.R06002
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06002

namespace NOTTKernel.R06002
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06002

namespace NOTTKernel.R06002
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB030 : batchB030.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06002

namespace NOTTKernel.R06002
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 (Sparse.both passB003 passB030)))
end NOTTKernel.R06002

namespace NOTTKernel.R06002
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,23,31,13,415],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06002
