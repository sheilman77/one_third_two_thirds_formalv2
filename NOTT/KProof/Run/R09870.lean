import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09870
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,5,3,15,13,63,13],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10007787630259,[],[[367683586768200000,0,1,2],[255889356854000000,4,1,2],[1185407445626000000000,5,2,3],[29226773455000000,3,6,7,6],[11011879379760000,7,7,8],[2370814891252000000,32,8,500,5119,10238,3],[8652922510000000,1,0],[8652922510000000,1,1],[8652922510000000,1,2],[8652922510000000,1,3],[8652922510000000,1,4],[8652922510000000,1,5],[8652922510000000,1,6],[8652922510000000,1,7],[8652922510000000,1,8]]⟩
def wire : List Int := (([9,7,-11692233546420,32,0,0,0,1379482527671,0,0,1,1,0,2750312132836,0,1,0,-1370829605165,2,1,0,-1366563784909,0,1,0,2746046312580,3,2,1,4265820256,0,2,2,-2741659210330,1,5492092625160,5,2,1,2751238066084,0,1,1,3674984001186,7,3,1,5191753504] ++ ([0,2,5,8238138937740,3,-2777799744,13,3,1,4236661380757,0,1,5,-4456269944019,15,4,1,1490615068177,0,2,13,10984185250320,7,-5941693258692,19,3,1,3400528005,0,1,3,2595876753,23,4,1,4326461253,0,2,19,-3703732992,7,3461169004,31,5,1,1489749775926,0,2] ++ [23,-7427116573365,15,4326461255,47,5,1,1489749775926,0,1,15,4326461255,63,6,1,1488884483675,0,2,47,5191753506,31,5191753506,77,4,1,3916347454643,0,1,13,1281255704456,79,5,1,1170301142063,0,2,77,13730231562900,15,1601569630570,95,6,1,1169435849812,0,2,79,5191753506])) ++ (([31,1921883556684,111,6,1,1169435849812,0,2,79,5191753506,47,1921883556684,127,7,1,1168570557561,0,3,111,6057045757,95,6057045757,63,2242197482798,191,7,1,405398726015,0,1,63,7584400303620,255,8,1,85084799901,0,2,191,2562511408912,127,8667886061280,269,4,1,4151576580856,0,1] ++ [13,340339199604,271,5,1,1405530268276,0,2,269,13730231562900,15,425423999505,287,6,1,1404664976025,0,2,271,5191753506,31,510508799406,303,6,1,1404664976025,0,2,271,5191753506,47,510508799406,319,7,1,1403799683774,0,3,303,6057045757,287,6057045757,63,595593599307,333,5,1,3831262654742]) ++ ([0,2,269,1601569630570,77,425423999505,335,6,1,1085216342162,0,3,333,16476277875480,271,1921883556684,79,510508799406,351,7,1,1084351049911,0,3,335,6057045757,287,2242197482798,95,595593599307,367,7,1,1084351049911,0,3,335,6057045757,303,2242197482798,111,595593599307,383,8,1,1083485757660,0,4] ++ [367,6922338008,351,6922338008,319,2562511408912,127,680678399208,447,8,1,320313926114,0,2,319,8667886061280,191,680678399208,511,9,1,0,0,3,447,2882825335026,383,9751371818940,255,765763199109])))
def view : Image := ⟨[0,1,2,3,5,7,13,15,19,23,31,47,63,77,79,95,111,127,191,255,269,271,287,303,319,333,335,351,367,383,447,511],32,511,-11692233546420,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1379482527671,0,3494029337793,[],[0,1,2,3,5,7,13,15,19,23,31,47,63,77,79,95,111,127,191,255,269,271,287,303,319,333,335,351,367,383,447,511]⟩] (HAppend.hAppend [⟨1,2750312132836,0,8981734860703,[(0, -1370829605165)],[1,3,5,7,13,15,19,23,31,47,63,77,79,95,111,127,191,255,269,271,287,303,319,333,335,351,367,383,447,511]⟩] [⟨2,-1366563784909,0,747983025213,[(0, 2746046312580)],[2,3,7,15,19,23,31,47,63,79,95,111,127,191,255,271,287,303,319,335,351,367,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,4265820256,0,3489642235543,[(2, -2741659210330),(1, 5492092625160)],[3,7,15,19,23,31,47,63,79,95,111,127,191,255,271,287,303,319,335,351,367,383,447,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,2751238066084,0,11732350198526,[(1, 3674984001186)],[5,7,13,15,23,31,47,63,77,79,95,111,127,191,255,269,271,287,303,319,333,335,351,367,383,447,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨5,5191753504,0,3494211260786,[(5, 8238138937740),(3, -2777799744)],[7,15,23,31,47,63,79,95,111,127,191,255,271,287,303,319,335,351,367,383,447,511]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨6,4236661380757,0,21906378376722,[(5, -4456269944019)],[13,15,31,47,63,77,79,95,111,127,191,255,269,271,287,303,319,333,335,351,367,383,447,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨7,1490615068177,0,10922193126402,[(13, 10984185250320),(7, -5941693258692)],[15,31,47,63,79,95,111,127,191,255,271,287,303,319,335,351,367,383,447,511]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨8,3400528005,0,3487046358790,[(3, 2595876753)],[19,23,31,63,95,127,191,255,287,319,351,383,447,511]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨9,4326461253,0,3490750091782,[(19, -3703732992),(7, 3461169004)],[23,31,63,95,127,191,255,287,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,1489749775926,0,10917866665147,[(23, -7427116573365),(15, 4326461255)],[31,63,95,127,191,255,287,319,351,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨11,1489749775926,0,10917866665147,[(15, 4326461255)],[47,63,111,127,191,255,303,319,367,383,447,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,1488884483675,0,10912674911641,[(47, 5191753506),(31, 5191753506)],[63,127,191,255,319,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 13 (default : Site)) [⟨13,3916347454643,0,23175129622552,[(13, 1281255704456)],[77,79,95,111,127,255,333,335,351,367,383,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨14,1170301142063,0,9444898059652,[(77, 13730231562900),(15, 1601569630570)],[79,95,111,127,255,335,351,367,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨15,1169435849812,0,9439706306146,[(79, 5191753506),(31, 1921883556684)],[95,127,255,351,383,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨16,1169435849812,0,9439706306146,[(79, 5191753506),(47, 1921883556684)],[111,127,255,367,383,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨17,1168570557561,0,9433649260389,[(111, 6057045757),(95, 6057045757),(63, 2242197482798)],[127,255,383,511]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨18,405398726015,0,3328274608021,[(63, 7584400303620)],[191,255,447,511]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨19,85084799901,0,765763199109,[(191, 2562511408912),(127, 8667886061280)],[255,511]⟩] (List.replicate 13 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,4151576580856,0,25292191758469,[(13, 340339199604)],[269,271,287,303,319,333,335,351,367,383,447,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨21,1405530268276,0,11561960195569,[(269, 13730231562900),(15, 425423999505)],[271,287,303,319,335,351,367,383,447,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨22,1404664976025,0,11556768442063,[(271, 5191753506),(31, 510508799406)],[287,319,351,383,447,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨23,1404664976025,0,11556768442063,[(271, 5191753506),(47, 510508799406)],[303,319,367,383,447,511]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨24,1403799683774,0,11550711396306,[(303, 6057045757),(287, 6057045757),(63, 595593599307)],[319,383,447,511]⟩] (HAppend.hAppend (List.replicate 13 (default : Site)) [⟨25,3831262654742,0,26240629078185,[(269, 1601569630570),(77, 425423999505)],[333,335,351,367,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨26,1085216342162,0,9764351202705,[(333, 16476277875480),(271, 1921883556684),(79, 510508799406)],[335,351,367,383,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨27,1084351049911,0,9758294156948,[(335, 6057045757),(287, 2242197482798),(95, 595593599307)],[351,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨28,1084351049911,0,9758294156948,[(335, 6057045757),(303, 2242197482798),(111, 595593599307)],[367,383,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨29,1083485757660,0,9751371818940,[(367, 6922338008),(351, 6922338008),(319, 2562511408912),(127, 680678399208)],[383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨30,320313926114,0,2882825335026,[(319, 8667886061280),(191, 680678399208)],[447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨31,0,0,0,[(447, 2882825335026),(383, 9751371818940),(255, 765763199109)],[511]⟩]))))))).toArray,[3,5,7,13,15,19,23,31,47,63,77,79,95,111,127,191,255,269,271,287,303,319,333,335,351,367,383,447]⟩
def initial : Sparse.Cells := [(31, 240, 332478886129424),(30, 49, -121042947593140),(29, 142, -1064419404660764),(28, 30, -171091358880650),(27, 40, -298341531340931),(26, 12, -51623370567799),(25, 2, -24040109654701),(24, 36, -381635315790142),(23, 9, -78185895329552),(22, 14, -152433896158150),(21, 5, -39171638736810),(20, 1, -13504009894814),(19, 49, -45534398078767),(18, 13, -60300349198782),(17, 36, -330590595401921),(16, 9, -66894897271328),(15, 14, -134086024313536),(14, 5, -33526139707698),(13, 1, -12563093389962),(12, 13, -158897553145842),(11, 4, -41082250557896),(10, 9, -117882795383524),(9, 5, -39664961958803),(8, 2, -19253625217089),(7, 4, -41099556402916),(6, 1, -13844349094418),(5, 3, -20414312782742),(4, 1, -9388079150399),(3, 2, -19258816970595),(2, 1, -8946187233840),(1, 1, -13063063151585),(0, 1, -11692233546420)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,75,[68,70,71,73,74]⟩,⟨5,8,[]⟩,⟨7,9,[]⟩,⟨13,0,[]⟩]
def batchB004 : List Choice := [⟨15,0,[]⟩,⟨19,27,[20,22,23,25,26]⟩,⟨23,11,[8]⟩,⟨31,3,[]⟩,⟨47,3,[]⟩,⟨63,2,[]⟩,⟨77,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨191,8,[1,3,4,6,7]⟩,⟨255,1,[]⟩,⟨269,0,[]⟩,⟨271,0,[]⟩,⟨287,0,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨333,0,[]⟩,⟨335,0,[]⟩,⟨351,0,[]⟩,⟨367,0,[]⟩,⟨383,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB004)⟩
end NOTTKernel.R09870

namespace NOTTKernel.R09870
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09870

namespace NOTTKernel.R09870
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09870

namespace NOTTKernel.R09870
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09870

namespace NOTTKernel.R09870
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09870

namespace NOTTKernel.R09870
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09870

namespace NOTTKernel.R09870
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB004)
end NOTTKernel.R09870

namespace NOTTKernel.R09870
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,5,3,15,13,63,13],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09870
