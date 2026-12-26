import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07617
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,5,15,31],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10004011128716,[],[[349926595441000000,0,1,2],[344662930761300000,0,3,4],[50901745632950000,2,1,2],[10180349126590000,7,3,4],[50901745632950000000,25,6,20,157],[5730183880000000,1,0],[5730183880000000,1,1],[5730183880000000,1,2],[5730183880000000,1,3],[5730183880000000,1,4],[5730183880000000,1,5],[5730183880000000,1,6]]⟩
def wire : List Int := ([7,1,-9315123737381,14,0,0,0,1022046041374,0,0,1,1,1,1021473022986,0,1,0,573018388,2,1,1,3438110327,0,1,0,1018607931047,3,2,1,2865091939,0,2,2,1146036776,1,2037215862094,5,2,1,2291967494799,0,1,1,958277010784,7,3,1,1273359563752] ++ ([0,2,5,3055823793141,3,-3811483415439,15,4,1,1719055164,0,1,7,5086562034352,21,3,1,3309429389070,0,1,5,394243624800,23,4,1,2290821458023,0,2,21,4074431724188,7,-623218269471,31,5,1,1019180949435,0,2,23,6358202542940,15,-5087309471355,47,5,1,1146036776,0,1] ++ [15,2865091940,63,6,1,1018607931047,0,2,47,-6104771365626,31,3438110328,95,6,1,573018388,0,1,31,6111647586282,127,7,1,0,0,2,95,4011128716,63,7130255517329]))
def view : Image := ⟨[0,1,2,3,5,7,15,21,23,31,47,63,95,127],14,127,-9315123737381,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1022046041374,0,3323181830379,[],[0,1,2,3,5,7,15,21,23,31,47,63,95,127]⟩] (HAppend.hAppend [⟨1,1021473022986,0,4340643724650,[(0, 573018388)],[1,3,5,7,15,21,23,31,47,63,95,127]⟩] [⟨2,3438110327,0,2304573899332,[(0, 1018607931047)],[2,3,7,15,23,31,47,63,95,127]⟩])) (HAppend.hAppend [⟨3,2865091939,0,2303427862556,[(2, 1146036776),(1, 2037215862094)],[3,7,15,23,31,47,63,95,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2291967494799,0,9170735071136,[(1, 958277010784)],[5,7,15,21,23,31,47,63,95,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,1273359563752,0,6114911277995,[(5, 3055823793141),(3, -3811483415439)],[7,15,23,31,47,63,95,127]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨6,1719055164,0,1028349243643,[(7, 5086562034352)],[15,31,47,63,95,127]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨7,3309429389070,0,16548292982126,[(5, 394243624800)],[21,23,31,63,95,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,2290821458023,0,12473861257938,[(21, 4074431724188),(7, -623218269471)],[23,31,63,95,127]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨9,1019180949435,0,6115658714998,[(23, 6358202542940),(15, -5087309471355)],[31,63,95,127]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨10,1146036776,0,1025484151703,[(15, 2865091940)],[47,63,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨11,1018607931047,0,7130255517329,[(47, -6104771365626),(31, 3438110328)],[63,127]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨12,573018388,0,4011128716,[(31, 6111647586282)],[95,127]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨13,0,0,0,[(95, 4011128716),(63, 7130255517329)],[127]⟩])))))).toArray,[1,2,3,5,7,15,21,23,31,47,63,95]⟩
def initial : Sparse.Cells := [(13, 17, 7956222756789),(12, 7, 5462605052285),(11, 10, -68837015369798),(10, 3, -13227839993527),(9, 7, -37318928051689),(8, 4, -34253374540037),(7, 1, -7962030083409),(6, 3, -13236435269347),(5, 3, -28496121372403),(4, 1, -8356273708209),(3, 2, -15572704626457),(2, 1, -8296515806334),(1, 1, -9314550718993),(0, 1, -9315123737381)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,46,[]⟩]
def batchB001 : List Choice := [⟨2,90,[]⟩]
def batchB002 : List Choice := [⟨3,32,[]⟩,⟨5,13,[]⟩,⟨7,10,[]⟩,⟨15,4,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,1,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB002))⟩
end NOTTKernel.R07617

namespace NOTTKernel.R07617
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07617

namespace NOTTKernel.R07617
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07617

namespace NOTTKernel.R07617
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07617

namespace NOTTKernel.R07617
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07617

namespace NOTTKernel.R07617
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07617

namespace NOTTKernel.R07617
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07617

namespace NOTTKernel.R07617
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB001 passB002))
end NOTTKernel.R07617

namespace NOTTKernel.R07617
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,5,15,31],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07617
