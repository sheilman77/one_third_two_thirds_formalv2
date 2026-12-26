import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10086
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,5,15,15,47,5],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10016321836582,[],[[303213046301000000,0,7,8],[84574331767650000,2,1,2],[140838107490500000,4,4,5],[62916630597100000,4,6,7],[15473488854080000,7,7,8],[169148663535300000,6,8],[18135373980000000,1,0],[18135373980000000,1,1],[18135373980000000,1,2],[18135373980000000,1,3],[18135373980000000,1,4],[18135373980000000,1,5],[18135373980000000,1,6],[18135373980000000,1,7],[18135373980000000,1,8]]⟩
def wire : List Int := ((([9,7,-16507182910178,36,0,0,0,1707808471930,0,0,1,1,0,1705994934532,0,1,0,1813537398,2,1,0,14508299179,0,1,0,1693300172751,3,2,1,12694761781,0,2,2,3627074796,1,3386600345502,5,2,1,4040099997297,0,1,1,-4668210125530,7,3,1,2346799824546] ++ [0,2,5,5079900518253,3,-7002315188295,15,4,1,2493319736477,0,1,7,-586079647724,21,3,1,2527375242741,0,1,5,4538174263668,23,4,1,834075069990,0,2,21,6773200691004,7,6050899018224,31,5,1,980594981921,0,2,23,-732599559655,15,7563623772780,47,5,1,3843160438806,0,1]) ++ ([15,-6749203511645,63,6,1,2330435684250,0,2,47,9076348527336,31,-8099044213974,79,5,1,1816536586034,0,1,15,3383915752215,95,6,1,303811831478,0,2,79,9076348527336,31,4060698902658,111,6,1,3166377288363,0,2,79,-8099044213974,47,4060698902658,127,7,1,1653652533807,0,3,111,10589073281892] ++ [95,-9448884916303,63,4737482053101,175,6,1,2492767449429,0,1,47,8102357936262,191,7,1,980042694873,0,2,175,10589073281892,63,9452750925639,239,7,1,1815984298986,0,2,175,4737482053101,111,9452750925639,255,8,1,303259544430,0,3,239,12101798036448,191,5414265203544,127,10803143915016,261,3,1,3736840452867])) ++ (([0,1,5,3941909096300,263,4,1,2043540280116,0,2,261,6773200691004,7,4245168640730,271,5,1,2190060192047,0,2,263,-732599559655,15,4548428185160,277,4,1,2224115698311,0,2,261,6050899018224,21,4245168640730,279,5,1,530815525560,0,3,277,8466500863755,263,7563623772780,23,4548428185160,287,6] ++ [1,677335437491,0,3,279,-879119471586,271,9076348527336,31,4851687729590,303,6,1,3539900894376,0,2,271,-8099044213974,47,4851687729590,319,7,1,2027176139820,0,3,303,10589073281892,287,-9448884916303,63,5154947274020,335,6,1,1513277041604,0,2,271,4060698902658,79,4851687729590,351,7,1,552287048,0,3]) ++ ([335,10589073281892,287,4737482053101,95,5154947274020,367,7,1,2863117743933,0,3,335,-9448884916303,303,4737482053101,111,5154947274020,383,8,1,1350392989377,0,4,367,12101798036448,351,-10798725618632,319,5414265203544,127,5458206818450,431,7,1,2189507904999,0,2,303,9452750925639,175,2122816811010,447,8,1,676783150443,0,3] ++ [431,12101798036448,319,10803143915016,191,2426076355440,495,8,1,1512724754556,0,3,431,5414265203544,367,10803143915016,239,2426076355440,511,9,1,0,0,4,495,13614522791004,447,6091048353987,383,12153536904393,255,2729335899870])))
def view : Image := ⟨[0,1,2,3,5,7,15,21,23,31,47,63,79,95,111,127,175,191,239,255,261,263,271,277,279,287,303,319,335,351,367,383,431,447,495,511],36,511,-16507182910178,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1707808471930,0,8157205319062,[],[0,1,2,3,5,7,15,21,23,31,47,63,79,95,111,127,175,191,239,255,261,263,271,277,279,287,303,319,335,351,367,383,431,447,495,511]⟩] [⟨1,1705994934532,0,9846878417017,[(0, 1813537398)],[1,3,5,7,15,21,23,31,47,63,79,95,111,127,175,191,239,255,261,263,271,277,279,287,303,319,335,351,367,383,431,447,495,511]⟩]) (HAppend.hAppend [⟨2,14508299179,0,6463905146311,[(0, 1693300172751)],[2,3,7,15,23,31,47,63,79,95,111,127,175,191,239,255,263,271,279,287,303,319,335,351,367,383,431,447,495,511]⟩] [⟨3,12694761781,0,6460278071515,[(2, 3627074796),(1, 3386600345502)],[3,7,15,23,31,47,63,79,95,111,127,175,191,239,255,263,271,279,287,303,319,335,351,367,383,431,447,495,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,4040099997297,0,18542493778063,[(1, -4668210125530)],[5,7,15,21,23,31,47,63,79,95,111,127,175,191,239,255,261,263,271,277,279,287,303,319,335,351,367,383,431,447,495,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,2346799824546,0,13462593259810,[(5, 5079900518253),(3, -7002315188295)],[7,15,23,31,47,63,79,95,111,127,175,191,239,255,263,271,279,287,303,319,335,351,367,383,431,447,495,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,2493319736477,0,15707917574021,[(7, -586079647724)],[15,31,47,63,79,95,111,127,175,191,239,255,271,287,303,319,335,351,367,383,431,447,495,511]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨7,2527375242741,0,14184894932590,[(5, 4538174263668)],[21,23,31,63,95,127,191,255,277,279,287,319,351,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,834075069990,0,7411694241586,[(21, 6773200691004),(7, 6050899018224)],[23,31,63,95,127,191,255,279,287,319,351,383,447,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨9,980594981921,0,8144293801241,[(23, -732599559655),(15, 7563623772780)],[31,63,95,127,191,255,287,319,351,383,447,511]⟩] (List.replicate 15 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨10,3843160438806,0,26672700556389,[(15, -6749203511645)],[47,63,111,127,175,191,239,255,303,319,367,383,431,447,495,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨11,2330435684250,0,17596352029053,[(47, 9076348527336),(31, -8099044213974)],[63,127,191,255,319,383,447,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,1816536586034,0,13159943425919,[(15, 3383915752215)],[79,95,111,127,239,255,335,351,367,383,495,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨13,303811831478,0,4083594898583,[(79, 9076348527336),(31, 4060698902658)],[95,127,255,351,383,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,3166377288363,0,24121553096778,[(79, -8099044213974),(47, 4060698902658)],[111,127,239,255,367,383,495,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨15,1653652533807,0,13532479814886,[(111, 10589073281892),(95, -9448884916303),(63, 4737482053101)],[127,255,383,511]⟩] (List.replicate 47 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨16,2492767449429,0,18732674385306,[(47, 8102357936262)],[175,191,239,255,431,447,495,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨17,980042694873,0,8143601103414,[(175, 10589073281892),(63, 9452750925639)],[191,255,447,511]⟩] (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨18,1815984298986,0,14831133936318,[(175, 4737482053101),(111, 9452750925639)],[239,255,495,511]⟩])))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨19,303259544430,0,2729335899870,[(239, 12101798036448),(191, 5414265203544),(127, 10803143915016)],[255,511]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨20,3736840452867,0,19549998331060,[(5, 3941909096300)],[261,263,271,277,279,287,303,319,335,351,367,383,431,447,495,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨21,2043540280116,0,12776797640056,[(261, 6773200691004),(7, 4245168640730)],[263,271,279,287,303,319,335,351,367,383,431,447,495,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨22,2190060192047,0,15168641866198,[(263, -732599559655),(15, 4548428185160)],[271,287,303,319,335,351,367,383,431,447,495,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨23,2224115698311,0,13679674731031,[(261, 6050899018224),(21, 4245168640730)],[277,279,287,319,351,383,447,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨24,530815525560,0,5213173867276,[(277, 8466500863755),(263, 7563623772780),(23, 4548428185160)],[279,287,319,351,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨25,677335437491,0,6092293338862,[(279, -879119471586),(271, 9076348527336),(31, 4851687729590)],[287,319,351,383,447,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨26,3539900894376,0,27483265550895,[(271, -8099044213974),(47, 4851687729590)],[303,319,367,383,431,447,495,511]⟩] (List.replicate 15 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨27,2027176139820,0,16894192269003,[(303, 10589073281892),(287, -9448884916303),(63, 5154947274020)],[319,383,447,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨28,1513277041604,0,11943884567653,[(271, 4060698902658),(79, 4851687729590)],[335,351,367,383,495,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨29,552287048,0,1354811285761,[(335, 10589073281892),(287, 4737482053101),(95, 5154947274020)],[351,383,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨30,2863117743933,0,24255334940841,[(335, -9448884916303),(303, 4737482053101),(111, 5154947274020)],[367,383,495,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨31,1350392989377,0,12153536904393,[(367, 12101798036448),(351, -10798725618632),(319, 5414265203544),(127, 5458206818450)],[383,511]⟩] (List.replicate 47 (default : Site))) (HAppend.hAppend [⟨32,2189507904999,0,18192846390435,[(303, 9452750925639),(175, 2122816811010)],[431,447,495,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨33,676783150443,0,6091048353987,[(431, 12101798036448),(319, 10803143915016),(191, 2426076355440)],[447,511]⟩] (List.replicate 47 (default : Site))) (HAppend.hAppend [⟨34,1512724754556,0,13614522791004,[(431, 5414265203544),(367, 10803143915016),(239, 2426076355440)],[495,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨35,0,0,0,[(495, 13614522791004),(447, 6091048353987),(383, 12153536904393),(255, 2729335899870)],[511]⟩])))))))).toArray,[3,5,7,15,21,23,31,47,63,79,95,111,127,175,191,239,255,261,263,271,277,279,287,303,319,335,351,367,383,431,447,495]⟩
def initial : Sparse.Cells := [(35, 306, 521814492565706),(34, 48, -431733550182886),(33, 70, -311452274833550),(32, 13, -181822564368408),(31, 140, -1443923997747828),(30, 26, -496433659255492),(29, 44, -93631713838872),(28, 10, -111474854733947),(27, 44, -665139640320576),(26, 10, -226992414341951),(25, 24, -169554804660470),(24, 10, -63676937789322),(23, 2, -23571007977698),(22, 7, -104820984508240),(21, 4, -55750297835372),(20, 1, -17231670402010),(19, 48, -203449453226092),(18, 9, -126579203194434),(17, 13, -128690769499814),(16, 3, -55726109715877),(15, 26, -408362852296364),(14, 6, -141782045191694),(13, 10, -83741829277999),(12, 3, -49633825733083),(11, 10, -199259388886003),(10, 3, -80033183524663),(9, 7, -89761941445530),(8, 4, -49736841535522),(7, 1, -16635405234642),(6, 3, -59785572989728),(5, 3, -58027334046556),(4, 1, -21173579498310),(3, 2, -27929024689909),(2, 1, -14813882737427),(1, 1, -16505369372780),(0, 1, -16507182910178)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,55,[]⟩,⟨5,17,[]⟩]
def batchB002 : List Choice := [⟨7,29,[]⟩,⟨15,16,[]⟩,⟨21,41,[33,34,35,36]⟩]
def batchB005 : List Choice := [⟨23,44,[22,27,28,29,34,35,36,37]⟩,⟨31,20,[14,15,16,17]⟩,⟨47,0,[]⟩,⟨63,6,[4,5]⟩,⟨79,11,[8]⟩]
def batchB010 : List Choice := [⟨95,12,[7,8,9,10]⟩,⟨111,4,[]⟩,⟨127,5,[2,3,4]⟩,⟨175,5,[4]⟩,⟨191,5,[2,3,4]⟩,⟨239,4,[2,3]⟩,⟨255,4,[1,2,3]⟩,⟨261,0,[]⟩,⟨263,2,[]⟩,⟨271,0,[]⟩,⟨277,4,[]⟩,⟨279,3,[]⟩,⟨287,2,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨335,2,[]⟩,⟨351,1,[]⟩,⟨367,0,[]⟩,⟨383,0,[]⟩,⟨431,0,[]⟩,⟨447,0,[]⟩,⟨495,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB002) (HAppend.hAppend batchB005 batchB010))⟩
end NOTTKernel.R10086

namespace NOTTKernel.R10086
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10086

namespace NOTTKernel.R10086
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10086

namespace NOTTKernel.R10086
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10086

namespace NOTTKernel.R10086
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10086

namespace NOTTKernel.R10086
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10086

namespace NOTTKernel.R10086
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10086

namespace NOTTKernel.R10086
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB010 : batchB010.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10086

namespace NOTTKernel.R10086
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB002) (Sparse.both passB005 passB010))
end NOTTKernel.R10086

namespace NOTTKernel.R10086
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,5,15,15,47,5],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10086
