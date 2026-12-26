import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R11019
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,1,3,3,7,7,31,3],0)
def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1226858886861578528823083,[],[[4977838152198620403758100000,0,6,7],[5824666938239461623927510000,7,6,7],[479510208600300000,24,7,1214711769170000,9492800247880647],[15183897114625000000000000000,1,0],[15183897114625000000000000000,1,1],[15183897114625000000000000000,1,2],[15183897114625000000000000000,1,3],[15183897114625000000000000000,1,4],[15183897114625000000000000000,1,5],[15183897114625000000000000000,1,6],[15183897114625000000000000000,1,7]]⟩
def wire : List Int := (([8,0,-33601844251886,26,0,0,1,4895102086002,0,0,1,1,1,4882602086002,0,1,0,12500000000,3,2,1,6061924709479,0,1,1,-2358645246954,7,3,1,6049424709479,0,1,3,37500000000,11,3,1,6049424709479,0,1,3,37500000000,15,4,1,6036924709479,0,2] ++ ([11,50000000000,7,50000000000,23,4,1,6036924709479,0,1,7,50000000000,31,5,1,6024424709479,0,2,23,62500000000,15,62500000000,39,4,1,6036924709479,0,1,7,50000000000,47,5,1,6024424709479,0,2,39,62500000000,15,62500000000,55,5,1,6024424709479,0,2,39,62500000000] ++ [23,62500000000,63,6,1,6011924709479,0,3,55,75000000000,47,75000000000,31,75000000000,95,6,1,25000000000,0,1,31,35996548256874,127,7,1,12500000000,0,2,95,87500000000,63,41995972966353,131,3,1,6049424709479,0,1,3,447295827993,135,4,1,6036924709479,0,2,131,50000000000])) ++ ([7,459795827993,139,4,1,6036924709479,0,2,131,50000000000,11,459795827993,143,5,1,6024424709479,0,3,139,62500000000,135,62500000000,15,472295827993,151,5,1,6024424709479,0,2,135,62500000000,23,472295827993,159,6,1,6011924709479,0,3,151,75000000000,143,75000000000,31,484795827993,167,5] ++ ([1,6024424709479,0,2,135,62500000000,39,472295827993,175,6,1,6011924709479,0,3,167,75000000000,143,75000000000,47,484795827993,183,6,1,6011924709479,0,3,167,75000000000,151,75000000000,55,484795827993,191,7,1,5999424709479,0,4,183,87500000000,175,87500000000,159,87500000000,63,497295827993,223,7] ++ [1,12500000000,0,2,159,41995972966353,95,87500000000,255,8,1,0,0,3,223,100000000000,191,47995397675832,127,100000000000])))
def view : Image := ⟨[0,1,3,7,11,15,23,31,39,47,55,63,95,127,131,135,139,143,151,159,167,175,183,191,223,255],26,255,-33601844251886,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,4895102086002,0,33987903009920,[],[0,1,3,7,11,15,23,31,39,47,55,63,95,127,131,135,139,143,151,159,167,175,183,191,223,255]⟩] (HAppend.hAppend [⟨1,4882602086002,0,33975403009920,[(0, 12500000000)],[1,3,7,11,15,23,31,39,47,55,63,95,127,131,135,139,143,151,159,167,175,183,191,223,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨2,6061924709479,0,36334048256874,[(1, -2358645246954)],[3,7,11,15,23,31,39,47,55,63,95,127,131,135,139,143,151,159,167,175,183,191,223,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨3,6049424709479,0,36296548256874,[(3, 37500000000)],[7,15,23,31,39,47,55,63,95,127,135,143,151,159,167,175,183,191,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨4,6049424709479,0,36296548256874,[(3, 37500000000)],[11,15,31,47,63,95,127,139,143,159,175,191,223,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨5,6036924709479,0,36246548256874,[(11, 50000000000),(7, 50000000000)],[15,31,47,63,95,127,143,159,175,191,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,6036924709479,0,36246548256874,[(7, 50000000000)],[23,31,55,63,95,127,151,159,183,191,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨7,6024424709479,0,36184048256874,[(23, 62500000000),(15, 62500000000)],[31,63,95,127,159,191,223,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨8,6036924709479,0,42233472966353,[(7, 50000000000)],[39,47,55,63,127,167,175,183,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨9,6024424709479,0,42170972966353,[(39, 62500000000),(15, 62500000000)],[47,63,127,175,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,6024424709479,0,42170972966353,[(39, 62500000000),(23, 62500000000)],[55,63,127,183,191,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨11,6011924709479,0,42095972966353,[(55, 75000000000),(47, 75000000000),(31, 75000000000)],[63,127,191,255]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨12,25000000000,0,187500000000,[(31, 35996548256874)],[95,127,223,255]⟩] (List.replicate 31 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨13,12500000000,0,100000000000,[(95, 87500000000),(63, 41995972966353)],[127,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨14,6049424709479,0,42283472966353,[(3, 447295827993)],[131,135,139,143,151,159,167,175,183,191,223,255]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨15,6036924709479,0,42233472966353,[(131, 50000000000),(7, 459795827993)],[135,143,151,159,167,175,183,191,223,255]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨16,6036924709479,0,42233472966353,[(131, 50000000000),(11, 459795827993)],[139,143,159,175,191,223,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨17,6024424709479,0,42170972966353,[(139, 62500000000),(135, 62500000000),(15, 472295827993)],[143,159,175,191,223,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨18,6024424709479,0,42170972966353,[(135, 62500000000),(23, 472295827993)],[151,159,183,191,223,255]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨19,6011924709479,0,42095972966353,[(151, 75000000000),(143, 75000000000),(31, 484795827993)],[159,191,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨20,6024424709479,0,48157897675832,[(135, 62500000000),(39, 472295827993)],[167,175,183,191,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨21,6011924709479,0,48082897675832,[(167, 75000000000),(143, 75000000000),(47, 484795827993)],[175,191,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨22,6011924709479,0,48082897675832,[(167, 75000000000),(151, 75000000000),(55, 484795827993)],[183,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨23,5999424709479,0,47995397675832,[(183, 87500000000),(175, 87500000000),(159, 87500000000),(63, 497295827993)],[191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨24,12500000000,0,100000000000,[(159, 41995972966353),(95, 87500000000)],[223,255]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨25,0,0,0,[(223, 100000000000),(191, 47995397675832),(127, 100000000000)],[255]⟩]))))))).toArray,[0,1,3,7,11,15,23,31,39,47,55,63,95,127,131,135,139,143,151,159,167,175,183,191,223]⟩
def initial : Sparse.Cells := [(25, 66, 645481732033780),(24, 15, 81051527820174),(23, 40, -1409027746833880),(22, 8, -282505549366776),(21, 12, -423758324050164),(20, 3, -106164581012541),(19, 12, -423758324050164),(18, 3, -106164581012541),(17, 6, -212329162025082),(16, 2, -70901387341694),(15, 2, -70901387341694),(14, 1, -35500693670847),(13, 11, 51042044014206),(12, 3, 595676274102),(11, 8, -285783915990720),(10, 2, -71595978997680),(9, 3, -107393968496520),(8, 1, -35860489498840),(7, 3, -107393968496520),(6, 1, -35860489498840),(5, 2, -71720978997680),(4, 1, -35910489498840),(3, 1, -35910489498840),(2, 1, -35947989498840),(1, 1, -33589344251886),(0, 1, -33601844251886)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨0,0,[]⟩,⟨1,0,[]⟩,⟨3,0,[]⟩,⟨7,0,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨131,0,[]⟩,⟨135,0,[]⟩,⟨139,0,[]⟩,⟨143,0,[]⟩,⟨151,0,[]⟩,⟨159,0,[]⟩,⟨167,0,[]⟩,⟨175,0,[]⟩,⟨183,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R11019

namespace NOTTKernel.R11019
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R11019

namespace NOTTKernel.R11019
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R11019

namespace NOTTKernel.R11019
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R11019

namespace NOTTKernel.R11019
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R11019

namespace NOTTKernel.R11019
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R11019

namespace NOTTKernel.R11019
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,1,3,3,7,7,31,3],0) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R11019
