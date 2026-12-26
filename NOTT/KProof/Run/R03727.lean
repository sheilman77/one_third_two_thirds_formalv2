import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R03727
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,2,13,47],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10088931740920,[],[[48622443245490000,7,4,5],[2866278185180000000,1,6],[27377623955390000000,1,7],[2135598396624000000000,5,5,7],[111164676150000000,1,0],[111164676150000000,1,1],[111164676150000000,1,2],[111164676150000000,1,3],[111164676150000000,1,4],[111164676150000000,1,5]]⟩
def wire : List Int := (([8,2,-26725964094075,28,0,0,0,3091089019746,0,0,1,1,0,3079972552131,0,1,0,11116467615,2,1,1,6424081775622,0,1,0,-3332992755876,3,2,1,6412965308007,0,2,2,22232935230,1,-6665985511752,5,2,1,3068856084516,0,1,1,22232935230,7,3,1,6401848840392] ++ ([0,2,5,-9998978267628,3,33349402845,9,2,1,3068856084516,0,1,1,22232935230,11,3,1,6401848840392,0,2,9,-9998978267628,3,33349402845,13,3,1,3057739616901,0,2,9,33349402845,5,33349402845,15,4,1,6390732372777,0,3,13,-13331971023504,11,44465870460,7,44465870460,23,4] ++ [1,319977221362,0,1,7,24327486476120,31,5,1,308860753747,0,2,23,55582338075,15,30409358095150,34,2,1,7004012839308,0,1,2,-1159862127372,35,3,1,6992896371693,0,2,34,33349402845,3,-1739793191058,39,4,1,6981779904078,0,2,35,44465870460,7,-2319724254744,43,4,1,6981779904078])) ++ ([0,2,35,44465870460,11,-2319724254744,47,5,1,6970663436463,0,3,43,55582338075,39,55582338075,15,-2899655318430,55,5,1,899908285048,0,2,39,30409358095150,23,-2899655318430,63,6,1,888791817433,0,3,55,66698805690,47,36491229714180,31,-3479586382116,77,4,1,2771111798383,0,1,13,1146511274072] ++ ([79,5,1,6104104554259,0,2,77,-16664963779380,15,1433139092590,95,6,1,22232935229,0,2,79,36491229714180,31,1719766911108,111,6,1,6684035617945,0,2,79,-3479586382116,47,1719766911108,127,7,1,602163998915,0,3,111,42573101333210,95,-4059517445802,63,2006394729626,175,6,1,6368499437548,0,1] ++ [47,3612983993490,191,7,1,286627818518,0,2,175,42573101333210,63,4215147992405,239,7,1,6081871619030,0,2,175,2006394729626,111,4215147992405,255,8,1,0,0,3,239,48654972952240,191,2293022548144,127,4817311991320])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,77,79,95,111,127,175,191,239,255],28,255,-26725964094075,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3091089019746,0,16895001406038,[],[0,1,2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,77,79,95,111,127,175,191,239,255]⟩] (HAppend.hAppend [⟨1,3079972552131,0,16883884938423,[(0, 11116467615)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,77,79,95,111,127,175,191,239,255]⟩] [⟨2,6424081775622,0,26916212608896,[(0, -3332992755876)],[2,3,7,11,15,23,31,34,35,39,43,47,55,63,79,95,111,127,175,191,239,255]⟩])) (HAppend.hAppend [⟨3,6412965308007,0,26893979673666,[(2, 22232935230),(1, -6665985511752)],[3,7,11,15,23,31,35,39,43,47,55,63,79,95,111,127,175,191,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,3068856084516,0,16861652003193,[(1, 22232935230)],[5,7,13,15,23,31,39,47,55,63,77,79,95,111,127,175,191,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,6401848840392,0,26860630270821,[(5, -9998978267628),(3, 33349402845)],[7,15,23,31,39,47,55,63,79,95,111,127,175,191,239,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨6,3068856084516,0,19588297931117,[(1, 22232935230)],[9,11,13,15,31,43,47,63,77,79,95,111,127,175,191,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,6401848840392,0,32931385422236,[(9, -9998978267628),(3, 33349402845)],[11,15,31,43,47,63,79,95,111,127,175,191,239,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,3057739616901,0,19554948528272,[(9, 33349402845),(5, 33349402845)],[13,15,31,47,63,77,79,95,111,127,175,191,239,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,6390732372777,0,32886919551776,[(13, -13331971023504),(11, 44465870460),(7, 44465870460)],[15,31,47,63,79,95,111,127,175,191,239,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,319977221362,0,2533143794701,[(7, 24327486476120)],[23,31,55,63,95,127,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨11,308860753747,0,2477561456626,[(23, 55582338075),(15, 30409358095150)],[31,63,95,127,191,255]⟩] (List.replicate 2 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,7004012839308,0,37062042714694,[(2, -1159862127372)],[34,35,39,43,47,55,63,111,127,175,191,239,255]⟩] [⟨13,6992896371693,0,37028693311849,[(34, 33349402845),(3, -1739793191058)],[35,39,43,47,55,63,111,127,175,191,239,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨14,6981779904078,0,36984227441389,[(35, 44465870460),(7, -2319724254744)],[39,47,55,63,111,127,175,191,239,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨15,6981779904078,0,43054982592804,[(35, 44465870460),(11, -2319724254744)],[43,47,63,111,127,175,191,239,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨16,6970663436463,0,42999400254729,[(43, 55582338075),(39, 55582338075),(15, -2899655318430)],[47,63,111,127,175,191,239,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨17,899908285048,0,6574869346239,[(39, 30409358095150),(23, -2899655318430)],[55,63,127,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨18,888791817433,0,6508170540549,[(55, 66698805690),(47, 36491229714180),(31, -3479586382116)],[63,127,191,255]⟩] (List.replicate 13 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨19,2771111798383,0,20584060480318,[(13, 1146511274072)],[77,79,95,111,127,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨20,6104104554259,0,37249024259698,[(77, -16664963779380),(15, 1433139092590)],[79,95,111,127,239,255]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨21,22232935229,0,757794545518,[(79, 36491229714180),(31, 1719766911108)],[95,127,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨22,6684035617945,0,47390413324530,[(79, -3479586382116),(47, 1719766911108)],[111,127,239,255]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨23,602163998915,0,4817311991320,[(111, 42573101333210),(95, -4059517445802),(63, 2006394729626)],[127,255]⟩] (List.replicate 47 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨24,6368499437548,0,44866123881354,[(47, 3612983993490)],[175,191,239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨25,286627818518,0,2293022548144,[(175, 42573101333210),(63, 4215147992405)],[191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨26,6081871619030,0,48654972952240,[(175, 2006394729626),(111, 4215147992405)],[239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨27,0,0,0,[(239, 48654972952240),(191, 2293022548144),(127, 4817311991320)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,77,79,95,111,127,175,191,239]⟩
def initial : Sparse.Cells := [(27, 201, 1741169580892176),(26, 50, -1538714440105856),(25, 60, 238339425134147),(24, 20, -639972833170920),(23, 91, 32839204153125),(22, 30, -1065323941299606),(21, 21, -32280129311434),(20, 10, -352690902659886),(19, 2, -51025508028626),(18, 40, -141755688055333),(17, 9, -58253648530611),(16, 20, -712232513040720),(15, 6, -204950839368480),(14, 6, -204950839368480),(13, 3, -98082613009527),(12, 1, -31218818977323),(11, 11, -63418959815536),(10, 3, -27059991777741),(9, 8, -279800579813220),(8, 2, -53318530576770),(7, 3, -100042451206101),(6, 1, -26692614691230),(5, 3, -100042451206101),(4, 1, -26692614691230),(3, 2, -63417557052933),(2, 1, -30058956849951),(1, 1, -26714847626460),(0, 1, -26725964094075)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,4,[]⟩,⟨3,5,[]⟩,⟨5,17,[]⟩,⟨7,10,[]⟩,⟨9,3,[]⟩,⟨11,0,[]⟩,⟨13,4,[]⟩,⟨15,0,[]⟩,⟨23,16,[]⟩,⟨31,4,[]⟩,⟨34,0,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨77,1,[]⟩,⟨79,0,[]⟩,⟨95,1,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R03727

namespace NOTTKernel.R03727
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R03727

namespace NOTTKernel.R03727
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R03727

namespace NOTTKernel.R03727
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R03727

namespace NOTTKernel.R03727
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03727

namespace NOTTKernel.R03727
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R03727

namespace NOTTKernel.R03727
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,2,13,47],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R03727
