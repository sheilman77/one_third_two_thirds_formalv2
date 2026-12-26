import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R03651
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,2,7,39],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10087673981968,[],[[48395445535470000,7,4,5],[2437919163460000000,1,6],[27736536689180000000,1,7],[2120889244528000000000,5,5,7],[44039112153000,13,3,5,6],[109592477460000000,1,0],[109592477460000000,1,1],[109592477460000000,1,2],[109592477460000000,1,3],[109592477460000000,1,4],[109592477460000000,1,5]]⟩
def wire : List Int := ((([8,2,-26646680395628,35,0,0,0,3083201071739,0,0,1,1,0,3072241823993,0,1,0,10959247746,2,1,1,6395999867306,0,1,0,-3312798795567,3,2,1,6385040619560,0,2,2,21918495492,1,-6625597591134,5,2,1,3061282576247,0,1,1,21918495492,7,3,1,6374081371814] ++ [0,2,5,-9938396386701,3,32877743238,9,2,1,3017243464094,0,1,1,109996719798,11,3,1,6330042259661,0,2,9,-9938396386701,3,164995079697,13,3,1,3006284216348,0,2,9,32877743238,5,164995079697,15,4,1,6319083011915,0,3,13,-13251195182268,11,43836990984,7,219993439596,23,4]) ++ ([1,320708771737,0,1,7,24213490400308,31,5,1,265710411838,0,2,23,274991799495,15,30266863000385,34,2,1,7026845796204,0,1,2,-1261691857796,35,3,1,7015886548458,0,2,34,32877743238,3,-1892537786694,39,4,1,7004927300712,0,2,35,43836990984,7,-2523383715592,43,4,1,6960888188559] ++ [0,2,35,219993439596,11,-2523383715592,47,5,1,6949928940813,0,3,43,54796238730,39,274991799495,15,-3154229644490,55,5,1,951554700635,0,2,39,30266863000385,23,-3154229644490,63,6,1,896556340736,0,3,55,329990159394,47,36320235600462,31,-3785075573388,71,4,1,6130289455468,0,1,7,975167665384])) ++ (([79,5,1,6075291095569,0,2,71,274991799495,15,1218959581730,87,5,1,76916855391,0,2,71,30266863000385,23,1218959581730,95,6,1,21918495492,0,3,87,329990159394,79,36320235600462,31,1462751498076,103,5,1,6761135384366,0,2,71,-3154229644490,39,1218959581730,111,6,1,6706137024467,0,3] ++ [103,329990159394,79,-3785075573388,47,1462751498076,119,6,1,707762784289,0,3,103,36320235600462,87,-3785075573388,55,1462751498076,127,7,1,652764424390,0,4,119,384988519293,111,42373608200539,95,-4415921502286,63,1706543414422,167,5,1,6352162876322,0,1,39,3263822121950,175,6,1,6297164516423,0,2,167,329990159394]) ++ ([47,3916586546340,183,6,1,298790276245,0,2,167,36320235600462,55,3916586546340,191,7,1,243791916346,0,3,183,384988519293,175,42373608200539,63,4569350970730,231,6,1,6108370959976,0,2,167,1462751498076,103,3916586546340,239,7,1,6053372600077,0,3,231,384988519293,175,1706543414422,111,4569350970730,247,7] ++ [1,54998359899,0,3,231,42373608200539,183,1706543414422,119,4569350970730,255,8,1,0,0,4,247,439986879192,239,48426980800616,191,1950335330768,127,5222115395120])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,71,79,87,95,103,111,119,127,167,175,183,191,231,239,247,255],35,255,-26646680395628,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3083201071739,0,16663115390803,[],[0,1,2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,71,79,87,95,103,111,119,127,167,175,183,191,231,239,247,255]⟩] [⟨1,3072241823993,0,16652156143057,[(0, 10959247746)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,71,79,87,95,103,111,119,127,167,175,183,191,231,239,247,255]⟩]) (HAppend.hAppend [⟨2,6395999867306,0,26623430272996,[(0, -3312798795567)],[2,3,7,11,15,23,31,34,35,39,43,47,55,63,71,79,87,95,103,111,119,127,167,175,183,191,231,239,247,255]⟩] [⟨3,6385040619560,0,26601511777504,[(2, 21918495492),(1, -6625597591134)],[3,7,11,15,23,31,35,39,43,47,55,63,71,79,87,95,103,111,119,127,167,175,183,191,231,239,247,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,3061282576247,0,16630237647565,[(1, 21918495492)],[5,7,13,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,167,175,183,191,231,239,247,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,6374081371814,0,26568634034266,[(5, -9938396386701),(3, 32877743238)],[7,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,167,175,183,191,231,239,247,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,3017243464094,0,19317490952265,[(1, 109996719798)],[9,11,13,15,31,43,47,63,79,95,111,127,175,191,239,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,6330042259661,0,32579645382279,[(9, -9938396386701),(3, 164995079697)],[11,15,31,43,47,63,79,95,111,127,175,191,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,3006284216348,0,19284613209027,[(9, 32877743238),(5, 164995079697)],[13,15,31,47,63,79,95,111,127,175,191,239,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,6319083011915,0,32535808391295,[(13, -13251195182268),(11, 43836990984),(7, 219993439596)],[15,31,47,63,79,95,111,127,175,191,239,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,320708771737,0,2355143633958,[(7, 24213490400308)],[23,31,55,63,87,95,119,127,183,191,247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,265710411838,0,2268945390910,[(23, 274991799495),(15, 30266863000385)],[31,63,95,127,191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 2 (default : Site)) [⟨12,7026845796204,0,36406694574561,[(2, -1261691857796)],[34,35,39,43,47,55,63,103,111,119,127,167,175,183,191,231,239,247,255]⟩]) (HAppend.hAppend [⟨13,7015886548458,0,36373816831323,[(34, 32877743238),(3, -1892537786694)],[35,39,43,47,55,63,103,111,119,127,167,175,183,191,231,239,247,255]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,7004927300712,0,36329979840339,[(35, 43836990984),(7, -2523383715592)],[39,47,55,63,103,111,119,127,167,175,183,191,231,239,247,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨15,6960888188559,0,42894718140690,[(35, 219993439596),(11, -2523383715592)],[43,47,63,111,127,175,191,239,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨16,6949928940813,0,42839921901960,[(43, 54796238730),(39, 274991799495),(15, -3154229644490)],[47,63,111,127,175,191,239,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨17,951554700635,0,6063116839954,[(39, 30266863000385),(23, -3154229644490)],[55,63,119,127,183,191,247,255]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨18,896556340736,0,6519686301498,[(55, 329990159394),(47, 36320235600462),(31, -3785075573388)],[63,127,191,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨19,6130289455468,0,31403047052613,[(7, 975167665384)],[71,79,87,95,103,111,119,127,231,239,247,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨20,6075291095569,0,37126429493296,[(71, 274991799495),(15, 1218959581730)],[79,95,111,127,239,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨21,76916855391,0,1136184052228,[(71, 30266863000385),(23, 1218959581730)],[87,95,119,127,247,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨22,21918495492,0,806193892834,[(87, 329990159394),(79, 36320235600462),(31, 1462751498076)],[95,127,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨23,6761135384366,0,41329573450384,[(71, -3154229644490),(39, 1218959581730)],[103,111,119,127,231,239,247,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨24,6706137024467,0,47595723595659,[(103, 329990159394),(79, -3785075573388),(47, 1462751498076)],[111,127,239,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨25,707762784289,0,5009337849922,[(103, 36320235600462),(87, -3785075573388),(55, 1462751498076)],[119,127,247,255]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨26,652764424390,0,5222115395120,[(119, 384988519293),(111, 42373608200539),(95, -4415921502286),(63, 1706543414422)],[127,255]⟩] (List.replicate 39 (default : Site))) (HAppend.hAppend [⟨27,6352162876322,0,38466765894076,[(39, 3263822121950)],[167,175,183,191,231,239,247,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨28,6297164516423,0,44323943531307,[(167, 329990159394),(47, 3916586546340)],[175,191,239,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨29,298790276245,0,2146530293614,[(167, 36320235600462),(55, 3916586546340)],[183,191,247,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨30,243791916346,0,1950335330768,[(183, 384988519293),(175, 42373608200539),(63, 4569350970730)],[191,255]⟩] (List.replicate 39 (default : Site))) (HAppend.hAppend [⟨31,6108370959976,0,42813595079731,[(167, 1462751498076),(103, 3916586546340)],[231,239,247,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨32,6053372600077,0,48426980800616,[(231, 384988519293),(175, 1706543414422),(111, 4569350970730)],[239,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨33,54998359899,0,439986879192,[(231, 42373608200539),(183, 1706543414422),(119, 4569350970730)],[247,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨34,0,0,0,[(247, 439986879192),(239, 48426980800616),(191, 1950335330768),(127, 5222115395120)],[255]⟩])))))))).toArray,[2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,71,79,87,95,103,111,119,127,167,175,183,191,231,239,247]⟩
def initial : Sparse.Cells := [(34, 348, 2971005196190206),(33, 54, 255810772672158),(32, 81, -2417120244463457),(31, 15, -445892453747092),(30, 81, 336620999625037),(29, 15, 7254839583926),(28, 26, -816039242901479),(27, 6, -185713278743318),(26, 132, 2052538082156),(25, 24, -76418310686611),(24, 40, -1388107543208453),(23, 9, -304204962909290),(22, 28, -37364318130225),(21, 6, -29347204031247),(20, 11, -363854054346636),(19, 3, -96759819991182),(18, 40, -144857276890019),(17, 9, -60202574192588),(16, 20, -710637636041325),(15, 6, -204415429231958),(14, 6, -205296211475018),(13, 3, -98172248313860),(12, 1, -31221171048991),(11, 11, -61755858792624),(10, 3, -27044851786410),(9, 8, -277670886407779),(8, 2, -52941654257539),(7, 3, -99333010090110),(6, 1, -26525724428084),(5, 3, -99685322987334),(4, 1, -26613802652390),(3, 2, -63198879434719),(2, 1, -29959479191195),(1, 1, -26635721147882),(0, 1, -26646680395628)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,8,[]⟩,⟨3,12,[]⟩,⟨5,24,[]⟩,⟨7,20,[]⟩,⟨9,2,[]⟩,⟨11,0,[]⟩,⟨13,5,[]⟩,⟨15,2,[]⟩]
def batchB008 : List Choice := [⟨23,79,[1,2,3,4,33,45,46,60,61]⟩,⟨31,4,[]⟩,⟨34,0,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩]
def batchB017 : List Choice := [⟨71,4,[]⟩,⟨79,0,[]⟩,⟨87,4,[]⟩,⟨95,1,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩,⟨167,0,[]⟩,⟨175,0,[]⟩,⟨183,0,[]⟩,⟨191,0,[]⟩,⟨231,0,[]⟩,⟨239,0,[]⟩,⟨247,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB008 batchB017))⟩
end NOTTKernel.R03651

namespace NOTTKernel.R03651
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R03651

namespace NOTTKernel.R03651
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R03651

namespace NOTTKernel.R03651
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R03651

namespace NOTTKernel.R03651
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03651

namespace NOTTKernel.R03651
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB008 : batchB008.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03651

namespace NOTTKernel.R03651
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB017 : batchB017.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03651

namespace NOTTKernel.R03651
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB008 passB017))
end NOTTKernel.R03651

namespace NOTTKernel.R03651
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,2,7,39],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R03651
