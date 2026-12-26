import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07983
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,31,15,127],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10070943689000,[],[[50000000000000000,7,5,6],[1750060000000000000000,5,6,7],[162497000000000000000,25,7,20,173],[88679611250000000,1,0],[88679611250000000,1,1],[88679611250000000,1,2],[88679611250000000,1,3],[88679611250000000,1,4],[88679611250000000,1,5],[88679611250000000,1,6],[88679611250000000,1,7]]⟩
def wire : List Int := ([8,1,-25820461027611,13,0,0,0,3320883689000,0,0,1,1,1,3312015727875,0,1,0,8867961125,2,1,1,3312015727875,0,1,0,8867961125,3,2,1,3303147766750,0,2,2,17735922250,1,17735922250,5,2,1,3303147766750,0,1,1,17735922250,7,3,1,3294279805625] ++ ([0,2,5,26603883375,3,26603883375,15,4,1,6278221844500,0,1,7,-11935768155500,31,5,1,6269353883375,0,1,15,44339805625,63,6,1,17735922250,0,1,31,37509707766750,79,5,1,7769233883375,0,1,15,-7455060194375,95,6,1,7760365922250,0,2,79,53207766750,31,-8946072233250] ++ [127,7,1,1508747961125,0,2,95,43761325727875,63,-10437084272125,255,8,1,0,0,1,127,12069983689000]))
def view : Image := ⟨[0,1,2,3,5,7,15,31,63,79,95,127,255],13,255,-25820461027611,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3320883689000,0,27304386600500,[],[0,1,2,3,5,7,15,31,63,79,95,127,255]⟩] [⟨1,3312015727875,0,27295518639375,[(0, 8867961125)],[1,3,5,7,15,31,63,79,95,127,255]⟩]) (HAppend.hAppend [⟨2,3312015727875,0,27295518639375,[(0, 8867961125)],[2,3,7,15,31,63,79,95,127,255]⟩] (HAppend.hAppend [⟨3,3303147766750,0,27277782717125,[(2, 17735922250),(1, 17735922250)],[3,7,15,31,63,79,95,127,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,3303147766750,0,27277782717125,[(1, 17735922250)],[5,7,15,31,63,79,95,127,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,3294279805625,0,27251178833750,[(5, 26603883375),(3, 26603883375)],[7,15,31,63,79,95,127,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨6,6278221844500,0,39186946989250,[(7, -11935768155500)],[15,31,63,79,95,127,255]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,6269353883375,0,39142607183625,[(15, 44339805625)],[31,63,95,127,255]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨8,17735922250,0,1632899416875,[(31, 37509707766750)],[63,127,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨9,7769233883375,0,55884517183625,[(15, -7455060194375)],[79,95,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨10,7760365922250,0,55831309416875,[(79, 53207766750),(31, -8946072233250)],[95,127,255]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨11,1508747961125,0,12069983689000,[(95, 43761325727875),(63, -10437084272125)],[127,255]⟩] (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨12,0,0,0,[(127, 12069983689000)],[255]⟩])))))).toArray,[1,2,3,5,7,15,31,63,79,95,127]⟩
def initial : Sparse.Cells := [(12, 9, 64310750156001),(11, 9, -44319103044999),(10, 6, -275128883063916),(9, 3, -135474244832208),(8, 3, -446921531958),(7, 3, -112976044832208),(6, 3, -113109064249083),(5, 3, -77301759782583),(4, 1, -25793857144236),(3, 2, -51587714288472),(2, 1, -25811593066486),(1, 1, -25811593066486),(0, 1, -25820461027611)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨63,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R07983

namespace NOTTKernel.R07983
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07983

namespace NOTTKernel.R07983
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07983

namespace NOTTKernel.R07983
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07983

namespace NOTTKernel.R07983
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07983

namespace NOTTKernel.R07983
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R07983

namespace NOTTKernel.R07983
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,31,15,127],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07983
