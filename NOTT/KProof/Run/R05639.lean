import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R05639
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,5,79],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10091493528392,[],[[7311698246360000,7,4,5],[15320537163280000,7,5,6],[2317207543841000000000,5,6,7],[3102361371354000,12,4,6],[2317207543841000000,27,8688],[114366910490000000,1,0],[114366910490000000,1,1],[114366910490000000,1,2],[114366910490000000,1,3],[114366910490000000,1,4],[114366910490000000,1,5],[114366910490000000,1,6],[114366910490000000,1,7]]⟩
def wire : List Int := (([8,6,-15680575977338,30,0,0,0,2408701072231,-13903245263046,0,1,1,0,2397264381182,-13903245263046,1,0,11436691049,2,1,1,2397264381182,0,1,0,11436691049,3,2,1,2385827690133,0,2,2,22873382098,1,22873382098,5,2,1,5083827185168,-13903245263046,1,1,-5373125607972,7,3,1,5254122754033] ++ ([0,2,5,-510886706595,3,-8604885191700,9,2,1,2385827690133,-13903245263046,1,1,22873382098,11,3,1,2374390999084,0,2,9,34310073147,3,34310073147,13,3,1,5072390494119,-13903245263046,2,9,-8059688411958,5,34310073147,15,4,1,5242686062984,0,3,13,-681182275460,11,-11473180255600,7,45746764196,23,4] ++ [1,1227422607081,0,1,7,16106800587808,31,5,1,1215985916032,0,2,23,57183455245,15,20133500734760,39,4,1,4061010220099,0,1,7,4772450135736,47,5,1,4049573529050,0,2,39,57183455245,15,5965562669670,55,5,1,34310073147,0,2,39,20133500734760,23,5965562669670,63,6,1,22873382098])) ++ (([0,3,55,68620146294,47,24160200881712,31,7158675203604,69,3,1,5072390494119,-13903245263046,1,5,34310073147,71,4,1,5242686062984,0,2,69,-681182275460,7,45746764196,77,4,1,5060953803070,-13903245263046,2,69,45746764196,13,45746764196,79,5,1,5231249371935,0,3,77,-851477844325,71,57183455245,15,57183455245] ++ [87,5,1,1215985916032,0,2,71,20133500734760,23,57183455245,95,6,1,1204549224983,0,3,87,68620146294,79,24160200881712,31,68620146294,103,5,1,4049573529050,0,2,71,5965562669670,39,57183455245,111,6,1,4038136838001,0,3,103,68620146294,79,7158675203604,47,68620146294,119,6,1,22873382098]) ++ ([0,3,103,24160200881712,87,7158675203604,55,68620146294,127,7,1,11436691049,0,4,119,80056837343,111,28186901028664,95,8351787737538,63,80056837343,207,6,1,5219812680886,0,1,79,68620146294,223,7,1,1193112533934,0,2,207,28186901028664,95,80056837343,239,7,1,4026700146952,0,2,207,8351787737538] ++ [111,80056837343,255,8,1,0,0,3,239,32213601175616,223,9544900271472,127,91493528392])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,69,71,77,79,87,95,103,111,119,127,207,223,239,255],30,255,-15680575977338,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2408701072231,-13903245263046,13741958650954,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,69,71,77,79,87,95,103,111,119,127,207,223,239,255]⟩] (HAppend.hAppend [⟨1,2397264381182,-13903245263046,13730521959905,[(0, 11436691049)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,69,71,77,79,87,95,103,111,119,127,207,223,239,255]⟩] [⟨2,2397264381182,0,13730521959905,[(0, 11436691049)],[2,3,7,11,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,207,223,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,2385827690133,0,13707648577807,[(2, 22873382098),(1, 22873382098)],[3,7,11,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,207,223,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,5083827185168,-13903245263046,21801647062912,[(1, -5373125607972)],[5,7,13,15,23,31,39,47,55,63,69,71,77,79,87,95,103,111,119,127,207,223,239,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,5254122754033,0,22312533769507,[(5, -510886706595),(3, -8604885191700)],[7,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,2385827690133,-13903245263046,16024856121646,[(1, 22873382098)],[9,11,13,15,31,47,63,77,79,95,111,127,207,223,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,2374390999084,0,15990546048499,[(9, 34310073147),(3, 34310073147)],[11,15,31,47,63,79,95,111,127,207,223,239,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,5072390494119,-13903245263046,26782544028639,[(9, -8059688411958),(5, 34310073147)],[13,15,31,47,63,77,79,95,111,127,207,223,239,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,5242686062984,0,27463726304099,[(13, -681182275460),(11, -11473180255600),(7, 45746764196)],[15,31,47,63,79,95,111,127,207,223,239,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,1227422607081,0,6205733181699,[(7, 16106800587808)],[23,31,55,63,87,95,119,127,223,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨11,1215985916032,0,7330225569339,[(23, 57183455245),(15, 20133500734760)],[31,63,95,127,223,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨12,4061010220099,0,20373671246789,[(7, 4772450135736)],[39,47,55,63,103,111,119,127,239,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,4049573529050,0,24331751247447,[(39, 57183455245),(15, 5965562669670)],[47,63,111,127,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,34310073147,0,240170512029,[(39, 20133500734760),(23, 5965562669670)],[55,63,119,127,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,22873382098,0,171550365735,[(55, 68620146294),(47, 24160200881712),(31, 7158675203604)],[63,127,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨16,5072390494119,-13903245263046,26782544028639,[(5, 34310073147)],[69,71,77,79,87,95,103,111,119,127,207,223,239,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,5242686062984,0,27463726304099,[(69, -681182275460),(7, 45746764196)],[71,79,87,95,103,111,119,127,207,223,239,255]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨18,5060953803070,-13903245263046,31752004303317,[(69, 45746764196),(13, 45746764196)],[77,79,95,111,127,207,223,239,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,5231249371935,0,32603482147642,[(77, -851477844325),(71, 57183455245),(15, 57183455245)],[79,95,111,127,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨20,1215985916032,0,7330225569339,[(71, 20133500734760),(23, 57183455245)],[87,95,119,127,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨21,1204549224983,0,8443281265930,[(87, 68620146294),(79, 24160200881712),(31, 68620146294)],[95,127,223,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨22,4049573529050,0,24331751247447,[(71, 5965562669670),(39, 57183455245)],[103,111,119,127,239,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨23,4038136838001,0,28278394557056,[(103, 68620146294),(79, 7158675203604),(47, 68620146294)],[111,127,239,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨24,22873382098,0,171550365735,[(103, 24160200881712),(87, 7158675203604),(55, 68620146294)],[119,127,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨25,11436691049,0,91493528392,[(119, 80056837343),(111, 28186901028664),(95, 8351787737538),(63, 80056837343)],[127,255]⟩] (List.replicate 79 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨26,5219812680886,0,37731801300136,[(79, 68620146294)],[207,223,239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨27,1193112533934,0,9544900271472,[(207, 28186901028664),(95, 80056837343)],[223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨28,4026700146952,0,32213601175616,[(207, 8351787737538),(111, 80056837343)],[239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨29,0,0,0,[(239, 32213601175616),(223, 9544900271472),(127, 91493528392)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,39,47,55,63,69,71,77,79,87,95,103,111,119,127,207,223,239]⟩
def initial : Sparse.Cells := [(29, 210, 1896380557809710),(28, 48, -803460519032214),(27, 48, -12889575000192),(26, 15, -355280799586203),(25, 114, 697892320145204),(24, 20, 64519386014920),(23, 33, -576098411141400),(22, 7, -123311652937639),(21, 33, -83054166476268),(20, 7, -32636849321063),(19, 15, -356310101780613),(18, 3, -107294359454927),(17, 4, -91607350596624),(16, 1, -34911200084160),(15, 28, 82906054270822),(14, 6, 824034798646),(13, 11, -205091947110500),(12, 3, -55738103385430),(11, 11, -57745391233564),(10, 3, -21735052029214),(9, 8, -197249895448165),(8, 2, -72520399663355),(7, 3, -46835867493132),(6, 1, -29549511167237),(5, 3, -70055453792638),(4, 1, -34945510157307),(3, 2, -31292531808382),(2, 1, -15669139286289),(1, 1, -29572384549335),(0, 1, -29583821240384)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,3,[]⟩,⟨7,0,[]⟩,⟨9,3,[]⟩,⟨11,0,[]⟩,⟨13,1,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨69,1,[]⟩,⟨71,0,[]⟩,⟨77,0,[]⟩,⟨79,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩,⟨207,0,[]⟩,⟨223,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R05639

namespace NOTTKernel.R05639
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R05639

namespace NOTTKernel.R05639
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R05639

namespace NOTTKernel.R05639
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R05639

namespace NOTTKernel.R05639
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05639

namespace NOTTKernel.R05639
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R05639

namespace NOTTKernel.R05639
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,5,79],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R05639
