import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10104
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,5,15,15,63,7],7)
def packet : Insertion.Rows.Replay.Packet := ⟨781522560000000000,7820816281993854921600,[1,1,1,2,1,3,3,1,4,7,3,10,3,10,6,26,10,36,3,6,7,20,9,39,9,39,24,128,49,213],[[169835976932034460320000000,2,1,2],[21829811059006344576000000,3,6,7,6],[8034884121285581414400000,7,7,8],[83478629277360862272000000,20],[8923606603198633382400000000,32,8,100,997,9970,3],[6211868882061024000000000,1,0],[6211868882061024000000000,1,1],[6211868882061024000000000,1,2],[6211868882061024000000000,1,3],[6211868882061024000000000,1,4],[6211868882061024000000000,1,5],[6211868882061024000000000,1,6],[6211868882061024000000000,1,7],[6211868882061024000000000,1,8],[1,33,3,0,10017435513283303472640000000000],[1,34,3,1,5008717756641651736320000000000]]⟩
def wire : List Int := (([9,7,-16215274253034,30,0,0,0,4353438268798,0,0,1,1,0,4352643426883,0,1,0,794841915,2,1,0,6358735318,0,1,0,4347079533480,3,2,1,5563893403,-6408922804022,2,2,1589683830,1,8694159066960,5,2,1,5493671874522,0,1,1,-2282056895278,7,3,1,1402128207895] ++ ([0,2,5,12274630999881,3,-4189692943476,15,4,1,1427310510242,0,1,7,-100729209388,21,3,1,5492877032607,0,1,5,2384525745,23,4,1,1401333365980,0,2,21,16366174666508,7,3179367660,31,5,1,1426515668327,0,2,23,-125911511735,15,3974209575,47,5,1,1426515668327,0,1] ++ [15,3974209575,63,6,1,1425720826412,0,2,47,4769051490,31,4769051490,79,5,1,1121214392220,0,1,15,1530480590110,95,6,1,1120419550305,0,2,79,4769051490,31,1836576708132,111,6,1,1120419550305,0,2,79,4769051490,47,1836576708132,127,7,1,1119624708390,0,3,111,5563893405])) ++ (([95,5563893405,63,2142672826154,191,7,1,420607764467,0,1,63,7035791433615,255,8,1,114511646445,0,2,191,2448768944176,127,8040904495560,263,4,1,1287616561450,0,1,7,458046585780,271,5,1,1312798863797,0,2,263,-125911511735,15,572558232225,279,5,1,1286821719535,0,2,263,3974209575] ++ [23,572558232225,287,6,1,1312004021882,0,3,279,-151093814082,271,4769051490,31,687069878670,303,6,1,1312004021882,0,2,271,4769051490,47,687069878670,319,7,1,1311209179967,0,3,303,5563893405,287,5563893405,63,801581525115,335,6,1,1006702745775,0,2,271,1836576708132,79,687069878670,351,7]) ++ ([1,1005907903860,0,3,335,5563893405,287,2142672826154,95,801581525115,367,7,1,1005907903860,0,3,335,5563893405,303,2142672826154,111,801581525115,383,8,1,1005113061945,0,4,367,6358735320,351,6358735320,319,2448768944176,127,916093171560,447,8,1,306096118022,0,2,319,8040904495560,191,916093171560,511,9] ++ [1,0,0,3,447,2754865062198,383,9046017557505,255,1030604818005])))
def view : Image := ⟨[0,1,2,3,5,7,15,21,23,31,47,63,79,95,111,127,191,255,263,271,279,287,303,319,335,351,367,383,447,511],30,511,-16215274253034,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,4353438268798,0,10556178377045,[],[0,1,2,3,5,7,15,21,23,31,47,63,79,95,111,127,191,255,263,271,279,287,303,319,335,351,367,383,447,511]⟩] (HAppend.hAppend [⟨1,4352643426883,0,14901668226695,[(0, 794841915)],[1,3,5,7,15,21,23,31,47,63,79,95,111,127,191,255,263,271,279,287,303,319,335,351,367,383,447,511]⟩] [⟨2,6358735318,0,6209098843565,[(0, 4347079533480)],[2,3,7,15,23,31,47,63,79,95,111,127,191,255,263,271,279,287,303,319,335,351,367,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,5563893403,-6408922804022,6207509159735,[(2, 1589683830),(1, 8694159066960)],[3,7,15,23,31,47,63,79,95,111,127,191,255,263,271,279,287,303,319,335,351,367,383,447,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,5493671874522,0,22671833103092,[(1, -2282056895278)],[5,7,15,21,23,31,47,63,79,95,111,127,191,255,263,271,279,287,303,319,335,351,367,383,447,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,1402128207895,0,10397202103211,[(5, 12274630999881),(3, -4189692943476)],[7,15,23,31,47,63,79,95,111,127,191,255,263,271,279,287,303,319,335,351,367,383,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,1427310510242,0,10523908456861,[(7, -100729209388)],[15,31,47,63,79,95,111,127,191,255,271,287,303,319,335,351,367,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨7,5492877032607,0,26760197402059,[(5, 2384525745)],[21,23,31,63,95,127,191,255,279,287,319,351,383,447,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,1401333365980,0,10394022735551,[(21, 16366174666508),(7, 3179367660)],[23,31,63,95,127,191,255,279,287,319,351,383,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨9,1426515668327,0,10519934247286,[(23, -125911511735),(15, 3974209575)],[31,63,95,127,191,255,287,319,351,383,447,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,1426515668327,0,10519934247286,[(15, 3974209575)],[47,63,111,127,191,255,303,319,367,383,447,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨11,1425720826412,0,10515165195796,[(47, 4769051490),(31, 4769051490)],[63,127,191,255,319,383,447,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨12,1121214392220,0,9081842258460,[(15, 1530480590110)],[79,95,111,127,255,335,351,367,383,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨13,1120419550305,0,9077073206970,[(79, 4769051490),(31, 1836576708132)],[95,127,255,351,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨14,1120419550305,0,9077073206970,[(79, 4769051490),(47, 1836576708132)],[111,127,255,367,383,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨15,1119624708390,0,9071509313565,[(111, 5563893405),(95, 5563893405),(63, 2142672826154)],[127,255,383,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) (HAppend.hAppend [⟨16,420607764467,0,3479373762181,[(63, 7035791433615)],[191,255,447,511]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,114511646445,0,1030604818005,[(191, 2448768944176),(127, 8040904495560)],[255,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨18,1287616561450,0,10654213846656,[(7, 458046585780)],[263,271,279,287,303,319,335,351,367,383,447,511]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,1312798863797,0,10806102502653,[(263, -125911511735),(15, 572558232225)],[271,287,303,319,335,351,367,383,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨20,1286821719535,0,10650239637081,[(263, 3974209575),(23, 572558232225)],[279,287,319,351,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨21,1312004021882,0,10801333451163,[(279, -151093814082),(271, 4769051490),(31, 687069878670)],[287,319,351,383,447,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨22,1312004021882,0,10801333451163,[(271, 4769051490),(47, 687069878670)],[303,319,367,383,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨23,1311209179967,0,10795769557758,[(303, 5563893405),(287, 5563893405),(63, 801581525115)],[319,383,447,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨24,1006702745775,0,9057940186230,[(271, 1836576708132),(79, 687069878670)],[335,351,367,383,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨25,1005907903860,0,9052376292825,[(335, 5563893405),(287, 2142672826154),(95, 801581525115)],[351,383,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨26,1005907903860,0,9052376292825,[(335, 5563893405),(303, 2142672826154),(111, 801581525115)],[367,383,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨27,1005113061945,0,9046017557505,[(367, 6358735320),(351, 6358735320),(319, 2448768944176),(127, 916093171560)],[383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨28,306096118022,0,2754865062198,[(319, 8040904495560),(191, 916093171560)],[447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨29,0,0,0,[(447, 2754865062198),(383, 9046017557505),(255, 1030604818005)],[511]⟩]))))))).toArray,[3,5,7,15,21,23,31,47,63,79,95,111,127,191,255,263,271,279,287,303,319,335,351,367,383,447]⟩
def initial : Sparse.Cells := [(29, 213, 157043971376343),(28, 49, -105792511611827),(27, 128, -1036158840313427),(26, 24, -214245818984723),(25, 39, -318072342253746),(24, 9, -82182833402439),(23, 39, -393787058728282),(22, 9, -97753198483896),(21, 20, -199091454142146),(20, 7, -66418576842901),(19, 6, -65564540856056),(18, 3, -32614076816011),(17, 36, -30985085554925),(16, 10, -34761659925985),(15, 26, -229774631955260),(14, 6, -58453406725109),(13, 10, -87717401524036),(12, 3, -29698962431185),(11, 10, -105119574262135),(10, 3, -34278481572790),(9, 7, -70888783204245),(8, 4, -36106655584515),(7, 1, -18494151780652),(6, 3, -34290404201515),(5, 3, -33988216573351),(4, 1, -18496536306397),(3, 2, -32204770987927),(2, 1, -11868194719554),(1, 1, -16214479411119),(0, 1, -16215274253034)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,42,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩,⟨263,0,[]⟩,⟨271,0,[]⟩,⟨279,0,[]⟩,⟨287,0,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨335,0,[]⟩,⟨351,0,[]⟩,⟨367,0,[]⟩,⟨383,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10104

namespace NOTTKernel.R10104
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10104

namespace NOTTKernel.R10104
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10104

namespace NOTTKernel.R10104
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10104

namespace NOTTKernel.R10104
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10104

namespace NOTTKernel.R10104
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10104

namespace NOTTKernel.R10104
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,5,15,15,63,7],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10104
