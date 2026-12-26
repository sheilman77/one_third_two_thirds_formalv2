import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07268
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,31,63,7],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10053791286671,[],[[47646363118470000,7,7,8],[46252074685800000,26,6,5000,37427],[250205165736250000000,26,8,20,177],[59768096300000000,1,0],[59768096300000000,1,1],[59768096300000000,1,2],[59768096300000000,1,3],[59768096300000000,1,4],[59768096300000000,1,5],[59768096300000000,1,6],[59768096300000000,1,7],[59768096300000000,1,8]]⟩
def wire : List Int := (([9,1,-43779690996808,27,0,0,0,5289154974823,0,0,1,1,1,5283178165193,0,1,0,5976809630,2,1,1,5283178165193,0,1,0,5976809630,3,2,1,5277201355563,0,2,2,11953619260,1,11953619260,5,2,1,5277201355563,0,1,1,11953619260,7,3,1,6455474901243] ++ ([0,2,5,-3534820637040,3,-3534820637040,11,3,1,5271224545933,0,1,3,17930428890,15,4,1,6449498091613,0,2,11,-4713094182720,7,23907238520,21,3,1,5271224545933,0,1,5,17930428890,23,4,1,6449498091613,0,2,21,-4713094182720,7,23907238520,31,5,1,6443521281983,0,2] ++ [23,29884048150,15,29884048150,47,5,1,6443521281983,0,1,15,29884048150,63,6,1,6437544472353,0,2,47,35860857780,31,35860857780,95,6,1,6206284098924,0,1,31,1423423098354,127,7,1,6200307289294,0,2,95,41837667410,63,1660660281413,191,7,1,482680995567,0,1,63,41684044337502])) ++ ([255,8,1,245443812508,0,2,191,1897897464472,127,47638907814288,263,4,1,6210031088735,0,1,7,981775250032,271,5,1,6204054279105,0,2,263,29884048150,15,1227219062540,279,5,1,6204054279105,0,2,263,29884048150,23,1227219062540,287,6,1,6198077469475,0,3,279,35860857780,271,35860857780] ++ ([31,1472662875048,303,6,1,6198077469475,0,2,271,35860857780,47,1472662875048,319,7,1,6192100659845,0,3,303,41837667410,287,41837667410,63,1718106687556,351,7,1,5960840286416,0,2,287,1660660281413,95,1718106687556,383,8,1,5954863476786,0,3,351,47814477040,319,1897897464472,127,1963550500064,447,8] ++ [1,237237183059,0,2,319,47638907814288,191,1963550500064,511,9,1,0,0,3,447,2135134647531,383,53593771291074,255,2208994312572])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,95,127,191,255,263,271,279,287,303,319,351,383,447,511],27,511,-43779690996808,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,5289154974823,0,41171241066087,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,95,127,191,255,263,271,279,287,303,319,351,383,447,511]⟩] (HAppend.hAppend [⟨1,5283178165193,0,41165264256457,[(0, 5976809630)],[1,3,5,7,11,15,21,23,31,47,63,95,127,191,255,263,271,279,287,303,319,351,383,447,511]⟩] [⟨2,5283178165193,0,41165264256457,[(0, 5976809630)],[2,3,7,11,15,23,31,47,63,95,127,191,255,263,271,279,287,303,319,351,383,447,511]⟩])) (HAppend.hAppend [⟨3,5277201355563,0,41153310637197,[(2, 11953619260),(1, 11953619260)],[3,7,11,15,23,31,47,63,95,127,191,255,263,271,279,287,303,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,5277201355563,0,41153310637197,[(1, 11953619260)],[5,7,15,21,23,31,47,63,95,127,191,255,263,271,279,287,303,319,351,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,6455474901243,0,45872381629547,[(5, -3534820637040),(3, -3534820637040)],[7,15,23,31,47,63,95,127,191,255,263,271,279,287,303,319,351,383,447,511]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨6,5271224545933,0,41135380208307,[(3, 17930428890)],[11,15,31,47,63,95,127,191,255,271,287,303,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,6449498091613,0,45848474391027,[(11, -4713094182720),(7, 23907238520)],[15,31,47,63,95,127,191,255,271,287,303,319,351,383,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨8,5271224545933,0,41135380208307,[(5, 17930428890)],[21,23,31,63,95,127,191,255,279,287,319,351,383,447,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,6449498091613,0,45848474391027,[(21, -4713094182720),(7, 23907238520)],[23,31,63,95,127,191,255,279,287,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,6443521281983,0,45818590342877,[(23, 29884048150),(15, 29884048150)],[31,63,95,127,191,255,287,319,351,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨11,6443521281983,0,45818590342877,[(15, 29884048150)],[47,63,127,191,255,303,319,383,447,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,6437544472353,0,45782729485097,[(47, 35860857780),(31, 35860857780)],[63,127,191,255,319,383,447,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨13,6206284098924,0,49889739794270,[(31, 1423423098354)],[95,127,255,351,383,511]⟩] (List.replicate 31 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,6200307289294,0,49847902126860,[(95, 41837667410),(63, 1660660281413)],[127,255,383,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨15,482680995567,0,4098685147595,[(63, 41684044337502)],[191,255,447,511]⟩])) (HAppend.hAppend (List.replicate 63 (default : Site)) (HAppend.hAppend [⟨16,245443812508,0,2208994312572,[(191, 1897897464472),(127, 47638907814288)],[255,511]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨17,6210031088735,0,49881625035159,[(7, 981775250032)],[263,271,279,287,303,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨18,6204054279105,0,49851740987009,[(263, 29884048150),(15, 1227219062540)],[271,287,303,319,351,383,447,511]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨19,6204054279105,0,49851740987009,[(263, 29884048150),(23, 1227219062540)],[279,287,319,351,383,447,511]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,6198077469475,0,49815880129229,[(279, 35860857780),(271, 35860857780),(31, 1472662875048)],[287,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨21,6198077469475,0,49815880129229,[(271, 35860857780),(47, 1472662875048)],[303,319,383,447,511]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨22,6192100659845,0,49774042461819,[(303, 41837667410),(287, 41837667410),(63, 1718106687556)],[319,383,447,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨23,5960840286416,0,53641585768114,[(287, 1660660281413),(95, 1718106687556)],[351,383,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨24,5954863476786,0,53593771291074,[(351, 47814477040),(319, 1897897464472),(127, 1963550500064)],[383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨25,237237183059,0,2135134647531,[(319, 47638907814288),(191, 1963550500064)],[447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨26,0,0,0,[(447, 2135134647531),(383, 53593771291074),(255, 2208994312572)],[511]⟩]))))))).toArray,[1,2,3,5,7,11,15,21,23,31,47,63,95,127,191,255,263,271,279,287,303,319,351,383,447]⟩
def initial : Sparse.Cells := [(26, 209, 1213540054618911),(25, 65, 19615448082166),(24, 107, -4741029741472924),(23, 33, -1471225603733478),(22, 51, -2354216919548784),(21, 13, -602382790015018),(20, 24, -1110617358230058),(19, 7, -324220835691230),(18, 8, -371450540950438),(17, 3, -138944417864778),(16, 37, -20095721789928),(15, 14, -83241637898634),(14, 23, -1059119528122526),(13, 9, -415927052445336),(12, 14, -666818258623662),(11, 5, -238582450302060),(10, 9, -428737860330522),(9, 4, -190274946221062),(8, 1, -43743830139028),(7, 5, -238731870542810),(6, 2, -87487660278056),(5, 3, -141889743614874),(4, 1, -43761760567918),(3, 2, -87523521135836),(2, 1, -43773714187178),(1, 1, -43773714187178),(0, 1, -43779690996808)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨191,1,[]⟩,⟨255,0,[]⟩,⟨263,0,[]⟩,⟨271,0,[]⟩,⟨279,0,[]⟩,⟨287,0,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R07268

namespace NOTTKernel.R07268
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07268

namespace NOTTKernel.R07268
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07268

namespace NOTTKernel.R07268
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07268

namespace NOTTKernel.R07268
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07268

namespace NOTTKernel.R07268
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R07268

namespace NOTTKernel.R07268
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,31,63,7],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07268
