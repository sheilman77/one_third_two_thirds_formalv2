import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R05634
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,5,55],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10006042793320,[],[[369219299349200000,0,3,4],[114630049868500000,0,6,7],[132023190945400000,4,1,2],[18496214760100000,7,4,5],[7101582317500000,3,6,7,6],[600405389730000000000,5,5,7],[1320231909454000000,27,8688],[7553491650000000,1,0],[7553491650000000,1,1],[7553491650000000,1,2],[7553491650000000,1,3],[7553491650000000,1,4],[7553491650000000,1,5],[7553491650000000,1,6],[7553491650000000,1,7]]⟩
def wire : List Int := (([8,6,-11959190714704,30,0,0,0,1422387585779,-7921391456724,0,1,1,0,1517745119623,-7921391456724,1,0,-95357533844,2,1,1,5287444152,0,1,0,1417100141627,3,2,1,100644977996,0,2,2,-190715067688,1,2834200283254,5,2,1,2747713268460,-7921391456724,1,1,-2459936297674,7,3,1,2390741934426] ++ ([0,2,5,1070914002102,3,-6870290869290,9,2,1,1516989770458,-7921391456724,1,1,1510698330,11,3,1,99889628831,0,2,9,4251300424881,3,2266047495,13,3,1,2746957919295,-7921391456724,2,9,-3689904446511,5,2266047495,15,4,1,2389986585261,0,3,13,1427885336136,11,-9160387825720,7,3021396660,23,4] ++ [1,80641691389,0,1,7,12932593965640,31,5,1,79886342224,0,2,23,3776745825,15,11550501215185,39,4,1,3038797281811,0,1,7,-2592221389540,47,5,1,3038041932646,0,2,39,3776745825,15,-3240276736925,55,5,1,728697038774,0,2,39,15242694208677,23,-3240276736925,63,6,1,727941689609])) ++ (([0,3,55,4532094990,47,13860601458222,31,-3888332084310,69,3,1,2669337624565,-7921391456724,1,5,235126931685,71,4,1,2312366290531,0,2,69,1427885336136,7,313502575580,77,4,1,2668582275400,-7921391456724,2,69,3021396660,13,313502575580,79,5,1,2311610941366,0,3,77,1784856670170,71,3776745825,15,391878219475] ++ [87,5,1,2266047494,0,2,71,15242694208677,23,391878219475,95,6,1,1510698329,0,3,87,4532094990,79,13860601458222,31,470253863370,103,5,1,2960421637916,0,2,71,-3240276736925,39,391878219475,111,6,1,2959666288751,0,3,103,4532094990,79,-3888332084310,47,470253863370,119,6,1,650321394879]) ++ ([0,3,103,17552794451714,87,-3888332084310,55,470253863370,127,7,1,649566045714,0,4,119,5287444155,111,16170701701259,95,-4536387431695,63,548629507265,183,6,1,79130993060,0,1,55,5043696772969,191,7,1,78375643895,0,2,183,5287444155,63,5693262818683,247,7,1,755349165,0,2,183,548629507265] ++ [119,4546962319998,255,8,1,0,0,3,247,6042793320,191,627005151160,127,5196528365712])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,69,71,77,79,87,95,103,111,119,127,183,191,247,255],30,255,-11959190714704,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1422387585779,-7921391456724,4749159308286,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,69,71,77,79,87,95,103,111,119,127,183,191,247,255]⟩] (HAppend.hAppend [⟨1,1517745119623,-7921391456724,6356974517601,[(0, -95357533844)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,69,71,77,79,87,95,103,111,119,127,183,191,247,255]⟩] [⟨2,5287444152,0,3332059166659,[(0, 1417100141627)],[2,3,7,11,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,183,191,247,255]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,100644977996,0,3522774234347,[(2, -190715067688),(1, 2834200283254)],[3,7,11,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,183,191,247,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,2747713268460,-7921391456724,13754831411334,[(1, -2459936297674)],[5,7,13,15,23,31,39,47,55,63,69,71,77,79,87,95,103,111,119,127,183,191,247,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,2390741934426,0,12683917409232,[(5, 1070914002102),(3, -6870290869290)],[7,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,183,191,247,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,1516989770458,-7921391456724,7771808611733,[(1, 1510698330)],[9,11,13,15,31,47,63,77,79,95,111,127,191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,99889628831,0,3520508186852,[(9, 4251300424881),(3, 2266047495)],[11,15,31,47,63,79,95,111,127,191,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,2746957919295,-7921391456724,14108781348708,[(9, -3689904446511),(5, 2266047495)],[13,15,31,47,63,77,79,95,111,127,191,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,2389986585261,0,12680896012572,[(13, 1427885336136),(11, -9160387825720),(7, 3021396660)],[15,31,47,63,79,95,111,127,191,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,80641691389,0,1056551248482,[(7, 12932593965640)],[23,31,55,63,87,95,119,127,183,191,247,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨11,79886342224,0,1130394797387,[(23, 3776745825),(15, 11550501215185)],[31,63,95,127,191,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨12,3038797281811,0,19609536077024,[(7, -2592221389540)],[39,47,55,63,103,111,119,127,183,191,247,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,3038041932646,0,19605759331199,[(39, 3776745825),(15, -3240276736925)],[47,63,111,127,191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,728697038774,0,5023258976688,[(39, 15242694208677),(23, -3240276736925)],[55,63,119,127,183,191,247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,727941689609,0,5745157872977,[(55, 4532094990),(47, 13860601458222),(31, -3888332084310)],[63,127,191,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨16,2669337624565,-7921391456724,15952404474200,[(5, 235126931685)],[69,71,77,79,87,95,103,111,119,127,247,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,2312366290531,0,14524519138064,[(69, 1427885336136),(7, 313502575580)],[71,79,87,95,103,111,119,127,247,255]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨18,2668582275400,-7921391456724,16305599062409,[(69, 3021396660),(13, 313502575580)],[77,79,95,111,127,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,2311610941366,0,14520742392239,[(77, 1784856670170),(71, 3776745825),(15, 391878219475)],[79,95,111,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨20,2266047494,0,664673029007,[(71, 15242694208677),(23, 391878219475)],[87,95,119,127,247,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨21,1510698329,0,660140934017,[(87, 4532094990),(79, 13860601458222),(31, 470253863370)],[95,127,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨22,2960421637916,0,21371762161961,[(71, -3240276736925),(39, 391878219475)],[103,111,119,127,247,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨23,2959666288751,0,21367230066971,[(103, 4532094990),(79, -3888332084310),(47, 470253863370)],[111,127,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨24,650321394879,0,4553005113318,[(103, 17552794451714),(87, -3888332084310),(55, 470253863370)],[119,127,247,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨25,649566045714,0,5196528365712,[(119, 5287444155),(111, 16170701701259),(95, -4536387431695),(63, 548629507265)],[127,255]⟩] (List.replicate 55 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨26,79130993060,0,554672300585,[(55, 5043696772969)],[183,191,247,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨27,78375643895,0,627005151160,[(183, 5287444155),(63, 5693262818683)],[191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 55 (default : Site)) [⟨28,755349165,0,6042793320,[(183, 548629507265),(119, 4546962319998)],[247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨29,0,0,0,[(247, 6042793320),(191, 627005151160),(127, 5196528365712)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,39,47,55,63,69,71,77,79,87,95,103,111,119,127,183,191,247]⟩
def initial : Sparse.Cells := [(29, 174, 130199443731878),(28, 26, 37484384839288),(27, 34, -11332408378330),(26, 6, 3015939003852),(25, 114, -509832054186008),(24, 20, -59762577608114),(23, 33, -613659397129069),(22, 7, -125747712787074),(21, 33, -62018394460721),(20, 7, -5241382939126),(19, 15, -224207212888512),(18, 3, -67668665932345),(17, 4, -59048270440420),(16, 1, -22200749071261),(15, 28, -173791430970236),(14, 6, -27246241633962),(13, 11, -210584007350833),(12, 3, -54913970057379),(11, 11, -45683337668413),(10, 3, -8339523991839),(9, 8, -129759153635529),(8, 2, -46097943408904),(7, 3, -27750358636406),(6, 1, -19974429006942),(5, 3, -47137305888759),(4, 1, -22435876002946),(3, 2, -19953153606059),(2, 1, -10542090573077),(1, 1, -19975939705272),(0, 1, -19880582171428)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,95,[]⟩]
def batchB001 : List Choice := [⟨3,41,[]⟩,⟨5,39,[]⟩]
def batchB003 : List Choice := [⟨7,20,[]⟩,⟨9,50,[]⟩,⟨11,12,[]⟩]
def batchB006 : List Choice := [⟨13,13,[]⟩,⟨15,6,[]⟩,⟨23,22,[]⟩,⟨31,5,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨69,6,[]⟩,⟨71,0,[]⟩,⟨77,3,[]⟩,⟨79,2,[]⟩,⟨87,4,[]⟩,⟨95,1,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩,⟨183,0,[]⟩,⟨191,0,[]⟩,⟨247,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB003 batchB006))⟩
end NOTTKernel.R05634

namespace NOTTKernel.R05634
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R05634

namespace NOTTKernel.R05634
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R05634

namespace NOTTKernel.R05634
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R05634

namespace NOTTKernel.R05634
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05634

namespace NOTTKernel.R05634
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05634

namespace NOTTKernel.R05634
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05634

namespace NOTTKernel.R05634
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB006 : batchB006.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05634

namespace NOTTKernel.R05634
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB003 passB006))
end NOTTKernel.R05634

namespace NOTTKernel.R05634
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,5,55],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R05634
