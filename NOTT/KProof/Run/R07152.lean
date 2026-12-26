import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07152
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,15,63,5],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10046617748722,[],[[19700852990200000,3,6,7,6],[47923642102350000,7,7,8],[50106272598630000000,25,8,100,943],[51797498580000000,1,0],[51797498580000000,1,1],[51797498580000000,1,2],[51797498580000000,1,3],[51797498580000000,1,4],[51797498580000000,1,5],[51797498580000000,1,6],[51797498580000000,1,7],[51797498580000000,1,8]]⟩
def wire : List Int := (([9,1,-43866629918999,33,0,0,0,5057245008583,0,0,1,1,1,5052065258725,0,1,0,5179749858,2,1,1,5052065258725,0,1,0,5179749858,3,2,1,5046885508867,0,2,2,10359499716,1,10359499716,5,2,1,6238027633321,0,1,1,-2371924749192,7,3,1,6232847883463] ++ ([0,2,5,15539249574,3,-3557887123788,11,3,1,5041705759009,0,1,3,15539249574,15,4,1,6245989926886,0,2,11,-4817136671508,7,-52568173692,21,3,1,6232847883463,0,1,5,15539249574,23,4,1,6227668133605,0,2,21,20718999432,7,20718999432,31,5,1,6240810177028,0,2] ++ [23,-65710217115,15,25898749290,47,5,1,6240810177028,0,1,15,25898749290,63,6,1,6235630427170,0,2,47,31078499148,31,31078499148,79,5,1,6025479853846,0,1,15,1102550365200,95,6,1,6020300103988,0,2,79,31078499148,31,1323060438240,111,6,1,6020300103988,0,2,79,31078499148])) ++ (([47,1323060438240,127,7,1,6015120354130,0,3,111,36258249006,95,36258249006,63,1543570511280,191,7,1,443952872526,0,1,63,40541742882508,255,8,1,223442799486,0,2,191,1764080584320,127,46333420437152,261,3,1,6014584833835,0,1,5,670328398458,263,4,1,6009405083977,0,2,261,20718999432] ++ [7,893771197944,271,5,1,6022547127400,0,2,263,-65710217115,15,1117213997430,277,4,1,6009405083977,0,2,261,20718999432,21,893771197944,279,5,1,6004225334119,0,3,277,25898749290,263,25898749290,23,1117213997430,287,6,1,6017367377542,0,3,279,-78852260538,271,31078499148,31,1340656796916,303,6]) ++ ([1,6017367377542,0,2,271,31078499148,47,1340656796916,319,7,1,6012187627684,0,3,303,36258249006,287,36258249006,63,1564099596402,335,6,1,5802037054360,0,2,271,1323060438240,79,1340656796916,351,7,1,5796857304502,0,3,335,36258249006,287,1543570511280,95,1564099596402,367,7,1,5796857304502,0,3] ++ [335,36258249006,303,1543570511280,111,1564099596402,383,8,1,5791677554644,0,4,367,41437998864,351,41437998864,319,1764080584320,127,1787542395888,447,8,1,220510073040,0,2,319,46333420437152,191,1787542395888,511,9,1,0,0,3,447,1984590657360,383,52125097991796,255,2010985195374])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,79,95,111,127,191,255,261,263,271,277,279,287,303,319,335,351,367,383,447,511],33,511,-43866629918999,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,5057245008583,0,39584795011834,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,79,95,111,127,191,255,261,263,271,277,279,287,303,319,335,351,367,383,447,511]⟩] (HAppend.hAppend [⟨1,5052065258725,0,39579615261976,[(0, 5179749858)],[1,3,5,7,11,15,21,23,31,47,63,79,95,111,127,191,255,261,263,271,277,279,287,303,319,335,351,367,383,447,511]⟩] [⟨2,5052065258725,0,39579615261976,[(0, 5179749858)],[2,3,7,11,15,23,31,47,63,79,95,111,127,191,255,263,271,279,287,303,319,335,351,367,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,5046885508867,0,39569255762260,[(2, 10359499716),(1, 10359499716)],[3,7,11,15,23,31,47,63,79,95,111,127,191,255,263,271,279,287,303,319,335,351,367,383,447,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,6238027633321,0,44315502466795,[(1, -2371924749192)],[5,7,15,21,23,31,47,63,79,95,111,127,191,255,261,263,271,277,279,287,303,319,335,351,367,383,447,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨5,6232847883463,0,44299963217221,[(5, 15539249574),(3, -3557887123788)],[7,15,23,31,47,63,79,95,111,127,191,255,263,271,279,287,303,319,335,351,367,383,447,511]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨6,5041705759009,0,39553716512686,[(3, 15539249574)],[11,15,31,47,63,79,95,111,127,191,255,271,287,303,319,335,351,367,383,447,511]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨7,6245989926886,0,44370853184194,[(11, -4817136671508),(7, -52568173692)],[15,31,47,63,79,95,111,127,191,255,271,287,303,319,335,351,367,383,447,511]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨8,6232847883463,0,44299963217221,[(5, 15539249574)],[21,23,31,63,95,127,191,255,277,279,287,319,351,383,447,511]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨9,6227668133605,0,44279244217789,[(21, 20718999432),(7, 20718999432)],[23,31,63,95,127,191,255,279,287,319,351,383,447,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨10,6240810177028,0,44344954434904,[(23, -65710217115),(15, 25898749290)],[31,63,95,127,191,255,287,319,351,383,447,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨11,6240810177028,0,44344954434904,[(15, 25898749290)],[47,63,111,127,191,255,303,319,367,383,447,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨12,6235630427170,0,44313875935756,[(47, 31078499148),(31, 31078499148)],[63,127,191,255,319,383,447,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨13,6025479853846,0,48411742380680,[(15, 1102550365200)],[79,95,111,127,255,335,351,367,383,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨14,6020300103988,0,48380663881532,[(79, 31078499148),(31, 1323060438240)],[95,127,255,351,383,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨15,6020300103988,0,48380663881532,[(79, 31078499148),(47, 1323060438240)],[111,127,255,367,383,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨16,6015120354130,0,48344405632526,[(111, 36258249006),(95, 36258249006),(63, 1543570511280)],[127,255,383,511]⟩] (List.replicate 63 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨17,443952872526,0,3772133053248,[(63, 40541742882508)],[191,255,447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨18,223442799486,0,2010985195374,[(191, 1764080584320),(127, 46333420437152)],[255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨19,6014584833835,0,48322034831702,[(5, 670328398458)],[261,263,271,277,279,287,303,319,335,351,367,383,447,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨20,6009405083977,0,48301315832270,[(261, 20718999432),(7, 893771197944)],[263,271,279,287,303,319,335,351,367,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨21,6022547127400,0,48385347842666,[(263, -65710217115),(15, 1117213997430)],[271,287,303,319,335,351,367,383,447,511]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨22,6009405083977,0,48301315832270,[(261, 20718999432),(21, 893771197944)],[277,279,287,319,351,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨23,6004225334119,0,48275417082980,[(277, 25898749290),(263, 25898749290),(23, 1117213997430)],[279,287,319,351,383,447,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨24,6017367377542,0,48354269343518,[(279, -78852260538),(271, 31078499148),(31, 1340656796916)],[287,319,351,383,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨25,6017367377542,0,48354269343518,[(271, 31078499148),(47, 1340656796916)],[303,319,367,383,447,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨26,6012187627684,0,48318011094512,[(303, 36258249006),(287, 36258249006),(63, 1564099596402)],[319,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨27,5802037054360,0,52202794239666,[(271, 1323060438240),(79, 1340656796916)],[335,351,367,383,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨28,5796857304502,0,52166535990660,[(335, 36258249006),(287, 1543570511280),(95, 1564099596402)],[351,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨29,5796857304502,0,52166535990660,[(335, 36258249006),(303, 1543570511280),(111, 1564099596402)],[367,383,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨30,5791677554644,0,52125097991796,[(367, 41437998864),(351, 41437998864),(319, 1764080584320),(127, 1787542395888)],[383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨31,220510073040,0,1984590657360,[(319, 46333420437152),(191, 1787542395888)],[447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨32,0,0,0,[(447, 1984590657360),(383, 52125097991796),(255, 2010985195374)],[511]⟩]))))))).toArray,[1,2,3,5,7,11,15,21,23,31,47,63,79,95,111,127,191,255,261,263,271,277,279,287,303,319,335,351,367,383,447]⟩
def initial : Sparse.Cells := [(32, 310, 1558526349516070),(31, 70, -53859577618994),(30, 188, -8367271305956488),(29, 38, -1706732781034570),(28, 56, -2501176932358960),(27, 14, -631447740226324),(26, 56, -2577403866765388),(25, 14, -648458835757702),(24, 28, -1288628022583904),(23, 10, -457309699613810),(22, 2, -90866391991258),(21, 9, -417072448022085),(20, 4, -183896805181796),(19, 1, -45563046519875),(18, 52, -63353765540744),(17, 14, -96152848876550),(16, 38, -1752568021456450),(15, 10, -464584803658568),(14, 14, -646726153700284),(13, 5, -232986120132979),(12, 14, -663737249231662),(11, 5, -238369378212529),(10, 9, -425802970007205),(9, 4, -187170750926216),(8, 1, -46217835668759),(7, 5, -238498871958979),(6, 2, -87671102839702),(5, 3, -141035791255185),(4, 1, -46233374918333),(3, 2, -87702181338850),(2, 1, -43861450169141),(1, 1, -43861450169141),(0, 1, -43866629918999)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨191,5,[1,2]⟩,⟨255,0,[]⟩,⟨261,0,[]⟩,⟨263,0,[]⟩,⟨271,0,[]⟩,⟨277,0,[]⟩,⟨279,0,[]⟩,⟨287,0,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨335,0,[]⟩,⟨351,0,[]⟩,⟨367,0,[]⟩,⟨383,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R07152

namespace NOTTKernel.R07152
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07152

namespace NOTTKernel.R07152
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07152

namespace NOTTKernel.R07152
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07152

namespace NOTTKernel.R07152
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07152

namespace NOTTKernel.R07152
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R07152

namespace NOTTKernel.R07152
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,15,63,5],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07152
