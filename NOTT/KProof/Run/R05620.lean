import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R05620
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,3,119],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10062123591951,[],[[28434679214940000,7,4,5],[30770177543920000,7,5,6],[15462743261900000000,1,7],[1538508877196000000000,5,6,7],[1002496569721000,13,3,5,6],[77654489940000000,1,0],[77654489940000000,1,1],[77654489940000000,1,2],[77654489940000000,1,3],[77654489940000000,1,4],[77654489940000000,1,5],[77654489940000000,1,6]]⟩
def wire : List Int := (([8,2,-11424070727493,28,0,0,0,1600632469146,0,0,1,1,0,1592867020152,0,1,0,7765448994,2,1,1,1592867020152,0,1,0,7765448994,3,2,1,3888403211209,0,2,2,-4591072382114,1,-4591072382114,5,2,1,1585101571158,0,1,1,15530897988,7,3,1,4587381714103] ++ ([0,2,5,-9006840428835,3,-2096935508682,9,2,1,582605001437,0,1,1,2020524037430,11,3,1,2878141192494,0,2,9,-6886608573171,3,3030786056145,13,3,1,574839552443,0,2,9,23296346982,5,3030786056145,15,4,1,3577119695388,0,3,13,-12009120571780,11,-2795914011576,7,4041048074860,23,4] ++ [1,1029404391728,0,1,7,14231909289500,31,5,1,19142373013,0,2,23,5051310093575,15,17789886611875,39,4,1,4583770239078,0,1,7,14445900100,47,5,1,3573508220363,0,2,39,5051310093575,15,18057375125,55,5,1,1025792916703,0,2,39,17789886611875,23,18057375125,63,6,1,15530897988])) ++ ([0,3,55,6061572112290,47,21347863934250,31,21668850150,67,3,1,3880637762215,0,1,3,23296346982,71,4,1,4579616265109,0,2,67,-2795914011576,7,31061795976,75,4,1,2870375743500,0,2,67,4041048074860,11,31061795976,79,5,1,3569354246394,0,3,75,-3494892514470,71,5051310093575,15,38827244970] ++ ([87,5,1,1021638942734,0,2,71,17789886611875,23,38827244970,95,6,1,11376924019,0,3,87,6061572112290,79,21347863934250,31,46592693964,103,5,1,4576004790084,0,2,71,18057375125,39,38827244970,111,6,1,3565742771369,0,3,103,6061572112290,79,21668850150,47,46592693964,119,6,1,1018027467709] ++ [0,3,103,21347863934250,87,21668850150,55,46592693964,127,7,1,7765448994,0,4,119,7071834131005,111,24905841256625,95,25280325175,63,54358142958,247,7,1,1010262018715,0,1,119,54358142958,255,8,1,0,0,2,247,8082096149720,127,62123591952])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,67,71,75,79,87,95,103,111,119,127,247,255],28,255,-11424070727493,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1600632469146,0,7966348484592,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,67,71,75,79,87,95,103,111,119,127,247,255]⟩] (HAppend.hAppend [⟨1,1592867020152,0,7958583035598,[(0, 7765448994)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,67,71,75,79,87,95,103,111,119,127,247,255]⟩] [⟨2,1592867020152,0,12729208103370,[(0, 7765448994)],[2,3,7,11,15,23,31,39,47,55,63,67,71,75,79,87,95,103,111,119,127,247,255]⟩])) (HAppend.hAppend [⟨3,3888403211209,0,17320280485484,[(2, -4591072382114),(1, -4591072382114)],[3,7,11,15,23,31,39,47,55,63,67,71,75,79,87,95,103,111,119,127,247,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,1585101571158,0,8945548707331,[(1, 15530897988)],[5,7,13,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,247,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,4587381714103,0,19417215994166,[(5, -9006840428835),(3, -2096935508682)],[7,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,247,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,582605001437,0,5938058998168,[(1, 2020524037430)],[9,11,13,15,31,47,63,75,79,95,111,127,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,2878141192494,0,15127969211390,[(9, -6886608573171),(3, 3030786056145)],[11,15,31,47,63,75,79,95,111,127,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,574839552443,0,5914762651186,[(9, 23296346982),(5, 3030786056145)],[13,15,31,47,63,79,95,111,127,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,3577119695388,0,17923883222966,[(13, -12009120571780),(11, -2795914011576),(7, 4041048074860)],[15,31,47,63,79,95,111,127,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,1029404391728,0,5185306704666,[(7, 14231909289500)],[23,31,55,63,87,95,119,127,247,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨11,19142373013,0,133996611091,[(23, 5051310093575),(15, 17789886611875)],[31,63,95,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨12,4583770239078,0,23967940459075,[(7, 14445900100)],[39,47,55,63,103,111,119,127,247,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,3573508220363,0,21464345669160,[(39, 5051310093575),(15, 18057375125)],[47,63,111,127,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,1025792916703,0,6178053847200,[(39, 17789886611875),(23, 18057375125)],[55,63,119,127,247,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨15,15530897988,0,116481734910,[(55, 6061572112290),(47, 21347863934250),(31, 21668850150)],[63,127,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨16,3880637762215,0,21142948629716,[(3, 23296346982)],[67,71,75,79,87,95,103,111,119,127,247,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨17,4579616265109,0,23938862641292,[(67, -2795914011576),(7, 31061795976)],[71,79,87,95,103,111,119,127,247,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨18,2870375743500,0,17940375336907,[(67, 4041048074860),(11, 31061795976)],[75,79,95,111,127,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨19,3569354246394,0,21435267851377,[(75, -3494892514470),(71, 5051310093575),(15, 38827244970)],[79,95,111,127,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨20,1021638942734,0,6148976029417,[(71, 17789886611875),(23, 38827244970)],[87,95,119,127,247,255]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨21,11376924019,0,87403917127,[(87, 6061572112290),(79, 21347863934250),(31, 46592693964)],[95,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨22,4576004790084,0,28481821657207,[(71, 18057375125),(39, 38827244970)],[103,111,119,127,247,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨23,3565742771369,0,24967964848577,[(103, 6061572112290),(79, 21668850150),(47, 46592693964)],[111,127,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨24,1018027467709,0,7133957722957,[(103, 21347863934250),(87, 21668850150),(55, 46592693964)],[119,127,247,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨25,7765448994,0,62123591952,[(119, 7071834131005),(111, 24905841256625),(95, 25280325175),(63, 54358142958)],[127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 119 (default : Site)) [⟨26,1010262018715,0,8082096149720,[(119, 54358142958)],[247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨27,0,0,0,[(247, 8082096149720),(127, 62123591952)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,39,47,55,63,67,71,75,79,87,95,103,111,119,127,247]⟩
def initial : Sparse.Cells := [(27, 146, 882713321953414),(26, 22, -14024713325108),(25, 124, 711228594582634),(24, 22, -15220592470184),(23, 37, -568101606933283),(22, 8, -150449181247523),(21, 37, 132108464994667),(20, 8, -18937644895573),(19, 18, -288895921011200),(18, 5, -66028454112790),(17, 5, -94083046410422),(16, 2, -31968162627262),(15, 28, 82888451579900),(14, 6, -17069584766072),(13, 11, -178151640509184),(12, 3, -56572903447636),(11, 11, 6675383553016),(10, 3, -13920513279436),(9, 8, -136877126343273),(8, 2, -17742473218453),(7, 3, -42235573023176),(6, 1, -9395781241069),(5, 3, -56616241147936),(4, 1, -11400774380511),(3, 2, -32014755321226),(2, 1, -11416305278499),(1, 1, -11416305278499),(0, 1, -11424070727493)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,2,[]⟩,⟨7,0,[]⟩,⟨9,4,[]⟩,⟨11,0,[]⟩,⟨13,1,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨67,0,[]⟩,⟨71,0,[]⟩,⟨75,0,[]⟩,⟨79,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩,⟨247,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R05620

namespace NOTTKernel.R05620
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R05620

namespace NOTTKernel.R05620
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R05620

namespace NOTTKernel.R05620
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R05620

namespace NOTTKernel.R05620
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05620

namespace NOTTKernel.R05620
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R05620

namespace NOTTKernel.R05620
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,3,119],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R05620
