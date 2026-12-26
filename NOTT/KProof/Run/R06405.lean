import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06405
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,23,13,95],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10046028406576,[],[[387666631381100000,4,5,6],[1265801173222000000000,5,3,6],[2246667372378000000000,5,6,7],[2610865140589000000,27,8688],[57535508220000000,1,0],[57535508220000000,1,1],[57535508220000000,1,2],[57535508220000000,1,3],[57535508220000000,1,4],[57535508220000000,1,5],[57535508220000000,1,6],[57535508220000000,1,7]]⟩
def wire : List Int := (([8,6,-21445287284578,20,0,0,0,2656893547163,-15665190843534,0,1,1,0,3916941169563,-15665190843534,1,0,-1260047622400,2,1,1,2651139996341,0,1,0,5753550822,3,2,1,3911187618741,0,2,2,-2520095244800,1,11507101644,5,2,1,3911187618741,-15665190843534,1,1,11507101644,7,3,1,3905434067919] ++ [0,2,5,17260652466,3,17260652466,9,2,1,1379585272297,-15665190843534,1,1,5074711794532,11,3,1,1373831721475,0,2,9,17260652466,3,7612067691798,13,3,1,3902720401499,-15665190843534,2,9,-7569405387606,5,25401651726,15,4,1,3896966850677,0,3,13,23014203288,11,-10092540516808,7,33868868968,23,4]) ++ ([1,4181901824743,0,1,7,-1105871027296,31,5,1,4173434607501,0,2,23,42336086210,15,-1382338784120,55,5,1,17260652465,0,1,23,20823205861390,63,6,1,8793435223,0,2,55,50803303452,31,24987847033668,77,4,1,4263878285309,-15665190843534,1,13,-1444631535240,79,5,1,4258124734487,0,2] ++ [77,28767754110,15,-1805789419050,95,6,1,4534592491311,0,2,79,-1658806540944,31,-2166947302860,127,7,1,369951319033,0,2,95,29152488205946,63,-2528105186670,223,7,1,4164641172278,0,1,95,2589659233231,255,8,1,0,0,2,223,33317129378224,127,2959610552264]))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,55,63,77,79,95,127,223,255],20,255,-21445287284578,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2656893547163,-15665190843534,17702562461628,[],[0,1,2,3,5,7,9,11,13,15,23,31,55,63,77,79,95,127,223,255]⟩] [⟨1,3916941169563,-15665190843534,19036445545332,[(0, -1260047622400)],[1,3,5,7,9,11,13,15,23,31,55,63,77,79,95,127,223,255]⟩]) (HAppend.hAppend [⟨2,2651139996341,0,17696808910806,[(0, 5753550822)],[2,3,7,11,15,23,31,55,63,79,95,127,223,255]⟩] [⟨3,3911187618741,0,20216904155606,[(2, -2520095244800),(1, 11507101644)],[3,7,11,15,23,31,55,63,79,95,127,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,3911187618741,-15665190843534,20216904155606,[(1, 11507101644)],[5,7,13,15,23,31,55,63,77,79,95,127,223,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,3905434067919,0,20199643503140,[(5, 17260652466),(3, 17260652466)],[7,15,23,31,55,63,79,95,127,223,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,1379585272297,-15665190843534,13961733750800,[(1, 5074711794532)],[9,11,13,15,31,63,77,79,95,127,223,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,1373831721475,0,13944473098334,[(9, 17260652466),(3, 7612067691798)],[11,15,31,63,79,95,127,223,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨8,3902720401499,-15665190843534,24060027818430,[(9, -7569405387606),(5, 25401651726)],[13,15,31,63,77,79,95,127,223,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨9,3896966850677,0,24037013615142,[(13, 23014203288),(11, -10092540516808),(7, 33868868968)],[15,31,63,79,95,127,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,4181901824743,0,21305514530436,[(7, -1105871027296)],[23,31,55,63,95,127,223,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,4173434607501,0,25419352399262,[(23, 42336086210),(15, -1382338784120)],[31,63,95,127,223,255]⟩]) (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨12,17260652465,0,482308669046,[(23, 20823205861390)],[55,63,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,8793435223,0,431505365594,[(55, 50803303452),(31, 24987847033668)],[63,127,255]⟩]) (HAppend.hAppend (List.replicate 13 (default : Site)) (HAppend.hAppend [⟨14,4263878285309,-15665190843534,30482059971376,[(13, -1444631535240)],[77,79,95,127,223,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,4258124734487,0,30453292217266,[(77, 28767754110),(15, -1805789419050)],[79,95,127,223,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨16,4534592491311,0,32112098758210,[(79, -1658806540944),(31, -2166947302860)],[95,127,223,255]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,369951319033,0,2959610552264,[(95, 29152488205946),(63, -2528105186670)],[127,255]⟩] (List.replicate 95 (default : Site))) (HAppend.hAppend [⟨18,4164641172278,0,33317129378224,[(95, 2589659233231)],[223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨19,0,0,0,[(223, 33317129378224),(127, 2959610552264)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,55,63,77,79,95,127,223]⟩
def initial : Sparse.Cells := [(19, 56, 255853380816349),(18, 21, -527406212504821),(17, 35, -19986492950774),(16, 21, -581789056402672),(15, 10, -261483125251024),(14, 2, -82088099411208),(13, 14, -15006216259588),(12, 3, -10143498129544),(11, 11, -279881445410748),(10, 3, -72613115713714),(9, 8, -196336627682704),(8, 2, -79198836340728),(7, 3, -49042683860274),(6, 1, -33295813955980),(5, 3, -69295502631826),(4, 1, -38359018648868),(3, 2, -46653456783890),(2, 1, -21439533733756),(1, 1, -38370525750512),(0, 1, -37110478128112)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,7,[]⟩,⟨3,4,[]⟩,⟨5,9,[]⟩,⟨7,5,[]⟩,⟨9,9,[]⟩,⟨11,1,[]⟩,⟨13,2,[]⟩,⟨15,0,[]⟩,⟨23,4,[]⟩,⟨31,0,[]⟩,⟨55,13,[1,2,3,4]⟩,⟨63,1,[]⟩,⟨77,1,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R06405

namespace NOTTKernel.R06405
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06405

namespace NOTTKernel.R06405
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06405

namespace NOTTKernel.R06405
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06405

namespace NOTTKernel.R06405
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06405

namespace NOTTKernel.R06405
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R06405

namespace NOTTKernel.R06405
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,23,13,95],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06405
