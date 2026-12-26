import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R05633
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,5,47],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10009869610128,[],[[181512741255400000,4,1,2],[107331449118600000,4,3,4],[32050915276000000,7,4,5],[35068752053000000,3,6,7,6],[800930521954000000000,5,5,7],[2754848526176000000,27,8688],[12337012660000000,1,0],[12337012660000000,1,1],[12337012660000000,1,2],[12337012660000000,1,3],[12337012660000000,1,4],[12337012660000000,1,5],[12337012660000000,1,6],[12337012660000000,1,7]]⟩
def wire : List Int := (([8,6,-21646005012927,30,0,0,0,2896859411933,-16529091157056,0,1,1,0,3105904281260,-16529091157056,1,0,-209044869327,2,1,1,948357022480,0,1,0,1948502389453,3,2,1,1157401891807,0,2,2,-418089738654,1,3897004778906,5,2,1,4820270656325,-16529091157056,1,1,-3428732750130,7,3,1,4547461582970] ++ ([0,2,5,818427220065,3,-10170179073489,9,2,1,1953218793850,-16529091157056,1,1,2305370974820,11,3,1,4716404397,0,2,9,5845507168359,3,3458056462230,13,3,1,3667585168915,-16529091157056,2,9,-5143099125195,5,3458056462230,15,4,1,3394776095560,0,3,13,1091236293420,11,-13560238764652,7,4610741949640,23,4] ++ [1,1539688051147,0,1,7,12031094127292,31,5,1,387002563737,0,2,23,5763427437050,15,15038867659115,39,4,1,6149458365396,0,1,7,-6407987129704,47,5,1,4996772877986,0,2,39,5763427437050,15,-8009983912130,55,5,1,3141684833573,0,2,39,15038867659115,23,-8009983912130,63,6,1,1988999346163])) ++ (([0,3,55,6916112924460,47,18046641190938,31,-9611980694556,69,3,1,4435735495120,-16529091157056,1,5,1153605483615,71,4,1,4162926421765,0,2,69,1091236293420,7,1538140644820,77,4,1,3283050007710,-16529091157056,2,69,4610741949640,13,1538140644820,79,5,1,3010240934355,0,3,77,1364045366775,71,5763427437050,15,1922675806025] ++ [87,5,1,1155152889942,0,2,71,15038867659115,23,1922675806025,95,6,1,2467402532,0,3,87,6916112924460,79,18046641190938,31,2307210967230,103,5,1,5764923204191,0,2,71,-8009983912130,39,1922675806025,111,6,1,4612237716781,0,3,103,6916112924460,79,-9611980694556,47,2307210967230,119,6,1,2757149672368]) ++ ([0,3,103,18046641190938,87,-9611980694556,55,2307210967230,127,7,1,1604464184958,0,4,119,8068798411870,111,21054414722761,95,-11213977476982,63,2691746128435,175,6,1,3392308693028,0,1,47,9626785109748,191,7,1,384535161205,0,2,175,21054414722761,63,11231249294706,239,7,1,3007773531823,0,2,175,2691746128435] ++ [111,11231249294706,255,8,1,0,0,3,239,24062188254584,191,3076281289640,127,12835713479664])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,69,71,77,79,87,95,103,111,119,127,175,191,239,255],30,255,-21646005012927,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2896859411933,-16529091157056,10396044977404,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,69,71,77,79,87,95,103,111,119,127,175,191,239,255]⟩] (HAppend.hAppend [⟨1,3105904281260,-16529091157056,12762637105511,[(0, -209044869327)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,69,71,77,79,87,95,103,111,119,127,175,191,239,255]⟩] [⟨2,948357022480,0,8447542587951,[(0, 1948502389453)],[2,3,7,11,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,175,191,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,1157401891807,0,8865632326605,[(2, -418089738654),(1, 3897004778906)],[3,7,11,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,175,191,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,4820270656325,-16529091157056,22541895754319,[(1, -3428732750130)],[5,7,13,15,23,31,39,47,55,63,69,71,77,79,87,95,103,111,119,127,175,191,239,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,4547461582970,0,21723468534254,[(5, 818427220065),(3, -10170179073489)],[7,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,175,191,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,1953218793850,-16529091157056,11253083032734,[(1, 2305370974820)],[9,11,13,15,31,47,63,77,79,95,111,127,175,191,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,4716404397,0,5407575864375,[(9, 5845507168359),(3, 3458056462230)],[11,15,31,47,63,79,95,111,127,175,191,239,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,3667585168915,-16529091157056,20059050922447,[(9, -5143099125195),(5, 3458056462230)],[13,15,31,47,63,77,79,95,111,127,175,191,239,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,3394776095560,0,18967814629027,[(13, 1091236293420),(11, -13560238764652),(7, 4610741949640)],[15,31,47,63,79,95,111,127,175,191,239,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,1539688051147,0,9692374406962,[(7, 12031094127292)],[23,31,55,63,87,95,119,127,191,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨11,387002563737,0,3928946969912,[(23, 5763427437050),(15, 15038867659115)],[31,63,95,127,191,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨12,6149458365396,0,36262511167921,[(7, -6407987129704)],[39,47,55,63,103,111,119,127,175,191,239,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,4996772877986,0,32354171775284,[(39, 5763427437050),(15, -8009983912130)],[47,63,111,127,175,191,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,3141684833573,0,21223643508806,[(39, 15038867659115),(23, -8009983912130)],[55,63,119,127,191,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,1988999346163,0,14307530584346,[(55, 6916112924460),(47, 18046641190938),(31, -9611980694556)],[63,127,191,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨16,4435735495120,-16529091157056,24667952879677,[(5, 1153605483615)],[69,71,77,79,87,95,103,111,119,127,239,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,4162926421765,0,23576716586257,[(69, 1091236293420),(7, 1538140644820)],[71,79,87,95,103,111,119,127,239,255]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨18,3283050007710,-16529091157056,21032422560395,[(69, 4610741949640),(13, 1538140644820)],[77,79,95,111,127,239,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,3010240934355,0,19668377193620,[(77, 1364045366775),(71, 5763427437050),(15, 1922675806025)],[79,95,111,127,239,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨20,1155152889942,0,8537848927142,[(71, 15038867659115),(23, 1922675806025)],[87,95,119,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨21,2467402532,0,1621736002682,[(87, 6916112924460),(79, 18046641190938),(31, 2307210967230)],[95,127,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨22,5764923204191,0,38951153082472,[(71, -8009983912130),(39, 1922675806025)],[103,111,119,127,239,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨23,4612237716781,0,33890128202425,[(103, 6916112924460),(79, -9611980694556),(47, 2307210967230)],[111,127,239,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨24,2757149672368,0,20904511891534,[(103, 18046641190938),(87, -9611980694556),(55, 2307210967230)],[119,127,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨25,1604464184958,0,12835713479664,[(119, 8068798411870),(111, 21054414722761),(95, -11213977476982),(63, 2691746128435)],[127,255]⟩] (List.replicate 47 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨26,3392308693028,0,24130696012401,[(47, 9626785109748)],[175,191,239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨27,384535161205,0,3076281289640,[(175, 21054414722761),(63, 11231249294706)],[191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨28,3007773531823,0,24062188254584,[(175, 2691746128435),(111, 11231249294706)],[239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨29,0,0,0,[(239, 24062188254584),(191, 3076281289640),(127, 12835713479664)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,39,47,55,63,69,71,77,79,87,95,103,111,119,127,175,191,239]⟩
def initial : Sparse.Cells := [(29, 197, 296711487995556),(28, 44, -810232406210559),(27, 39, -145303964355404),(26, 11, -241923834558390),(25, 114, -1389734731617833),(24, 20, -366762371661789),(23, 33, -968549005790252),(22, 7, -229679090589992),(21, 33, -166448971110926),(20, 7, -82166440534024),(19, 15, -320663845127052),(18, 3, -112548931583440),(17, 4, -101303869945662),(16, 1, -40659268305825),(15, 28, -449453671999153),(14, 6, -127802729815827),(13, 11, -347818470765618),(12, 3, -102103312413885),(11, 11, -108110414424670),(10, 3, -46786068642897),(9, 8, -198925569365843),(8, 2, -79576686516895),(7, 3, -44861696280091),(6, 1, -36078770064490),(5, 3, -82879351024773),(4, 1, -41812873789440),(3, 2, -38073637465476),(2, 1, -19697502623474),(1, 1, -38384141039310),(0, 1, -38175096169983)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,66,[]⟩]
def batchB001 : List Choice := [⟨3,33,[]⟩]
def batchB002 : List Choice := [⟨5,73,[]⟩,⟨7,14,[]⟩]
def batchB004 : List Choice := [⟨9,96,[78]⟩]
def batchB005 : List Choice := [⟨11,20,[]⟩,⟨13,27,[]⟩,⟨15,6,[]⟩,⟨23,18,[17]⟩,⟨31,7,[6]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,2,[]⟩]
def batchB014 : List Choice := [⟨69,8,[]⟩,⟨71,4,[]⟩,⟨77,3,[]⟩,⟨79,2,[]⟩,⟨87,4,[]⟩,⟨95,1,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩,⟨175,0,[]⟩,⟨191,1,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB002)) (HAppend.hAppend batchB004 (HAppend.hAppend batchB005 batchB014)))⟩
end NOTTKernel.R05633

namespace NOTTKernel.R05633
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R05633

namespace NOTTKernel.R05633
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R05633

namespace NOTTKernel.R05633
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R05633

namespace NOTTKernel.R05633
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05633

namespace NOTTKernel.R05633
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05633

namespace NOTTKernel.R05633
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05633

namespace NOTTKernel.R05633
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05633

namespace NOTTKernel.R05633
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05633

namespace NOTTKernel.R05633
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB014 : batchB014.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05633

namespace NOTTKernel.R05633
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 (Sparse.both passB001 passB002)) (Sparse.both passB004 (Sparse.both passB005 passB014)))
end NOTTKernel.R05633

namespace NOTTKernel.R05633
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,5,47],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R05633
