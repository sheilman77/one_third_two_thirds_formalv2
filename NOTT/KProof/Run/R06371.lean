import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06371
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,23,9,77],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10039348094192,[],[[465906563116800000,3,5,6,6],[559444546934000000000,5,3,6],[41045395960080000000,1,7],[681868737664000000000,5,6,7],[49185117740000000,1,0],[49185117740000000,1,1],[49185117740000000,1,2],[49185117740000000,1,3],[49185117740000000,1,4],[49185117740000000,1,5],[49185117740000000,1,6]]⟩
def wire : List Int := (([8,6,-36545589807711,24,0,0,0,4138969178425,0,0,1,1,0,4693495213585,0,1,0,-554526035160,2,1,1,4134050666651,0,1,0,4918511774,3,2,1,4688576701811,0,2,2,-1109052070320,1,9837023548,5,2,1,4688576701811,0,1,1,9837023548,7,3,1,4683658190037] ++ [0,2,5,14755535322,3,14755535322,9,2,1,4684849449306,0,1,1,17291528558,11,3,1,4679930937532,0,2,9,14755535322,3,25937292837,13,3,1,4679930937532,0,2,9,14755535322,5,25937292837,15,4,1,4675012425758,0,3,13,19674047096,11,19674047096,7,34583057116,23,4]) ++ ([1,4678739678263,0,1,7,19674047096,31,5,1,4670093913984,0,2,23,43228821395,15,24592558870,55,5,1,14755535321,0,1,23,23319920714710,63,6,1,6109771042,0,2,55,51874585674,31,27983904857652,73,3,1,8101410536608,0,1,9,-10249683261906,75,4,1,8096492024834,0,2] ++ ([73,19674047096,11,-13666244349208,77,4,1,8096492024834,0,2,73,19674047096,13,-13666244349208,79,5,1,8091573513060,0,3,77,24592558870,75,24592558870,15,-17082805436510,95,6,1,8086655001286,0,2,79,29511070644,31,-20499366523812,127,7,1,3422670858344,0,2,95,32647889000594,63,-23915927611114,205,5] ++ [1,4673821166490,0,1,77,17113354291720,207,6,1,4668902654716,0,2,205,29511070644,79,20536025150064,223,7,1,4663984142942,0,2,207,34429582418,95,23958696008408,255,8,1,0,0,2,223,37311873143536,127,27381366866752])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,55,63,73,75,77,79,95,127,205,207,223,255],24,255,-36545589807711,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,4138969178425,0,25767530579894,[],[0,1,2,3,5,7,9,11,13,15,23,31,55,63,73,75,77,79,95,127,205,207,223,255]⟩] [⟨1,4693495213585,0,26881501161988,[(0, -554526035160)],[1,3,5,7,9,11,13,15,23,31,55,63,73,75,77,79,95,127,205,207,223,255]⟩]) (HAppend.hAppend [⟨2,4134050666651,0,25762612068120,[(0, 4918511774)],[2,3,7,11,15,23,31,55,63,75,79,95,127,207,223,255]⟩] (HAppend.hAppend [⟨3,4688576701811,0,26871664138440,[(2, -1109052070320),(1, 9837023548)],[3,7,11,15,23,31,55,63,75,79,95,127,207,223,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,4688576701811,0,26871664138440,[(1, 9837023548)],[5,7,13,15,23,31,55,63,77,79,95,127,205,207,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,4683658190037,0,26856908603118,[(5, 14755535322),(3, 14755535322)],[7,15,23,31,55,63,79,95,127,207,223,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨6,4684849449306,0,31508366254578,[(1, 17291528558)],[9,11,13,15,31,63,73,75,77,79,95,127,205,207,223,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,4679930937532,0,31493610719256,[(9, 14755535322),(3, 25937292837)],[11,15,31,63,75,79,95,127,207,223,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨8,4679930937532,0,31493610719256,[(9, 14755535322),(5, 25937292837)],[13,15,31,63,77,79,95,127,205,207,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,4675012425758,0,31473936672160,[(13, 19674047096),(11, 19674047096),(7, 34583057116)],[15,31,63,79,95,127,207,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,4678739678263,0,26837234556022,[(7, 19674047096)],[23,31,55,63,95,127,223,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨11,4670093913984,0,31449344113290,[(23, 43228821395),(15, 24592558870)],[31,63,95,127,223,255]⟩] (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨12,14755535321,0,3517313841312,[(23, 23319920714710)],[55,63,127,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,6109771042,0,3465439255638,[(55, 51874585674),(31, 27983904857652)],[63,127,255]⟩]) (HAppend.hAppend (List.replicate 9 (default : Site)) (HAppend.hAppend [⟨14,8101410536608,0,54508842135414,[(9, -10249683261906)],[73,75,77,79,95,127,205,207,223,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨15,8096492024834,0,57906920434888,[(73, 19674047096),(11, -13666244349208)],[75,79,95,127,207,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨16,8096492024834,0,54489168088318,[(73, 19674047096),(13, -13666244349208)],[77,79,95,127,205,207,223,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨17,8091573513060,0,57882327876018,[(77, 24592558870),(75, 24592558870),(15, -17082805436510)],[79,95,127,207,223,255]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨18,8086655001286,0,60029255867346,[(79, 29511070644),(31, -20499366523812)],[95,127,223,255]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨19,3422670858344,0,27381366866752,[(95, 32647889000594),(63, -23915927611114)],[127,255]⟩] (HAppend.hAppend (List.replicate 77 (default : Site)) [⟨20,4673821166490,0,37375813796598,[(77, 17113354291720)],[205,207,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨21,4668902654716,0,37346302725954,[(205, 29511070644),(79, 20536025150064)],[207,223,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨22,4663984142942,0,37311873143536,[(207, 34429582418),(95, 23958696008408)],[223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨23,0,0,0,[(223, 37311873143536),(127, 27381366866752)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,55,63,73,75,77,79,95,127,205,207,223]⟩
def initial : Sparse.Cells := [(23, 84, 326302826393451),(22, 44, -1365302948684357),(21, 18, -572117051940097),(20, 3, -97437669657856),(19, 40, -1045371317907856),(18, 26, -1416731725446392),(17, 15, -782808292745133),(16, 3, -148777732533016),(15, 4, -200067762955644),(14, 1, -47332507576219),(13, 14, -142661719921312),(12, 3, -41767230113519),(11, 11, -408873066998987),(10, 3, -111726992257649),(9, 8, -297472501676483),(8, 2, -74132410305477),(7, 3, -111756196378897),(6, 1, -37082824314313),(5, 3, -111786014398937),(4, 1, -37090278819323),(3, 2, -74740002185580),(2, 1, -36540671295937),(1, 1, -37100115842871),(0, 1, -36545589807711)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,33,[]⟩,⟨3,25,[]⟩,⟨5,25,[]⟩]
def batchB003 : List Choice := [⟨7,17,[]⟩,⟨9,6,[]⟩,⟨11,4,[]⟩,⟨13,4,[]⟩,⟨15,3,[]⟩,⟨23,10,[]⟩,⟨31,2,[]⟩,⟨55,4,[]⟩,⟨63,1,[]⟩,⟨73,0,[]⟩,⟨75,0,[]⟩,⟨77,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨205,0,[]⟩,⟨207,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB003)⟩
end NOTTKernel.R06371

namespace NOTTKernel.R06371
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06371

namespace NOTTKernel.R06371
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06371

namespace NOTTKernel.R06371
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06371

namespace NOTTKernel.R06371
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06371

namespace NOTTKernel.R06371
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06371

namespace NOTTKernel.R06371
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB003)
end NOTTKernel.R06371

namespace NOTTKernel.R06371
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,23,9,77],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06371
