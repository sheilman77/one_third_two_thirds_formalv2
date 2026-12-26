import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07476
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,5,5,3],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1260000000000,12602365245965880,[1,1,1,2,1,3,1,4,1,4,2,10,2,5,9,9,28],[[205798531972194000000,0,0,1],[413463592551240000000,0,1,2],[180402725243160000000,0,3,4],[305077055732820000000,0,4,5],[823048405288200000000,1,4],[2731993648057800000000,1,5],[29946628874830500000000,11,1],[3942076609800000000,1,0],[3942076609800000000,1,1],[3942076609800000000,1,2],[3942076609800000000,1,3],[1,33,1,1,29946628874830500000000],[1,34,1,1,1167918526118389500000000],[1,33,3,1,29946628874830500000000],[1,34,3,0,14973314437415250000000],[1,33,5,1,29946628874830500000000],[1,34,5,0,29946628874830500000000],[1,33,7,1,59893257749661000000000],[1,34,7,0,19964419249887000000000],[1,33,13,1,29946628874830500000000],[1,34,13,0,29946628874830500000000],[1,33,15,1,89839886624491500000000],[1,34,15,0,22459971656122875000000],[1,33,21,1,29946628874830500000000],[1,34,21,0,29946628874830500000000],[1,33,23,1,89839886624491500000000],[1,34,23,0,22459971656122875000000],[1,33,29,1,59893257749661000000000],[1,34,29,0,29946628874830500000000],[1,33,31,1,239573030998644000000000],[1,34,31,0,23957303099864400000000],[1,33,35,1,29946628874830500000000],[1,34,35,0,14973314437415250000000],[1,33,39,1,89839886624491500000000],[1,34,39,0,17967977324898300000000],[1,33,47,1,179679773248983000000000],[1,34,47,0,19964419249887000000000],[1,33,55,1,179679773248983000000000],[1,34,55,0,19964419249887000000000],[1,33,63,1,598932577496610000000000],[1,34,63,0,21390449196307500000000]]⟩
def wire : List Int := (([6,1,-4941917800217,17,0,0,0,283397647602,0,0,1,1,1,283084784379,-926919465174,1,0,312863223,2,1,1,283084784379,0,1,0,1633634545542,3,2,1,282771921156,11883582886,2,2,625726446,1,625726446,5,2,1,282771921156,23767165773,1,1,3282082810186,7,3,1,282459057933] ++ [15844777182,2,5,938589669,3,938589669,13,3,1,282459057933,23767165773,1,5,938589669,15,4,1,282146194710,17825374330,2,13,1251452892,7,1251452892,21,3,1,217450619149,23767165773,1,5,1627731566681,23,4,1,217137755926,17825374330,2,21,1251452892,7,1693052868688,29,4,1,217137755926,23767165773,2]) ++ ([21,1251452892,13,261285208028,31,5,1,216824892703,19013732618,3,29,1564316115,23,1564316115,15,326606510035,35,3,1,65947028453,11883582886,1,3,3071721152179,39,4,1,65634165230,14260299464,2,35,1251452892,7,3288546044882,47,5,1,65321302007,15844777182,2,39,1564316115,15,3505370937585,55,5,1,312863223] ++ [15844777182,2,39,1758374170695,23,1084124463515,63,6,1,0,16976546981,3,55,1877179338,47,391927812042,31,1300949356218]))
def view : Image := ⟨[0,1,2,3,5,7,13,15,21,23,29,31,35,39,47,55,63],17,63,-4941917800217,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,283397647602,0,1630684498483,[],[0,1,2,3,5,7,13,15,21,23,29,31,35,39,47,55,63]⟩] (HAppend.hAppend [⟨1,283084784379,-926919465174,1630371635260,[(0, 312863223)],[1,3,5,7,13,15,21,23,29,31,35,39,47,55,63]⟩] [⟨2,283084784379,0,1630371635260,[(0, 1633634545542)],[2,3,7,15,23,31,35,39,47,55,63]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,282771921156,11883582886,1629745908814,[(2, 625726446),(1, 625726446)],[3,7,15,23,31,35,39,47,55,63]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,282771921156,23767165773,1564737470030,[(1, 3282082810186)],[5,7,13,15,21,23,29,31,39,47,55,63]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨5,282459057933,15844777182,1628807319145,[(5, 938589669),(3, 938589669)],[7,15,23,31,39,47,55,63]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨6,282459057933,23767165773,1563798880361,[(5, 938589669)],[13,15,29,31,47,63]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨7,282146194710,17825374330,1627555866253,[(13, 1251452892),(7, 1251452892)],[15,31,47,63]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨8,217450619149,23767165773,1087253095745,[(5, 1627731566681)],[21,23,29,31,55,63]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨9,217137755926,17825374330,1086001642853,[(21, 1251452892),(7, 1693052868688)],[23,31,55,63]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨10,217137755926,23767165773,1302513672333,[(21, 1251452892),(13, 261285208028)],[29,31,63]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨11,216824892703,19013732618,1300949356218,[(29, 1564316115),(23, 1564316115),(15, 326606510035)],[31,63]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,65947028453,11883582886,394743581049,[(3, 3071721152179)],[35,39,47,55,63]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,65634165230,14260299464,393492128157,[(35, 1251452892),(7, 3288546044882)],[39,47,55,63]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,65321302007,15844777182,391927812042,[(39, 1564316115),(15, 3505370937585)],[47,63]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,312863223,15844777182,1877179338,[(39, 1758374170695),(23, 1084124463515)],[55,63]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,0,16976546981,0,[(55, 1877179338),(47, 391927812042),(31, 1300949356218)],[63]⟩])))))).toArray,[1,2,3,5,7,13,15,21,23,29,31,35,39,47,55]⟩
def initial : Sparse.Cells := [(16, 28, 6958648518072),(15, 9, 6271851613857),(14, 9, 470591012837),(13, 5, -2071094993247),(12, 2, -2081427268647),(11, 10, -16337532593234),(10, 2, -1380303104800),(9, 4, -4785422100429),(8, 1, -8023394354),(7, 4, -11487619324829),(6, 1, -1634816371366),(5, 3, -9857808765032),(4, 1, -1635754961035),(3, 2, -8224869573005),(2, 1, -3308283254675),(1, 1, -5868524402168),(0, 1, -4941917800217)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,71,[24,41,65]⟩]
def batchB001 : List Choice := [⟨2,73,[1,20,22,25,26,28,44,45,48,58,60,62,63,65,68,69]⟩]
def batchB002 : List Choice := [⟨3,53,[1,2,12,24,25,28,38,40,42,43,45,48,49]⟩,⟨5,4,[]⟩,⟨7,11,[10]⟩,⟨13,4,[]⟩,⟨15,3,[2]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨29,0,[]⟩,⟨31,1,[]⟩,⟨35,5,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB002))⟩
end NOTTKernel.R07476

namespace NOTTKernel.R07476
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07476

namespace NOTTKernel.R07476
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07476

namespace NOTTKernel.R07476
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07476

namespace NOTTKernel.R07476
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07476

namespace NOTTKernel.R07476
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07476

namespace NOTTKernel.R07476
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07476

namespace NOTTKernel.R07476
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB001 passB002))
end NOTTKernel.R07476

namespace NOTTKernel.R07476
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,5,5,3],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07476
