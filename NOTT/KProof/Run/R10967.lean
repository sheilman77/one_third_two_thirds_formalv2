import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10967
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,1,1,3,15,15,31,63],0)
def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1215717708464329989882768,[],[[6073558845850000000000000000,7,4,5],[222342143705807045336262000000000,5,5,7],[316958928571400000,24,7,1214711769170000,9492800247880647],[1257424117912487353460000000,1,0],[1257424117912487353460000000,1,1],[1257424117912487353460000000,1,2],[1257424117912487353460000000,1,3],[1257424117912487353460000000,1,4],[1257424117912487353460000000,1,5],[1257424117912487353460000000,1,6],[1257424117912487353460000000,1,7]]⟩
def wire : List Int := ([8,0,-23152669296711,14,0,0,1,3177870586018,0,0,1,1,1,3176835423480,0,1,0,1035162538,3,2,1,3175800260942,0,1,1,2070325076,5,2,1,3175800260942,0,1,1,2070325076,7,3,1,3174765098404,0,2,5,3105487614,3,3105487614,11,3,1,3174765098404] ++ ([0,1,3,3105487614,15,4,1,6246890650152,0,2,11,-12288502206992,7,-12288502206992,31,5,1,3105487614,0,1,15,31218925812690,47,5,1,7585034059042,0,1,15,-6690717044450,63,6,1,1341248896504,0,2,47,37462710975228,31,-8028860453340,95,6,1,2070325076,0,1,31,6210975228] ++ [127,7,1,1340213733966,0,2,95,-9367003862230,63,7246137766,191,7,1,1035162538,0,1,63,9381496137762,255,8,1,0,0,2,191,8281300304,127,10721709871728]))
def view : Image := ⟨[0,1,3,5,7,11,15,31,47,63,95,127,191,255],14,255,-23152669296711,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3177870586018,0,20297551565652,[],[0,1,3,5,7,11,15,31,47,63,95,127,191,255]⟩] (HAppend.hAppend [⟨1,3176835423480,0,20296516403114,[(0, 1035162538)],[1,3,5,7,11,15,31,47,63,95,127,191,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨2,3175800260942,0,20294446078038,[(1, 2070325076)],[3,7,11,15,31,47,63,95,127,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨3,3175800260942,0,20294446078038,[(1, 2070325076)],[5,7,15,31,47,63,95,127,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨4,3174765098404,0,20291340590424,[(5, 3105487614),(3, 3105487614)],[7,15,31,47,63,95,127,191,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨5,3174765098404,0,20291340590424,[(3, 3105487614)],[11,15,31,47,63,95,127,191,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨6,6246890650152,0,32579842797416,[(11, -12288502206992),(7, -12288502206992)],[15,31,47,63,95,127,191,255]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,3105487614,0,1360916984726,[(15, 31218925812690)],[31,63,95,127,191,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨8,7585034059042,0,46852488413294,[(15, -6690717044450)],[47,63,127,191,255]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨9,1341248896504,0,9389777438066,[(47, 37462710975228),(31, -8028860453340)],[63,127,191,255]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨10,2070325076,0,1354706009498,[(31, 6210975228)],[95,127,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨11,1340213733966,0,10721709871728,[(95, -9367003862230),(63, 7246137766)],[127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨12,1035162538,0,8281300304,[(63, 9381496137762)],[191,255]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨13,0,0,0,[(191, 8281300304),(127, 10721709871728)],[255]⟩])))))).toArray,[0,1,3,5,7,11,15,31,47,63,95,127,191]⟩
def initial : Sparse.Cells := [(13, 15, 10699876891251),(12, 6, 5565391526106),(11, 9, -91410591282231),(10, 3, -12629471221671),(9, 6, -50723585300466),(8, 3, -126377032718775),(7, 3, -12648104147355),(6, 3, -106304881585425),(5, 1, -23146458321483),(4, 2, -46292916642966),(3, 1, -23149563809097),(2, 1, -23149563809097),(1, 1, -23151634134173),(0, 1, -23152669296711)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨0,9,[]⟩,⟨1,8,[]⟩,⟨3,6,[]⟩,⟨5,5,[]⟩,⟨7,4,[]⟩,⟨11,4,[]⟩,⟨15,3,[]⟩,⟨31,4,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨95,1,[]⟩,⟨127,0,[]⟩,⟨191,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10967

namespace NOTTKernel.R10967
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10967

namespace NOTTKernel.R10967
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10967

namespace NOTTKernel.R10967
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10967

namespace NOTTKernel.R10967
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10967

namespace NOTTKernel.R10967
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10967

namespace NOTTKernel.R10967
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,1,1,3,15,15,31,63],0) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10967
