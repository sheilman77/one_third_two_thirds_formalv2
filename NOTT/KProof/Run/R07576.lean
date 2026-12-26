import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07576
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,3,15,1],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10002856960015,[],[[512478316052800000,0,3,4],[387546846812800000,0,4,5],[5029346439070000,7,5,6],[49681372743700000,6,6],[4081371450000000,1,0],[4081371450000000,1,1],[4081371450000000,1,2],[4081371450000000,1,3],[4081371450000000,1,4],[4081371450000000,1,5],[4081371450000000,1,6]]⟩
def wire : List Int := (([7,3,-7072405581671,22,0,0,0,499670687451,0,0,1,1,1,670470632701,0,1,0,-170799945250,2,1,1,499262550306,0,1,0,408137145,3,2,1,670062495556,0,2,2,-341599890500,1,816274290,5,2,1,670062495556,0,1,1,816274290,7,3,1,669654358411] ++ [0,2,5,1224411435,3,1224411435,15,4,1,669246221266,0,1,7,1632548580,19,3,1,669654358411,0,1,3,5126007571963,23,4,1,669246221266,0,2,19,1632548580,7,5126415709108,31,5,1,668838084121,0,2,23,2040685725,15,2040685725,47,5,1,40899034471,0,1]) ++ ([15,7017204402103,63,6,1,40490897326,0,2,47,2448822870,31,3770083120770,65,2,1,629979735375,0,1,1,80981794652,67,3,1,629571598230,0,2,65,1224411435,3,121472691978,69,3,1,629571598230,0,2,65,1224411435,5,121472691978,71,4,1,629163461085,0,3,69,1632548580] ++ ([67,1632548580,7,161963589304,79,5,1,628755323940,0,2,71,2040685725,15,202454486630,83,4,1,629163461085,0,2,67,5126415709108,19,161963589304,87,5,1,628755323940,0,3,83,2040685725,71,5126823846253,23,202454486630,95,6,1,628347186795,0,3,87,2448822870,79,2448822870,31,242945383956] ++ [111,6,1,408137145,0,2,79,7645551588898,47,242945383956,127,7,1,0,0,3,111,2856960015,95,4398430307565,63,283436281282])))
def view : Image := ⟨[0,1,2,3,5,7,15,19,23,31,47,63,65,67,69,71,79,83,87,95,111,127],22,127,-7072405581671,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,499670687451,0,3717225294437,[],[0,1,2,3,5,7,15,19,23,31,47,63,65,67,69,71,79,83,87,95,111,127]⟩] [⟨1,670470632701,0,4059233322082,[(0, -170799945250)],[1,3,5,7,15,19,23,31,47,63,65,67,69,71,79,83,87,95,111,127]⟩]) (HAppend.hAppend [⟨2,499262550306,0,3716817157292,[(0, 408137145)],[2,3,7,15,19,23,31,47,63,67,71,79,83,87,95,111,127]⟩] (HAppend.hAppend [⟨3,670062495556,0,4058417047792,[(2, -341599890500),(1, 816274290)],[3,7,15,19,23,31,47,63,67,71,79,83,87,95,111,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,670062495556,0,4058417047792,[(1, 816274290)],[5,7,15,23,31,47,63,69,71,79,87,95,111,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,669654358411,0,4057192636357,[(5, 1224411435),(3, 1224411435)],[7,15,23,31,47,63,71,79,87,95,111,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,669246221266,0,4055560087777,[(7, 1632548580)],[15,31,47,63,79,95,111,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,669654358411,0,4057192636357,[(3, 5126007571963)],[19,23,31,63,83,87,95,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨8,669246221266,0,4055560087777,[(19, 1632548580),(7, 5126415709108)],[23,31,63,87,95,127]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,668838084121,0,4053519402052,[(23, 2040685725),(15, 2040685725)],[31,63,95,127]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨10,40899034471,0,245802343971,[(15, 7017204402103)],[47,63,111,127]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨11,40490897326,0,283436281282,[(47, 2448822870),(31, 3770083120770)],[63,127]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨12,629979735375,0,4405776776175,[(1, 80981794652)],[65,67,69,71,79,83,87,95,111,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨13,629571598230,0,4404552364740,[(65, 1224411435),(3, 121472691978)],[67,71,79,83,87,95,111,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨14,629571598230,0,4404552364740,[(65, 1224411435),(5, 121472691978)],[69,71,79,87,95,111,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨15,629163461085,0,4402919816160,[(69, 1632548580),(67, 1632548580),(7, 161963589304)],[71,79,87,95,111,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,628755323940,0,4400879130435,[(71, 2040685725),(15, 202454486630)],[79,95,111,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨17,629163461085,0,4402919816160,[(67, 5126415709108),(19, 161963589304)],[83,87,95,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨18,628755323940,0,4400879130435,[(83, 2040685725),(71, 5126823846253),(23, 202454486630)],[87,95,127]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,628347186795,0,4398430307565,[(87, 2448822870),(79, 2448822870),(31, 242945383956)],[95,127]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨20,408137145,0,2856960015,[(79, 7645551588898),(47, 242945383956)],[111,127]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨21,0,0,0,[(111, 2856960015),(95, 4398430307565),(63, 283436281282)],[127]⟩]))))))).toArray,[1,2,3,5,7,15,19,23,31,47,63,65,67,69,71,79,83,87,95,111]⟩
def initial : Sparse.Cells := [(21, 62, 22200564417947),(20, 14, 5468990360066),(19, 37, -145708322237499),(18, 18, -36410538356958),(17, 5, -10274837662334),(16, 11, -78522721515746),(15, 8, -57256605501193),(14, 2, -14281915881487),(13, 3, -21574040524535),(12, 1, -7162223732269),(11, 11, -3459821618837),(10, 3, -838191753934),(9, 8, -32789641299673),(8, 5, -10916161825230),(7, 2, -4403971443731),(6, 3, -21889804960243),(5, 3, -21894702605983),(4, 1, -7242389252631),(3, 2, -14655986587657),(2, 1, -7071997444526),(1, 1, -7243205526921),(0, 1, -7072405581671)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,49,[]⟩,⟨2,29,[]⟩]
def batchB002 : List Choice := [⟨3,21,[]⟩,⟨5,21,[]⟩,⟨7,8,[]⟩,⟨15,5,[]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨65,18,[]⟩,⟨67,8,[]⟩]
def batchB013 : List Choice := [⟨69,8,[]⟩,⟨71,4,[]⟩,⟨79,1,[]⟩,⟨83,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB002 batchB013))⟩
end NOTTKernel.R07576

namespace NOTTKernel.R07576
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07576

namespace NOTTKernel.R07576
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07576

namespace NOTTKernel.R07576
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07576

namespace NOTTKernel.R07576
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07576

namespace NOTTKernel.R07576
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07576

namespace NOTTKernel.R07576
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB013 : batchB013.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07576

namespace NOTTKernel.R07576
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB002 passB013))
end NOTTKernel.R07576

namespace NOTTKernel.R07576
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,3,15,1],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07576
