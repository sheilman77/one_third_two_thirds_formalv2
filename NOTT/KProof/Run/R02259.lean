import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R02259
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,3,5,5,127],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10023632025184,[],[[130433438646500000,4,4,5],[39258756036640000,7,5,6],[21512027958200000000,1,7],[1777626810992000000000,5,6,7],[843914406207000,13,3,5,6],[29540031480000000,1,0],[29540031480000000,1,1],[29540031480000000,1,2],[29540031480000000,1,3],[29540031480000000,1,4],[29540031480000000,1,5],[29540031480000000,1,6]]⟩
def wire : List Int := ((([8,2,-17279325678045,33,0,0,0,2171880817854,0,0,1,1,0,2168926814706,0,1,0,2954003148,2,1,1,2168926814706,0,1,0,2954003148,3,2,1,2260928354893,0,2,2,-184003080374,1,-184003080374,5,2,1,5014331547176,0,1,1,-5690809464940,7,3,1,5106333087363] ++ [0,2,5,-276004620561,3,-8536214197410,9,2,1,1322058405351,0,1,1,1693736818710,11,3,1,1414059945538,0,2,9,-276004620561,3,2540605228065,13,3,1,4167463137821,0,2,9,-8536214197410,5,2540605228065,15,4,1,4259464678008,0,3,13,-368006160748,11,-11381618929880,7,3387473637420,19,3]) ++ ([1,858684421946,0,1,3,4206731798841,23,4,1,3704089154416,0,2,19,-11381618929880,7,5608975731788,27,4,1,11816012591,0,2,19,3387473637420,11,5608975731788,31,5,1,2857220745061,0,3,27,-14227023662350,23,4234342046775,15,7011219664735,37,3,1,2163018808411,0,1,5,8553938216295,39,4] ++ [1,2255020348598,0,2,37,-368006160748,7,11405250955060,45,4,1,1316150399056,0,2,37,3387473637420,13,11405250955060,47,5,1,1408151939243,0,3,45,-460007700935,39,4234342046775,15,14256563693825,55,5,1,852776415651,0,2,39,7011219664735,23,14256563693825,63,6,1,5908006296,0,3,55,5081210456130])) ++ (([47,8413463597682,31,17107876432590,69,3,1,5381999525708,0,1,5,-1103003935596,71,4,1,5474001065895,0,2,69,-368006160748,7,-1470671914128,77,4,1,4535131116353,0,2,69,3387473637420,13,-1470671914128,79,5,1,4627132656540,0,3,77,-460007700935,71,4234342046775,15,-1838339892660,87,5,1,4071757132948] ++ [0,2,71,7011219664735,23,-1838339892660,95,6,1,3224888723593,0,3,87,5081210456130,79,8413463597682,31,-2206007871192,101,4,1,2530686786943,0,2,69,11405250955060,37,-1470671914128,103,5,1,2622688327130,0,3,101,-460007700935,71,14256563693825,39,-1838339892660,109,5,1,1683818377588,0,3,101,4234342046775]) ++ ([77,14256563693825,45,-1838339892660,111,6,1,1775819917775,0,4,109,-552009241122,103,5081210456130,79,17107876432590,47,-2206007871192,119,6,1,1220444394183,0,3,103,8413463597682,87,17107876432590,55,-2206007871192,127,7,1,373575984828,0,4,119,5928078865485,111,9815707530629,95,19959189171355,63,-2573675849724,255,8,1,0] ++ [0,1,127,2988607878624])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,19,23,27,31,37,39,45,47,55,63,69,71,77,79,87,95,101,103,109,111,119,127,255],33,255,-17279325678045,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2171880817854,0,10325446732225,[],[0,1,2,3,5,7,9,11,13,15,19,23,27,31,37,39,45,47,55,63,69,71,77,79,87,95,101,103,109,111,119,127,255]⟩] (HAppend.hAppend [⟨1,2168926814706,0,10322492729077,[(0, 2954003148)],[1,3,5,7,9,11,13,15,19,23,27,31,37,39,45,47,55,63,69,71,77,79,87,95,101,103,109,111,119,127,255]⟩] [⟨2,2168926814706,0,10705987155027,[(0, 2954003148)],[2,3,7,11,15,19,23,27,31,39,47,55,63,71,79,87,95,103,111,119,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,2260928354893,0,10889990235401,[(2, -184003080374),(1, -184003080374)],[3,7,11,15,19,23,27,31,39,47,55,63,71,79,87,95,103,111,119,127,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,5014331547176,0,20309799779362,[(1, -5690809464940)],[5,7,13,15,23,31,37,39,45,47,55,63,69,71,77,79,87,95,101,103,109,111,119,127,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨5,5106333087363,0,23912613104825,[(5, -276004620561),(3, -8536214197410)],[7,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨6,1322058405351,0,8628755910367,[(1, 1693736818710)],[9,11,13,15,27,31,45,47,63,77,79,95,109,111,127,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨7,1414059945538,0,8904760530928,[(9, -276004620561),(3, 2540605228065)],[11,15,27,31,47,63,79,95,111,127,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨8,4167463137821,0,19773638880707,[(9, -8536214197410),(5, 2540605228065)],[13,15,31,45,47,63,77,79,95,109,111,127,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨9,4259464678008,0,23084959320407,[(13, -368006160748),(11, -11381618929880),(7, 3387473637420)],[15,31,47,63,79,95,111,127,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨10,858684421946,0,6683258436560,[(3, 4206731798841)],[19,23,27,31,55,63,87,95,119,127,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨11,3704089154416,0,19752706178855,[(19, -11381618929880),(7, 5608975731788)],[23,31,55,63,87,95,119,127,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨12,11816012591,0,3295784799140,[(19, 3387473637420),(11, 5608975731788)],[27,31,63,95,127,255]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨13,2857220745061,0,17522808461490,[(27, -14227023662350),(23, 4234342046775),(15, 7011219664735)],[31,63,95,127,255]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨14,2163018808411,0,11755861563067,[(5, 8553938216295)],[37,39,45,47,55,63,101,103,109,111,119,127,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨15,2255020348598,0,12507362149765,[(37, -368006160748),(7, 11405250955060)],[39,47,55,63,103,111,119,127,255]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨16,1316150399056,0,8368387925647,[(37, 3387473637420),(13, 11405250955060)],[45,47,63,109,111,127,255]⟩] (List.replicate 1 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨17,1408151939243,0,8828395626582,[(45, -460007700935),(39, 4234342046775),(15, 14256563693825)],[47,63,111,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨18,852776415651,0,5496142485030,[(39, 7011219664735),(23, 14256563693825)],[55,63,119,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨19,5908006296,0,414932028900,[(55, 5081210456130),(47, 8413463597682),(31, 17107876432590)],[63,127,255]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨20,5381999525708,0,27891899169966,[(5, -1103003935596)],[69,71,77,79,87,95,101,103,109,111,119,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨21,5474001065895,0,31586714035616,[(69, -368006160748),(7, -1470671914128)],[71,79,87,95,103,111,119,127,255]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨22,4535131116353,0,26508869861956,[(69, 3387473637420),(13, -1470671914128)],[77,79,95,109,111,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨23,4627132656540,0,29912191841843,[(77, -460007700935),(71, 4234342046775),(15, -1838339892660)],[79,95,111,127,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨24,4071757132948,0,26024563176699,[(71, 7011219664735),(23, -1838339892660)],[87,95,119,127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨25,3224888723593,0,22947797049979,[(87, 5081210456130),(79, 8413463597682),(31, -2206007871192)],[95,127,255]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨26,2530686786943,0,16486648214906,[(69, 11405250955060),(37, -1470671914128)],[101,103,109,111,119,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨27,2622688327130,0,17330150341791,[(101, -460007700935),(71, 14256563693825),(39, -1838339892660)],[103,111,119,127,255]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨28,1683818377588,0,12252306168131,[(101, 4234342046775),(77, 14256563693825),(45, -1838339892660)],[109,111,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨29,1775819917775,0,12804315409253,[(109, -552009241122),(103, 5081210456130),(79, 17107876432590),(47, -2206007871192)],[111,127,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨30,1220444394183,0,8916686744109,[(103, 8413463597682),(87, 17107876432590),(55, -2206007871192)],[119,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨31,373575984828,0,2988607878624,[(119, 5928078865485),(111, 9815707530629),(95, 19959189171355),(63, -2573675849724)],[127,255]⟩]) (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨32,0,0,0,[(127, 2988607878624)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,19,23,27,31,37,39,45,47,55,63,69,71,77,79,87,95,101,103,109,111,119,127]⟩
def initial : Sparse.Cells := [(32, 160, 366303278165595),(31, 160, -111873982414245),(30, 28, -178500421346568),(29, 48, -464270959911785),(28, 8, -83755666034007),(27, 10, -139684399684448),(26, 2, -28548848958043),(25, 42, -762648101934862),(24, 9, -192913351691701),(23, 15, -361603840294113),(22, 3, -68169480231638),(21, 4, -104086570644325),(20, 1, -24070185075433),(19, 42, -73786228433304),(18, 9, -64154122999821),(17, 15, -149151112952511),(16, 3, -32760692341371),(15, 4, -55801859884870),(14, 1, -14413242923542),(13, 18, -340355616337992),(12, 5, -48603589973816),(11, 5, -107679960243016),(10, 2, -26507285912860),(9, 8, -190198415361165),(8, 2, -44545424965369),(7, 3, -45698178531160),(6, 1, -15582634856187),(5, 3, -75236363665760),(4, 1, -22967181139837),(3, 2, -34920749510542),(2, 1, -17276371674897),(1, 1, -17276371674897),(0, 1, -17279325678045)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,20,[]⟩,⟨3,12,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨9,14,[]⟩,⟨11,8,[]⟩,⟨13,2,[]⟩,⟨15,0,[]⟩,⟨19,8,[]⟩,⟨23,4,[]⟩,⟨27,3,[]⟩,⟨31,2,[]⟩,⟨37,6,[]⟩]
def batchB013 : List Choice := [⟨39,4,[]⟩,⟨45,3,[]⟩,⟨47,2,[]⟩,⟨55,2,[]⟩,⟨63,1,[]⟩,⟨69,0,[]⟩,⟨71,0,[]⟩,⟨77,0,[]⟩,⟨79,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨101,0,[]⟩,⟨103,0,[]⟩,⟨109,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB013)⟩
end NOTTKernel.R02259

namespace NOTTKernel.R02259
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R02259

namespace NOTTKernel.R02259
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R02259

namespace NOTTKernel.R02259
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R02259

namespace NOTTKernel.R02259
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02259

namespace NOTTKernel.R02259
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB013 : batchB013.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02259

namespace NOTTKernel.R02259
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB013)
end NOTTKernel.R02259

namespace NOTTKernel.R02259
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,3,5,5,127],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R02259
