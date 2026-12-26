import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01206
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,31,31,31],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10006871768676,[],[[84215079076500000,4,5,6],[27994942355460000,7,6,7],[28178864608860000,7,7,8],[177023425640100000000,26,8,20,177],[7635298530000000,1,0],[7635298530000000,1,1],[7635298530000000,1,2],[7635298530000000,1,3],[7635298530000000,1,4],[7635298530000000,1,5],[7635298530000000,1,6],[7635298530000000,1,7],[7635298530000000,1,8]]⟩
def wire : List Int := (([9,4,-29177907975546,30,0,0,0,3547340281476,0,0,1,1,1,3546576751623,0,1,0,763529853,2,1,1,3546576751623,0,1,0,763529853,3,2,1,3545813221770,0,2,2,1527059706,1,1527059706,5,2,1,3545813221770,0,1,1,1527059706,7,3,1,3606358269485] ++ ([0,2,5,-181635143145,3,-181635143145,9,2,1,3545813221770,0,1,1,1527059706,11,3,1,3545049691917,0,2,9,2290589559,3,2290589559,13,3,1,3545049691917,0,2,9,2290589559,5,2290589559,15,4,1,3605594739632,0,3,13,-242180190860,11,-242180190860,7,3054119412,23,4] ++ [1,3605594739632,0,1,7,3054119412,31,5,1,5062339759446,0,2,23,-7283725099070,15,-7283725099070,39,4,1,2702135371300,0,1,7,3616891592740,47,5,1,2701371841447,0,2,39,3817649265,15,4521114490925,55,5,1,2701371841447,0,2,39,3817649265,23,4521114490925,63,6,1,4158116861261])) ++ (([0,3,55,-8740470118884,47,-8740470118884,31,5425337389110,95,6,1,2347109915000,0,1,31,16291379066676,127,7,1,1442887016815,0,2,95,6329560287295,63,19006608911122,159,6,1,4342798324400,0,1,31,4317248610276,191,7,1,3438575426215,0,2,159,6329560287295,63,5036790045322,223,7,1,1627568479954] ++ [0,2,159,19006608911122,95,5036790045322,255,8,1,723345581769,0,3,223,7233783185480,191,21721838755568,127,5756331480368,287,6,1,4338994177677,0,1,31,4340073490614,319,7,1,3434771279492,0,2,287,6329560287295,63,5063419072383,351,7,1,1623764333231,0,2,287,19006608911122,95,5063419072383,383,8]) ++ ([1,719541435046,0,3,351,7233783185480,319,21721838755568,127,5786764654152,415,7,1,3619452742631,0,2,287,5036790045322,159,5063419072383,447,8,1,2715229844446,0,3,415,7233783185480,319,5756331480368,191,5786764654152,479,8,1,904222898185,0,3,415,21721838755568,351,5756331480368,223,5786764654152,511,9,1,0] ++ [0,4,479,8138006083665,447,24437068600014,383,6475872915414,255,6510110235921])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511],30,511,-29177907975546,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3547340281476,0,25970141050223,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511]⟩] (HAppend.hAppend [⟨1,3546576751623,0,25969377520370,[(0, 763529853)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511]⟩] [⟨2,3546576751623,0,25969377520370,[(0, 763529853)],[2,3,7,11,15,23,31,39,47,55,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,3545813221770,0,25967850460664,[(2, 1527059706),(1, 1527059706)],[3,7,11,15,23,31,39,47,55,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,3545813221770,0,25967850460664,[(1, 1527059706)],[5,7,13,15,23,31,39,47,55,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,3606358269485,0,26149485603809,[(5, -181635143145),(3, -181635143145)],[7,15,23,31,39,47,55,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,3545813221770,0,26810001251428,[(1, 1527059706)],[9,11,13,15,31,47,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,3545049691917,0,26807710661869,[(9, 2290589559),(3, 2290589559)],[11,15,31,47,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,3545049691917,0,26807710661869,[(9, 2290589559),(5, 2290589559)],[13,15,31,47,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,3605594739632,0,27049890852729,[(13, -242180190860),(11, -242180190860),(7, 3054119412)],[15,31,47,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,3605594739632,0,27049890852729,[(7, 3054119412)],[23,31,55,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨11,5062339759446,0,34883576923537,[(23, -7283725099070),(15, -7283725099070)],[31,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨12,2702135371300,0,22532594011069,[(7, 3616891592740)],[39,47,55,63,127,191,255,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,2701371841447,0,22528776361804,[(39, 3817649265),(15, 4521114490925)],[47,63,127,191,255,319,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,2701371841447,0,22528776361804,[(39, 3817649265),(23, 4521114490925)],[55,63,127,191,255,319,383,447,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,4158116861261,0,31269246480688,[(55, -8740470118884),(47, -8740470118884),(31, 5425337389110)],[63,127,191,255,319,383,447,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨16,2347109915000,0,18592197856861,[(31, 16291379066676)],[95,127,223,255,351,383,479,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,1442887016815,0,12262637569566,[(95, 6329560287295),(63, 19006608911122)],[127,255,383,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨18,4342798324400,0,32750502332523,[(31, 4317248610276)],[159,191,223,255,415,447,479,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,3438575426215,0,28231948991489,[(159, 6329560287295),(63, 5036790045322)],[191,255,447,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨20,1627568479954,0,13743893421401,[(159, 19006608911122),(95, 5036790045322)],[223,255,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨21,723345581769,0,6510110235921,[(223, 7233783185480),(191, 21721838755568),(127, 5756331480368)],[255,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨22,4338994177677,0,32716265012016,[(31, 4340073490614)],[287,319,351,383,415,447,479,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨23,3434771279492,0,28197711670982,[(287, 6329560287295),(63, 5063419072383)],[319,383,447,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨24,1623764333231,0,13709656100894,[(287, 19006608911122),(95, 5063419072383)],[351,383,479,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨25,719541435046,0,6475872915414,[(351, 7233783185480),(319, 21721838755568),(127, 5786764654152)],[383,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨26,3619452742631,0,29859844839233,[(287, 5036790045322),(159, 5063419072383)],[415,447,479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨27,2715229844446,0,24437068600014,[(415, 7233783185480),(319, 5756331480368),(191, 5786764654152)],[447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨28,904222898185,0,8138006083665,[(415, 21721838755568),(351, 5756331480368),(223, 5786764654152)],[479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨29,0,0,0,[(479, 8138006083665),(447, 24437068600014),(383, 6475872915414),(255, 6510110235921)],[511]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,159,191,223,255,287,319,351,383,415,447,479]⟩
def initial : Sparse.Cells := [(29, 366, 277820940433086),(28, 66, -498892219004598),(27, 100, -2120596674366105),(26, 22, -600314559564515),(25, 100, -689688084826305),(24, 22, -314931117020315),(23, 39, -1064304703843502),(22, 11, -355582893087776),(21, 100, -692415658026696),(20, 22, -315475110001704),(19, 39, -1065301390284928),(18, 11, -355833966771494),(17, 39, -542431027022128),(16, 11, -224118531751094),(15, 28, -920122707942695),(14, 6, -151708881617766),(13, 11, -276180844099581),(12, 3, -77221082809176),(11, 11, -403323701484530),(10, 3, -88062595229160),(9, 8, -235140130165600),(8, 2, -58346653592856),(7, 3, -87519980389284),(6, 1, -29175617385987),(5, 3, -88071757587396),(4, 1, -29175617385987),(3, 2, -58351234771974),(2, 1, -29177144445693),(1, 1, -29177144445693),(0, 1, -29177907975546)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,2,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨39,3,[]⟩,⟨47,0,[]⟩,⟨55,1,[]⟩,⟨63,0,[]⟩,⟨95,2,[]⟩,⟨127,1,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨287,0,[]⟩,⟨319,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨415,0,[]⟩,⟨447,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R01206

namespace NOTTKernel.R01206
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01206

namespace NOTTKernel.R01206
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01206

namespace NOTTKernel.R01206
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01206

namespace NOTTKernel.R01206
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01206

namespace NOTTKernel.R01206
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R01206

namespace NOTTKernel.R01206
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,31,31,31],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01206
