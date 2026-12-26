import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10966
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,1,1,3,15,15,31,47],0)
def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1217144761561642673335416,[],[[5893881705751879633907120000,7,4,5],[132984659199407123388681000000000,5,5,7],[14791750986400000,24,6,2429423538340000,17370884141003613],[375729883384300000,24,7,1214711769170000,9492800247880647],[3041240489553341669270000000,1,0],[3041240489553341669270000000,1,1],[3041240489553341669270000000,1,2],[3041240489553341669270000000,1,3],[3041240489553341669270000000,1,4],[3041240489553341669270000000,1,5],[3041240489553341669270000000,1,6],[3041240489553341669270000000,1,7]]⟩
def wire : List Int := ([8,0,-29978940541980,15,0,0,1,4073163233818,0,0,1,1,1,4070659561287,0,1,0,2503672531,3,2,1,4068155888756,0,1,1,5007345062,5,2,1,4068155888756,0,1,1,5007345062,7,3,1,4065652216225,0,2,5,7511017593,3,7511017593,11,3,1,4065652216225] ++ ([0,1,3,7511017593,15,4,1,6363917302911,0,2,11,-9193060346744,7,-9193060346744,31,5,1,303346037321,0,1,15,30302856327950,47,5,1,9023928807930,0,1,15,-13300057525095,63,6,1,2963357542340,0,2,47,36363427593540,31,-15960069030114,95,6,1,5007345062,0,1,31,1790032153554] ++ [127,7,1,2665018850081,0,2,95,-18620080535133,63,2088370845813,175,6,1,6358909957849,0,1,47,15990113100486,191,7,1,298338692259,0,2,175,42423998859130,63,18655131950567,255,8,1,0,0,2,191,2386709538072,127,21320150800648]))
def view : Image := ⟨[0,1,3,5,7,11,15,31,47,63,95,127,175,191,255],15,255,-29978940541980,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,4073163233818,0,25614920435461,[],[0,1,3,5,7,11,15,31,47,63,95,127,175,191,255]⟩] (HAppend.hAppend [⟨1,4070659561287,0,25612416762930,[(0, 2503672531)],[1,3,5,7,11,15,31,47,63,95,127,175,191,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨2,4068155888756,0,25607409417868,[(1, 5007345062)],[3,7,11,15,31,47,63,95,127,175,191,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨3,4068155888756,0,25607409417868,[(1, 5007345062)],[5,7,15,31,47,63,95,127,175,191,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,4065652216225,0,25599898400275,[(5, 7511017593),(3, 7511017593)],[7,15,31,47,63,95,127,175,191,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨5,4065652216225,0,25599898400275,[(3, 7511017593)],[11,15,31,47,63,95,127,175,191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,6363917302911,0,34792958747019,[(11, -9193060346744),(7, -9193060346744)],[15,31,47,63,95,127,175,191,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨7,303346037321,0,4490102419069,[(15, 30302856327950)],[31,63,95,127,191,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨8,9023928807930,0,57405269082179,[(15, -13300057525095)],[47,63,127,175,191,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨9,2963357542340,0,21041841488639,[(47, 36363427593540),(31, -15960069030114)],[63,127,191,255]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨10,5007345062,0,2700070265515,[(31, 1790032153554)],[95,127,255]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨11,2665018850081,0,21320150800648,[(95, -18620080535133),(63, 2088370845813)],[127,255]⟩] (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨12,6358909957849,0,44810708397202,[(47, 15990113100486)],[175,191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨13,298338692259,0,2386709538072,[(175, 42423998859130),(63, 18655131950567)],[191,255]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨14,0,0,0,[(191, 2386709538072),(127, 21320150800648)],[255]⟩])))))).toArray,[0,1,3,5,7,11,15,31,47,63,95,127,175,191]⟩
def initial : Sparse.Cells := [(14, 18, 33194671803438),(13, 9, 7078617423966),(12, 3, -109400769834441),(11, 9, -187245688669008),(10, 3, -21192271116102),(9, 6, -122723401022385),(8, 3, -157371109135899),(7, 3, -26562367576764),(6, 3, -117470936560614),(5, 1, -29963918506794),(4, 2, -59927837013588),(3, 1, -29971429524387),(2, 1, -29971429524387),(1, 1, -29976436869449),(0, 1, -29978940541980)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨0,11,[]⟩,⟨1,10,[]⟩,⟨3,8,[]⟩,⟨5,7,[]⟩,⟨7,6,[]⟩,⟨11,6,[]⟩,⟨15,5,[]⟩,⟨31,4,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨95,1,[]⟩,⟨127,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10966

namespace NOTTKernel.R10966
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10966

namespace NOTTKernel.R10966
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10966

namespace NOTTKernel.R10966
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10966

namespace NOTTKernel.R10966
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10966

namespace NOTTKernel.R10966
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10966

namespace NOTTKernel.R10966
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,1,1,3,15,15,31,47],0) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10966
