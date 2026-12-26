import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R03024
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,3,15,63],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10005209564843,[],[[350729055895300000,0,2,3],[93204787242300000,4,1,2],[27803307843120000,7,2,3],[1390165392156000000000,5,3,5],[13909096157050000000,1,6],[7442235490000000,1,0],[7442235490000000,1,1],[7442235490000000,1,2],[7442235490000000,1,3],[7442235490000000,1,4],[7442235490000000,1,5]]⟩
def wire : List Int := (([7,2,-11531348197132,17,0,0,0,1463228042110,0,0,1,1,0,3611553512271,0,1,0,-2148325470161,2,1,1,462582861026,0,1,0,1000645181084,3,2,1,2610908331187,0,2,2,-4296650940322,1,2001290362168,5,2,1,1003622075280,0,1,1,5215862873982,7,3,1,2976894196] ++ [0,2,5,3001935543252,3,7823794310973,9,2,1,3610809288722,0,1,1,3508779006051,11,3,1,2610164107638,0,2,9,3001935543252,3,3509523229600,13,3,1,1002877851731,0,2,9,7823794310973,5,2232670647,15,4,1,2232670647,0,3,13,4002580724336,11,10431725747964,7,2976894196,19,3]) ++ ([1,2610164107638,0,1,3,2232670647,23,4,1,2232670647,0,2,19,10431725747964,7,2976894196,27,4,1,2609419884089,0,2,19,3510267453149,11,2976894196,31,5,1,1488447098,0,3,27,13039657184955,23,3721117745,15,3721117745,47,5,1,1391653839254,0,1,15,-6947105843035,63,6] ++ [1,1390909615705,0,2,47,4465341294,31,-8336527011642,127,7,1,0,0,1,63,9736367309935]))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,19,23,27,31,47,63,127],17,127,-11531348197132,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1463228042110,0,5934326861969,[],[0,1,2,3,5,7,9,11,13,15,19,23,27,31,47,63,127]⟩] (HAppend.hAppend [⟨1,3611553512271,0,9624336727468,[(0, -2148325470161)],[1,3,5,7,9,11,13,15,19,23,27,31,47,63,127]⟩] [⟨2,462582861026,0,4933681680885,[(0, 1000645181084)],[2,3,7,11,15,19,23,27,31,47,63,127]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,2610908331187,0,9230332621207,[(2, -4296650940322),(1, 2001290362168)],[3,7,11,15,19,23,27,31,47,63,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,1003622075280,0,4408473853486,[(1, 5215862873982)],[5,7,13,15,23,31,47,63,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨5,2976894196,0,1406538310234,[(5, 3001935543252),(3, 7823794310973)],[7,15,23,31,47,63,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨6,3610809288722,0,13229936451347,[(1, 3508779006051)],[9,11,13,15,27,31,47,63,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨7,2610164107638,0,11835287164002,[(9, 3001935543252),(3, 3509523229600)],[11,15,27,31,47,63,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨8,1002877851731,0,5406142140374,[(9, 7823794310973),(5, 2232670647)],[13,15,31,47,63,127]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨9,2232670647,0,1403561416038,[(13, 4002580724336),(11, 10431725747964),(7, 2976894196)],[15,31,47,63,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨10,2610164107638,0,11835287164002,[(3, 2232670647)],[19,23,27,31,63,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨11,2232670647,0,1403561416038,[(19, 10431725747964),(7, 2976894196)],[23,31,63,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,2609419884089,0,14439497483248,[(19, 3510267453149),(11, 2976894196)],[27,31,63,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,1488447098,0,1399840298293,[(27, 13039657184955),(23, 3721117745),(15, 3721117745)],[31,63,127]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨14,1391653839254,0,9740832651229,[(15, -6947105843035)],[47,63,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨15,1390909615705,0,9736367309935,[(47, 4465341294),(31, -8336527011642)],[63,127]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨16,0,0,0,[(63, 9736367309935)],[127]⟩])))))).toArray,[2,3,5,7,9,11,13,15,19,23,27,31,47,63]⟩
def initial : Sparse.Cells := [(16, 26, 15767064592045),(15, 26, -237378485466265),(14, 8, -70051929651954),(13, 18, -17304792335107),(12, 5, -46127456251600),(11, 5, -21948913631293),(10, 2, -26501271920201),(9, 8, -14475082907674),(8, 2, -10808678472933),(7, 3, -26655649920285),(6, 1, -10170894661242),(5, 3, -16320023889608),(4, 1, -8463810793311),(3, 2, -26505737261495),(2, 1, -10530703016048),(1, 1, -13679673667293),(0, 1, -11531348197132)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,46,[]⟩,⟨3,18,[]⟩]
def batchB002 : List Choice := [⟨5,58,[]⟩,⟨7,20,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,4,[]⟩,⟨15,3,[]⟩,⟨19,4,[]⟩]
def batchB009 : List Choice := [⟨23,4,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB002 batchB009))⟩
end NOTTKernel.R03024

namespace NOTTKernel.R03024
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R03024

namespace NOTTKernel.R03024
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R03024

namespace NOTTKernel.R03024
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R03024

namespace NOTTKernel.R03024
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03024

namespace NOTTKernel.R03024
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03024

namespace NOTTKernel.R03024
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB009 : batchB009.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03024

namespace NOTTKernel.R03024
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB002 passB009))
end NOTTKernel.R03024

namespace NOTTKernel.R03024
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,3,15,63],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R03024
