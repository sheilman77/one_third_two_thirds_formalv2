import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R03658
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,2,7,87],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10043515885600,[],[[99805088221800000,4,3,4],[32211974593130000,7,4,5],[300064970592700000,4,5,6],[13954904619710000000,1,7],[1390050976271000000000,5,6,7],[54394857000000000,1,0],[54394857000000000,1,1],[54394857000000000,1,2],[54394857000000000,1,3],[54394857000000000,1,4],[54394857000000000,1,5],[54394857000000000,1,6]]⟩
def wire : List Int := (([8,2,-10637643645257,31,0,0,0,1433566861867,0,0,1,1,0,1500785480393,0,1,0,-67218618526,2,1,1,2447203303271,0,1,0,-1013636441404,3,2,1,2514421921797,0,2,2,-134437237052,1,-2027272882808,5,2,1,1495345994693,0,1,1,10878971400,7,3,1,4190138815186] ++ ([0,2,5,-8084378461479,3,-5027150680167,9,2,1,424637008250,0,1,1,2152296944286,11,3,1,1438273449654,0,2,9,-3040909324212,3,3228445416429,13,3,1,419197522550,0,2,9,16318457100,5,3228445416429,15,4,1,3113990343043,0,3,13,-10779171281972,11,-6702867573556,7,4304593888572,23,4] ++ [1,1088266019654,0,1,7,12407491182128,31,5,1,12117547511,0,2,23,5380742360715,15,15509363977660,34,2,1,2443864272366,0,1,2,6678061810,35,3,1,2511082890892,0,2,34,-201655855578,3,10017092715,39,4,1,4186799784281,0,2,35,-6702867573556,7,13356123620,43,4,1,1434934418749])) ++ (([0,2,35,4304593888572,11,13356123620,47,5,1,3110651312138,0,3,43,-8378584466945,39,5380742360715,15,16695154525,55,5,1,1084926988749,0,2,39,15509363977660,23,16695154525,63,6,1,8778516606,0,3,55,6456890832858,47,18611236773192,31,20034185430,71,4,1,4186799784280,0,1,7,13356123624] ++ [79,5,1,3110651312137,0,2,71,5380742360715,15,16695154530,87,5,1,1084926988748,0,2,71,15509363977660,23,16695154530,95,6,1,8778516605,0,3,87,6456890832858,79,18611236773192,31,20034185436,103,5,1,4183460753375,0,2,71,16695154525,39,16695154530,111,6,1,3107312281232,0,3]) ++ ([103,6456890832858,79,20034185430,47,20034185436,119,6,1,1081587957843,0,3,103,18611236773192,87,20034185430,55,20034185436,127,7,1,5439485700,0,4,119,7533039305001,111,21713109568724,95,23373216335,63,23373216342,215,6,1,1079487503048,0,1,87,32636914200,223,7,1,3339030905,0,2,215,7533039305001] ++ [95,38076399900,247,7,1,1076148472143,0,2,215,23373216335,119,38076399900,255,8,1,0,0,3,247,8609187777144,223,26712247240,127,43515885600])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,71,79,87,95,103,111,119,127,215,223,247,255],31,255,-10637643645257,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1433566861867,0,6916412311124,[],[0,1,2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,71,79,87,95,103,111,119,127,215,223,247,255]⟩] (HAppend.hAppend [⟨1,1500785480393,0,6983630929650,[(0, -67218618526)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,71,79,87,95,103,111,119,127,215,223,247,255]⟩] [⟨2,2447203303271,0,11985327416057,[(0, -1013636441404)],[2,3,7,11,15,23,31,34,35,39,43,47,55,63,71,79,87,95,103,111,119,127,215,223,247,255]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,2514421921797,0,12119764653109,[(2, -134437237052),(1, -2027272882808)],[3,7,11,15,23,31,35,39,43,47,55,63,71,79,87,95,103,111,119,127,215,223,247,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,1495345994693,0,8043460944693,[(1, 10878971400)],[5,7,13,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,215,223,247,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,4190138815186,0,17873056375419,[(5, -8084378461479),(3, -5027150680167)],[7,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,215,223,247,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,424637008250,0,4831333985364,[(1, 2152296944286)],[9,11,13,15,31,43,47,63,79,95,111,127,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,1438273449654,0,8891319236680,[(9, -3040909324212),(3, 3228445416429)],[11,15,31,43,47,63,79,95,111,127,223,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,419197522550,0,4815015528264,[(9, 16318457100),(5, 3228445416429)],[13,15,31,47,63,79,95,111,127,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,3113990343043,0,15594186810236,[(13, -10779171281972),(11, -6702867573556),(7, 4304593888572)],[15,31,47,63,79,95,111,127,223,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,1088266019654,0,5465565193291,[(7, 12407491182128)],[23,31,55,63,87,95,119,127,215,223,247,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨11,12117547511,0,84822832576,[(23, 5380742360715),(15, 15509363977660)],[31,63,95,127,223,255]⟩] (List.replicate 2 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨12,2443864272366,0,14402479441183,[(2, 6678061810)],[34,35,39,43,47,55,63,103,111,119,127,247,255]⟩] (HAppend.hAppend [⟨13,2511082890892,0,14604135296761,[(34, -201655855578),(3, 10017092715)],[35,39,43,47,55,63,103,111,119,127,247,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨14,4186799784281,0,22033143912460,[(35, -6702867573556),(7, 13356123620)],[39,47,55,63,103,111,119,127,247,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨15,1434934418749,0,10299541408189,[(35, 4304593888572),(11, 13356123620)],[43,47,63,111,127,255]⟩] (List.replicate 3 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨16,3110651312138,0,18678125875134,[(43, -8378584466945),(39, 5380742360715),(15, 16695154525)],[47,63,111,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨17,1084926988749,0,6523779934800,[(39, 15509363977660),(23, 16695154525)],[55,63,119,127,247,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨18,8778516606,0,66889101942,[(55, 6456890832858),(47, 18611236773192),(31, 20034185430)],[63,127,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨19,4186799784280,0,22031043457658,[(7, 13356123624)],[71,79,87,95,103,111,119,127,215,223,247,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨20,3110651312137,0,18676025420332,[(71, 5380742360715),(15, 16695154530)],[79,95,111,127,223,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨21,1084926988748,0,6521679479998,[(71, 15509363977660),(23, 16695154530)],[87,95,119,127,215,223,247,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨22,8778516605,0,64788647140,[(87, 6456890832858),(79, 18611236773192),(31, 20034185436)],[95,127,223,255]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨23,4183460753375,0,26187791963793,[(71, 16695154525),(39, 16695154530)],[103,111,119,127,247,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨24,3107312281232,0,21756625454324,[(103, 6456890832858),(79, 20034185430),(47, 20034185436)],[111,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨25,1081587957843,0,7576555190601,[(103, 18611236773192),(87, 20034185430),(55, 20034185436)],[119,127,247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨26,5439485700,0,43515885600,[(119, 7533039305001),(111, 21713109568724),(95, 23373216335),(63, 23373216342)],[127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 87 (default : Site)) [⟨27,1079487503048,0,7559751552241,[(87, 32636914200)],[215,223,247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨28,3339030905,0,26712247240,[(215, 7533039305001),(95, 38076399900)],[223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨29,1076148472143,0,8609187777144,[(215, 23373216335),(119, 38076399900)],[247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨30,0,0,0,[(247, 8609187777144),(223, 26712247240),(127, 43515885600)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,71,79,87,95,103,111,119,127,215,223,247]⟩
def initial : Sparse.Cells := [(30, 196, 829283921083544),(29, 30, -72377301319982),(28, 34, 75959535868376),(27, 6, -22664490369974),(26, 132, 560773739915470),(25, 24, -50766883845618),(24, 40, -577405978930032),(23, 9, -162923316922484),(22, 28, 52359651211144),(21, 6, -22860311855174),(20, 11, -164794559118145),(19, 3, -53310447213628),(18, 40, 85680246699932),(17, 9, -32784898808192),(16, 20, -308421180133575),(15, 6, -53044662409882),(14, 6, -109763126099611),(13, 3, -36344076165303),(12, 1, -11644602024851),(11, 11, -3670803357593),(10, 3, -16128042038116),(9, 8, -127759900222902),(8, 2, -16001784738351),(7, 3, -29654436281155),(6, 1, -8552565319497),(5, 3, -53350515584500),(4, 1, -10693983292383),(3, 2, -24517852470304),(2, 1, -11651280086661),(1, 1, -10704862263783),(0, 1, -10637643645257)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,2,[]⟩,⟨7,0,[]⟩,⟨9,5,[]⟩,⟨11,0,[]⟩,⟨13,1,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,11,[1,2,3,4,5,6,7]⟩,⟨34,0,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩,⟨215,0,[]⟩,⟨223,0,[]⟩,⟨247,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R03658

namespace NOTTKernel.R03658
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R03658

namespace NOTTKernel.R03658
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R03658

namespace NOTTKernel.R03658
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R03658

namespace NOTTKernel.R03658
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03658

namespace NOTTKernel.R03658
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R03658

namespace NOTTKernel.R03658
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,2,7,87],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R03658
