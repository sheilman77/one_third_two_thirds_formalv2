import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10288
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,15,31,23],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10003311992522,[],[[274088101981800000,0,5,6],[345873081072300000,0,6,7],[293621459486400000,0,7,8],[2024844168780000,7,7,8],[3308445788590000000,32,8,200,1849,9245,3],[3679991690000000,1,0],[3679991690000000,1,1],[3679991690000000,1,2],[3679991690000000,1,3],[3679991690000000,1,4],[3679991690000000,1,5],[3679991690000000,1,6],[3679991690000000,1,7],[3679991690000000,1,8]]⟩
def wire : List Int := (([9,7,-9119548140215,28,0,0,0,665001150238,0,0,1,1,0,664633151069,0,1,0,367999169,2,1,0,664633151069,0,1,0,367999169,3,2,1,664265151900,0,2,2,735998338,1,735998338,5,2,1,664265151900,0,1,1,735998338,7,3,1,663897152731] ++ ([0,2,5,1103997507,3,1103997507,15,4,1,663529153562,0,1,7,1471996676,23,4,1,713856655378,0,1,7,-199838010588,31,5,1,713488656209,0,2,23,1839995845,15,-249797513235,47,5,1,663161154393,0,1,15,1839995845,63,6,1,713120657040,0,2,47,-299757015882] ++ [31,2207995014,79,5,1,663161154393,0,1,15,2742721015663,95,6,1,713120657040,0,2,79,-299757015882,31,2743089014832,111,6,1,662793155224,0,2,79,2207995014,47,2207995014,127,7,1,712752657871,0,3,111,-349716518529,95,2575994183,63,2575994183,159,6,1,460308738347,0,1])) ++ ([31,4977810317895,191,7,1,459940739178,0,2,159,2575994183,63,5230990235757,223,7,1,459940739178,0,2,159,2743457014001,95,1772259425034,255,8,1,459572740009,0,3,223,2943993352,191,2943993352,127,2025439342896,279,5,1,254283915369,0,1,23,5234078294909,287,6,1,253915916200,0,2] ++ ([279,2207995014,31,5693651034918,319,7,1,253547917031,0,2,287,2575994183,63,6153223774927,351,7,1,253547917031,0,2,287,2743457014001,95,6153223774927,383,8,1,253179917862,0,3,351,2943993352,319,2943993352,127,6612796514936,415,7,1,735998338,0,2,287,5230990235757,159,3217009180063,447,8] ++ [1,367999169,0,3,415,2943993352,319,5484170153619,191,3676581920072,479,8,1,367999169,0,3,415,2743825013170,351,2025439342896,223,3676581920072,511,9,1,0,0,4,479,3311992521,447,3311992521,383,2278619260758,255,4136154660081])))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,79,95,111,127,159,191,223,255,279,287,319,351,383,415,447,479,511],28,511,-9119548140215,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,665001150238,0,5819605466997,[],[0,1,2,3,5,7,15,23,31,47,63,79,95,111,127,159,191,223,255,279,287,319,351,383,415,447,479,511]⟩] (HAppend.hAppend [⟨1,664633151069,0,5819237467828,[(0, 367999169)],[1,3,5,7,15,23,31,47,63,79,95,111,127,159,191,223,255,279,287,319,351,383,415,447,479,511]⟩] [⟨2,664633151069,0,5819237467828,[(0, 367999169)],[2,3,7,15,23,31,47,63,79,95,111,127,159,191,223,255,279,287,319,351,383,415,447,479,511]⟩])) (HAppend.hAppend [⟨3,664265151900,0,5818501469490,[(2, 735998338),(1, 735998338)],[3,7,15,23,31,47,63,79,95,111,127,159,191,223,255,279,287,319,351,383,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,664265151900,0,5818501469490,[(1, 735998338)],[5,7,15,23,31,47,63,79,95,111,127,159,191,223,255,279,287,319,351,383,415,447,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,663897152731,0,5817397471983,[(5, 1103997507),(3, 1103997507)],[7,15,23,31,47,63,79,95,111,127,159,191,223,255,279,287,319,351,383,415,447,479,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,663529153562,0,5815925475307,[(7, 1471996676)],[15,31,47,63,79,95,111,127,159,191,223,255,287,319,351,383,415,447,479,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨7,713856655378,0,6168217988019,[(7, -199838010588)],[23,31,63,95,127,159,191,223,255,279,287,319,351,383,415,447,479,511]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,713488656209,0,6166377992174,[(23, 1839995845),(15, -249797513235)],[31,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨9,663161154393,0,5814085479462,[(15, 1839995845)],[47,63,111,127,191,255,319,383,447,511]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨10,713120657040,0,6164169997160,[(47, -299757015882),(31, 2207995014)],[63,127,191,255,319,383,447,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨11,663161154393,0,5152396321745,[(15, 2742721015663)],[79,95,111,127,223,255,351,383,479,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,713120657040,0,5452153337627,[(79, -299757015882),(31, 2743089014832)],[95,127,223,255,351,383,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨13,662793155224,0,5811877484448,[(79, 2207995014),(47, 2207995014)],[111,127,255,383,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨14,712752657871,0,6161594002977,[(111, -349716518529),(95, 2575994183),(63, 2575994183)],[127,255,383,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨15,460308738347,0,3223265165936,[(31, 4977810317895)],[159,191,223,255,415,447,479,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨16,459940739178,0,3679893912593,[(159, 2575994183),(63, 5230990235757)],[191,255,447,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨17,459940739178,0,3679893912593,[(159, 2743457014001),(95, 1772259425034)],[223,255,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨18,459572740009,0,4136154660081,[(223, 2943993352),(191, 2943993352),(127, 2025439342896)],[255,511]⟩] (List.replicate 23 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨19,254283915369,0,2286347243307,[(23, 5234078294909)],[279,287,319,351,383,415,447,479,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨20,253915916200,0,2284139248293,[(279, 2207995014),(31, 5693651034918)],[287,319,351,383,415,447,479,511]⟩] (List.replicate 31 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨21,253547917031,0,2281563254110,[(287, 2575994183),(63, 6153223774927)],[319,383,447,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨22,253547917031,0,2028751335417,[(287, 2743457014001),(95, 6153223774927)],[351,383,479,511]⟩])) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨23,253179917862,0,2278619260758,[(351, 2943993352),(319, 2943993352),(127, 6612796514936)],[383,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨24,735998338,0,6255985873,[(287, 5230990235757),(159, 3217009180063)],[415,447,479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨25,367999169,0,3311992521,[(415, 2943993352),(319, 5484170153619),(191, 3676581920072)],[447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨26,367999169,0,3311992521,[(415, 2743825013170),(351, 2025439342896),(223, 3676581920072)],[479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨27,0,0,0,[(479, 3311992521),(447, 3311992521),(383, 2278619260758),(255, 4136154660081)],[511]⟩]))))))).toArray,[3,5,7,15,23,31,47,63,79,95,111,127,159,191,223,255,279,287,319,351,383,415,447,479]⟩
def initial : Sparse.Cells := [(27, 210, 95243007190938),(26, 48, 71819942916021),(25, 48, 33643385854278),(24, 15, 6081036791247),(23, 60, -110210963313480),(22, 18, -13656843575202),(21, 18, -62992701931926),(20, 9, -34123780853202),(19, 3, -12249299582640),(18, 54, -260396816837751),(17, 15, -53368262470782),(16, 15, -63352900471545),(15, 6, -26176149557742),(14, 24, -192374517925488),(13, 6, -46448277886542),(12, 9, -59603189822352),(11, 3, -19119441398586),(10, 9, -84271119000714),(9, 3, -27342084458040),(8, 6, -56043011465112),(7, 3, -27951534467367),(6, 3, -27347604445575),(5, 3, -27352020435603),(4, 1, -9118444142708),(3, 2, -18236888285416),(2, 1, -9119180141046),(1, 1, -9119180141046),(0, 1, -9119548140215)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,68,[56]⟩]
def batchB001 : List Choice := [⟨5,68,[56]⟩]
def batchB002 : List Choice := [⟨7,54,[42]⟩,⟨15,23,[17]⟩]
def batchB004 : List Choice := [⟨23,22,[13]⟩,⟨31,8,[5]⟩,⟨47,12,[10]⟩,⟨63,5,[]⟩,⟨79,6,[]⟩,⟨95,4,[]⟩,⟨111,4,[3]⟩,⟨127,3,[2]⟩,⟨159,3,[1]⟩,⟨191,2,[]⟩,⟨223,0,[]⟩,⟨255,1,[]⟩,⟨279,8,[]⟩,⟨287,4,[]⟩]
def batchB018 : List Choice := [⟨319,1,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨415,0,[]⟩,⟨447,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 (HAppend.hAppend batchB004 batchB018)))⟩
end NOTTKernel.R10288

namespace NOTTKernel.R10288
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10288

namespace NOTTKernel.R10288
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10288

namespace NOTTKernel.R10288
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10288

namespace NOTTKernel.R10288
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10288

namespace NOTTKernel.R10288
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10288

namespace NOTTKernel.R10288
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10288

namespace NOTTKernel.R10288
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10288

namespace NOTTKernel.R10288
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB018 : batchB018.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10288

namespace NOTTKernel.R10288
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 (Sparse.both passB004 passB018)))
end NOTTKernel.R10288

namespace NOTTKernel.R10288
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,15,31,23],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10288
