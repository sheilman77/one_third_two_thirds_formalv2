import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R04255
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,3,7,119],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10040735054864,[],[[141381044233000000,4,3,4],[42930947788350000,7,4,5],[23711938316100000000,1,7],[1926992829083000000000,5,5,7],[50918818580000000,1,0],[50918818580000000,1,1],[50918818580000000,1,2],[50918818580000000,1,3],[50918818580000000,1,4],[50918818580000000,1,5],[50918818580000000,1,6]]⟩
def wire : List Int := (([8,2,-20405346274632,28,0,0,0,2406837004614,0,0,1,1,0,2504670522958,0,1,0,-97833518344,2,1,1,2401745122756,0,1,0,5091881858,3,2,1,5493620177463,0,2,2,-6183750109414,1,-5977899309010,5,2,1,2499578641100,0,1,1,10183763716,7,3,1,5591453695807] ++ ([0,2,5,-9275625164121,3,-293500555032,9,2,1,982842798569,0,1,1,3043655448778,11,3,1,3971792453074,0,2,9,-8966848963515,3,4565483173167,13,3,1,977750916711,0,2,9,15275645574,5,4565483173167,15,4,1,4069625971418,0,3,13,-12367500218828,11,-391334073376,7,6087310897556,23,4] ++ [1,1537103369963,0,1,7,16217401303376,31,5,1,15275645574,0,2,23,7609138621945,15,20271751629220,35,3,1,5927637416274,0,1,3,-1302051716433,39,4,1,6025470934618,0,2,35,-391334073376,7,-1736068955244,43,4,1,4405809691885,0,2,35,6087310897556,11,-1736068955244,47,5,1,4503643210229])) ++ ([0,3,43,-489167591720,39,7609138621945,15,-2170086194055,55,5,1,1971120608774,0,2,39,20271751629220,23,-2170086194055,63,6,1,449292884385,0,3,55,9130966346334,47,24326101955064,31,-2604103432866,71,4,1,5586361813949,0,1,7,20367527432,79,5,1,4064534089560,0,2,71,7609138621945,15,25459409290] ++ ([87,5,1,1532011488105,0,2,71,20271751629220,23,25459409290,95,6,1,10183763716,0,3,87,9130966346334,79,24326101955064,31,30551291148,103,5,1,6020379052760,0,2,71,-2170086194055,39,25459409290,111,6,1,4498551328371,0,3,103,9130966346334,79,-2604103432866,47,30551291148,119,6,1,1966028726916] ++ [0,3,103,24326101955064,87,-2604103432866,55,30551291148,127,7,1,444201002527,0,4,119,10652794070723,111,28380452280908,95,-3038120671677,63,35643173006,247,7,1,1521827724389,0,1,119,3109407017689,255,8,1,0,0,2,247,12174621795112,127,3553608020216])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,71,79,87,95,103,111,119,127,247,255],28,255,-20405346274632,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2406837004614,0,11411387626087,[],[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,71,79,87,95,103,111,119,127,247,255]⟩] (HAppend.hAppend [⟨1,2504670522958,0,11509221144431,[(0, -97833518344)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,71,79,87,95,103,111,119,127,247,255]⟩] [⟨2,2401745122756,0,17895327900562,[(0, 5091881858)],[2,3,7,11,15,23,31,35,39,43,47,55,63,71,79,87,95,103,111,119,127,247,255]⟩])) (HAppend.hAppend [⟨3,5493620177463,0,24079078009976,[(2, -6183750109414),(1, -5977899309010)],[3,7,11,15,23,31,35,39,43,47,55,63,71,79,87,95,103,111,119,127,247,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2499578641100,0,13015773223246,[(1, 10183763716)],[5,7,13,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,247,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,5591453695807,0,24372578565008,[(5, -9275625164121),(3, -293500555032)],[7,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,247,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,982842798569,0,8465565695653,[(1, 3043655448778)],[9,11,13,15,31,43,47,63,79,95,111,127,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,3971792453074,0,20426456195531,[(9, -8966848963515),(3, 4565483173167)],[11,15,31,43,47,63,79,95,111,127,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,977750916711,0,8450290050079,[(9, 15275645574),(5, 4565483173167)],[13,15,31,47,63,79,95,111,127,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,4069625971418,0,20817790268907,[(13, -12367500218828),(11, -391334073376),(7, 6087310897556)],[15,31,47,63,79,95,111,127,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,1537103369963,0,8155177261632,[(7, 16217401303376)],[23,31,55,63,87,95,119,127,247,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨11,15275645574,0,546038639687,[(23, 7609138621945),(15, 20271751629220)],[31,63,95,127,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,5927637416274,0,32600635095400,[(3, -1302051716433)],[35,39,43,47,55,63,103,111,119,127,247,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,6025470934618,0,32991969168776,[(35, -391334073376),(7, -1736068955244)],[39,47,55,63,103,111,119,127,247,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨14,4405809691885,0,27426185556566,[(35, 6087310897556),(11, -1736068955244)],[43,47,63,111,127,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨15,4503643210229,0,27915353148286,[(43, -489167591720),(39, 7609138621945),(15, -2170086194055)],[47,63,111,127,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨16,1971120608774,0,12720217539556,[(39, 20271751629220),(23, -2170086194055)],[55,63,119,127,247,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨17,449292884385,0,3589251193222,[(55, 9130966346334),(47, 24326101955064),(31, -2604103432866)],[63,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨18,5586361813949,0,29918205324093,[(7, 20367527432)],[71,79,87,95,103,111,119,127,247,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨19,4064534089560,0,24841589303603,[(71, 7609138621945),(15, 25459409290)],[79,95,111,127,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨20,1532011488105,0,9646453694873,[(71, 20271751629220),(23, 25459409290)],[87,95,119,127,247,255]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨21,10183763716,0,515487348539,[(87, 9130966346334),(79, 24326101955064),(31, 30551291148)],[95,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨22,6020379052760,0,38532504046003,[(71, -2170086194055),(39, 25459409290)],[103,111,119,127,247,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨23,4498551328371,0,31934060301124,[(103, 9130966346334),(79, -2604103432866),(47, 30551291148)],[111,127,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨24,1966028726916,0,14206402090939,[(103, 24326101955064),(87, -2604103432866),(55, 30551291148)],[119,127,247,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨25,444201002527,0,3553608020216,[(119, 10652794070723),(111, 28380452280908),(95, -3038120671677),(63, 35643173006)],[127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 119 (default : Site)) [⟨26,1521827724389,0,12174621795112,[(119, 3109407017689)],[247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨27,0,0,0,[(247, 12174621795112),(127, 3553608020216)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,71,79,87,95,103,111,119,127,247]⟩
def initial : Sparse.Cells := [(27, 146, 573993995077626),(26, 22, -129425015654506),(25, 124, -5070063267116),(24, 22, -197831970043664),(23, 37, -885704249771220),(22, 8, -234823332818181),(21, 28, -34223129690022),(20, 6, -57236472207284),(19, 11, -255128540178173),(18, 3, -83359603325323),(17, 37, -88000336305978),(16, 8, -85000770390699),(15, 18, -440704893024676),(14, 5, -119063262673213),(13, 5, -145080767957143),(12, 2, -55669187037040),(11, 11, -44567101090901),(10, 3, -34768501997491),(9, 8, -194800027993005),(8, 2, -33371761554717),(7, 3, -70360490565553),(6, 1, -17459524344198),(5, 3, -83420705907619),(4, 1, -20492996029260),(3, 2, -53065083604174),(2, 1, -20400254392774),(1, 1, -20503179792976),(0, 1, -20405346274632)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,1,[]⟩,⟨3,0,[]⟩,⟨5,8,[]⟩,⟨7,6,[]⟩,⟨9,9,[]⟩,⟨11,5,[]⟩,⟨13,6,[]⟩,⟨15,4,[]⟩,⟨23,13,[]⟩,⟨31,5,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨87,2,[]⟩,⟨95,1,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩,⟨247,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R04255

namespace NOTTKernel.R04255
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R04255

namespace NOTTKernel.R04255
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R04255

namespace NOTTKernel.R04255
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R04255

namespace NOTTKernel.R04255
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04255

namespace NOTTKernel.R04255
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R04255

namespace NOTTKernel.R04255
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,3,7,119],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R04255
