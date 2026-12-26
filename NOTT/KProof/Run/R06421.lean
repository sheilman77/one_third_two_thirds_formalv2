import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06421
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,23,15,63,7],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10033356453067,[],[[113392212127900000,3,6,7,6],[43550437929950000,7,7,8],[4511034085726000000,27,9418],[37062725630000000,1,0],[37062725630000000,1,1],[37062725630000000,1,2],[37062725630000000,1,3],[37062725630000000,1,4],[37062725630000000,1,5],[37062725630000000,1,6],[37062725630000000,1,7],[37062725630000000,1,8]]⟩
def wire : List Int := (([9,6,-38931131978353,30,0,0,0,4544390538791,-27066204514356,0,1,1,0,4540684266228,-27066204514356,1,0,3706272563,2,1,1,4540684266228,0,1,0,3706272563,3,2,1,4536977993665,0,2,2,7412545126,1,7412545126,5,2,1,4536977993665,-27066204514356,1,1,7412545126,7,3,1,5615717855851] ++ ([0,2,5,-3236219586558,3,-3236219586558,9,2,1,4536977993665,-27066204514356,1,1,7412545126,11,3,1,4533271721102,0,2,9,11118817689,3,11118817689,13,3,1,4533271721102,-27066204514356,2,9,11118817689,5,11118817689,15,4,1,5717466340567,0,3,13,-4736778477860,11,-4736778477860,7,-406993938864,23,4] ++ [1,5612011583288,0,1,7,14825090252,31,5,1,5713760068004,0,2,23,-508742423580,15,18531362815,55,5,1,5608305310725,0,1,23,18531362815,63,6,1,5710053795441,0,2,55,-610490908296,31,22237635378,79,5,1,4474383189447,0,1,15,6215415755600,95,6,1,4470676916884,0,2])) ++ (([79,22237635378,31,7458498906720,127,7,1,4466970644321,0,2,95,25943907941,63,8701582057840,191,7,1,1402779716414,0,1,63,30150918553189,255,8,1,159696565294,0,2,191,9944665208960,127,34458192632216,263,4,1,5456021290557,0,1,7,638786261176,271,5,1,5557769775273,0,2,263,-508742423580] ++ [15,798482826470,279,5,1,5452315017994,0,2,263,18531362815,23,798482826470,287,6,1,5554063502710,0,3,279,-610490908296,271,22237635378,31,958179391764,311,6,1,5448608745431,0,2,279,22237635378,55,958179391764,319,7,1,5550357230147,0,3,311,-712239393012,287,25943907941,63,1117875957058,335,6]) ++ ([1,4314686624153,0,2,271,7458498906720,79,958179391764,351,7,1,4310980351590,0,3,335,25943907941,287,8701582057840,95,1117875957058,383,8,1,4307274079027,0,3,351,29650180504,319,9944665208960,127,1277572522352,447,8,1,1243083151120,0,2,319,34458192632216,191,1277572522352,511,9,1,0,0,3] ++ [447,11187748360080,383,38765466711243,255,1437269087646])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,55,63,79,95,127,191,255,263,271,279,287,311,319,335,351,383,447,511],30,511,-38931131978353,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,4544390538791,-27066204514356,36859081005506,[],[0,1,2,3,5,7,9,11,13,15,23,31,55,63,79,95,127,191,255,263,271,279,287,311,319,335,351,383,447,511]⟩] (HAppend.hAppend [⟨1,4540684266228,-27066204514356,36855374732943,[(0, 3706272563)],[1,3,5,7,9,11,13,15,23,31,55,63,79,95,127,191,255,263,271,279,287,311,319,335,351,383,447,511]⟩] [⟨2,4540684266228,0,36855374732943,[(0, 3706272563)],[2,3,7,11,15,23,31,55,63,79,95,127,191,255,263,271,279,287,311,319,335,351,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,4536977993665,0,36847962187817,[(2, 7412545126),(1, 7412545126)],[3,7,11,15,23,31,55,63,79,95,127,191,255,263,271,279,287,311,319,335,351,383,447,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,4536977993665,-27066204514356,36847962187817,[(1, 7412545126)],[5,7,13,15,23,31,55,63,79,95,127,191,255,263,271,279,287,311,319,335,351,383,447,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,5615717855851,0,40955718394566,[(5, -3236219586558),(3, -3236219586558)],[7,15,23,31,55,63,79,95,127,191,255,263,271,279,287,311,319,335,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,4536977993665,-27066204514356,36847962187817,[(1, 7412545126)],[9,11,13,15,31,63,79,95,127,191,255,271,287,319,335,351,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,4533271721102,0,36836843370128,[(9, 11118817689),(3, 11118817689)],[11,15,31,63,79,95,127,191,255,271,287,319,335,351,383,447,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,4533271721102,-27066204514356,36836843370128,[(9, 11118817689),(5, 11118817689)],[13,15,31,63,79,95,127,191,255,271,287,319,335,351,383,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,5717466340567,0,41573621847988,[(13, -4736778477860),(11, -4736778477860),(7, -406993938864)],[15,31,63,79,95,127,191,255,271,287,319,335,351,383,447,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,5612011583288,0,40940893304314,[(7, 14825090252)],[23,31,55,63,95,127,191,255,279,287,311,319,351,383,447,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨11,5713760068004,0,41555090485173,[(23, -508742423580),(15, 18531362815)],[31,63,95,127,191,255,287,319,351,383,447,511]⟩] (List.replicate 23 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨12,5608305310725,0,40922361941499,[(23, 18531362815)],[55,63,127,191,255,311,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,5710053795441,0,41532852849795,[(55, -610490908296),(31, 22237635378)],[63,127,191,255,319,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨14,4474383189447,0,35943643263181,[(15, 6215415755600)],[79,95,127,255,335,351,383,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨15,4470676916884,0,35921405627803,[(79, 22237635378),(31, 7458498906720)],[95,127,255,351,383,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨16,4466970644321,0,35895461719862,[(95, 25943907941),(63, 8701582057840)],[127,255,383,511]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,1402779716414,0,11381934296606,[(63, 30150918553189)],[191,255,447,511]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨18,159696565294,0,1437269087646,[(191, 9944665208960),(127, 34458192632216)],[255,511]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,5456021290557,0,44974470597477,[(7, 638786261176)],[263,271,279,287,311,319,335,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨20,5557769775273,0,45694122535615,[(263, -508742423580),(15, 798482826470)],[271,287,319,335,351,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨21,5452315017994,0,44955939234662,[(263, 18531362815),(23, 798482826470)],[279,287,311,319,351,383,447,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨22,5554063502710,0,45671884900237,[(279, -610490908296),(271, 22237635378),(31, 958179391764)],[287,319,351,383,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 23 (default : Site)) (HAppend.hAppend [⟨23,5448608745431,0,44933701599284,[(279, 22237635378),(55, 958179391764)],[311,319,383,447,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨24,5550357230147,0,45645940992296,[(311, -712239393012),(287, 25943907941),(63, 1117875957058)],[319,383,447,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨25,4314686624153,0,38821060799688,[(271, 7458498906720),(79, 958179391764)],[335,351,383,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨26,4310980351590,0,38795116891747,[(335, 25943907941),(287, 8701582057840),(95, 1117875957058)],[351,383,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨27,4307274079027,0,38765466711243,[(351, 29650180504),(319, 9944665208960),(127, 1277572522352)],[383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨28,1243083151120,0,11187748360080,[(319, 34458192632216),(191, 1277572522352)],[447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨29,0,0,0,[(447, 11187748360080),(383, 38765466711243),(255, 1437269087646)],[511]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,55,63,79,95,127,191,255,263,271,279,287,311,319,335,351,383,447]⟩
def initial : Sparse.Cells := [(29, 262, 955434748009324),(28, 65, -548637279204493),(27, 150, -5035231847789280),(26, 66, -2275144110590424),(25, 19, -672094543289152),(24, 51, -2144328247385325),(23, 9, -371886184756098),(22, 28, -1180732869793521),(21, 6, -248525519861193),(20, 11, -465608748279551),(19, 3, -124552339458138),(18, 47, -70271422207915),(17, 14, -179562871375112),(16, 33, -1167054220621371),(15, 19, -687693572562252),(14, 8, -296194718117633),(13, 14, -601675731119758),(12, 3, -126368628882465),(11, 11, -473720243501563),(10, 3, -126424222970910),(9, 8, -345918044162433),(8, 2, -131950197714662),(7, 3, -116726683028925),(6, 1, -65986217675020),(5, 3, -126468698241666),(4, 1, -65986217675020),(3, 2, -77840026321328),(2, 1, -38927425705790),(1, 1, -65993630220146),(0, 1, -65997336492709)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,11,[]⟩,⟨7,0,[]⟩,⟨9,10,[]⟩,⟨11,0,[]⟩,⟨13,2,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨191,1,[]⟩,⟨255,0,[]⟩,⟨263,0,[]⟩,⟨271,0,[]⟩,⟨279,0,[]⟩,⟨287,0,[]⟩,⟨311,0,[]⟩,⟨319,0,[]⟩,⟨335,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R06421

namespace NOTTKernel.R06421
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06421

namespace NOTTKernel.R06421
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06421

namespace NOTTKernel.R06421
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06421

namespace NOTTKernel.R06421
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06421

namespace NOTTKernel.R06421
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R06421

namespace NOTTKernel.R06421
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,23,15,63,7],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06421
