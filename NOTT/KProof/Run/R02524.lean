import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R02524
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,3,7,5,71],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10052483979376,[],[[17862324874800000,4,4,5],[39269118280820000,7,5,6],[21527368412580000000,1,7],[1780735484247000000000,5,6,7],[1967553095087000,13,3,5,6],[65604974220000000,1,0],[65604974220000000,1,1],[65604974220000000,1,2],[65604974220000000,1,3],[65604974220000000,1,4],[65604974220000000,1,5],[65604974220000000,1,6]]⟩
def wire : List Int := ((([8,2,-16333126496982,36,0,0,0,2198660323210,0,0,1,1,0,2192099825788,0,1,0,6560497422,2,1,1,2192099825788,0,1,0,6560497422,3,2,1,2198543100875,0,2,2,-12886550174,1,-12886550174,5,2,1,4942308747483,0,1,1,-5500417843390,7,3,1,4961755795079] ++ [0,2,5,-58341142788,3,-8289638082612,9,2,1,217986233279,0,1,1,3948227185018,11,3,1,224429508366,0,2,9,-19329825261,3,5922340777527,13,3,1,2968195154974,0,2,9,-8250626765085,5,5922340777527,15,4,1,2987642202570,0,3,13,-77788190384,11,-11052850776816,7,7896454370036,19,3]) ++ ([1,2000355582197,0,1,3,594562556034,23,4,1,4763568276401,0,2,19,-11052850776816,7,792750074712,27,4,1,26241989688,0,2,19,7896454370036,11,792750074712,31,5,1,2789454683892,0,3,27,-13816063471020,23,9870567962545,15,990937593390,39,4,1,2185422106032,0,1,7,11105334756188,47,5] ++ [1,211308513523,0,2,39,9870567962545,15,13881668445235,55,5,1,1987234587354,0,2,39,990937593390,23,13881668445235,63,6,1,13120994845,0,3,55,11844681555054,47,1189125112068,31,16658002134282,69,3,1,5301189109649,0,1,5,-1076641086498,71,4,1,5320636157245,0,2,69,-77788190384,7,-1435521448664])) ++ (([77,4,1,3327075517140,0,2,69,7896454370036,13,-1435521448664,79,5,1,3346522564736,0,3,77,-97235237980,71,9870567962545,15,-1794401810830,87,5,1,5122448638567,0,2,71,990937593390,23,-1794401810830,95,6,1,3148335046058,0,3,87,11844681555054,79,1189125112068,31,-2153282172996,103,5,1,2544302468198] ++ [0,2,71,13881668445235,39,-1794401810830,111,6,1,570188875689,0,3,103,11844681555054,79,16658002134282,47,-2153282172996,119,6,1,2346114949520,0,3,103,1189125112068,87,16658002134282,55,-2153282172996,127,7,1,372001357011,0,4,119,13818795147563,111,1387312630746,95,19434335823329,63,-2512162535162,199,5,1,4948634800234]) ++ ([0,1,71,1860006785055,207,6,1,2974521207725,0,2,199,11844681555054,79,2232008142066,215,6,1,4750447281556,0,2,199,1189125112068,87,2232008142066,223,7,1,2776333689047,0,3,215,13818795147563,207,1387312630746,95,2604009499077,231,6,1,2172301111187,0,2,199,16658002134282,103,2232008142066,239,7] ++ [1,198187518678,0,3,231,13818795147563,207,19434335823329,111,2604009499077,247,7,1,1974113592509,0,3,231,1387312630746,215,19434335823329,119,2604009499077,255,8,1,0,0,4,247,15792908740072,239,1585500149424,223,22210669512376,127,2976010856088])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,69,71,77,79,87,95,103,111,119,127,199,207,215,223,231,239,247,255],36,255,-16333126496982,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2198660323210,0,8033994916079,[],[0,1,2,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,69,71,77,79,87,95,103,111,119,127,199,207,215,223,231,239,247,255]⟩] [⟨1,2192099825788,0,8027434418657,[(0, 6560497422)],[1,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,69,71,77,79,87,95,103,111,119,127,199,207,215,223,231,239,247,255]⟩]) (HAppend.hAppend [⟨2,2192099825788,0,10007991286253,[(0, 6560497422)],[2,3,7,11,15,19,23,27,31,39,47,55,63,71,79,87,95,103,111,119,127,199,207,215,223,231,239,247,255]⟩] [⟨3,2198543100875,0,10020877836427,[(2, -12886550174),(1, -12886550174)],[3,7,11,15,19,23,27,31,39,47,55,63,71,79,87,95,103,111,119,127,199,207,215,223,231,239,247,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,4942308747483,0,21379194465372,[(1, -5500417843390)],[5,7,13,15,23,31,39,47,55,63,69,71,77,79,87,95,103,111,119,127,199,207,215,223,231,239,247,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,4961755795079,0,22628876151727,[(5, -58341142788),(3, -8289638082612)],[7,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,199,207,215,223,231,239,247,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,217986233279,0,4079207233639,[(1, 3948227185018)],[9,11,13,15,27,31,47,63,77,79,95,111,127,207,223,239,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,224429508366,0,4098537058900,[(9, -19329825261),(3, 5922340777527)],[11,15,27,31,47,63,79,95,111,127,207,223,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,2968195154974,0,15456853687845,[(9, -8250626765085),(5, 5922340777527)],[13,15,31,47,63,77,79,95,111,127,207,223,239,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,2987642202570,0,15534641878229,[(13, -77788190384),(11, -11052850776816),(7, 7896454370036)],[15,31,47,63,79,95,111,127,207,223,239,255]⟩] (List.replicate 3 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨10,2000355582197,0,11202241354224,[(3, 594562556034)],[19,23,27,31,55,63,87,95,119,127,215,223,247,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨11,4763568276401,0,26190198321215,[(19, -11052850776816),(7, 792750074712)],[23,31,55,63,87,95,119,127,215,223,247,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,26241989688,0,3305786984188,[(19, 7896454370036),(11, 792750074712)],[27,31,63,95,127,223,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨13,2789454683892,0,17121850455208,[(27, -13816063471020),(23, 9870567962545),(15, 990937593390)],[31,63,95,127,223,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,2185422106032,0,11523541395539,[(7, 11105334756188)],[39,47,55,63,103,111,119,127,231,239,247,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨15,211308513523,0,1652973432994,[(39, 9870567962545),(15, 13881668445235)],[47,63,111,127,239,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨16,1987234587354,0,12308529875980,[(39, 990937593390),(23, 13881668445235)],[55,63,119,127,247,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨17,13120994845,0,463848320926,[(55, 11844681555054),(47, 1189125112068),(31, 16658002134282)],[63,127,255]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨18,5301189109649,0,28646730914839,[(5, -1076641086498)],[69,71,77,79,87,95,103,111,119,127,199,207,215,223,231,239,247,255]⟩])))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨19,5320636157245,0,29915859648790,[(69, -77788190384),(7, -1435521448664)],[71,79,87,95,103,111,119,127,199,207,215,223,231,239,247,255]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨20,3327075517140,0,20750276544803,[(69, 7896454370036),(13, -1435521448664)],[77,79,95,111,127,207,223,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨21,3346522564736,0,20847511782783,[(77, -97235237980),(71, 9870567962545),(15, -1794401810830)],[79,95,111,127,207,223,239,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨22,5122448638567,0,33452808137933,[(71, 990937593390),(23, -1794401810830)],[87,95,119,127,215,223,247,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨23,3148335046058,0,22410346679417,[(87, 11844681555054),(79, 1189125112068),(31, -2153282172996)],[95,127,223,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨24,2544302468198,0,16034191203555,[(71, 13881668445235),(39, -1794401810830)],[103,111,119,127,231,239,247,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨25,570188875689,0,4189509648501,[(103, 11844681555054),(79, 16658002134282),(47, -2153282172996)],[111,127,239,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨26,2346114949520,0,16794806003651,[(103, 1189125112068),(87, 16658002134282),(55, -2153282172996)],[119,127,247,255]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨27,372001357011,0,2976010856088,[(119, 13818795147563),(111, 1387312630746),(95, 19434335823329),(63, -2512162535162)],[127,255]⟩] (List.replicate 71 (default : Site))) (HAppend.hAppend [⟨28,4948634800234,0,32062297431269,[(71, 1860006785055)],[199,207,215,223,231,239,247,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨29,2974521207725,0,21019835972753,[(199, 11844681555054),(79, 2232008142066)],[207,223,239,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨30,4750447281556,0,35227244563401,[(199, 1189125112068),(87, 2232008142066)],[215,223,247,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨31,2776333689047,0,22210669512376,[(215, 13818795147563),(207, 1387312630746),(95, 2604009499077)],[223,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨32,2172301111187,0,15404295296987,[(199, 16658002134282),(103, 2232008142066)],[231,239,247,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨33,198187518678,0,1585500149424,[(231, 13818795147563),(207, 19434335823329),(111, 2604009499077)],[239,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨34,1974113592509,0,15792908740072,[(231, 1387312630746),(215, 19434335823329),(119, 2604009499077)],[247,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨35,0,0,0,[(247, 15792908740072),(239, 1585500149424),(223, 22210669512376),(127, 2976010856088)],[255]⟩])))))))).toArray,[2,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,69,71,77,79,87,95,103,111,119,127,199,207,215,223,231,239,247]⟩
def initial : Sparse.Cells := [(35, 321, 1626217159825957),(34, 48, -315098682835762),(33, 63, 120409428852371),(32, 11, -94850908394114),(31, 74, -1015157297525324),(30, 13, -291947362813338),(29, 19, -288674335074077),(28, 4, -90991456576034),(27, 136, -70209437946288),(26, 24, -258703444247641),(25, 33, -103256768415423),(24, 7, -86115517349670),(23, 42, -749907275501636),(22, 9, -225800479964170),(21, 15, -278541726849249),(20, 3, -54411822101790),(19, 4, -98431483716254),(18, 1, -22903624929448),(17, 37, -59066440916542),(16, 8, -87807084542847),(15, 11, -47696223213156),(14, 3, -37827501981866),(13, 18, -331245000250795),(12, 5, -46550513207409),(11, 5, -122360737567326),(10, 2, -31489779987400),(9, 8, -150533772680805),(8, 2, -36533608645050),(7, 3, -33231892184217),(6, 1, -12378338814542),(5, 3, -71143506250430),(4, 1, -21826983842950),(3, 2, -32678905099468),(2, 1, -16326565999560),(1, 1, -16326565999560),(0, 1, -16333126496982)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,28,[]⟩,⟨3,20,[]⟩,⟨5,0,[]⟩,⟨7,4,[]⟩,⟨9,33,[]⟩]
def batchB005 : List Choice := [⟨11,14,[]⟩,⟨13,7,[]⟩,⟨15,6,[]⟩,⟨19,4,[]⟩,⟨23,0,[]⟩,⟨27,3,[]⟩,⟨31,2,[]⟩,⟨39,6,[]⟩,⟨47,4,[]⟩,⟨55,2,[]⟩,⟨63,1,[]⟩,⟨69,0,[]⟩,⟨71,0,[]⟩,⟨77,0,[]⟩,⟨79,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩,⟨199,0,[]⟩,⟨207,0,[]⟩,⟨215,0,[]⟩,⟨223,0,[]⟩,⟨231,0,[]⟩,⟨239,0,[]⟩,⟨247,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB005)⟩
end NOTTKernel.R02524

namespace NOTTKernel.R02524
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R02524

namespace NOTTKernel.R02524
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R02524

namespace NOTTKernel.R02524
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R02524

namespace NOTTKernel.R02524
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02524

namespace NOTTKernel.R02524
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02524

namespace NOTTKernel.R02524
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB005)
end NOTTKernel.R02524

namespace NOTTKernel.R02524
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,3,7,5,71],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R02524
