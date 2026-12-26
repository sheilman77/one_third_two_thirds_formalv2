import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01321
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,31,23,2],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10042342092944,[],[[36726904120830000,7,5,6],[30728006011400000,7,6,7],[162725449338850000000,25,7,20,173],[52927616180000000,1,0],[52927616180000000,1,1],[52927616180000000,1,2],[52927616180000000,1,3],[52927616180000000,1,4],[52927616180000000,1,5],[52927616180000000,1,6],[52927616180000000,1,7]]⟩
def wire : List Int := (([8,4,-25512302714043,27,0,0,0,3296851079719,0,0,1,1,1,3291558318101,0,1,0,5292761618,2,1,1,4055302907515,0,1,0,-758451827796,3,2,1,4050010145897,0,2,2,10585523236,1,-1516903655592,5,2,1,3286265556483,0,1,1,10585523236,7,3,1,4044717384279] ++ ([0,2,5,-2275355483388,3,15878284854,9,2,1,3286265556483,0,1,1,10585523236,11,3,1,4044717384279,0,2,9,-2275355483388,3,15878284854,13,3,1,3280972794865,0,2,9,15878284854,5,15878284854,15,4,1,4039424622661,0,3,13,-3033807311184,11,21171046472,7,21171046472,23,4] ++ [1,4952271824585,0,1,7,-3630217761224,31,5,1,4946979062967,0,2,23,26463808090,15,-4537772201530,63,6,1,356148687343,0,1,31,27544982253744,87,5,1,4783124284497,0,1,23,845737700440,95,6,1,4777831522879,0,2,87,31756569708,31,1014885240528,127,7,1,187001147255,0,2])) ++ ([95,32135812629368,63,1184032780616,130,2,1,3868301760260,0,1,2,374002294510,131,3,1,3863008998642,0,2,130,15878284854,3,561003441765,135,4,1,3857716237024,0,2,131,21171046472,7,748004589020,139,4,1,3857716237024,0,2,131,21171046472,11,748004589020,143,5,1,3852423475406,0,3] ++ ([139,26463808090,135,26463808090,15,935005736275,151,5,1,4765270677330,0,2,135,-4537772201530,23,935005736275,159,6,1,4759977915712,0,3,151,31756569708,143,-5445326641836,31,1122006883530,191,7,1,169147540088,0,2,159,32135812629368,63,1309008030785,215,6,1,4596123137242,0,2,151,1014885240528,87,1122006883530] ++ [223,7,1,4590830375624,0,3,215,37049331326,159,1184032780616,95,1309008030785,255,8,1,0,0,3,223,36726643004992,191,1353180320704,127,1496009178040])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,63,87,95,127,130,131,135,139,143,151,159,191,215,223,255],27,255,-25512302714043,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3296851079719,0,22667347662227,[],[0,1,2,3,5,7,9,11,13,15,23,31,63,87,95,127,130,131,135,139,143,151,159,191,215,223,255]⟩] (HAppend.hAppend [⟨1,3291558318101,0,22662054900609,[(0, 5292761618)],[1,3,5,7,9,11,13,15,23,31,63,87,95,127,131,135,139,143,151,159,191,215,223,255]⟩] [⟨2,4055302907515,0,25717033258265,[(0, -758451827796)],[2,3,7,11,15,23,31,63,87,95,127,130,131,135,139,143,151,159,191,215,223,255]⟩])) (HAppend.hAppend [⟨3,4050010145897,0,25706447735029,[(2, 10585523236),(1, -1516903655592)],[3,7,11,15,23,31,63,87,95,127,131,135,139,143,151,159,191,215,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,3286265556483,0,22651469377373,[(1, 10585523236)],[5,7,13,15,23,31,63,87,95,127,135,143,151,159,191,215,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,4044717384279,0,25690569450175,[(5, -2275355483388),(3, 15878284854)],[7,15,23,31,63,87,95,127,135,143,151,159,191,215,223,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨6,3286265556483,0,22651469377373,[(1, 10585523236)],[9,11,13,15,31,63,95,127,139,143,159,191,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,4044717384279,0,25690569450175,[(9, -2275355483388),(3, 15878284854)],[11,15,31,63,95,127,139,143,159,191,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,3280972794865,0,22635591092519,[(9, 15878284854),(5, 15878284854)],[13,15,31,63,95,127,143,159,191,223,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,4039424622661,0,25669398403703,[(13, -3033807311184),(11, 21171046472),(7, 21171046472)],[15,31,63,95,127,143,159,191,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,4952271824585,0,30233634413323,[(7, -3630217761224)],[23,31,63,87,95,127,151,159,191,215,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨11,4946979062967,0,30207170605233,[(23, 26463808090),(15, -4537772201530)],[31,63,95,127,159,191,223,255]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨12,356148687343,0,2662188351489,[(31, 27544982253744)],[63,127,191,255]⟩] (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨13,4783124284497,0,33663578377116,[(23, 845737700440)],[87,95,127,215,223,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨14,4777831522879,0,33631821807408,[(87, 31756569708),(31, 1014885240528)],[95,127,223,255]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨15,187001147255,0,1496009178040,[(95, 32135812629368),(63, 1184032780616)],[127,255]⟩] (HAppend.hAppend (List.replicate 2 (default : Site)) [⟨16,3868301760260,0,28107179447652,[(2, 374002294510)],[130,131,135,139,143,151,159,191,215,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend [⟨17,3863008998642,0,28091301162798,[(130, 15878284854),(3, 561003441765)],[131,135,139,143,151,159,191,215,223,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨18,3857716237024,0,28070130116326,[(131, 21171046472),(7, 748004589020)],[135,143,151,159,191,215,223,255]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨19,3857716237024,0,28070130116326,[(131, 21171046472),(11, 748004589020)],[139,143,159,191,223,255]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,3852423475406,0,28043666308236,[(139, 26463808090),(135, 26463808090),(15, 935005736275)],[143,159,191,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨21,4765270677330,0,33520749519780,[(135, -4537772201530),(23, 935005736275)],[151,159,191,215,223,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨22,4759977915712,0,33488992950072,[(151, 31756569708),(143, -5445326641836),(31, 1122006883530)],[159,191,223,255]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨23,169147540088,0,1353180320704,[(159, 32135812629368),(63, 1309008030785)],[191,255]⟩] (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨24,4596123137242,0,36763692336318,[(151, 1014885240528),(87, 1122006883530)],[215,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨25,4590830375624,0,36726643004992,[(215, 37049331326),(159, 1184032780616),(95, 1309008030785)],[223,255]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨26,0,0,0,[(223, 36726643004992),(191, 1353180320704),(127, 1496009178040)],[255]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,23,31,63,87,95,127,130,131,135,139,143,151,159,191,215,223]⟩
def initial : Sparse.Cells := [(26, 142, 588422871167924),(25, 66, -1950180752082262),(24, 12, -349973462358593),(23, 51, 14605631746237),(22, 40, -1241133328545987),(21, 9, -273095904022094),(20, 20, -524671338521060),(19, 6, -156759528768578),(18, 6, -156759528768578),(17, 3, -78042949705565),(16, 1, -25896752247329),(15, 25, -6372872632427),(14, 14, -425205976809224),(13, 3, -89377546151841),(12, 11, -44092633221131),(11, 11, -347087438012315),(10, 3, -91914759253161),(9, 8, -218949892571184),(8, 2, -50961092288670),(7, 3, -81024105969489),(6, 1, -25496424429189),(5, 3, -81024105969489),(4, 1, -25496424429189),(3, 2, -53284082626620),(2, 1, -26270754541839),(1, 1, -25507009952425),(0, 1, -25512302714043)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨63,3,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨130,0,[]⟩,⟨131,0,[]⟩,⟨135,0,[]⟩,⟨139,0,[]⟩,⟨143,0,[]⟩,⟨151,0,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨215,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R01321

namespace NOTTKernel.R01321
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01321

namespace NOTTKernel.R01321
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01321

namespace NOTTKernel.R01321
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01321

namespace NOTTKernel.R01321
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01321

namespace NOTTKernel.R01321
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R01321

namespace NOTTKernel.R01321
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,31,23,2],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01321
