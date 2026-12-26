import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R11016
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,1,3,3,7,7,31,0],0)
def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1226858886861700000000000,[],[[58932133557274360660726200000,0,6,7],[3126952167986281966963690000,8,6,7],[257423386135700000,24,7,1214711769170000,9492800247880647],[15183897114625000000000000000,1,0],[15183897114625000000000000000,1,1],[15183897114625000000000000000,1,2],[15183897114625000000000000000,1,3],[15183897114625000000000000000,1,4],[15183897114625000000000000000,1,5],[15183897114625000000000000000,1,6],[15183897114625000000000000000,1,7]]⟩
def wire : List Int := (([8,0,-14196917209218,28,0,0,1,2674233861357,0,0,1,1,1,2661733861357,0,1,0,12500000000,3,2,1,2649233861357,0,1,1,25000000000,7,3,1,2636733861357,0,1,3,37500000000,11,3,1,2636733861357,0,1,3,37500000000,15,4,1,2624233861357,0,2] ++ ([11,50000000000,7,50000000000,23,4,1,2624233861357,0,1,7,50000000000,31,5,1,2611733861357,0,2,23,62500000000,15,62500000000,39,4,1,2624233861357,0,1,7,50000000000,47,5,1,2611733861357,0,2,39,62500000000,15,62500000000,55,5,1,2611733861357,0,2,39,62500000000] ++ [23,62500000000,63,6,1,2599233861357,0,3,55,75000000000,47,75000000000,31,75000000000,95,6,1,25000000000,0,1,31,15520403168142,127,7,1,12500000000,0,2,95,87500000000,63,18107137029499,128,1,1,2661733861357,0,1,0,4864032277286,129,2,1,2649233861357,0,2,128,25000000000])) ++ ([1,4876532277286,131,3,1,2636733861357,0,2,129,37500000000,3,4889032277286,135,4,1,2624233861357,0,2,131,50000000000,7,4901532277286,139,4,1,2624233861357,0,2,131,50000000000,11,4901532277286,143,5,1,2611733861357,0,3,139,62500000000,135,62500000000,15,4914032277286,151,5,1,2611733861357] ++ ([0,2,135,62500000000,23,4914032277286,159,6,1,2599233861357,0,3,151,75000000000,143,75000000000,31,4926532277286,167,5,1,2611733861357,0,2,135,62500000000,39,4914032277286,175,6,1,2599233861357,0,3,167,75000000000,143,75000000000,47,4926532277286,183,6,1,2599233861357,0,3,167,75000000000] ++ [151,75000000000,55,4926532277286,191,7,1,2586733861357,0,4,183,87500000000,175,87500000000,159,87500000000,63,4939032277286,223,7,1,12500000000,0,2,159,18107137029499,95,87500000000,255,8,1,0,0,3,223,100000000000,191,20693870890856,127,100000000000])))
def view : Image := ⟨[0,1,3,7,11,15,23,31,39,47,55,63,95,127,128,129,131,135,139,143,151,159,167,175,183,191,223,255],28,255,-14196917209218,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2674233861357,0,15895403168142,[],[0,1,3,7,11,15,23,31,39,47,55,63,95,127,128,129,131,135,139,143,151,159,167,175,183,191,223,255]⟩] (HAppend.hAppend [⟨1,2661733861357,0,15882903168142,[(0, 12500000000)],[1,3,7,11,15,23,31,39,47,55,63,95,127,129,131,135,139,143,151,159,167,175,183,191,223,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨2,2649233861357,0,15857903168142,[(1, 25000000000)],[3,7,11,15,23,31,39,47,55,63,95,127,131,135,139,143,151,159,167,175,183,191,223,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨3,2636733861357,0,15820403168142,[(3, 37500000000)],[7,15,23,31,39,47,55,63,95,127,135,143,151,159,167,175,183,191,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨4,2636733861357,0,15820403168142,[(3, 37500000000)],[11,15,31,47,63,95,127,139,143,159,175,191,223,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨5,2624233861357,0,15770403168142,[(11, 50000000000),(7, 50000000000)],[15,31,47,63,95,127,143,159,175,191,223,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨6,2624233861357,0,15770403168142,[(7, 50000000000)],[23,31,55,63,95,127,151,159,183,191,223,255]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,2611733861357,0,15707903168142,[(23, 62500000000),(15, 62500000000)],[31,63,95,127,159,191,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨8,2624233861357,0,18344637029499,[(7, 50000000000)],[39,47,55,63,127,167,175,183,191,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨9,2611733861357,0,18282137029499,[(39, 62500000000),(15, 62500000000)],[47,63,127,175,191,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨10,2611733861357,0,18282137029499,[(39, 62500000000),(23, 62500000000)],[55,63,127,183,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,2599233861357,0,18207137029499,[(55, 75000000000),(47, 75000000000),(31, 75000000000)],[63,127,191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨12,25000000000,0,187500000000,[(31, 15520403168142)],[95,127,223,255]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨13,12500000000,0,100000000000,[(95, 87500000000),(63, 18107137029499)],[127,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,2661733861357,0,18457137029499,[(0, 4864032277286)],[128,129,131,135,139,143,151,159,167,175,183,191,223,255]⟩] (HAppend.hAppend [⟨15,2649233861357,0,18432137029499,[(128, 25000000000),(1, 4876532277286)],[129,131,135,139,143,151,159,167,175,183,191,223,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨16,2636733861357,0,18394637029499,[(129, 37500000000),(3, 4889032277286)],[131,135,139,143,151,159,167,175,183,191,223,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨17,2624233861357,0,18344637029499,[(131, 50000000000),(7, 4901532277286)],[135,143,151,159,167,175,183,191,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨18,2624233861357,0,18344637029499,[(131, 50000000000),(11, 4901532277286)],[139,143,159,175,191,223,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨19,2611733861357,0,18282137029499,[(139, 62500000000),(135, 62500000000),(15, 4914032277286)],[143,159,175,191,223,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨20,2611733861357,0,18282137029499,[(135, 62500000000),(23, 4914032277286)],[151,159,183,191,223,255]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨21,2599233861357,0,18207137029499,[(151, 75000000000),(143, 75000000000),(31, 4926532277286)],[159,191,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨22,2611733861357,0,20856370890856,[(135, 62500000000),(39, 4914032277286)],[167,175,183,191,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨23,2599233861357,0,20781370890856,[(167, 75000000000),(143, 75000000000),(47, 4926532277286)],[175,191,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨24,2599233861357,0,20781370890856,[(167, 75000000000),(151, 75000000000),(55, 4926532277286)],[183,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨25,2586733861357,0,20693870890856,[(183, 87500000000),(175, 87500000000),(159, 87500000000),(63, 4939032277286)],[191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨26,12500000000,0,100000000000,[(159, 18107137029499),(95, 87500000000)],[223,255]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨27,0,0,0,[(223, 100000000000),(191, 20693870890856),(127, 100000000000)],[255]⟩]))))))).toArray,[0,1,3,7,11,15,23,31,39,47,55,63,95,127,128,129,131,135,139,143,151,159,167,175,183,191,223]⟩
def initial : Sparse.Cells := [(27, 88, 863724425771742),(26, 21, 167231995632978),(25, 56, -503741556188192),(24, 12, -108994619183184),(23, 18, -163491928774776),(22, 5, -45789424659660),(21, 18, -163491928774776),(20, 5, -45789424659660),(19, 10, -91578849319320),(18, 4, -36881539727728),(17, 4, -36881539727728),(16, 3, -27811154795796),(15, 2, -18615769863864),(14, 1, -9332884931932),(13, 11, 38177216439020),(12, 3, 4532957876772),(11, 8, -111475337673744),(10, 2, -28018834418436),(9, 3, -42028251627654),(8, 1, -14071917209218),(7, 3, -42028251627654),(6, 1, -14071917209218),(5, 2, -28143834418436),(4, 1, -14121917209218),(3, 1, -14121917209218),(2, 1, -14159417209218),(1, 1, -14184417209218),(0, 1, -14196917209218)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨0,0,[]⟩,⟨1,0,[]⟩,⟨3,0,[]⟩,⟨7,0,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨128,0,[]⟩,⟨129,0,[]⟩,⟨131,0,[]⟩,⟨135,0,[]⟩,⟨139,0,[]⟩,⟨143,0,[]⟩,⟨151,0,[]⟩,⟨159,0,[]⟩,⟨167,0,[]⟩,⟨175,0,[]⟩,⟨183,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R11016

namespace NOTTKernel.R11016
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R11016

namespace NOTTKernel.R11016
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R11016

namespace NOTTKernel.R11016
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R11016

namespace NOTTKernel.R11016
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R11016

namespace NOTTKernel.R11016
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R11016

namespace NOTTKernel.R11016
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,1,3,3,7,7,31,0],0) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R11016
