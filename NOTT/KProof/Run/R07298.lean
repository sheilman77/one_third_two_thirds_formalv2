import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07298
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,63,3],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10065253650896,[],[[50000000000000000,7,6,7],[250000000000000000000,25,7,20,173],[81567063620000000,1,0],[81567063620000000,1,1],[81567063620000000,1,2],[81567063620000000,1,3],[81567063620000000,1,4],[81567063620000000,1,5],[81567063620000000,1,6],[81567063620000000,1,7]]⟩
def wire : List Int := (([8,1,-39883636404316,23,0,0,0,5065253650896,0,0,1,1,1,5057096944534,0,1,0,8156706362,2,1,1,5057096944534,0,1,0,8156706362,3,2,1,6291690238172,0,2,2,-2469186587276,1,-2469186587276,5,2,1,5048940238172,0,1,1,16313412724,7,3,1,6283533531810] ++ [0,2,5,-3703779880914,3,24470119086,11,3,1,6283533531810,0,1,3,24470119086,15,4,1,6275376825448,0,2,11,32626825448,7,32626825448,21,3,1,5040783531810,0,1,5,24470119086,23,4,1,6275376825448,0,2,21,-4938373174552,7,32626825448,31,5,1,6267220119086,0,2]) ++ ([23,40783531810,15,40783531810,47,5,1,6267220119086,0,1,15,40783531810,63,6,1,6259063412724,0,2,47,48940238172,31,48940238172,127,7,1,8156706362,0,1,63,43756346944534,131,3,1,6283533531810,0,1,3,24470119086,135,4,1,6275376825448,0,2,131,32626825448,7,32626825448] ++ ([139,4,1,6275376825448,0,2,131,32626825448,11,32626825448,143,5,1,6267220119086,0,3,139,40783531810,135,40783531810,15,40783531810,151,5,1,6267220119086,0,2,135,40783531810,23,40783531810,159,6,1,6259063412724,0,3,151,48940238172,143,48940238172,31,48940238172,175,6,1,6259063412724] ++ [0,2,143,48940238172,47,48940238172,191,7,1,6250906706362,0,3,175,57096944534,159,57096944534,63,57096944534,255,8,1,0,0,2,191,50007253650896,127,65253650896])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,127,131,135,139,143,151,159,175,191,255],23,255,-39883636404316,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,5065253650896,0,39021891429032,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,127,131,135,139,143,151,159,175,191,255]⟩] [⟨1,5057096944534,0,39013734722670,[(0, 8156706362)],[1,3,5,7,11,15,21,23,31,47,63,127,131,135,139,143,151,159,175,191,255]⟩]) (HAppend.hAppend [⟨2,5057096944534,0,41499234722670,[(0, 8156706362)],[2,3,7,11,15,23,31,47,63,127,131,135,139,143,151,159,175,191,255]⟩] (HAppend.hAppend [⟨3,6291690238172,0,43968421309946,[(2, -2469186587276),(1, -2469186587276)],[3,7,11,15,23,31,47,63,127,131,135,139,143,151,159,175,191,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,5048940238172,0,38997421309946,[(1, 16313412724)],[5,7,15,21,23,31,47,63,127,135,143,151,159,175,191,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,6283533531810,0,43943951190860,[(5, -3703779880914),(3, 24470119086)],[7,15,23,31,47,63,127,135,143,151,159,175,191,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,6283533531810,0,43943951190860,[(3, 24470119086)],[11,15,31,47,63,127,139,143,159,175,191,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,6275376825448,0,43911324365412,[(11, 32626825448),(7, 32626825448)],[15,31,47,63,127,143,159,175,191,255]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨8,5040783531810,0,38972951190860,[(5, 24470119086)],[21,23,31,63,127,151,159,191,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,6275376825448,0,43911324365412,[(21, -4938373174552),(7, 32626825448)],[23,31,63,127,151,159,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,6267220119086,0,43870540833602,[(23, 40783531810),(15, 40783531810)],[31,63,127,159,191,255]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨11,6267220119086,0,43870540833602,[(15, 40783531810)],[47,63,127,175,191,255]⟩] (List.replicate 15 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨12,6259063412724,0,43821600595430,[(47, 48940238172),(31, 48940238172)],[63,127,191,255]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨13,8156706362,0,65253650896,[(63, 43756346944534)],[127,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨14,6283533531810,0,50186701190860,[(3, 24470119086)],[131,135,139,143,151,159,175,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨15,6275376825448,0,50154074365412,[(131, 32626825448),(7, 32626825448)],[135,143,151,159,175,191,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨16,6275376825448,0,50154074365412,[(131, 32626825448),(11, 32626825448)],[139,143,159,175,191,255]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨17,6267220119086,0,50113290833602,[(139, 40783531810),(135, 40783531810),(15, 40783531810)],[143,159,175,191,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨18,6267220119086,0,50113290833602,[(135, 40783531810),(23, 40783531810)],[151,159,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨19,6259063412724,0,50064350595430,[(151, 48940238172),(143, 48940238172),(31, 48940238172)],[159,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨20,6259063412724,0,50064350595430,[(143, 48940238172),(47, 48940238172)],[175,191,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨21,6250906706362,0,50007253650896,[(175, 57096944534),(159, 57096944534),(63, 57096944534)],[191,255]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨22,0,0,0,[(191, 50007253650896),(127, 65253650896)],[255]⟩]))))))).toArray,[1,2,3,5,7,11,15,21,23,31,47,63,127,131,135,139,143,151,159,175,191]⟩
def initial : Sparse.Cells := [(22, 79, 505472146952564),(21, 65, -2761518160701700),(20, 19, -805487315843566),(19, 32, -1362758558262848),(18, 9, -385192072279974),(17, 14, -593940501324404),(16, 4, -169150277362784),(15, 5, -212680596703480),(14, 2, -84640392332288),(13, 14, 15605269233480),(12, 14, -596983587989996),(11, 5, -212476679044430),(10, 9, -385192072279974),(9, 4, -172878527362784),(8, 1, -39834696166144),(7, 5, -212680596703480),(6, 2, -84640392332288),(5, 3, -128203338498432),(4, 1, -39859166285230),(3, 2, -84689332570460),(2, 1, -39875479697954),(1, 1, -39875479697954),(0, 1, -39883636404316)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨127,0,[]⟩,⟨131,0,[]⟩,⟨135,0,[]⟩,⟨139,0,[]⟩,⟨143,0,[]⟩,⟨151,0,[]⟩,⟨159,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R07298

namespace NOTTKernel.R07298
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07298

namespace NOTTKernel.R07298
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07298

namespace NOTTKernel.R07298
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07298

namespace NOTTKernel.R07298
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07298

namespace NOTTKernel.R07298
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R07298

namespace NOTTKernel.R07298
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,63,3],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07298
