import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R04001
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,2,31,15,11],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10003086497125,[],[[677535128349000000,0,2,3],[90274755670500000,0,4,5],[96338276858200000,0,5,6],[6254369836400000,0,6,7],[1271773947000000,3,5,6,5],[4279274636430000,7,6,7],[4071743035500000,7,7,8],[44815518619600000,6,8],[3429441250000000,1,0],[3429441250000000,1,1],[3429441250000000,1,2],[3429441250000000,1,3],[3429441250000000,1,4],[3429441250000000,1,5],[3429441250000000,1,6],[3429441250000000,1,7],[3429441250000000,1,8]]⟩
def wire : List Int := ((([9,2,-7533470654184,41,0,0,0,451241683318,0,0,1,1,0,450898739193,0,1,0,342944125,2,1,1,452081488964,0,1,0,-839805646,3,2,1,451738544839,0,2,2,685888250,1,-1679611292,5,2,1,450555795068,0,1,1,685888250,7,3,1,451395600714] ++ [0,2,5,-2519416938,3,1028832375,9,2,1,450555795068,0,1,1,6776037171740,11,3,1,594277206178,0,2,9,-431164233330,3,6347735299473,13,3,1,450212850943,0,2,9,1028832375,5,1028832375,15,4,1,700295633142,0,3,13,-1000331128796,11,-424073707856,7,-995600129712,23,4]) ++ ([1,451052656589,0,1,7,1371776500,31,5,1,699952689017,0,2,23,-1244500162140,15,1714720625,34,2,1,437838055599,0,1,2,931234423435,35,3,1,437495111474,0,2,34,1028832375,3,945477856800,39,4,1,437152167349,0,2,35,1371776500,7,959721290165,43,4,1,580033772813] ++ [0,2,35,6205196638134,11,959721290165,47,5,1,686052199777,0,3,43,-530092134820,39,-1244500162140,15,973964723530,55,5,1,436809223224,0,2,39,1714720625,23,71217166825,63,6,1,685709255652,0,3,55,-1493400194568,47,2057664750,31,85460600190,95,6,1,178038649631,0,1,31,4094867004898])) ++ (([127,7,1,163795216266,0,2,95,99704033555,63,3653398275702,143,5,1,619502675963,0,1,15,466508484259,159,6,1,619159731838,0,2,143,2057664750,31,547301441438,175,6,1,605259242598,0,2,143,988208156895,47,547301441438,191,7,1,604916298473,0,3,175,2400608875,159,99704033555] ++ [63,628094398617,223,7,1,97245692452,0,2,159,4616781044284,95,565550700253,255,8,1,83002259087,0,3,223,113947466920,191,4175312315088,127,646343657432,267,4,1,511274947091,0,1,11,332009036348,271,5,1,617293374055,0,2,267,-530092134820,15,415011295435,287,6,1,616950429930,0,2]) ++ ([271,2057664750,31,498013554522,299,5,1,497031513726,0,2,267,973964723530,43,415011295435,303,6,1,603049940690,0,3,299,-636110561784,271,988208156895,47,498013554522,319,7,1,602706996565,0,3,303,2400608875,287,99704033555,63,581015813609,351,7,1,95036390544,0,2,287,4616781044284,95,581015813609] ++ ([383,8,1,80792957179,0,3,351,113947466920,319,4175312315088,127,664018072696,399,6,1,536500416876,0,2,271,547301441438,143,498013554522,415,7,1,536157472751,0,3,399,2400608875,287,628094398617,159,581015813609,431,7,1,522256983511,0,3,399,1002451590260,303,628094398617,175,581015813609,447,8] ++ [1,521914039386,0,4,431,2743553000,415,113947466920,319,708887355796,191,664018072696,479,8,1,14243433365,0,3,415,5138695083670,351,646343657432,223,664018072696,511,9,1,0,0,4,479,128190900285,447,4697226354474,383,727136614611,255,747020331783]))))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,95,127,143,159,175,191,223,255,267,271,287,299,303,319,351,383,399,415,431,447,479,511],41,511,-7533470654184,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,451241683318,0,3622251127203,[],[0,1,2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,95,127,143,159,175,191,223,255,267,271,287,299,303,319,351,383,399,415,431,447,479,511]⟩] [⟨1,450898739193,0,3621908183078,[(0, 342944125)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,143,159,175,191,223,255,267,271,287,299,303,319,351,383,399,415,431,447,479,511]⟩]) (HAppend.hAppend [⟨2,452081488964,0,3625456432391,[(0, -839805646)],[2,3,7,11,15,23,31,34,35,39,43,47,55,63,95,127,143,159,175,191,223,255,267,271,287,299,303,319,351,383,399,415,431,447,479,511]⟩] [⟨3,451738544839,0,3624770544141,[(2, 685888250),(1, -1679611292)],[3,7,11,15,23,31,35,39,43,47,55,63,95,127,143,159,175,191,223,255,267,271,287,299,303,319,351,383,399,415,431,447,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,450555795068,0,3621222294828,[(1, 685888250)],[5,7,13,15,23,31,39,47,55,63,95,127,143,159,175,191,223,255,271,287,303,319,351,383,399,415,431,447,479,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,451395600714,0,3623741711766,[(5, -2519416938),(3, 1028832375)],[7,15,23,31,39,47,55,63,95,127,143,159,175,191,223,255,271,287,303,319,351,383,399,415,431,447,479,511]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,450555795068,0,4132425987403,[(1, 6776037171740)],[9,11,13,15,31,43,47,63,95,127,143,159,175,191,223,255,267,271,287,299,303,319,351,383,399,415,431,447,479,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,594277206178,0,4707654575968,[(9, -431164233330),(3, 6347735299473)],[11,15,31,43,47,63,95,127,143,159,175,191,223,255,267,271,287,299,303,319,351,383,399,415,431,447,479,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,450212850943,0,4131397155028,[(9, 1028832375),(5, 1028832375)],[13,15,31,47,63,95,127,143,159,175,191,223,255,271,287,303,319,351,383,399,415,431,447,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,700295633142,0,5131728283824,[(13, -1000331128796),(11, -424073707856),(7, -995600129712)],[15,31,47,63,95,127,143,159,175,191,223,255,271,287,303,319,351,383,399,415,431,447,479,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,451052656589,0,3622369935266,[(7, 1371776500)],[23,31,55,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨11,699952689017,0,5130013563199,[(23, -1244500162140),(15, 1714720625)],[31,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511]⟩] (List.replicate 2 (default : Site))) (HAppend.hAppend [⟨12,437838055599,0,3555268097941,[(2, 931234423435)],[34,35,39,43,47,55,63,127,175,191,255,299,303,319,383,431,447,511]⟩] [⟨13,437495111474,0,3554239265566,[(34, 1028832375),(3, 945477856800)],[35,39,43,47,55,63,127,175,191,255,299,303,319,383,431,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨14,437152167349,0,3552867489066,[(35, 1371776500),(7, 959721290165)],[39,47,55,63,127,175,191,255,303,319,383,431,447,511]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨15,580033772813,0,4516518492939,[(35, 6205196638134),(11, 959721290165)],[43,47,63,127,175,191,255,299,303,319,383,431,447,511]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨16,686052199777,0,5046610627759,[(43, -530092134820),(39, -1244500162140),(15, 973964723530)],[47,63,127,175,191,255,303,319,383,431,447,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨17,436809223224,0,3551152768441,[(39, 1714720625),(23, 71217166825)],[55,63,127,191,255,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨18,685709255652,0,5044552963009,[(55, -1493400194568),(47, 2057664750),(31, 85460600190)],[63,127,191,255,319,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨19,178038649631,0,1355550371326,[(31, 4094867004898)],[95,127,223,255,351,383,479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨20,163795216266,0,1391154687307,[(95, 99704033555),(63, 3653398275702)],[127,255,383,511]⟩] (List.replicate 15 (default : Site)))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨21,619502675963,0,5024094345176,[(15, 466508484259)],[143,159,175,191,223,255,399,415,431,447,479,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨22,619159731838,0,5022036680426,[(143, 2057664750),(31, 547301441438)],[159,191,223,255,415,447,479,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨23,605259242598,0,4924733255746,[(143, 988208156895),(47, 547301441438)],[175,191,255,431,447,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨24,604916298473,0,4922332646871,[(175, 2400608875),(159, 99704033555),(63, 628094398617)],[191,255,447,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨25,97245692452,0,792208972981,[(159, 4616781044284),(95, 565550700253)],[223,255,479,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨26,83002259087,0,747020331783,[(223, 113947466920),(191, 4175312315088),(127, 646343657432)],[255,511]⟩]) (HAppend.hAppend (List.replicate 11 (default : Site)) (HAppend.hAppend [⟨27,511274947091,0,4474118493184,[(11, 332009036348)],[267,271,287,299,303,319,351,383,399,415,431,447,479,511]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨28,617293374055,0,5004210628004,[(267, -530092134820),(15, 415011295435)],[271,287,303,319,351,383,399,415,431,447,479,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨29,616950429930,0,5002152963254,[(271, 2057664750),(31, 498013554522)],[287,319,351,383,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 11 (default : Site)) [⟨30,497031513726,0,4268738976790,[(267, 973964723530),(43, 415011295435)],[299,303,319,383,431,447,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨31,603049940690,0,4904849538574,[(299, -636110561784),(271, 988208156895),(47, 498013554522)],[303,319,383,431,447,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨32,602706996565,0,4902448929699,[(303, 2400608875),(287, 99704033555),(63, 581015813609)],[319,383,447,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨33,95036390544,0,774534557717,[(287, 4616781044284),(95, 581015813609)],[351,383,479,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨34,80792957179,0,727136614611,[(351, 113947466920),(319, 4175312315088),(127, 664018072696)],[383,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨35,536500416876,0,4813574430269,[(271, 547301441438),(143, 498013554522)],[399,415,431,447,479,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨36,536157472751,0,4811173821394,[(399, 2400608875),(287, 628094398617),(159, 581015813609)],[415,447,479,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨37,522256983511,0,4699969907474,[(399, 1002451590260),(303, 628094398617),(175, 581015813609)],[431,447,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨38,521914039386,0,4697226354474,[(431, 2743553000),(415, 113947466920),(319, 708887355796),(191, 664018072696)],[447,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨39,14243433365,0,128190900285,[(415, 5138695083670),(351, 646343657432),(223, 664018072696)],[479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨40,0,0,0,[(479, 128190900285),(447, 4697226354474),(383, 727136614611),(255, 747020331783)],[511]⟩])))))))).toArray,[2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,95,127,143,159,175,191,223,255,267,271,287,299,303,319,351,383,399,415,431,447,479]⟩
def initial : Sparse.Cells := [(40, 813, 576957782165210),(39, 123, 61812992230188),(38, 336, -1143302804497479),(37, 87, -221462406452859),(36, 60, -244653906279534),(35, 19, -68518302827976),(34, 186, -68758133455299),(33, 33, -17093833320157),(32, 102, -414154778003232),(31, 40, -110347843219183),(30, 9, 1000787322522),(29, 22, -103071014440898),(28, 11, -41545084995806),(27, 3, -2565188956590),(26, 168, -127576634007709),(25, 30, -26010856066457),(24, 87, -400183333503798),(23, 28, -103035059346372),(22, 19, -97967577807430),(21, 8, -36977642124164),(20, 51, -101016566386742),(19, 11, -21983175803206),(18, 40, -226266065980721),(17, 9, -61870859963487),(16, 20, -84909111306128),(15, 6, -1845985664088),(14, 6, -39497579650284),(13, 3, -19779523383351),(12, 1, -6603076036395),(11, 11, -67026712857084),(10, 3, -22597220137428),(9, 8, -40709709998236),(8, 2, -8287474695378),(7, 3, -3561216065634),(6, 1, -757090538319),(5, 3, -22601335466928),(4, 1, -7532441821809),(3, 2, -15068431892931),(2, 1, -7534310459830),(1, 1, -7533127710059),(0, 1, -7533470654184)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,87,[]⟩]
def batchB001 : List Choice := [⟨3,41,[]⟩]
def batchB002 : List Choice := [⟨5,68,[]⟩]
def batchB003 : List Choice := [⟨7,40,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨23,20,[]⟩,⟨31,4,[]⟩,⟨34,17,[]⟩]
def batchB011 : List Choice := [⟨35,12,[]⟩,⟨39,7,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,3,[]⟩,⟨63,2,[]⟩,⟨95,4,[]⟩,⟨127,2,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨267,0,[]⟩,⟨271,0,[]⟩,⟨287,0,[]⟩,⟨299,0,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨399,0,[]⟩,⟨415,0,[]⟩,⟨431,0,[]⟩,⟨447,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 (HAppend.hAppend batchB003 batchB011)))⟩
end NOTTKernel.R04001

namespace NOTTKernel.R04001
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R04001

namespace NOTTKernel.R04001
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R04001

namespace NOTTKernel.R04001
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R04001

namespace NOTTKernel.R04001
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04001

namespace NOTTKernel.R04001
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04001

namespace NOTTKernel.R04001
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04001

namespace NOTTKernel.R04001
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04001

namespace NOTTKernel.R04001
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB011 : batchB011.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04001

namespace NOTTKernel.R04001
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 (Sparse.both passB003 passB011)))
end NOTTKernel.R04001

namespace NOTTKernel.R04001
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,2,31,15,11],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R04001
