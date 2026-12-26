import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00992
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,5,31,9],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10003592827409,[],[[666867142211000000,0,1,2],[165716783606400000,0,5,6],[58478562022400000,0,6,7],[4847106791150000,7,6,7],[30233222124400000000,25,7,20,173],[4491034260000000,1,0],[4491034260000000,1,1],[4491034260000000,1,2],[4491034260000000,1,3],[4491034260000000,1,4],[4491034260000000,1,5],[4491034260000000,1,6],[4491034260000000,1,7]]⟩
def wire : List Int := (([8,4,-8063395565310,30,0,0,0,608257269895,0,0,1,1,1,607808166469,0,1,0,449103426,2,1,1,607808166469,0,1,0,449103426,3,2,1,607359063043,0,2,2,898206852,1,898206852,5,2,1,607359063043,0,1,1,6669569628962,7,3,1,606909959617] ++ ([0,2,5,1347310278,3,1347310278,9,2,1,727833902338,0,1,1,-240051471738,11,3,1,727384798912,0,2,9,1347310278,3,-360077207607,13,3,1,727384798912,0,2,9,6670018732388,5,-360077207607,15,4,1,726935695486,0,3,13,1796413704,11,1796413704,7,-480102943476,23,4] ++ [1,606460856191,0,1,7,1796413704,31,5,1,726486592060,0,2,23,-600128679345,15,2245517130,37,3,1,606909959617,0,1,5,1347310278,39,4,1,606460856191,0,2,37,1796413704,7,1796413704,45,4,1,726935695486,0,2,37,-480102943476,13,1796413704,47,5,1,726486592060])) ++ (([0,3,45,2245517130,39,-600128679345,15,2245517130,55,5,1,606011752765,0,2,39,2245517130,23,2245517130,63,6,1,726037488634,0,3,55,-720154415214,47,2694620556,31,2694620556,95,6,1,120851970225,0,1,31,5290975567074,127,7,1,120402866799,0,2,95,3143723982,63,4239442352845] ++ [137,3,1,607431035539,0,1,9,945994220621,139,4,1,606981932113,0,2,137,1796413704,11,1066397087420,141,4,1,606981932113,0,2,137,6670467835814,13,1066397087420,143,5,1,606532828687,0,3,141,2245517130,139,2245517130,15,1186799954219,159,6,1,606083725261,0,2,143,2694620556]) ++ ([31,1307202821018,173,5,1,606532828687,0,2,141,2245517130,45,1186799954219,175,6,1,606083725261,0,3,173,2694620556,143,2694620556,47,1307202821018,191,7,1,605634621835,0,3,175,3143723982,159,3143723982,63,1427605687817,223,7,1,449103426,0,2,159,5896610188909,95,842820067593,255,8] ++ [1,0,0,3,223,3592827408,191,4845076974680,127,963222934392])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,37,39,45,47,55,63,95,127,137,139,141,143,159,173,175,191,223,255],30,255,-8063395565310,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,608257269895,0,4489247423413,[],[0,1,2,3,5,7,9,11,13,15,23,31,37,39,45,47,55,63,95,127,137,139,141,143,159,173,175,191,223,255]⟩] (HAppend.hAppend [⟨1,607808166469,0,4488798319987,[(0, 449103426)],[1,3,5,7,9,11,13,15,23,31,37,39,45,47,55,63,95,127,137,139,141,143,159,173,175,191,223,255]⟩] [⟨2,607808166469,0,4488798319987,[(0, 449103426)],[2,3,7,11,15,23,31,39,47,55,63,95,127,139,143,159,175,191,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,607359063043,0,4487900113135,[(2, 898206852),(1, 898206852)],[3,7,11,15,23,31,39,47,55,63,95,127,139,143,159,175,191,223,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,607359063043,0,4487900113135,[(1, 6669569628962)],[5,7,13,15,23,31,37,39,45,47,55,63,95,127,141,143,159,173,175,191,223,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,606909959617,0,4486552802857,[(5, 1347310278),(3, 1347310278)],[7,15,23,31,39,47,55,63,95,127,143,159,175,191,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,727833902338,0,5210749148905,[(1, -240051471738)],[9,11,13,15,31,45,47,63,95,127,137,139,141,143,159,173,175,191,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,727384798912,0,5209401838627,[(9, 1347310278),(3, -360077207607)],[11,15,31,47,63,95,127,139,143,159,175,191,223,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,727384798912,0,5209401838627,[(9, 6670018732388),(5, -360077207607)],[13,15,31,45,47,63,95,127,141,143,159,173,175,191,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,726935695486,0,5207605424923,[(13, 1796413704),(11, 1796413704),(7, -480102943476)],[15,31,47,63,95,127,143,159,175,191,223,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,606460856191,0,4484756389153,[(7, 1796413704)],[23,31,55,63,95,127,159,191,223,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨11,726486592060,0,5205359907793,[(23, -600128679345),(15, 2245517130)],[31,63,95,127,159,191,223,255]⟩] (List.replicate 5 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨12,606909959617,0,4486552802857,[(5, 1347310278)],[37,39,45,47,55,63,127,173,175,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨13,606460856191,0,4484756389153,[(37, 1796413704),(7, 1796413704)],[39,47,55,63,127,175,191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨14,726935695486,0,5207605424923,[(37, -480102943476),(13, 1796413704)],[45,47,63,127,173,175,191,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨15,726486592060,0,5205359907793,[(45, 2245517130),(39, -600128679345),(15, 2245517130)],[47,63,127,175,191,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨16,606011752765,0,4482510872023,[(39, 2245517130),(23, 2245517130)],[55,63,127,191,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,726037488634,0,5202665287237,[(55, -720154415214),(47, 2694620556),(31, 2694620556)],[63,127,191,255]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨18,120851970225,0,846412895001,[(31, 5290975567074)],[95,127,223,255]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,120402866799,0,963222934392,[(95, 3143723982),(63, 4239442352845)],[127,255]⟩] (HAppend.hAppend (List.replicate 9 (default : Site)) [⟨20,607431035539,0,4854957250052,[(9, 945994220621)],[137,139,141,143,159,173,175,191,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨21,606981932113,0,4853160836348,[(137, 1796413704),(11, 1066397087420)],[139,143,159,175,191,223,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨22,606981932113,0,4853160836348,[(137, 6670467835814),(13, 1066397087420)],[141,143,159,173,175,191,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨23,606532828687,0,4850915319218,[(141, 2245517130),(139, 2245517130),(15, 1186799954219)],[143,159,175,191,223,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨24,606083725261,0,4848220698662,[(143, 2694620556),(31, 1307202821018)],[159,191,223,255]⟩] (List.replicate 13 (default : Site))) (HAppend.hAppend [⟨25,606532828687,0,4850915319218,[(141, 2245517130),(45, 1186799954219)],[173,175,191,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨26,606083725261,0,4848220698662,[(173, 2694620556),(143, 2694620556),(47, 1307202821018)],[175,191,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨27,605634621835,0,4845076974680,[(175, 3143723982),(159, 3143723982),(63, 1427605687817)],[191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨28,449103426,0,3592827408,[(159, 5896610188909),(95, 842820067593)],[223,255]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨29,0,0,0,[(223, 3592827408),(191, 4845076974680),(127, 963222934392)],[255]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,23,31,37,39,45,47,55,63,95,127,137,139,141,143,159,173,175,191,223]⟩
def initial : Sparse.Cells := [(29, 176, 100925151652355),(28, 37, 32459085918997),(27, 95, -383565011604125),(26, 36, -127178604457994),(25, 6, -3628011410538),(24, 26, -121556973937494),(23, 15, -69209067240552),(22, 3, -1940174944110),(21, 4, -29301917585659),(20, 1, -7357003713001),(19, 44, -50765978984461),(18, 11, -8566825798666),(17, 33, -182135331793482),(16, 7, -36390598831110),(15, 15, -74006155153850),(14, 3, -5254972880475),(13, 4, -18898275279980),(12, 1, -1392029522644),(11, 11, -66767557036480),(10, 3, -17508042171040),(9, 8, -47477092964445),(8, 2, -3386433241763),(7, 3, -25145901548622),(6, 1, -8302997933622),(5, 3, -17513431412152),(4, 1, -1393376832922),(3, 2, -16124096510064),(2, 1, -8062946461884),(1, 1, -8062946461884),(0, 1, -8063395565310)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,27,[]⟩]
def batchB001 : List Choice := [⟨2,76,[1,35,72,73]⟩]
def batchB002 : List Choice := [⟨3,29,[26]⟩,⟨5,3,[]⟩,⟨7,6,[]⟩,⟨9,8,[]⟩,⟨11,4,[]⟩,⟨13,0,[]⟩,⟨15,2,[]⟩,⟨23,3,[]⟩,⟨31,1,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨45,0,[]⟩,⟨47,0,[]⟩,⟨55,1,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩,⟨127,1,[]⟩,⟨137,2,[]⟩,⟨139,1,[]⟩,⟨141,0,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨173,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB002))⟩
end NOTTKernel.R00992

namespace NOTTKernel.R00992
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00992

namespace NOTTKernel.R00992
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00992

namespace NOTTKernel.R00992
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00992

namespace NOTTKernel.R00992
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00992

namespace NOTTKernel.R00992
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00992

namespace NOTTKernel.R00992
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00992

namespace NOTTKernel.R00992
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB001 passB002))
end NOTTKernel.R00992

namespace NOTTKernel.R00992
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,5,31,9],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00992
