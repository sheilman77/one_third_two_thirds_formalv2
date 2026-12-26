import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09869
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,5,3,15,13,63,7],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10005984067824,[],[[809439845639000000,0,1,2],[61674237253200000,4,1,2],[18470657805200000,3,6,7,6],[5327407848750000,7,7,8],[5714118081500000000,32,8,100,997,9970,3],[6648964250000000,1,0],[6648964250000000,1,1],[6648964250000000,1,2],[6648964250000000,1,3],[6648964250000000,1,4],[6648964250000000,1,5],[6648964250000000,1,6],[6648964250000000,1,7],[6648964250000000,1,8]]⟩
def wire : List Int := (([9,7,-7826265142010,32,0,0,0,622294720692,0,0,1,1,0,666528668988,0,1,0,-44233948296,2,1,0,-40011392985,0,1,0,662306113677,3,2,1,4222555311,0,2,2,-88467896592,1,1324612227354,5,2,1,1237707300375,0,1,1,6952041193616,7,3,1,707813908779] ++ ([0,2,5,1589680174788,3,-2110774060404,13,3,1,1254220115709,0,1,5,-49538446002,15,4,1,724326724113,0,2,13,2119573566384,7,-66051261336,19,3,1,3557658886,0,1,3,1994689275,23,4,1,707149012354,0,2,19,-2814365413872,7,2659585700,31,5,1,723661827688,0,2] ++ [23,-82564076670,15,3324482125,47,5,1,723661827688,0,1,15,3324482125,63,6,1,722996931263,0,2,47,3989378550,31,3989378550,77,4,1,1051670929474,0,1,13,810196744940,79,5,1,521777537878,0,2,77,2649466957980,15,1012745931175,95,6,1,521112641453,0,2,79,3989378550])) ++ (([31,1215295117410,111,6,1,521112641453,0,2,79,3989378550,47,1215295117410,127,7,1,520447745028,0,3,111,4654274975,95,4654274975,63,1417844303645,191,7,1,241885105935,0,1,63,3367782777296,255,8,1,39335919700,0,2,191,1620393489880,127,3848894602624,263,4,1,668477989079,0,1] ++ [7,157343678800,271,5,1,684990804413,0,2,263,-82564076670,15,196679598500,279,5,1,667813092654,0,2,263,3324482125,23,196679598500,287,6,1,684325907988,0,3,279,-99076892004,271,3989378550,31,236015518200,303,6,1,684325907988,0,2,271,3989378550,47,236015518200,319,7,1,683661011563]) ++ ([0,3,303,4654274975,287,4654274975,63,275351437900,335,6,1,482441618178,0,2,271,1215295117410,79,236015518200,351,7,1,481776721753,0,3,335,4654274975,287,1417844303645,95,275351437900,367,7,1,481776721753,0,3,335,4654274975,303,1417844303645,111,275351437900,383,8,1,481111825328,0,4] ++ [367,5319171400,351,5319171400,319,1620393489880,127,314687357600,447,8,1,202549186235,0,2,319,3848894602624,191,314687357600,511,9,1,0,0,3,447,1822942676115,383,4330006427952,255,354023277300])))
def view : Image := ⟨[0,1,2,3,5,7,13,15,19,23,31,47,63,77,79,95,111,127,191,255,263,271,279,287,303,319,335,351,367,383,447,511],32,511,-7826265142010,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,622294720692,0,3025092338844,[],[0,1,2,3,5,7,13,15,19,23,31,47,63,77,79,95,111,127,191,255,263,271,279,287,303,319,335,351,367,383,447,511]⟩] (HAppend.hAppend [⟨1,666528668988,0,3775866349113,[(0, -44233948296)],[1,3,5,7,13,15,19,23,31,47,63,77,79,95,111,127,191,255,263,271,279,287,303,319,335,351,367,383,447,511]⟩] [⟨2,-40011392985,0,2362786225167,[(0, 662306113677)],[2,3,7,15,19,23,31,47,63,79,95,111,127,191,255,263,271,279,287,303,319,335,351,367,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,4222555311,0,2451254121759,[(2, -88467896592),(1, 1324612227354)],[3,7,15,19,23,31,47,63,79,95,111,127,191,255,263,271,279,287,303,319,335,351,367,383,447,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,1237707300375,0,6747936378076,[(1, 6952041193616)],[5,7,13,15,23,31,47,63,77,79,95,111,127,191,255,263,271,279,287,303,319,335,351,367,383,447,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨5,707813908779,0,5158256203288,[(5, 1589680174788),(3, -2110774060404)],[7,15,23,31,47,63,79,95,111,127,191,255,263,271,279,287,303,319,335,351,367,383,447,511]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨6,1254220115709,0,7343881031008,[(5, -49538446002)],[13,15,31,47,63,77,79,95,111,127,191,255,271,287,303,319,335,351,367,383,447,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨7,724326724113,0,5224307464624,[(13, 2119573566384),(7, -66051261336)],[15,31,47,63,79,95,111,127,191,255,271,287,303,319,335,351,367,383,447,511]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨8,3557658886,0,2449259432484,[(3, 1994689275)],[19,23,31,63,95,127,191,255,279,287,319,351,383,447,511]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨9,707149012354,0,5263624846356,[(19, -2814365413872),(7, 2659585700)],[23,31,63,95,127,191,255,279,287,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,723661827688,0,5346188923026,[(23, -82564076670),(15, 3324482125)],[31,63,95,127,191,255,287,319,351,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨11,723661827688,0,5346188923026,[(15, 3324482125)],[47,63,111,127,191,255,303,319,367,383,447,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,722996931263,0,5342199544476,[(47, 3989378550),(31, 3989378550)],[63,127,191,255,319,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 13 (default : Site)) [⟨13,1051670929474,0,6861028491429,[(13, 810196744940)],[77,79,95,111,127,255,335,351,367,383,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨14,521777537878,0,4211561533449,[(77, 2649466957980),(15, 1012745931175)],[79,95,111,127,255,335,351,367,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨15,521112641453,0,4207572154899,[(79, 3989378550),(31, 1215295117410)],[95,127,255,351,383,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨16,521112641453,0,4207572154899,[(79, 3989378550),(47, 1215295117410)],[111,127,255,367,383,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨17,520447745028,0,4202917879924,[(111, 4654274975),(95, 4654274975),(63, 1417844303645)],[127,255,383,511]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨18,241885105935,0,1974416767180,[(63, 3367782777296)],[191,255,447,511]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨19,39335919700,0,354023277300,[(191, 1620393489880),(127, 3848894602624)],[255,511]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,668477989079,0,5472710915067,[(7, 157343678800)],[263,271,279,287,303,319,335,351,367,383,447,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨21,684990804413,0,5555274991737,[(263, -82564076670),(15, 196679598500)],[271,287,303,319,335,351,367,383,447,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨22,667813092654,0,5577414661710,[(263, 3324482125),(23, 196679598500)],[279,287,319,351,383,447,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨23,684325907988,0,5676491553714,[(279, -99076892004),(271, 3989378550),(31, 236015518200)],[287,319,351,383,447,511]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨24,684325907988,0,5676491553714,[(271, 3989378550),(47, 236015518200)],[303,319,367,383,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨25,683661011563,0,5671837278739,[(303, 4654274975),(287, 4654274975),(63, 275351437900)],[319,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨26,482441618178,0,4339979874327,[(271, 1215295117410),(79, 236015518200)],[335,351,367,383,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨27,481776721753,0,4335325599352,[(335, 4654274975),(287, 1417844303645),(95, 275351437900)],[351,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨28,481776721753,0,4335325599352,[(335, 4654274975),(303, 1417844303645),(111, 275351437900)],[367,383,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨29,481111825328,0,4330006427952,[(367, 5319171400),(351, 5319171400),(319, 1620393489880),(127, 314687357600)],[383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨30,202549186235,0,1822942676115,[(319, 3848894602624),(191, 314687357600)],[447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨31,0,0,0,[(447, 1822942676115),(383, 4330006427952),(255, 354023277300)],[511]⟩]))))))).toArray,[3,5,7,13,15,19,23,31,47,63,77,79,95,111,127,191,255,263,271,279,287,303,319,335,351,367,383,447]⟩
def initial : Sparse.Cells := [(31, 276, 209817103786840),(30, 61, -89136986825219),(29, 166, -556735346584288),(28, 32, -84264003900151),(27, 50, -184991358974934),(26, 12, -32898220314205),(25, 48, -251867528407255),(24, 11, -48142729160853),(23, 24, -137578756465663),(22, 8, -52646953265870),(21, 7, -32732798621100),(20, 3, -16876608594187),(19, 49, 8361726325600),(18, 13, -26107334992716),(17, 36, -125156259744588),(16, 9, -21353356005988),(15, 14, -52453416912846),(14, 5, -9852565105975),(13, 1, -157799597752),(12, 13, -69888511097564),(11, 4, -16381918262403),(10, 9, -53558454756311),(9, 5, -36763716110558),(8, 2, -13794324409327),(7, 4, -16395216190903),(6, 1, -967996342692),(5, 3, -17348639630587),(4, 1, -918457896690),(3, 2, -13798313787877),(2, 1, -7163959028333),(1, 1, -7870499090306),(0, 1, -7826265142010)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,38,[]⟩,⟨5,0,[]⟩,⟨7,4,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨19,13,[]⟩,⟨23,3,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨77,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩,⟨263,2,[]⟩,⟨271,0,[]⟩,⟨279,1,[]⟩,⟨287,0,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨335,0,[]⟩,⟨351,0,[]⟩,⟨367,0,[]⟩,⟨383,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R09869

namespace NOTTKernel.R09869
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09869

namespace NOTTKernel.R09869
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09869

namespace NOTTKernel.R09869
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09869

namespace NOTTKernel.R09869
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09869

namespace NOTTKernel.R09869
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R09869

namespace NOTTKernel.R09869
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,5,3,15,13,63,7],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09869
