import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R04243
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,3,7,35],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10053561190983,[],[[224276417053700000,4,3,4],[37652151976530000,7,4,5],[2335005830290000000,1,6],[20226538852540000000,1,7],[1749256461272000000000,5,5,7],[66951488730000000,1,0],[66951488730000000,1,1],[66951488730000000,1,2],[66951488730000000,1,3],[66951488730000000,1,4],[66951488730000000,1,5]]⟩
def wire : List Int := ((([8,2,-18952743362271,36,0,0,0,2296325361518,0,0,1,1,0,2452903444261,0,1,0,-156578082743,2,1,1,2289630212645,0,1,0,6695148873,3,2,1,5131308994037,0,2,2,-5683357562784,1,-5356811099552,5,2,1,2446208295388,0,1,1,13390297746,7,3,1,5287887076780] ++ [0,2,5,-8525036344176,3,-469734248229,9,2,1,40170893236,0,1,1,4825465102050,11,3,1,2718576443012,0,2,9,-8035216649328,3,7238197653075,13,3,1,33475744363,0,2,9,20085446619,5,7238197653075,15,4,1,2875154525755,0,3,13,-11366715125568,11,-626312330972,7,9650930204100,23,4]) ++ ([1,2659623431800,0,1,7,10513054579920,31,5,1,246890880775,0,2,23,12063662755125,15,13141318224900,35,3,1,5391316120273,0,1,3,-780021378708,39,4,1,5547894203016,0,2,35,-626312330972,7,-1040028504944,43,4,1,2978583569248,0,2,35,9650930204100,11,-1040028504944,47,5,1,3135161651991] ++ [0,3,43,-782890413715,39,12063662755125,15,-1300035631180,55,5,1,2919630558036,0,2,39,13141318224900,23,-1300035631180,63,6,1,506898007011,0,3,55,14476395306150,47,15769581869880,31,-1560042757416,71,4,1,5054386493751,0,1,7,934002332116,79,5,1,2641653942726,0,2,71,12063662755125,15,1167502915145])) ++ (([87,5,1,2426122848771,0,2,71,13141318224900,23,1167502915145,95,6,1,13390297746,0,3,87,14476395306150,79,15769581869880,31,1401003498174,103,5,1,5314393619987,0,2,71,-1300035631180,39,1167502915145,111,6,1,2901661068962,0,3,103,14476395306150,79,-1560042757416,47,1401003498174,119,6,1,2686129975007] ++ [0,3,103,15769581869880,87,-1560042757416,55,1401003498174,127,7,1,273397423982,0,4,119,16889127857175,111,18397845514860,95,-1820049883652,63,1634504081203,163,4,1,5117918696291,0,1,35,1093589695928,167,5,1,5274496779034,0,2,163,-782890413715,39,1366987119910,171,5,1,2705186145266,0,2,163,12063662755125]) ++ ([43,1366987119910,175,6,1,2861764228009,0,3,171,-939468496458,167,14476395306150,47,1640384543892,183,6,1,2646233134054,0,2,167,15769581869880,55,1640384543892,191,7,1,233500583029,0,3,183,16889127857175,175,18397845514860,63,1913781967874,231,6,1,5040996196005,0,2,167,1401003498174,103,1640384543892,239,7] ++ [1,2628263644980,0,3,231,16889127857175,175,1634504081203,111,1913781967874,247,7,1,2412732551025,0,3,231,18397845514860,183,1634504081203,119,1913781967874,255,8,1,0,0,4,247,19301860408200,239,21026109159840,191,1868004664232,127,2187179391856])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,71,79,87,95,103,111,119,127,163,167,171,175,183,191,231,239,247,255],36,255,-18952743362271,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2296325361518,0,8231708571636,[],[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,71,79,87,95,103,111,119,127,163,167,171,175,183,191,231,239,247,255]⟩] [⟨1,2452903444261,0,8388286654379,[(0, -156578082743)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,71,79,87,95,103,111,119,127,163,167,171,175,183,191,231,239,247,255]⟩]) (HAppend.hAppend [⟨2,2289630212645,0,15837978990597,[(0, 6695148873)],[2,3,7,11,15,23,31,35,39,43,47,55,63,71,79,87,95,103,111,119,127,163,167,171,175,183,191,231,239,247,255]⟩] [⟨3,5131308994037,0,21521336553381,[(2, -5683357562784),(1, -5356811099552)],[3,7,11,15,23,31,35,39,43,47,55,63,71,79,87,95,103,111,119,127,163,167,171,175,183,191,231,239,247,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2446208295388,0,10780933758785,[(1, 13390297746)],[5,7,13,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,167,175,183,191,231,239,247,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,5287887076780,0,24344850341423,[(5, -8525036344176),(3, -469734248229)],[7,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,167,175,183,191,231,239,247,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,40170893236,0,3562821552329,[(1, 4825465102050)],[9,11,13,15,31,43,47,63,79,95,111,127,171,175,191,239,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,2718576443012,0,14283138900306,[(9, -8035216649328),(3, 7238197653075)],[11,15,31,43,47,63,79,95,111,127,171,175,191,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,33475744363,0,3542736105710,[(9, 20085446619),(5, 7238197653075)],[13,15,31,47,63,79,95,111,127,175,191,239,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,2875154525755,0,14909451231278,[(13, -11366715125568),(11, -626312330972),(7, 9650930204100)],[15,31,47,63,79,95,111,127,175,191,239,255]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨10,2659623431800,0,13831795761503,[(7, 10513054579920)],[23,31,55,63,87,95,119,127,183,191,247,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨11,246890880775,0,1768133006378,[(23, 12063662755125),(15, 13141318224900)],[31,63,95,127,191,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,5391316120273,0,28419408292371,[(3, -780021378708)],[35,39,43,47,55,63,103,111,119,127,163,167,171,175,183,191,231,239,247,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨13,5547894203016,0,31399500163156,[(35, -626312330972),(7, -1040028504944)],[39,47,55,63,103,111,119,127,167,175,183,191,231,239,247,255]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,2978583569248,0,18768478088271,[(35, 9650930204100),(11, -1040028504944)],[43,47,63,111,127,171,175,191,239,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨15,3135161651991,0,19551368501986,[(43, -782890413715),(39, 12063662755125),(15, -1300035631180)],[47,63,111,127,175,191,239,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨16,2919630558036,0,18258181938256,[(39, 13141318224900),(23, -1300035631180)],[55,63,119,127,183,191,247,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨17,506898007011,0,3781786632106,[(55, 14476395306150),(47, 15769581869880),(31, -1560042757416)],[63,127,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨18,5054386493751,0,27984843039254,[(7, 934002332116)],[71,79,87,95,103,111,119,127,231,239,247,255]⟩])))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨19,2641653942726,0,16136711378084,[(71, 12063662755125),(15, 1167502915145)],[79,95,111,127,239,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨20,2426122848771,0,14843524814354,[(71, 13141318224900),(23, 1167502915145)],[87,95,119,127,247,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨21,13390297746,0,367129508204,[(87, 14476395306150),(79, 15769581869880),(31, 1401003498174)],[95,127,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨22,5314393619987,0,34845889118911,[(71, -1300035631180),(39, 1167502915145)],[103,111,119,127,231,239,247,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨23,2901661068962,0,20585024906716,[(103, 14476395306150),(79, -1560042757416),(47, 1401003498174)],[111,127,239,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨24,2686129975007,0,19076307249031,[(103, 15769581869880),(87, -1560042757416),(55, 1401003498174)],[119,127,247,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨25,273397423982,0,2187179391856,[(119, 16889127857175),(111, 18397845514860),(95, -1820049883652),(63, 1634504081203)],[127,255]⟩]) (HAppend.hAppend (List.replicate 35 (default : Site)) (HAppend.hAppend [⟨26,5117918696291,0,31390044437759,[(35, 1093589695928)],[163,167,171,175,183,191,231,239,247,255]⟩] (List.replicate 3 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨27,5274496779034,0,34526714391287,[(163, -782890413715),(39, 1366987119910)],[167,175,183,191,231,239,247,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨28,2705186145266,0,19326381682634,[(163, 12063662755125),(43, 1366987119910)],[171,175,191,239,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨29,2861764228009,0,20265850179092,[(171, -939468496458),(167, 14476395306150),(47, 1640384543892)],[175,191,239,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨30,2646233134054,0,18757132521407,[(167, 15769581869880),(55, 1640384543892)],[183,191,247,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨31,233500583029,0,1868004664232,[(183, 16889127857175),(175, 18397845514860),(63, 1913781967874)],[191,255]⟩] (List.replicate 39 (default : Site))) (HAppend.hAppend [⟨32,5040996196005,0,37699705923060,[(167, 1401003498174),(103, 1640384543892)],[231,239,247,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨33,2628263644980,0,21026109159840,[(231, 16889127857175),(175, 1634504081203),(111, 1913781967874)],[239,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨34,2412732551025,0,19301860408200,[(231, 18397845514860),(183, 1634504081203),(119, 1913781967874)],[247,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨35,0,0,0,[(247, 19301860408200),(239, 21026109159840),(191, 1868004664232),(127, 2187179391856)],[255]⟩])))))))).toArray,[2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,71,79,87,95,103,111,119,127,163,167,171,175,183,191,231,239,247]⟩
def initial : Sparse.Cells := [(35, 344, 1787407993045747),(34, 52, -457969049694308),(33, 84, -1078985783397284),(32, 15, -358554236833131),(31, 84, 118395747578216),(30, 15, -169367954939002),(29, 32, -494984248223568),(28, 7, -108918162768194),(27, 7, -175883512477778),(26, 2, -48468401686308),(25, 124, 7954531520531),(24, 22, -272635305156348),(23, 37, -601898279608044),(22, 8, -205600825193707),(21, 28, -49178278481305),(20, 6, -78044314461057),(19, 11, -185698227063597),(18, 3, -74853967312302),(17, 37, -130129956403697),(16, 8, -116994591901520),(15, 18, -334467982435496),(14, 5, -91412022191686),(13, 5, -132684265563590),(12, 2, -50655581078164),(11, 11, -61170547842145),(10, 3, -46116810568890),(9, 8, -156375271337830),(8, 2, -26121504390538),(7, 3, -56938216006890),(6, 1, -14283856342964),(5, 3, -77655974308650),(4, 1, -19095931147268),(3, 2, -49095538320748),(2, 1, -18946048213398),(1, 1, -19109321445014),(0, 1, -18952743362271)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,7,[]⟩,⟨3,6,[]⟩,⟨5,13,[]⟩,⟨7,6,[]⟩,⟨9,57,[34,35,36,37,46,50]⟩]
def batchB005 : List Choice := [⟨11,7,[]⟩,⟨13,24,[10,11]⟩,⟨15,6,[]⟩,⟨23,6,[]⟩,⟨31,27,[1,2,3,14,19,24]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨71,0,[]⟩,⟨79,2,[]⟩,⟨87,2,[]⟩,⟨95,1,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩,⟨163,0,[]⟩,⟨167,0,[]⟩]
def batchB026 : List Choice := [⟨171,0,[]⟩,⟨175,0,[]⟩,⟨183,0,[]⟩,⟨191,0,[]⟩,⟨231,0,[]⟩,⟨239,0,[]⟩,⟨247,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB005 batchB026))⟩
end NOTTKernel.R04243

namespace NOTTKernel.R04243
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R04243

namespace NOTTKernel.R04243
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R04243

namespace NOTTKernel.R04243
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R04243

namespace NOTTKernel.R04243
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04243

namespace NOTTKernel.R04243
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04243

namespace NOTTKernel.R04243
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB026 : batchB026.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04243

namespace NOTTKernel.R04243
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB005 passB026))
end NOTTKernel.R04243

namespace NOTTKernel.R04243
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,3,7,35],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R04243
