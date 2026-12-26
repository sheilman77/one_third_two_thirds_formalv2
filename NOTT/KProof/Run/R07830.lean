import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07830
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,63,1],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10078217669024,[],[[52239946508740000,7,6,7],[477600534912600000,6,7],[97772086280000000,1,0],[97772086280000000,1,1],[97772086280000000,1,2],[97772086280000000,1,3],[97772086280000000,1,4],[97772086280000000,1,5],[97772086280000000,1,6],[97772086280000000,1,7]]⟩
def wire : List Int := (([8,3,-41735680844284,22,0,0,0,4854223018148,0,0,1,1,1,6587038177464,0,1,0,-1732815159316,2,1,1,4844445809520,0,1,0,9777208628,3,2,1,6577260968836,0,2,2,-3465630318632,1,19554417256,5,2,1,6577260968836,0,1,1,19554417256,7,3,1,6567483760208] ++ [0,2,5,29331625884,3,29331625884,15,4,1,6557706551580,0,1,7,39108834512,23,4,1,6557706551580,0,1,7,39108834512,31,5,1,6547929342952,0,2,23,48886043140,15,48886043140,47,5,1,6547929342952,0,1,15,48886043140,63,6,1,6538152134324,0,2,47,58663251768]) ++ ([31,58663251768,127,7,1,5956404348,0,1,63,45725370109832,129,2,1,6581081773116,0,1,1,11912808696,131,3,1,6571304564488,0,2,129,29331625884,3,17869213044,133,3,1,6571304564488,0,2,129,29331625884,5,17869213044,135,4,1,6561527355860,0,3,133,39108834512,131,39108834512] ++ ([7,23825617392,143,5,1,6551750147232,0,2,135,48886043140,15,29782021740,151,5,1,6551750147232,0,2,135,48886043140,23,29782021740,159,6,1,6541972938604,0,3,151,58663251768,143,58663251768,31,35738426088,175,6,1,6541972938604,0,2,143,58663251768,47,35738426088,191,7,1,6532195729976] ++ [0,3,175,68440460396,159,68440460396,63,41694830436,255,8,1,0,0,2,191,52257565839808,127,47651234784])))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,127,129,131,133,135,143,151,159,175,191,255],22,255,-41735680844284,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,4854223018148,0,42493157989916,[],[0,1,2,3,5,7,15,23,31,47,63,127,129,131,133,135,143,151,159,175,191,255]⟩] [⟨1,6587038177464,0,45968565517176,[(0, -1732815159316)],[1,3,5,7,15,23,31,47,63,127,129,131,133,135,143,151,159,175,191,255]⟩]) (HAppend.hAppend [⟨2,4844445809520,0,42483380781288,[(0, 9777208628)],[2,3,7,15,23,31,47,63,127,131,135,143,151,159,175,191,255]⟩] (HAppend.hAppend [⟨3,6577260968836,0,45949011099920,[(2, -3465630318632),(1, 19554417256)],[3,7,15,23,31,47,63,127,131,135,143,151,159,175,191,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,6577260968836,0,45949011099920,[(1, 19554417256)],[5,7,15,23,31,47,63,127,133,135,143,151,159,175,191,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,6567483760208,0,45919679474036,[(5, 29331625884),(3, 29331625884)],[7,15,23,31,47,63,127,135,143,151,159,175,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,6557706551580,0,45880570639524,[(7, 39108834512)],[15,31,47,63,127,143,159,175,191,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨7,6557706551580,0,45880570639524,[(7, 39108834512)],[23,31,63,127,151,159,191,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨8,6547929342952,0,45831684596384,[(23, 48886043140),(15, 48886043140)],[31,63,127,159,191,255]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,6547929342952,0,45831684596384,[(15, 48886043140)],[47,63,127,175,191,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨10,6538152134324,0,45773021344616,[(47, 58663251768),(31, 58663251768)],[63,127,191,255]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨11,5956404348,0,47651234784,[(63, 45725370109832)],[127,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨12,6581081773116,0,52501996055508,[(1, 11912808696)],[129,131,133,135,143,151,159,175,191,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨13,6571304564488,0,52472664429624,[(129, 29331625884),(3, 17869213044)],[131,135,143,151,159,175,191,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨14,6571304564488,0,52472664429624,[(129, 29331625884),(5, 17869213044)],[133,135,143,151,159,175,191,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨15,6561527355860,0,52433555595112,[(133, 39108834512),(131, 39108834512),(7, 23825617392)],[135,143,151,159,175,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,6551750147232,0,52384669551972,[(135, 48886043140),(15, 29782021740)],[143,159,175,191,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨17,6551750147232,0,52384669551972,[(135, 48886043140),(23, 29782021740)],[151,159,191,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨18,6541972938604,0,52326006300204,[(151, 58663251768),(143, 58663251768),(31, 35738426088)],[159,191,255]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,6541972938604,0,52326006300204,[(143, 58663251768),(47, 35738426088)],[175,191,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨20,6532195729976,0,52257565839808,[(175, 68440460396),(159, 68440460396),(63, 41694830436)],[191,255]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨21,0,0,0,[(191, 52257565839808),(127, 47651234784)],[255]⟩]))))))).toArray,[1,2,3,5,7,15,23,31,47,63,127,129,131,133,135,143,151,159,175,191]⟩
def initial : Sparse.Cells := [(21, 60, 451934210312196),(20, 51, -2230474496036364),(19, 14, -613013301754576),(18, 28, -1226026603509152),(17, 11, -482028375185920),(16, 11, -482028375185920),(15, 8, -350624713850472),(14, 2, -86858323942320),(13, 3, -132031988683564),(12, 1, -43456583194904),(11, 9, 16843987405296),(10, 9, -394684343583192),(9, 3, -131737437616368),(8, 6, -263474875232736),(7, 3, -131884095745788),(6, 3, -131884095745788),(5, 3, -132001422249324),(4, 1, -43448941586344),(3, 2, -88640475540632),(2, 1, -41725903635656),(1, 1, -43468496003600),(0, 1, -41735680844284)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨127,0,[]⟩,⟨129,0,[]⟩,⟨131,0,[]⟩,⟨133,0,[]⟩,⟨135,0,[]⟩,⟨143,0,[]⟩,⟨151,0,[]⟩,⟨159,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R07830

namespace NOTTKernel.R07830
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07830

namespace NOTTKernel.R07830
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07830

namespace NOTTKernel.R07830
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07830

namespace NOTTKernel.R07830
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07830

namespace NOTTKernel.R07830
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R07830

namespace NOTTKernel.R07830
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,63,1],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07830
