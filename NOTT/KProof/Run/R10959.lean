import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10959
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,1,1,3,15,15,31,1],0)
def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1226858886861700000000000,[],[[37930712569331151770258800000,0,6,7],[4177023217383442411487060000,7,6,7],[343869494261800000,24,7,1214711769170000,9492800247880647],[15183897114625000000000000000,1,0],[15183897114625000000000000000,1,1],[15183897114625000000000000000,1,2],[15183897114625000000000000000,1,3],[15183897114625000000000000000,1,4],[15183897114625000000000000000,1,5],[15183897114625000000000000000,1,6],[15183897114625000000000000000,1,7]]⟩
def wire : List Int := (([8,0,-24490206579494,23,0,0,1,3538694942617,0,0,1,1,1,4380882570605,0,1,0,-842187627988,3,2,1,4368382570605,0,1,1,25000000000,5,2,1,4368382570605,0,1,1,25000000000,7,3,1,4355882570605,0,2,5,37500000000,3,37500000000,11,3,1,4355882570605] ++ [0,1,3,37500000000,15,4,1,4343382570605,0,2,11,50000000000,7,50000000000,31,5,1,4330882570605,0,1,15,62500000000,47,5,1,4330882570605,0,1,15,62500000000,63,6,1,4318382570605,0,2,47,75000000000,31,75000000000,95,6,1,25000000000,0,1,31,25835295423630]) ++ ([127,7,1,12500000000,0,2,95,87500000000,63,30141177994235,129,2,1,4368382570605,0,1,1,3147610114764,131,3,1,4355882570605,0,2,129,37500000000,3,3160110114764,133,3,1,4355882570605,0,2,129,37500000000,5,3160110114764,135,4,1,4343382570605,0,3,133,50000000000,131,50000000000] ++ ([7,3172610114764,139,4,1,4343382570605,0,2,131,50000000000,11,3172610114764,143,5,1,4330882570605,0,3,139,62500000000,135,62500000000,15,3185110114764,159,6,1,4318382570605,0,2,143,75000000000,31,3197610114764,175,6,1,4318382570605,0,2,143,75000000000,47,3197610114764,191,7,1,4305882570605] ++ [0,3,175,87500000000,159,87500000000,63,3210110114764,223,7,1,12500000000,0,2,159,30141177994235,95,87500000000,255,8,1,0,0,3,223,100000000000,191,34447060564840,127,100000000000])))
def view : Image := ⟨[0,1,3,5,7,11,15,31,47,63,95,127,129,131,133,135,139,143,159,175,191,223,255],23,255,-24490206579494,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3538694942617,0,25355607795642,[],[0,1,3,5,7,11,15,31,47,63,95,127,129,131,133,135,139,143,159,175,191,223,255]⟩] [⟨1,4380882570605,0,26197795423630,[(0, -842187627988)],[1,3,5,7,11,15,31,47,63,95,127,129,131,133,135,139,143,159,175,191,223,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨2,4368382570605,0,26172795423630,[(1, 25000000000)],[3,7,11,15,31,47,63,95,127,131,135,139,143,159,175,191,223,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨3,4368382570605,0,26172795423630,[(1, 25000000000)],[5,7,15,31,47,63,95,127,133,135,143,159,175,191,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,4355882570605,0,26135295423630,[(5, 37500000000),(3, 37500000000)],[7,15,31,47,63,95,127,135,143,159,175,191,223,255]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨5,4355882570605,0,26135295423630,[(3, 37500000000)],[11,15,31,47,63,95,127,139,143,159,175,191,223,255]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,4343382570605,0,26085295423630,[(11, 50000000000),(7, 50000000000)],[15,31,47,63,95,127,143,159,175,191,223,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨7,4330882570605,0,26022795423630,[(15, 62500000000)],[31,63,95,127,159,191,223,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨8,4330882570605,0,30316177994235,[(15, 62500000000)],[47,63,127,175,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨9,4318382570605,0,30241177994235,[(47, 75000000000),(31, 75000000000)],[63,127,191,255]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨10,25000000000,0,187500000000,[(31, 25835295423630)],[95,127,223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨11,12500000000,0,100000000000,[(95, 87500000000),(63, 30141177994235)],[127,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨12,4368382570605,0,30466177994235,[(1, 3147610114764)],[129,131,133,135,139,143,159,175,191,223,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨13,4355882570605,0,30428677994235,[(129, 37500000000),(3, 3160110114764)],[131,135,139,143,159,175,191,223,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨14,4355882570605,0,30428677994235,[(129, 37500000000),(5, 3160110114764)],[133,135,143,159,175,191,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨15,4343382570605,0,30378677994235,[(133, 50000000000),(131, 50000000000),(7, 3172610114764)],[135,143,159,175,191,223,255]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨16,4343382570605,0,30378677994235,[(131, 50000000000),(11, 3172610114764)],[139,143,159,175,191,223,255]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨17,4330882570605,0,30316177994235,[(139, 62500000000),(135, 62500000000),(15, 3185110114764)],[143,159,175,191,223,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨18,4318382570605,0,30241177994235,[(143, 75000000000),(31, 3197610114764)],[159,191,223,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨19,4318382570605,0,34534560564840,[(143, 75000000000),(47, 3197610114764)],[175,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨20,4305882570605,0,34447060564840,[(175, 87500000000),(159, 87500000000),(63, 3210110114764)],[191,255]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨21,12500000000,0,100000000000,[(159, 30141177994235),(95, 87500000000)],[223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨22,0,0,0,[(223, 100000000000),(191, 34447060564840),(127, 100000000000)],[255]⟩]))))))).toArray,[0,1,3,5,7,11,15,31,47,63,95,127,129,131,133,135,139,143,159,175,191,223]⟩
def initial : Sparse.Cells := [(22, 63, 613057971536553),(21, 18, 125017112171199),(20, 36, -787402227337848),(19, 15, -329396761390770),(18, 15, -329396761390770),(17, 12, -264417409112616),(16, 3, -66291852278154),(15, 6, -132583704556308),(14, 2, -44294568185436),(13, 2, -44294568185436),(12, 1, -22184784092718),(11, 9, 32648906368962),(10, 3, 2033703648444),(9, 6, -150494365244892),(8, 3, -75472182622446),(7, 3, -75472182622446),(6, 3, -75659682622446),(5, 1, -25269894207482),(4, 2, -50539788414964),(3, 1, -25307394207482),(2, 1, -25307394207482),(1, 1, -25332394207482),(0, 1, -24490206579494)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨0,0,[]⟩,⟨1,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨129,0,[]⟩,⟨131,0,[]⟩,⟨133,0,[]⟩,⟨135,0,[]⟩,⟨139,0,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10959

namespace NOTTKernel.R10959
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10959

namespace NOTTKernel.R10959
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10959

namespace NOTTKernel.R10959
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10959

namespace NOTTKernel.R10959
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10959

namespace NOTTKernel.R10959
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10959

namespace NOTTKernel.R10959
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,1,1,3,15,15,31,1],0) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10959
