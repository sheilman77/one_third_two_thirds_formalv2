import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07386
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,11,1],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10006904081410,[],[[344131939086500000,0,2,3],[600861770468400000,0,4,5],[104469857340000,7,4,5],[53961591871700000,6,5],[11506802350000000,1,0],[11506802350000000,1,1],[11506802350000000,1,2],[11506802350000000,1,3],[11506802350000000,1,4],[11506802350000000,1,5]]⟩
def wire : List Int := (([6,3,-7454236024788,18,0,0,0,546520000126,0,0,1,1,1,598150198636,0,1,0,-51630198510,2,1,1,545369319891,0,1,0,1150680235,3,2,1,596999518401,0,2,2,-103260397020,1,2301360470,5,2,1,596999518401,0,1,1,2301360470,7,3,1,595848838166] ++ [0,2,5,3452040705,3,3452040705,11,3,1,595848838166,0,1,3,3444771431570,15,4,1,594698157931,0,2,11,4602720940,7,4602720940,27,4,1,581654573893,0,1,11,56777057092,31,5,1,580503893658,0,2,27,5753401175,15,70971321365,33,2,1,17646304978,0,1]) ++ ([1,7169625492000,35,3,1,16495624743,0,2,33,3452040705,3,7750129385658,37,3,1,16495624743,0,2,33,3452040705,5,7750129385658,39,4,1,15344944508,0,3,37,4602720940,35,4602720940,7,8330633279316,43,4,1,15344944508,0,2,35,3445922111805,11,8330633279316,47,5,1,14194264273] ++ [0,3,43,5753401175,39,5753401175,15,8911137172974,59,5,1,1150680235,0,2,43,70971321365,27,2902519468290,63,6,1,0,0,3,59,6904081410,47,85165585638,31,3483023361948]))
def view : Image := ⟨[0,1,2,3,5,7,11,15,27,31,33,35,37,39,43,47,59,63],18,63,-7454236024788,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,546520000126,0,3459939728173,[],[0,1,2,3,5,7,11,15,27,31,33,35,37,39,43,47,59,63]⟩] [⟨1,598150198636,0,3564350805428,[(0, -51630198510)],[1,3,5,7,11,15,27,31,33,35,37,39,43,47,59,63]⟩]) (HAppend.hAppend [⟨2,545369319891,0,3458789047938,[(0, 1150680235)],[2,3,7,11,15,27,31,35,39,43,47,59,63]⟩] [⟨3,596999518401,0,3562049444958,[(2, -103260397020),(1, 2301360470)],[3,7,11,15,27,31,35,39,43,47,59,63]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,596999518401,0,3562049444958,[(1, 2301360470)],[5,7,15,31,37,39,47,63]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,595848838166,0,3558597404253,[(5, 3452040705),(3, 3452040705)],[7,15,31,39,47,63]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,595848838166,0,2966200606792,[(3, 3444771431570)],[11,15,27,31,43,47,59,63]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,594698157931,0,3553994683313,[(11, 4602720940),(7, 4602720940)],[15,31,47,63]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 11 (default : Site)) [⟨8,581654573893,0,2909423549700,[(11, 56777057092)],[27,31,59,63]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨9,580503893658,0,3483023361948,[(27, 5753401175),(15, 70971321365)],[31,63]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨10,17646304978,0,98973748458,[(1, 7169625492000)],[33,35,37,39,43,47,59,63]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨11,16495624743,0,95521707753,[(33, 3452040705),(3, 7750129385658)],[35,39,43,47,59,63]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨12,16495624743,0,95521707753,[(33, 3452040705),(5, 7750129385658)],[37,39,47,63]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨13,15344944508,0,90918986813,[(37, 4602720940),(35, 4602720940),(7, 8330633279316)],[39,47,63]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨14,15344944508,0,77875402775,[(35, 3445922111805),(11, 8330633279316)],[43,47,59,63]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨15,14194264273,0,85165585638,[(43, 5753401175),(39, 5753401175),(15, 8911137172974)],[47,63]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 11 (default : Site)) [⟨16,1150680235,0,6904081410,[(43, 70971321365),(27, 2902519468290)],[59,63]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨17,0,0,0,[(59, 6904081410),(47, 85165585638),(31, 3483023361948)],[63]⟩])))))).toArray,[1,2,3,5,7,11,15,27,31,33,35,37,39,43,47,59]⟩
def initial : Sparse.Cells := [(17, 32, 39960216124520),(16, 7, 17039306545436),(15, 18, 35349360633671),(14, 5, 18936224629108),(13, 8, 2483129406093),(12, 2, -86224167763),(11, 3, 107559476322),(10, 1, -336240731298),(9, 7, -38390923699577),(8, 2, -8056813627077),(7, 5, -30700473481675),(6, 2, -8170367741261),(5, 3, -22553119345114),(4, 1, -7503564862828),(3, 2, -15059910604401),(2, 1, -7453085344553),(1, 1, -7505866223298),(0, 1, -7454236024788)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,55,[17,18,26,28,31,36,37,39,45,46,53,54]⟩,⟨2,31,[16,22,29,30]⟩]
def batchB002 : List Choice := [⟨3,23,[8,14,21,22]⟩,⟨5,54,[1,2,13,14,16,22,23,28,29,30,32,33,36,37,42,43,44,46,48,49,51,52,53]⟩]
def batchB004 : List Choice := [⟨7,22,[1,2,5,6,11,12,14,16,17,19,20,21]⟩,⟨11,5,[4]⟩,⟨15,6,[4,5]⟩,⟨27,3,[2]⟩,⟨31,3,[1,2]⟩,⟨33,9,[]⟩,⟨35,0,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨59,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB002 batchB004))⟩
end NOTTKernel.R07386

namespace NOTTKernel.R07386
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07386

namespace NOTTKernel.R07386
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07386

namespace NOTTKernel.R07386
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07386

namespace NOTTKernel.R07386
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07386

namespace NOTTKernel.R07386
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07386

namespace NOTTKernel.R07386
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07386

namespace NOTTKernel.R07386
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB002 passB004))
end NOTTKernel.R07386

namespace NOTTKernel.R07386
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,11,1],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07386
