import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R05615
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,3,79],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10091140127079,[],[[37043655320060000,7,4,5],[31478172339970000,7,5,6],[15853011328830000000,1,7],[1573908616998000000000,5,6,7],[113925158850000000,1,0],[113925158850000000,1,1],[113925158850000000,1,2],[113925158850000000,1,3],[113925158850000000,1,4],[113925158850000000,1,5],[113925158850000000,1,6]]⟩
def wire : List Int := (([8,2,-12983061121388,30,0,0,0,1665048744076,0,0,1,1,0,1653656228191,0,1,0,11392515885,2,1,1,1653656228191,0,1,0,11392515885,3,2,1,3998562302814,0,2,2,-4689812149246,1,-4689812149246,5,2,1,1642263712306,0,1,1,22785031770,7,3,1,4907889839910] ++ ([0,2,5,-9796878382812,3,-2727982611288,9,2,1,1642263712306,0,1,1,22785031770,11,3,1,3987169786929,0,2,9,-7034718223869,3,34177547655,13,3,1,1630871196421,0,2,9,34177547655,5,34177547655,15,4,1,4896497324025,0,3,13,-13062504510416,11,-3637310148384,7,45570063540,23,4] ++ [1,271411739039,0,1,7,18545912403484,31,5,1,260019223154,0,2,23,56962579425,15,23182390504355,39,4,1,4670655648525,0,1,7,948936765540,47,5,1,4659263132640,0,2,39,56962579425,15,1186170956925,55,5,1,34177547654,0,2,39,23182390504355,23,1186170956925,63,6,1,22785031769])) ++ (([0,3,55,68355095310,47,27818868605226,31,1423405148310,67,3,1,3987169786930,0,1,3,34177547652,71,4,1,4896497324026,0,2,67,-3637310148384,7,45570063536,75,4,1,3975777271045,0,2,67,45570063540,11,45570063536,79,5,1,4885104808141,0,3,75,-4546637685480,71,56962579425,15,56962579420] ++ [87,5,1,260019223155,0,2,71,23182390504355,23,56962579420,95,6,1,248626707270,0,3,87,68355095310,79,27818868605226,31,68355095304,103,5,1,4659263132641,0,2,71,1186170956925,39,56962579420,111,6,1,4647870616756,0,3,103,68355095310,79,1423405148310,47,68355095304,119,6,1,22785031770]) ++ ([0,3,103,27818868605226,87,1423405148310,55,68355095304,127,7,1,11392515885,0,4,119,79747611195,111,32455346706097,95,1660639339695,63,79747611188,207,6,1,4873712292256,0,1,79,68355095310,223,7,1,237234191385,0,2,207,32455346706097,95,79747611195,239,7,1,4636478100871,0,2,207,1660639339695] ++ [111,79747611195,255,8,1,0,0,3,239,37091824806968,223,1897873531080,127,91140127080])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,67,71,75,79,87,95,103,111,119,127,207,223,239,255],30,255,-12983061121388,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1665048744076,0,10208625358830,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,67,71,75,79,87,95,103,111,119,127,207,223,239,255]⟩] (HAppend.hAppend [⟨1,1653656228191,0,10197232842945,[(0, 11392515885)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,67,71,75,79,87,95,103,111,119,127,207,223,239,255]⟩] [⟨2,1653656228191,0,12553531433453,[(0, 11392515885)],[2,3,7,11,15,23,31,39,47,55,63,67,71,75,79,87,95,103,111,119,127,207,223,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,3998562302814,0,17243343582699,[(2, -4689812149246),(1, -4689812149246)],[3,7,11,15,23,31,39,47,55,63,67,71,75,79,87,95,103,111,119,127,207,223,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,1642263712306,0,10174447811175,[(1, 22785031770)],[5,7,13,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,207,223,239,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,4907889839910,0,19971326193987,[(5, -9796878382812),(3, -2727982611288)],[7,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,1642263712306,0,11748356428172,[(1, 22785031770)],[9,11,13,15,31,47,63,75,79,95,111,127,207,223,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,3987169786929,0,21139373242549,[(9, -7034718223869),(3, 34177547655)],[11,15,31,47,63,75,79,95,111,127,207,223,239,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,1630871196421,0,11714178880517,[(9, 34177547655),(5, 34177547655)],[13,15,31,47,63,79,95,111,127,207,223,239,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,4896497324025,0,24776683390933,[(13, -13062504510416),(11, -3637310148384),(7, 45570063540)],[15,31,47,63,79,95,111,127,207,223,239,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,271411739039,0,1425413790503,[(7, 18545912403484)],[23,31,55,63,87,95,119,127,223,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨11,260019223154,0,1594292886578,[(23, 56962579425),(15, 23182390504355)],[31,63,95,127,223,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨12,4670655648525,0,23421633337933,[(7, 948936765540)],[39,47,55,63,103,111,119,127,239,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,4659263132640,0,27989756343494,[(39, 56962579425),(15, 1186170956925)],[47,63,111,127,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,34177547654,0,239242833578,[(39, 23182390504355),(23, 1186170956925)],[55,63,119,127,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,22785031769,0,170887738268,[(55, 68355095310),(47, 27818868605226),(31, 1423405148310)],[63,127,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨16,3987169786930,0,21139373242556,[(3, 34177547652)],[67,71,75,79,87,95,103,111,119,127,207,223,239,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,4896497324026,0,24776683390940,[(67, -3637310148384),(7, 45570063536)],[71,79,87,95,103,111,119,127,207,223,239,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨18,3975777271045,0,25024010386521,[(67, 45570063540),(11, 45570063536)],[75,79,95,111,127,207,223,239,255]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,4885104808141,0,29570648072001,[(75, -4546637685480),(71, 56962579425),(15, 56962579420)],[79,95,111,127,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨20,260019223155,0,1594292886585,[(71, 23182390504355),(23, 56962579420)],[87,95,119,127,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨21,248626707270,0,1751779466775,[(87, 68355095310),(79, 27818868605226),(31, 68355095304)],[95,127,223,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨22,4659263132641,0,27989756343501,[(71, 1186170956925),(39, 56962579420)],[103,111,119,127,239,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨23,4647870616756,0,32546486833177,[(103, 68355095310),(79, 1423405148310),(47, 68355095304)],[111,127,239,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨24,22785031770,0,170887738275,[(103, 27818868605226),(87, 1423405148310),(55, 68355095304)],[119,127,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨25,11392515885,0,91140127080,[(119, 79747611195),(111, 32455346706097),(95, 1660639339695),(63, 79747611188)],[127,255]⟩] (List.replicate 79 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨26,4873712292256,0,34353220237177,[(79, 68355095310)],[207,223,239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨27,237234191385,0,1897873531080,[(207, 32455346706097),(95, 79747611195)],[223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨28,4636478100871,0,37091824806968,[(207, 1660639339695),(111, 79747611195)],[239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨29,0,0,0,[(239, 37091824806968),(223, 1897873531080),(127, 91140127080)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,39,47,55,63,67,71,75,79,87,95,103,111,119,127,207,223,239]⟩
def initial : Sparse.Cells := [(29, 234, 2086458332113116),(28, 55, -1131345666659857),(27, 55, 289610116104121),(26, 18, -398436990924533),(25, 124, 772459098318292),(24, 22, 80674517608594),(23, 37, -765750845464049),(22, 8, -160493341078087),(21, 37, 100900204704693),(20, 8, 2278683572895),(19, 18, -399667382640113),(18, 5, -90264964308296),(17, 5, -105917205208973),(16, 2, -35254606414194),(15, 28, 90356357215196),(14, 6, 4540854513674),(13, 11, -232510161226253),(12, 3, -60677878391999),(11, 11, -3749477932981),(10, 3, -7886951478167),(9, 8, -181492538227929),(8, 2, -25829412052156),(7, 3, -55238208211790),(6, 1, -12948883573733),(5, 3, -63524688688619),(4, 1, -12948883573733),(3, 2, -35322961509498),(2, 1, -12971668605503),(1, 1, -12971668605503),(0, 1, -12983061121388)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,1,[]⟩,⟨7,0,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨23,4,[1]⟩,⟨31,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨67,0,[]⟩,⟨71,0,[]⟩,⟨75,0,[]⟩,⟨79,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩,⟨207,0,[]⟩,⟨223,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R05615

namespace NOTTKernel.R05615
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R05615

namespace NOTTKernel.R05615
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R05615

namespace NOTTKernel.R05615
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R05615

namespace NOTTKernel.R05615
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05615

namespace NOTTKernel.R05615
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R05615

namespace NOTTKernel.R05615
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,3,79],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R05615
