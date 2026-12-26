import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R02500
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,3,5,39],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10004885036646,[],[[356730388817600000,0,2,3],[294678672838200000,0,3,4],[326715739686100000,0,4,5],[2368593962700000,4,4,5],[1957639093320000000,1,6],[6978623780000000,1,0],[6978623780000000,1,1],[6978623780000000,1,2],[6978623780000000,1,3],[6978623780000000,1,4],[6978623780000000,1,5]]⟩
def wire : List Int := (([7,2,-4911726959120,24,0,0,0,199951083598,0,0,1,1,0,199253221220,0,1,0,697862378,2,1,1,199253221220,0,1,0,697862378,3,2,1,200279695247,0,2,2,-2052948054,1,-2052948054,5,2,1,200279695247,0,1,1,-2052948054,7,3,1,201306169274] ++ [0,2,5,-3079422081,3,-3079422081,9,2,1,198555358842,0,1,1,3568699612932,11,3,1,199581832869,0,2,9,-3079422081,3,3569397475310,13,3,1,199581832869,0,2,9,-3079422081,5,2093587134,15,4,1,200608306896,0,3,13,-4105896108,11,-4105896108,7,2791449512,19,3]) ++ ([1,174171556838,0,1,3,3025111143609,23,4,1,175198030865,0,2,19,-4105896108,7,3051219282018,27,4,1,173473694460,0,2,19,3570095337688,11,104432553636,31,5,1,174500168487,0,3,27,-5132370135,23,3489311890,15,130540692045,37,3,1,221543436092,0,1,5,3203366174326,39,4] ++ ([1,222569910119,0,2,37,-4105896108,7,3182102433481,45,4,1,220845573714,0,2,37,2791449512,13,3182102433481,47,5,1,221872047741,0,3,45,-5132370135,39,3489311890,15,3160838692636,55,5,1,196461771710,0,2,39,3077327420427,23,-106318704225,63,6,1,195763909332,0,3,55,4187174268] ++ [47,156648830454,31,-127582445070,103,5,1,26806000787,0,1,39,978819546660,111,6,1,26108138409,0,2,103,4187174268,47,1174583455992,119,6,1,697862378,0,2,103,3103435558836,55,1174583455992,127,7,1,0,0,3,119,4885036646,111,182756968863,63,1370347365324])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,19,23,27,31,37,39,45,47,55,63,103,111,119,127],24,127,-4911726959120,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,199951083598,0,1369938217649,[],[0,1,2,3,5,7,9,11,13,15,19,23,27,31,37,39,45,47,55,63,103,111,119,127]⟩] [⟨1,199253221220,0,1369240355271,[(0, 697862378)],[1,3,5,7,9,11,13,15,19,23,27,31,37,39,45,47,55,63,103,111,119,127]⟩]) (HAppend.hAppend [⟨2,199253221220,0,1370964691676,[(0, 697862378)],[2,3,7,11,15,19,23,27,31,39,47,55,63,103,111,119,127]⟩] (HAppend.hAppend [⟨3,200279695247,0,1373017639730,[(2, -2052948054),(1, -2052948054)],[3,7,11,15,19,23,27,31,39,47,55,63,103,111,119,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,200279695247,0,1371293303325,[(1, -2052948054)],[5,7,13,15,23,31,37,39,45,47,55,63,103,111,119,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,201306169274,0,1376097061811,[(5, -3079422081),(3, -3079422081)],[7,15,23,31,39,47,55,63,103,111,119,127]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨6,198555358842,0,1338985681674,[(1, 3568699612932)],[9,11,13,15,27,31,45,47,63,111,127]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,199581832869,0,1342065103755,[(9, -3079422081),(3, 3569397475310)],[11,15,27,31,47,63,111,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨8,199581832869,0,1369199716191,[(9, -3079422081),(5, 2093587134)],[13,15,31,45,47,63,111,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,200608306896,0,1373305612299,[(13, -4105896108),(11, -4105896108),(7, 2791449512)],[15,31,47,63,111,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨10,174171556838,0,1069043892305,[(3, 3025111143609)],[19,23,27,31,55,63,119,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨11,175198030865,0,1073149788413,[(19, -4105896108),(7, 3051219282018)],[23,31,55,63,119,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,173473694460,0,1237632550119,[(19, 3570095337688),(11, 104432553636)],[27,31,63,127]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,174500168487,0,1242764920254,[(27, -5132370135),(23, 3489311890),(15, 130540692045)],[31,63,127]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨14,221543436092,0,1161657793683,[(5, 3203366174326)],[37,39,45,47,55,63,103,111,119,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨15,222569910119,0,1165763689791,[(37, -4105896108),(7, 3182102433481)],[39,47,55,63,103,111,119,127]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨16,220845573714,0,1352208054720,[(37, 2791449512),(13, 3182102433481)],[45,47,63,111,127]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨17,221872047741,0,1357340424855,[(45, -5132370135),(39, 3489311890),(15, 3160838692636)],[47,63,111,127]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨18,196461771710,0,1179468492638,[(39, 3077327420427),(23, -106318704225)],[55,63,119,127]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨19,195763909332,0,1370347365324,[(55, 4187174268),(47, 156648830454),(31, -127582445070)],[63,127]⟩] (HAppend.hAppend (List.replicate 39 (default : Site)) [⟨20,26806000787,0,186944143131,[(39, 978819546660)],[103,111,119,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨21,26108138409,0,182756968863,[(103, 4187174268),(47, 1174583455992)],[111,127]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨22,697862378,0,4885036646,[(103, 3103435558836),(55, 1174583455992)],[119,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨23,0,0,0,[(119, 4885036646),(111, 182756968863),(63, 1370347365324)],[127]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,19,23,27,31,37,39,45,47,55,63,103,111,119]⟩
def initial : Sparse.Cells := [(23, 74, 36458698597355),(22, 13, 15467009803796),(21, 19, 6355118809703),(20, 4, -3000720680126),(19, 42, -46453907244547),(18, 9, -4517262855350),(17, 15, -8279661047123),(16, 3, -1599116917549),(15, 4, -6915998866766),(14, 1, -1709715870470),(13, 18, -33747916356036),(12, 5, -355231510953),(11, 5, -9378980149167),(10, 2, -3775941802374),(9, 8, -25049814941051),(8, 2, -6256397363553),(7, 3, -4032778044863),(6, 1, -1342329483810),(5, 3, -14748484400631),(4, 1, -4913082044796),(3, 2, -9826164089592),(2, 1, -4911029096742),(1, 1, -4911029096742),(0, 1, -4911726959120)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,72,[66,67,68,69]⟩]
def batchB001 : List Choice := [⟨3,41,[35,36,37,38]⟩]
def batchB002 : List Choice := [⟨5,63,[57,58,59,60]⟩,⟨7,25,[20,21,22,23,24]⟩]
def batchB004 : List Choice := [⟨9,11,[]⟩,⟨11,6,[]⟩,⟨13,8,[]⟩,⟨15,4,[]⟩,⟨19,7,[]⟩,⟨23,2,[]⟩,⟨27,2,[]⟩,⟨31,1,[]⟩,⟨37,13,[8,9,10,11,12]⟩,⟨39,9,[4,5,6,7,8]⟩,⟨45,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨103,8,[1,2,3,4,5,6,7]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 batchB004))⟩
end NOTTKernel.R02500

namespace NOTTKernel.R02500
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R02500

namespace NOTTKernel.R02500
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R02500

namespace NOTTKernel.R02500
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R02500

namespace NOTTKernel.R02500
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02500

namespace NOTTKernel.R02500
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02500

namespace NOTTKernel.R02500
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02500

namespace NOTTKernel.R02500
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02500

namespace NOTTKernel.R02500
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 passB004))
end NOTTKernel.R02500

namespace NOTTKernel.R02500
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,3,5,39],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R02500
