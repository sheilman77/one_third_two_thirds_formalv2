import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10103
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,5,15,15,63,5],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10027084738780,[],[[147616408263600000,2,1,2],[91973030845200000,3,6,7,6],[31756133610040000,7,7,8],[295232816527200000,6,8],[30094154200000000,1,0],[30094154200000000,1,1],[30094154200000000,1,2],[30094154200000000,1,3],[30094154200000000,1,4],[30094154200000000,1,5],[30094154200000000,1,6],[30094154200000000,1,7],[30094154200000000,1,8]]⟩
def wire : List Int := (([9,7,-26996144588604,32,0,0,0,2979412904050,0,0,1,1,0,2976403488630,0,1,0,3009415420,2,1,0,24075323358,0,1,0,2955337580692,3,2,1,21065907938,0,2,2,6018830840,1,5910675161384,5,2,1,6989587458730,0,1,1,-8026367940200,7,3,1,4034249878038] ++ ([0,2,5,8866012742076,3,-12039551910300,15,4,1,4116775381305,0,1,7,-330102013068,21,3,1,6986578043310,0,1,5,9028246260,23,4,1,4031240462618,0,2,21,11821350322768,7,12037661680,31,5,1,4113765965885,0,2,23,-412627516335,15,15047077100,47,5,1,4113765965885,0,1] ++ [15,15047077100,63,6,1,4110756550465,0,2,47,18056492520,31,18056492520,79,5,1,3108500738747,0,1,15,5041373212790,95,6,1,3105491323327,0,2,79,18056492520,31,6049647855348,111,6,1,3105491323327,0,2,79,18056492520,47,6049647855348,127,7,1,3102481907907,0,3,111,21065907940])) ++ (([95,21065907940,63,7057922497906,191,7,1,1062565381616,0,1,63,21337338181943,255,8,1,54290739058,0,2,191,8066197140464,127,24385529350792,261,3,1,6935296719672,0,1,5,162872217174,263,4,1,3979959138980,0,2,261,11821350322768,7,217162956232,271,5,1,4062484642247,0,2,263,-412627516335] ++ [15,271453695290,277,4,1,6932287304252,0,2,261,12037661680,21,217162956232,279,5,1,3976949723560,0,3,277,14776687903460,263,15047077100,23,271453695290,287,6,1,4059475226827,0,3,279,-495153019602,271,18056492520,31,325744434348,303,6,1,4059475226827,0,2,271,18056492520,47,325744434348,319,7]) ++ ([1,4056465811407,0,3,303,21065907940,287,21065907940,63,380035173406,335,6,1,3054209999689,0,2,271,6049647855348,79,325744434348,351,7,1,3051200584269,0,3,335,21065907940,287,7057922497906,95,380035173406,367,7,1,3051200584269,0,3,335,21065907940,303,7057922497906,111,380035173406,383,8,1,3048191168849] ++ [0,4,367,24075323360,351,24075323360,319,8066197140464,127,434325912464,447,8,1,1008274642558,0,2,319,24385529350792,191,434325912464,511,9,1,0,0,3,447,9074471783022,383,27433720519641,255,488616651522])))
def view : Image := ⟨[0,1,2,3,5,7,15,21,23,31,47,63,79,95,111,127,191,255,261,263,271,277,279,287,303,319,335,351,367,383,447,511],32,511,-26996144588604,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2979412904050,0,20431423113026,[],[0,1,2,3,5,7,15,21,23,31,47,63,79,95,111,127,191,255,261,263,271,277,279,287,303,319,335,351,367,383,447,511]⟩] (HAppend.hAppend [⟨1,2976403488630,0,23380741862878,[(0, 3009415420)],[1,3,5,7,15,21,23,31,47,63,79,95,111,127,191,255,261,263,271,277,279,287,303,319,335,351,367,383,447,511]⟩] [⟨2,24075323358,0,17476085532334,[(0, 2955337580692)],[2,3,7,15,23,31,47,63,79,95,111,127,191,255,263,271,279,287,303,319,335,351,367,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,21065907938,0,17470066701494,[(2, 6018830840),(1, 5910675161384)],[3,7,15,23,31,47,63,79,95,111,127,191,255,263,271,279,287,303,319,335,351,367,383,447,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,6989587458730,0,38375631353870,[(1, -8026367940200)],[5,7,15,21,23,31,47,63,79,95,111,127,191,255,261,263,271,277,279,287,303,319,335,351,367,383,447,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨5,4034249878038,0,29509618611794,[(5, 8866012742076),(3, -12039551910300)],[7,15,23,31,47,63,79,95,111,127,191,255,263,271,279,287,303,319,335,351,367,383,447,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨6,4116775381305,0,29925255543549,[(7, -330102013068)],[15,31,47,63,79,95,111,127,191,255,271,287,303,319,335,351,367,383,447,511]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨7,6986578043310,0,41318931272882,[(5, 9028246260)],[21,23,31,63,95,127,191,255,277,279,287,319,351,383,447,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨8,4031240462618,0,29497580950114,[(21, 11821350322768),(7, 12037661680)],[23,31,63,95,127,191,255,279,287,319,351,383,447,511]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨9,4113765965885,0,29910208466449,[(23, -412627516335),(15, 15047077100)],[31,63,95,127,191,255,287,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨10,4113765965885,0,29910208466449,[(15, 15047077100)],[47,63,111,127,191,255,303,319,367,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨11,4110756550465,0,29892151973929,[(47, 18056492520),(31, 18056492520)],[63,127,191,255,319,383,447,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,3108500738747,0,24913268402774,[(15, 5041373212790)],[79,95,111,127,255,335,351,367,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨13,3105491323327,0,24895211910254,[(79, 18056492520),(31, 6049647855348)],[95,127,255,351,383,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨14,3105491323327,0,24895211910254,[(79, 18056492520),(47, 6049647855348)],[111,127,255,367,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨15,3102481907907,0,24874146002314,[(111, 21065907940),(95, 21065907940),(63, 7057922497906)],[127,255,383,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨16,1062565381616,0,8554813791986,[(63, 21337338181943)],[191,255,447,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) (HAppend.hAppend [⟨17,54290739058,0,488616651522,[(191, 8066197140464),(127, 24385529350792)],[255,511]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨18,6935296719672,0,44822311422020,[(5, 162872217174)],[261,263,271,277,279,287,303,319,335,351,367,383,447,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨19,3979959138980,0,33000961099252,[(261, 11821350322768),(7, 217162956232)],[263,271,279,287,303,319,335,351,367,383,447,511]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,4062484642247,0,33499123534274,[(263, -412627516335),(15, 271453695290)],[271,287,303,319,335,351,367,383,447,511]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨21,6932287304252,0,47762601925612,[(261, 12037661680),(21, 217162956232)],[277,279,287,319,351,383,447,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨22,3976949723560,0,32985914022152,[(277, 14776687903460),(263, 15047077100),(23, 271453695290)],[279,287,319,351,383,447,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨23,4059475226827,0,33481067041754,[(279, -495153019602),(271, 18056492520),(31, 325744434348)],[287,319,351,383,447,511]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨24,4059475226827,0,33481067041754,[(271, 18056492520),(47, 325744434348)],[303,319,367,383,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨25,4056465811407,0,33460001133814,[(303, 21065907940),(287, 21065907940),(63, 380035173406)],[319,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨26,3054209999689,0,27478861750941,[(271, 6049647855348),(79, 325744434348)],[335,351,367,383,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨27,3051200584269,0,27457795843001,[(335, 21065907940),(287, 7057922497906),(95, 380035173406)],[351,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨28,3051200584269,0,27457795843001,[(335, 21065907940),(303, 7057922497906),(111, 380035173406)],[367,383,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨29,3048191168849,0,27433720519641,[(367, 24075323360),(351, 24075323360),(319, 8066197140464),(127, 434325912464)],[383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨30,1008274642558,0,9074471783022,[(319, 24385529350792),(191, 434325912464)],[447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨31,0,0,0,[(447, 9074471783022),(383, 27433720519641),(255, 488616651522)],[511]⟩]))))))).toArray,[3,5,7,15,21,23,31,47,63,79,95,111,127,191,255,261,263,271,277,279,287,303,319,335,351,367,383,447]⟩
def initial : Sparse.Cells := [(31, 230, 650069236069408),(30, 54, -349108652516858),(29, 140, -3308433810399576),(28, 26, -649140329726892),(27, 44, -1043740977385256),(26, 10, -252801191976114),(25, 44, -1327225771438172),(24, 10, -310101309922980),(23, 24, -709078240661608),(22, 10, -275175014274564),(21, 2, -69637905145422),(20, 7, -214909931484980),(19, 4, -117733634085526),(18, 1, -34856630896210),(17, 36, -40720849501878),(16, 10, -99189431638174),(15, 26, -656217152388936),(14, 6, -159307922926694),(13, 10, -255262695510738),(12, 3, -81216028781614),(11, 10, -312562813457604),(10, 3, -96295007188684),(9, 7, -216448371194120),(8, 4, -118502853940096),(7, 1, -35010474867124),(6, 3, -96340148419984),(5, 3, -95349842380780),(4, 1, -35019503113384),(3, 2, -45117248188872),(2, 1, -24040807007912),(1, 1, -26993135173184),(0, 1, -26996144588604)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,2,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨191,11,[2,3,4,5,6,7,8,9,10]⟩,⟨255,11,[1,2,3,4,5,6,7,8,9,10]⟩,⟨261,0,[]⟩,⟨263,0,[]⟩,⟨271,0,[]⟩,⟨277,0,[]⟩,⟨279,0,[]⟩,⟨287,0,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨335,0,[]⟩,⟨351,0,[]⟩,⟨367,0,[]⟩,⟨383,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10103

namespace NOTTKernel.R10103
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10103

namespace NOTTKernel.R10103
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10103

namespace NOTTKernel.R10103
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10103

namespace NOTTKernel.R10103
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10103

namespace NOTTKernel.R10103
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10103

namespace NOTTKernel.R10103
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,5,15,15,63,5],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10103
