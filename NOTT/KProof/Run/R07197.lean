import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07197
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,21,47,175],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10030246547851,[],[[210539446692900000,2,6,7],[289460553307100000000,26,8,20,177],[33607275390000000,1,0],[33607275390000000,1,1],[33607275390000000,1,2],[33607275390000000,1,3],[33607275390000000,1,4],[33607275390000000,1,5],[33607275390000000,1,6],[33607275390000000,1,7],[33607275390000000,1,8]]⟩
def wire : List Int := (([9,1,-48628185124831,23,0,0,0,5819457613993,0,0,1,1,1,5816096886454,0,1,0,3360727539,2,1,1,5816096886454,0,1,0,3360727539,3,2,1,5812736158915,0,2,2,6721455078,1,6721455078,5,2,1,5812736158915,0,1,1,6721455078,7,3,1,5809375431376] ++ [0,2,5,10082182617,3,10082182617,11,3,1,5809375431376,0,1,3,10082182617,15,4,1,5806014703837,0,2,11,13442910156,7,13442910156,21,3,1,5809375431376,0,1,5,10082182617,23,4,1,5806014703837,0,2,21,13442910156,7,13442910156,31,5,1,5802653976298,0,2]) ++ ([23,16803637695,15,16803637695,47,5,1,5802653976298,0,1,15,16803637695,63,6,1,5799293248759,0,2,47,20164365234,31,20164365234,85,4,1,1595225769979,0,1,21,16856598645588,87,5,1,1591865042440,0,2,85,16803637695,23,21070748306985,95,6,1,1588504314901,0,2,87,20164365234] ++ ([31,25284897968382,127,7,1,1585143587362,0,2,95,23525092773,63,29499047629779,175,6,1,10010082182617,0,1,47,-25244569237914,191,7,1,10006721455078,0,2,175,23525092773,63,-29451997444233,255,8,1,5792571793681,0,2,191,33713197291176,127,-33659425650552,431,7,1,4217510388936,0,1,175,40548002555767] ++ [447,8,1,4214149661397,0,2,431,26885820312,191,46340574349448,511,9,1,0,0,2,447,37927346952573,255,52133146143129])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,85,87,95,127,175,191,255,431,447,511],23,511,-48628185124831,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,5819457613993,0,35410976599101,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,85,87,95,127,175,191,255,431,447,511]⟩] [⟨1,5816096886454,0,35407615871562,[(0, 3360727539)],[1,3,5,7,11,15,21,23,31,47,63,85,87,95,127,175,191,255,431,447,511]⟩]) (HAppend.hAppend [⟨2,5816096886454,0,39618404805420,[(0, 3360727539)],[2,3,7,11,15,23,31,47,63,87,95,127,175,191,255,431,447,511]⟩] (HAppend.hAppend [⟨3,5812736158915,0,39611683350342,[(2, 6721455078),(1, 6721455078)],[3,7,11,15,23,31,47,63,87,95,127,175,191,255,431,447,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,5812736158915,0,35400894416484,[(1, 6721455078)],[5,7,15,21,23,31,47,63,85,87,95,127,175,191,255,431,447,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,5809375431376,0,39601601167725,[(5, 10082182617),(3, 10082182617)],[7,15,23,31,47,63,87,95,127,175,191,255,431,447,511]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,5809375431376,0,43812390101583,[(3, 10082182617)],[11,15,31,47,63,95,127,175,191,255,431,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,5806014703837,0,43798947191427,[(11, 13442910156),(7, 13442910156)],[15,31,47,63,95,127,175,191,255,431,447,511]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨8,5809375431376,0,35390812233867,[(5, 10082182617)],[21,23,31,63,85,87,95,127,191,255,447,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,5806014703837,0,39588158257569,[(21, 13442910156),(7, 13442910156)],[23,31,63,87,95,127,191,255,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,5802653976298,0,43782143553732,[(23, 16803637695),(15, 16803637695)],[31,63,95,127,191,255,447,511]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨11,5802653976298,0,47992932487590,[(15, 16803637695)],[47,63,127,175,191,255,431,447,511]⟩] (List.replicate 15 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨12,5799293248759,0,47972768122356,[(47, 20164365234),(31, 20164365234)],[63,127,191,255,447,511]⟩] (List.replicate 21 (default : Site))) (HAppend.hAppend [⟨13,1595225769979,0,18534213588279,[(21, 16856598645588)],[85,87,95,127,255,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨14,1591865042440,0,18517409950584,[(85, 16803637695),(23, 21070748306985)],[87,95,127,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,1588504314901,0,18497245585350,[(87, 20164365234),(31, 25284897968382)],[95,127,255,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨16,1585143587362,0,18473720492577,[(95, 23525092773),(63, 29499047629779)],[127,255,511]⟩] (List.replicate 47 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨17,10010082182617,0,78502235328652,[(47, -25244569237914)],[175,191,255,431,447,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨18,10006721455078,0,84267921302021,[(175, 23525092773),(63, -29451997444233)],[191,255,447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨19,5792571793681,0,52133146143129,[(191, 33713197291176),(127, -33659425650552)],[255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 175 (default : Site)) (HAppend.hAppend [⟨20,4217510388936,0,37954232772885,[(175, 40548002555767)],[431,447,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨21,4214149661397,0,37927346952573,[(431, 26885820312),(191, 46340574349448)],[447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨22,0,0,0,[(447, 37927346952573),(255, 52133146143129)],[511]⟩]))))))).toArray,[1,2,3,5,7,11,15,21,23,31,47,63,85,87,95,127,175,191,255,431,447]⟩
def initial : Sparse.Cells := [(22, 71, 232721954721896),(21, 24, -746894956583258),(20, 5, -166371704469465),(19, 47, -2380897284283661),(18, 19, -1461128593854865),(17, 5, -369111717248300),(16, 28, -617855520745684),(15, 14, -351365001010244),(14, 5, -141829936646138),(13, 1, -31751422114009),(12, 14, -679806537851168),(11, 5, -242888871058730),(10, 9, -437199967905714),(9, 4, -194378311397764),(8, 1, -48608020759597),(7, 5, -242972889247205),(6, 2, -97216041519194),(5, 3, -145824062278791),(4, 1, -48618102942214),(3, 2, -97236205884428),(2, 1, -48624824397292),(1, 1, -48624824397292),(0, 1, -48628185124831)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,19,[]⟩,⟨2,9,[]⟩,⟨3,8,[]⟩,⟨5,9,[]⟩,⟨7,6,[]⟩,⟨11,4,[]⟩,⟨15,3,[]⟩,⟨21,11,[]⟩,⟨23,6,[]⟩,⟨31,2,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩]
def batchB012 : List Choice := [⟨85,13,[]⟩,⟨87,8,[]⟩,⟨95,2,[]⟩,⟨127,1,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩,⟨431,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB012)⟩
end NOTTKernel.R07197

namespace NOTTKernel.R07197
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07197

namespace NOTTKernel.R07197
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07197

namespace NOTTKernel.R07197
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07197

namespace NOTTKernel.R07197
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07197

namespace NOTTKernel.R07197
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB012 : batchB012.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07197

namespace NOTTKernel.R07197
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB012)
end NOTTKernel.R07197

namespace NOTTKernel.R07197
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,21,47,175],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07197
