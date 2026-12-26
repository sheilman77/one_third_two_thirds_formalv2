import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07159
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,15,63,47],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10010334038392,[],[[320205517526800000,4,4,5],[72830084007400000,3,6,7,6],[23746390246980000,7,7,8],[184750247998000000000,26,8,20,177],[11482264880000000,1,0],[11482264880000000,1,1],[11482264880000000,1,2],[11482264880000000,1,3],[11482264880000000,1,4],[11482264880000000,1,5],[11482264880000000,1,6],[11482264880000000,1,7],[11482264880000000,1,8]]⟩
def wire : List Int := (([9,1,-30408510490113,25,0,0,0,3705338998348,0,0,1,1,1,3704190771860,0,1,0,1148226488,2,1,1,3704190771860,0,1,0,1148226488,3,2,1,3703042545372,0,2,2,2296452976,1,2296452976,5,2,1,3936152162132,0,1,1,-463922780544,7,3,1,3935003935644] ++ [0,2,5,3444679464,3,-695884170816,11,3,1,3701894318884,0,1,3,3444679464,15,4,1,4234697304043,0,2,11,-2131211940636,7,-1198773473596,21,3,1,499839143617,0,1,5,10308939055545,23,4,1,498690917129,0,2,21,4592905952,7,13745252074060,31,5,1,798384285528,0,2]) ++ ([23,-1498466841995,15,17181565092575,47,5,1,7792711165653,0,1,15,-17790069308050,63,6,1,4356398147138,0,2,47,20617878111090,31,-21348083169660,79,5,1,3437516259355,0,1,15,3985905223440,95,6,1,1203240840,0,2,79,20617878111090,31,4783086268128,111,6,1,6995530120965,0,2,79,-21348083169660] ++ ([47,4783086268128,127,7,1,3559217102450,0,3,111,24054191129605,95,-24906097031270,63,5580267312816,191,7,1,2118695206438,0,1,63,15663920584900,255,8,1,1321514161750,0,2,191,6377448357504,127,17901623525600,303,6,1,6471197003903,0,1,47,7929084970500,319,7,1,3034883985388,0,2,303,24054191129605] ++ [63,9250599132250,367,7,1,5674015959215,0,2,303,5580267312816,111,9250599132250,383,8,1,2237702940700,0,3,367,27490504148120,319,6377448357504,127,10572113294000,447,8,1,797181044688,0,2,319,17901623525600,191,10572113294000,511,9,1,0,0,3,447,7174629402192,383,20139326466300,255,11893627455750])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,79,95,111,127,191,255,303,319,367,383,447,511],25,511,-30408510490113,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3705338998348,0,18024530783654,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,79,95,111,127,191,255,303,319,367,383,447,511]⟩] [⟨1,3704190771860,0,18023382557166,[(0, 1148226488)],[1,3,5,7,11,15,21,23,31,47,63,79,95,111,127,191,255,303,319,367,383,447,511]⟩]) (HAppend.hAppend [⟨2,3704190771860,0,21225437732433,[(0, 1148226488)],[2,3,7,11,15,23,31,47,63,79,95,111,127,191,255,303,319,367,383,447,511]⟩] (HAppend.hAppend [⟨3,3703042545372,0,21223141279457,[(2, 2296452976),(1, 2296452976)],[3,7,11,15,23,31,47,63,79,95,111,127,191,255,303,319,367,383,447,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,3936152162132,0,18487305337710,[(1, -463922780544)],[5,7,15,21,23,31,47,63,79,95,111,127,191,255,303,319,367,383,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,3935003935644,0,21919025450273,[(5, 3444679464),(3, -695884170816)],[7,15,23,31,47,63,79,95,111,127,191,255,303,319,367,383,447,511]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨6,3701894318884,0,24722593370147,[(3, 3444679464)],[11,15,31,47,63,79,95,111,127,191,255,303,319,367,383,447,511]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,4234697304043,0,26853805310783,[(11, -2131211940636),(7, -1198773473596)],[15,31,47,63,79,95,111,127,191,255,303,319,367,383,447,511]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,499839143617,0,8178366282165,[(5, 10308939055545)],[21,23,31,63,95,127,191,255,319,383,447,511]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,498690917129,0,8173773376213,[(21, 4592905952),(7, 13745252074060)],[23,31,63,95,127,191,255,319,383,447,511]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨10,798384285528,0,9672240218208,[(23, -1498466841995),(15, 17181565092575)],[31,63,95,127,191,255,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨11,7792711165653,0,54028541392182,[(15, -17790069308050)],[47,63,111,127,191,255,303,319,367,383,447,511]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨12,4356398147138,0,33410663281092,[(47, 20617878111090),(31, -21348083169660)],[63,127,191,255,319,383,447,511]⟩] (List.replicate 15 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨13,3437516259355,0,25507032061170,[(15, 3985905223440)],[79,95,111,127,255,367,383,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨14,1203240840,0,4889153950080,[(79, 20617878111090),(31, 4783086268128)],[95,127,255,383,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨15,6995530120965,0,53849442110955,[(79, -21348083169660),(47, 4783086268128)],[111,127,255,367,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨16,3559217102450,0,29795250981350,[(111, 24054191129605),(95, -24906097031270),(63, 5580267312816)],[127,255,383,511]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend [⟨17,2118695206438,0,17746742696192,[(63, 15663920584900)],[191,255,447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨18,1321514161750,0,11893627455750,[(191, 6377448357504),(127, 17901623525600)],[255,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 47 (default : Site)) (HAppend.hAppend [⟨19,6471197003903,0,49130444057397,[(47, 7929084970500)],[303,319,367,383,447,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨20,3034883985388,0,25076252927792,[(303, 24054191129605),(63, 9250599132250)],[319,383,447,511]⟩] (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨21,5674015959215,0,47629830614420,[(303, 5580267312816),(111, 9250599132250)],[367,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨22,2237702940700,0,20139326466300,[(367, 27490504148120),(319, 6377448357504),(127, 10572113294000)],[383,511]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend [⟨23,797181044688,0,7174629402192,[(319, 17901623525600),(191, 10572113294000)],[447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨24,0,0,0,[(447, 7174629402192),(383, 20139326466300),(255, 11893627455750)],[511]⟩]))))))).toArray,[1,2,3,5,7,11,15,21,23,31,47,63,79,95,111,127,191,255,303,319,367,383,447]⟩
def initial : Sparse.Cells := [(24, 157, 174338649748089),(23, 33, -241691858567494),(22, 72, -1234999876348899),(21, 15, -565938579408075),(20, 19, -455192242469392),(19, 5, -211036648579815),(18, 52, -654232518880454),(17, 14, -274640049200502),(16, 38, -1149138440657808),(15, 10, -475309258714840),(14, 14, -149874539791560),(13, 5, -141802200774865),(12, 14, -493934937389102),(11, 5, -250682073432315),(10, 9, -154209505985297),(9, 4, -72391737188127),(8, 1, -20562345988624),(7, 5, -161731726892065),(6, 2, -60803242262370),(5, 3, -93069740327635),(4, 1, -30871285044169),(3, 2, -60810131621298),(2, 1, -30407362263625),(1, 1, -30407362263625),(0, 1, -30408510490113)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,77,[]⟩]
def batchB001 : List Choice := [⟨2,28,[]⟩,⟨3,23,[]⟩]
def batchB003 : List Choice := [⟨5,61,[]⟩,⟨7,22,[]⟩,⟨11,7,[]⟩]
def batchB006 : List Choice := [⟨15,6,[]⟩,⟨21,45,[]⟩,⟨23,17,[]⟩,⟨31,6,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨79,2,[]⟩,⟨95,1,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨367,0,[]⟩,⟨383,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB003 batchB006))⟩
end NOTTKernel.R07159

namespace NOTTKernel.R07159
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07159

namespace NOTTKernel.R07159
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07159

namespace NOTTKernel.R07159
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07159

namespace NOTTKernel.R07159
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07159

namespace NOTTKernel.R07159
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07159

namespace NOTTKernel.R07159
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07159

namespace NOTTKernel.R07159
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB006 : batchB006.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07159

namespace NOTTKernel.R07159
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB003 passB006))
end NOTTKernel.R07159

namespace NOTTKernel.R07159
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,15,63,47],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07159
