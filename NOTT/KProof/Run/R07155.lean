import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07155
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,15,63,15],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10048630303675,[],[[47648734910300000,7,7,8],[47025301794000000,26,6,5000,37427],[250000000000000000000,26,8,20,177],[54033670750000000,1,0],[54033670750000000,1,1],[54033670750000000,1,2],[54033670750000000,1,3],[54033670750000000,1,4],[54033670750000000,1,5],[54033670750000000,1,6],[54033670750000000,1,7],[54033670750000000,1,8]]⟩
def wire : List Int := (([9,1,-43739363959948,29,0,0,0,5283756812644,0,0,1,1,1,5278353445569,0,1,0,5403367075,2,1,1,5278353445569,0,1,0,5403367075,3,2,1,5272950078494,0,2,2,10806734150,1,10806734150,5,2,1,5272950078494,0,1,1,10806734150,7,3,1,5267546711419] ++ ([0,2,5,16210101225,3,16210101225,11,3,1,5267546711419,0,1,3,16210101225,15,4,1,6446452650540,0,2,11,-4715623756484,7,-4715623756484,21,3,1,5267546711419,0,1,5,16210101225,23,4,1,5262143344344,0,2,21,21613468300,7,21613468300,31,5,1,6441049283465,0,2] ++ [23,-5894529695605,15,27016835375,47,5,1,6441049283465,0,1,15,27016835375,63,6,1,6435645916390,0,2,47,32420202450,31,32420202450,79,5,1,6205922774495,0,1,15,1202649380225,95,6,1,6200519407420,0,2,79,32420202450,31,1443179256270,111,6,1,6200519407420,0,2,79,32420202450])) ++ ([47,1443179256270,127,7,1,6195116040345,0,3,111,37823569525,95,37823569525,63,1683709132315,191,7,1,481059752090,0,1,63,41682103150100,255,8,1,240529876045,0,2,191,1924239008360,127,47636689314400,271,5,1,6205922774495,0,1,15,1202649380225,287,6,1,6200519407420,0,2,271,32420202450] ++ ([31,1443179256270,303,6,1,6200519407420,0,2,271,32420202450,47,1443179256270,319,7,1,6195116040345,0,3,303,37823569525,287,37823569525,63,1683709132315,335,6,1,5965392898450,0,2,271,1443179256270,79,1443179256270,351,7,1,5959989531375,0,3,335,37823569525,287,1683709132315,95,1683709132315,367,7] ++ [1,5959989531375,0,3,335,37823569525,303,1683709132315,111,1683709132315,383,8,1,5954586164300,0,4,367,43226936600,351,43226936600,319,1924239008360,127,1924239008360,447,8,1,240529876045,0,2,319,47636689314400,191,1924239008360,511,9,1,0,0,3,447,2164768884405,383,53591275478700,255,2164768884405])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,79,95,111,127,191,255,271,287,303,319,335,351,367,383,447,511],29,511,-43739363959948,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,5283756812644,0,39963035220460,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,79,95,111,127,191,255,271,287,303,319,335,351,367,383,447,511]⟩] (HAppend.hAppend [⟨1,5278353445569,0,39957631853385,[(0, 5403367075)],[1,3,5,7,11,15,21,23,31,47,63,79,95,111,127,191,255,271,287,303,319,335,351,367,383,447,511]⟩] [⟨2,5278353445569,0,39957631853385,[(0, 5403367075)],[2,3,7,11,15,23,31,47,63,79,95,111,127,191,255,271,287,303,319,335,351,367,383,447,511]⟩])) (HAppend.hAppend [⟨3,5272950078494,0,39946825119235,[(2, 10806734150),(1, 10806734150)],[3,7,11,15,23,31,47,63,79,95,111,127,191,255,271,287,303,319,335,351,367,383,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,5272950078494,0,39946825119235,[(1, 10806734150)],[5,7,15,21,23,31,47,63,79,95,111,127,191,255,271,287,303,319,335,351,367,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,5267546711419,0,39930615018010,[(5, 16210101225),(3, 16210101225)],[7,15,23,31,47,63,79,95,111,127,191,255,271,287,303,319,335,351,367,383,447,511]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,5267546711419,0,41114924324206,[(3, 16210101225)],[11,15,31,47,63,79,95,111,127,191,255,271,287,303,319,335,351,367,383,447,511]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨7,6446452650540,0,45830548080690,[(11, -4715623756484),(7, -4715623756484)],[15,31,47,63,79,95,111,127,191,255,271,287,303,319,335,351,367,383,447,511]⟩] (List.replicate 5 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,5267546711419,0,39930615018010,[(5, 16210101225)],[21,23,31,63,95,127,191,255,287,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,5262143344344,0,39909001549710,[(21, 21613468300),(7, 21613468300)],[23,31,63,95,127,191,255,287,319,351,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,6441049283465,0,45803531245315,[(23, -5894529695605),(15, 27016835375)],[31,63,95,127,191,255,287,319,351,383,447,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨11,6441049283465,0,45803531245315,[(15, 27016835375)],[47,63,111,127,191,255,303,319,367,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨12,6435645916390,0,45771111042865,[(47, 32420202450),(31, 32420202450)],[63,127,191,255,319,383,447,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,6205922774495,0,49871701970780,[(15, 1202649380225)],[79,95,111,127,255,335,351,367,383,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨14,6200519407420,0,49839281768330,[(79, 32420202450),(31, 1443179256270)],[95,127,255,351,383,511]⟩] (List.replicate 15 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,6200519407420,0,49839281768330,[(79, 32420202450),(47, 1443179256270)],[111,127,255,367,383,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨16,6195116040345,0,49801458198805,[(111, 37823569525),(95, 37823569525),(63, 1683709132315)],[127,255,383,511]⟩])) (HAppend.hAppend (List.replicate 63 (default : Site)) (HAppend.hAppend [⟨17,481059752090,0,4089007892765,[(63, 41682103150100)],[191,255,447,511]⟩] (List.replicate 63 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,240529876045,0,2164768884405,[(191, 1924239008360),(127, 47636689314400)],[255,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨19,6205922774495,0,49871701970780,[(15, 1202649380225)],[271,287,303,319,335,351,367,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨20,6200519407420,0,49839281768330,[(271, 32420202450),(31, 1443179256270)],[287,319,351,383,447,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨21,6200519407420,0,49839281768330,[(271, 32420202450),(47, 1443179256270)],[303,319,367,383,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨22,6195116040345,0,49801458198805,[(303, 37823569525),(287, 37823569525),(63, 1683709132315)],[319,383,447,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨23,5965392898450,0,53672325984825,[(271, 1443179256270),(79, 1443179256270)],[335,351,367,383,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨24,5959989531375,0,53634502415300,[(335, 37823569525),(287, 1683709132315),(95, 1683709132315)],[351,383,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨25,5959989531375,0,53634502415300,[(335, 37823569525),(303, 1683709132315),(111, 1683709132315)],[367,383,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨26,5954586164300,0,53591275478700,[(367, 43226936600),(351, 43226936600),(319, 1924239008360),(127, 1924239008360)],[383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨27,240529876045,0,2164768884405,[(319, 47636689314400),(191, 1924239008360)],[447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨28,0,0,0,[(447, 2164768884405),(383, 53591275478700),(255, 2164768884405)],[511]⟩]))))))).toArray,[1,2,3,5,7,11,15,21,23,31,47,63,79,95,111,127,191,255,271,287,303,319,335,351,367,383,447]⟩
def initial : Sparse.Cells := [(28, 248, 1302186821792956),(27, 52, -52424866545886),(26, 144, -6535243078026192),(25, 30, -1365113663969760),(24, 38, -1736737436739504),(23, 10, -457767388774870),(22, 38, -1791286786820544),(21, 10, -470699346768220),(20, 14, -663246069682352),(19, 5, -236099590668785),(18, 52, -52424866545886),(17, 14, -98271619789582),(16, 38, -1791286786820544),(15, 10, -470699346768220),(14, 14, -663246069682352),(13, 5, -236099590668785),(12, 14, -681821063890982),(11, 5, -241977753393035),(10, 9, -440297193332247),(9, 4, -174741321156792),(8, 1, -43706943757498),(7, 5, -242112837569910),(6, 2, -87413887514996),(5, 3, -131120831272494),(4, 1, -43723153858723),(3, 2, -87446307717446),(2, 1, -43733960592873),(1, 1, -43733960592873),(0, 1, -43739363959948)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨191,5,[1]⟩,⟨255,0,[]⟩,⟨271,0,[]⟩,⟨287,0,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨335,0,[]⟩,⟨351,0,[]⟩,⟨367,0,[]⟩,⟨383,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R07155

namespace NOTTKernel.R07155
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07155

namespace NOTTKernel.R07155
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07155

namespace NOTTKernel.R07155
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07155

namespace NOTTKernel.R07155
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07155

namespace NOTTKernel.R07155
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R07155

namespace NOTTKernel.R07155
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,15,63,15],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07155
