import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06028
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,23,127],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10000800707225,[],[[760828388760000000,0,1,2],[193405689007800000,0,3,4],[457659222323000000,27,8688],[1000884030000000,1,0],[1000884030000000,1,1],[1000884030000000,1,2],[1000884030000000,1,3],[1000884030000000,1,4],[1000884030000000,1,5],[1000884030000000,1,6],[1000884030000000,1,7]]⟩
def wire : List Int := (([8,6,-7165114595387,21,0,0,0,458459929547,-2745955333938,0,1,1,0,458359841144,-2745955333938,1,0,100088403,2,1,1,458359841144,0,1,0,100088403,3,2,1,458259752741,0,2,2,200176806,1,200176806,5,2,1,458259752741,-2745955333938,1,1,7608484064406,7,3,1,458159664338] ++ [0,2,5,300265209,3,300265209,9,2,1,458259752741,-2745955333938,1,1,200176806,11,3,1,458159664338,0,2,9,300265209,3,300265209,13,3,1,458159664338,-2745955333938,2,9,7608584152809,5,300265209,15,4,1,458059575935,0,3,13,400353612,11,400353612,7,400353612,23,4]) ++ ([1,458059575935,0,1,7,1934457243690,31,5,1,457959487532,0,2,23,500442015,15,500442015,39,4,1,458059575935,0,1,7,400353612,47,5,1,457959487532,0,2,39,500442015,15,500442015,55,5,1,457959487532,0,2,39,1934557332093,23,500442015,63,6,1,457859399129] ++ ([0,3,55,600530418,47,600530418,31,600530418,87,5,1,457959487532,0,1,23,500442015,95,6,1,457859399129,0,2,87,600530418,31,600530418,119,6,1,457859399129,0,2,87,600530418,55,600530418,127,7,1,457759310726,0,3,119,700618821,95,700618821,63,700618821] ++ [255,8,1,0,0,1,127,3662074485808])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,255],21,255,-7165114595387,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,458459929547,-2745955333938,3664876961092,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,255]⟩] [⟨1,458359841144,-2745955333938,3664776872689,[(0, 100088403)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,255]⟩]) (HAppend.hAppend [⟨2,458359841144,0,3664776872689,[(0, 100088403)],[2,3,7,11,15,23,31,39,47,55,63,87,95,119,127,255]⟩] [⟨3,458259752741,0,3664576695883,[(2, 200176806),(1, 200176806)],[3,7,11,15,23,31,39,47,55,63,87,95,119,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,458259752741,-2745955333938,3664576695883,[(1, 7608484064406)],[5,7,13,15,23,31,39,47,55,63,87,95,119,127,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,458159664338,0,3664276430674,[(5, 300265209),(3, 300265209)],[7,15,23,31,39,47,55,63,87,95,119,127,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,458259752741,-2745955333938,3664576695883,[(1, 200176806)],[9,11,13,15,31,47,63,95,127,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,458159664338,0,3664276430674,[(9, 300265209),(3, 300265209)],[11,15,31,47,63,95,127,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,458159664338,-2745955333938,3664276430674,[(9, 7608584152809),(5, 300265209)],[13,15,31,47,63,95,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,458059575935,0,3663876077062,[(13, 400353612),(11, 400353612),(7, 400353612)],[15,31,47,63,95,127,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,458059575935,0,3663876077062,[(7, 1934457243690)],[23,31,55,63,87,95,119,127,255]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨11,457959487532,0,3663375635047,[(23, 500442015),(15, 500442015)],[31,63,95,127,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨12,458059575935,0,3663876077062,[(7, 400353612)],[39,47,55,63,119,127,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,457959487532,0,3663375635047,[(39, 500442015),(15, 500442015)],[47,63,127,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨14,457959487532,0,3663375635047,[(39, 1934557332093),(23, 500442015)],[55,63,119,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,457859399129,0,3662775104629,[(55, 600530418),(47, 600530418),(31, 600530418)],[63,127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨16,457959487532,0,3663375635047,[(23, 500442015)],[87,95,119,127,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,457859399129,0,3662775104629,[(87, 600530418),(31, 600530418)],[95,127,255]⟩] (List.replicate 23 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,457859399129,0,3662775104629,[(87, 600530418),(55, 600530418)],[119,127,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨19,457759310726,0,3662074485808,[(119, 700618821),(95, 700618821),(63, 700618821)],[127,255]⟩] (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨20,0,0,0,[(127, 3662074485808)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127]⟩
def initial : Sparse.Cells := [(20, 51, 4854355989627),(19, 51, -181911442786581),(18, 9, -24235750976814),(17, 14, -50636417566468),(16, 3, -8080385250192),(15, 28, -107075005803170),(14, 6, -16160770500384),(13, 11, -48366610412362),(12, 3, -13884057246471),(11, 11, -42564439742128),(10, 3, -8081886576237),(9, 8, -34488058028056),(8, 2, -4604371022614),(7, 3, -21493542194907),(6, 1, -9910769664116),(5, 3, -13885258307307),(4, 1, -2302485776516),(3, 2, -14329628660356),(2, 1, -7165014506984),(1, 1, -9910969840922),(0, 1, -9911069929325)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,81,[]⟩]
def batchB001 : List Choice := [⟨3,27,[]⟩,⟨5,3,[]⟩,⟨7,4,[]⟩,⟨9,18,[]⟩,⟨11,10,[]⟩,⟨13,3,[]⟩,⟨15,2,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨39,2,[]⟩,⟨47,1,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB001)⟩
end NOTTKernel.R06028

namespace NOTTKernel.R06028
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06028

namespace NOTTKernel.R06028
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06028

namespace NOTTKernel.R06028
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06028

namespace NOTTKernel.R06028
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06028

namespace NOTTKernel.R06028
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06028

namespace NOTTKernel.R06028
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB001)
end NOTTKernel.R06028

namespace NOTTKernel.R06028
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,23,127],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06028
