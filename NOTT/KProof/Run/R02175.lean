import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R02175
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,2,15,18],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10002345114346,[],[[213287373005200000,0,1,2],[369099880559700000,0,2,3],[394414906371800000,0,3,4],[274178343720000000,1,5],[2052305989320000000,1,6],[3350163350000000,1,0],[3350163350000000,1,1],[3350163350000000,1,2],[3350163350000000,1,3],[3350163350000000,1,4]]⟩
def wire : List Int := (([7,2,-5184415241864,23,0,0,0,234323514979,0,0,1,1,0,233988498644,0,1,0,335016335,2,1,1,233988498644,0,1,0,335016335,3,2,1,233653482309,0,2,2,670032670,1,670032670,5,2,1,233653482309,0,1,1,2133543762722,7,3,1,233318465974] ++ [0,2,5,1005049005,3,1005049005,9,2,1,233653482309,0,1,1,3691668838267,11,3,1,233318465974,0,2,9,1005049005,3,3692003854602,13,3,1,233318465974,0,2,9,2133878779057,5,1005049005,15,4,1,232983449639,0,3,13,1340065340,11,1340065340,7,1340065340,18,2]) ++ ([1,233653482309,0,1,2,3944819096388,19,3,1,233318465974,0,2,18,1005049005,3,3945154112723,23,4,1,232983449639,0,2,19,1340065340,7,3945489129058,27,4,1,232983449639,0,2,19,3692338870937,11,1340065340,31,5,1,232648433304,0,3,27,1675081675,23,1675081675,15,1675081675] ++ ([47,5,1,205565615267,0,1,15,137089171860,63,6,1,205230598932,0,2,47,2010098010,31,164507006232,82,3,1,28422883377,0,1,18,615691796796,83,4,1,28087867042,0,2,82,1340065340,19,820922395728,87,5,1,27752850707,0,2,83,1675081675,23,1026152994660,91,5] ++ [1,27752850707,0,2,83,3692673887272,27,1026152994660,95,6,1,27417834372,0,3,91,2010098010,87,2010098010,31,1231383593592,127,7,1,0,0,2,95,191924840604,63,1436614192524])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,47,63,82,83,87,91,95,127],23,127,-5184415241864,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,234323514979,0,1428333679221,[],[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,47,63,82,83,87,91,95,127]⟩] [⟨1,233988498644,0,1427998662886,[(0, 335016335)],[1,3,5,7,9,11,13,15,19,23,27,31,47,63,83,87,91,95,127]⟩]) (HAppend.hAppend [⟨2,233988498644,0,1427998662886,[(0, 335016335)],[2,3,7,11,15,18,19,23,27,31,47,63,82,83,87,91,95,127]⟩] (HAppend.hAppend [⟨3,233653482309,0,1427328630216,[(2, 670032670),(1, 670032670)],[3,7,11,15,19,23,27,31,47,63,83,87,91,95,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,233653482309,0,1427328630216,[(1, 2133543762722)],[5,7,13,15,23,31,47,63,87,95,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,233318465974,0,1426323581211,[(5, 1005049005),(3, 1005049005)],[7,15,23,31,47,63,87,95,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,233653482309,0,1222433047619,[(1, 3691668838267)],[9,11,13,15,27,31,47,63,91,95,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,233318465974,0,1221427998614,[(9, 1005049005),(3, 3692003854602)],[11,15,27,31,47,63,91,95,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,233318465974,0,1426323581211,[(9, 2133878779057),(5, 1005049005)],[13,15,31,47,63,95,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,232983449639,0,1424983515871,[(13, 1340065340),(11, 1340065340),(7, 1340065340)],[15,31,47,63,95,127]⟩] (List.replicate 2 (default : Site))) (HAppend.hAppend [⟨10,233653482309,0,812641882425,[(2, 3944819096388)],[18,19,23,27,31,63,82,83,87,91,95,127]⟩] (HAppend.hAppend [⟨11,233318465974,0,1016532416017,[(18, 1005049005),(3, 3945154112723)],[19,23,27,31,63,83,87,91,95,127]⟩] (List.replicate 3 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨12,232983449639,0,1220087933274,[(19, 1340065340),(7, 3945489129058)],[23,31,63,87,95,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨13,232983449639,0,1220087933274,[(19, 3692338870937),(11, 1340065340)],[27,31,63,91,95,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨14,232648433304,0,1423308434196,[(27, 1675081675),(23, 1675081675),(15, 1675081675)],[31,63,95,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨15,205565615267,0,1438624290534,[(15, 137089171860)],[47,63,127]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨16,205230598932,0,1436614192524,[(47, 2010098010),(31, 164507006232)],[63,127]⟩] (List.replicate 18 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨17,28422883377,0,196950085629,[(18, 615691796796)],[82,83,87,91,95,127]⟩] [⟨18,28087867042,0,195610020289,[(82, 1340065340),(19, 820922395728)],[83,87,91,95,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨19,27752850707,0,193934938614,[(83, 1675081675),(23, 1026152994660)],[87,95,127]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨20,27752850707,0,193934938614,[(83, 3692673887272),(27, 1026152994660)],[91,95,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨21,27417834372,0,191924840604,[(91, 2010098010),(87, 2010098010),(31, 1231383593592)],[95,127]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨22,0,0,0,[(95, 191924840604),(63, 1436614192524)],[127]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,18,19,23,27,31,47,63,82,83,87,91,95]⟩
def initial : Sparse.Cells := [(22, 68, 32335342506802),(21, 40, 22965096811078),(20, 10, 21945432750471),(19, 10, -999234384293),(18, 4, -1874230320229),(17, 1, -623569332345),(16, 28, -38531945319108),(15, 8, -19189190840688),(14, 20, -22648975387140),(13, 6, 2892049553652),(12, 6, -5288622358724),(11, 3, -3714768240408),(10, 1, -1239261129141),(9, 8, -20285904215568),(8, 2, -2408064022007),(7, 3, -4474219014771),(6, 1, -1492411387262),(5, 3, -13414341701510),(4, 1, -3050536462807),(3, 2, -10366820385718),(2, 1, -5184080225529),(1, 1, -5184080225529),(0, 1, -5184415241864)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,70,[]⟩]
def batchB001 : List Choice := [⟨3,36,[]⟩,⟨5,23,[]⟩,⟨7,20,[17]⟩,⟨9,5,[]⟩,⟨11,3,[]⟩,⟨13,3,[]⟩]
def batchB007 : List Choice := [⟨15,4,[]⟩,⟨18,9,[]⟩,⟨19,4,[]⟩,⟨23,0,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨47,1,[]⟩,⟨63,0,[]⟩,⟨82,13,[]⟩,⟨83,3,[]⟩,⟨87,0,[]⟩,⟨91,0,[]⟩,⟨95,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB007))⟩
end NOTTKernel.R02175

namespace NOTTKernel.R02175
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R02175

namespace NOTTKernel.R02175
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R02175

namespace NOTTKernel.R02175
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R02175

namespace NOTTKernel.R02175
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02175

namespace NOTTKernel.R02175
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02175

namespace NOTTKernel.R02175
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB007 : batchB007.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02175

namespace NOTTKernel.R02175
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB001 passB007))
end NOTTKernel.R02175

namespace NOTTKernel.R02175
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,2,15,18],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R02175
