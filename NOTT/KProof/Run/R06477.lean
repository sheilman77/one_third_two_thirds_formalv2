import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06477
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,23,31,63,23],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10004381606476,[],[[676353904496700000,0,3,4],[37606229692800000,4,6,7],[13569460087610000,7,7,8],[1503452649344000000,27,9418],[4868451640000000,1,0],[4868451640000000,1,1],[4868451640000000,1,2],[4868451640000000,1,3],[4868451640000000,1,4],[4868451640000000,1,5],[4868451640000000,1,6],[4868451640000000,1,7],[4868451640000000,1,8]]⟩
def wire : List Int := (([9,6,-15563408014301,26,0,0,0,1507834255817,-9020715896064,0,1,1,0,1507347410653,-9020715896064,1,0,486845164,2,1,1,1507347410653,0,1,0,486845164,3,2,1,1506860565489,0,2,2,973690328,1,973690328,5,2,1,1506860565489,-9020715896064,1,1,973690328,7,3,1,1506373720325] ++ ([0,2,5,1460535492,3,1460535492,9,2,1,1506860565489,-9020715896064,1,1,973690328,11,3,1,1506373720325,0,2,9,1460535492,3,1460535492,13,3,1,1506373720325,-9020715896064,2,9,1460535492,5,1460535492,15,4,1,1505886875161,0,3,13,1947380656,11,1947380656,7,1947380656,23,4] ++ [1,1843155805639,0,1,7,5416410703711,31,5,1,1870046295692,0,2,23,-134452450265,15,-1820797102655,55,5,1,1842668960475,0,1,23,2434225820,63,6,1,1896936785745,0,2,55,-325606951620,31,-161342940318,95,6,1,1466119818384,0,1,31,2423558863848,127,7,1,1493010308437,0,2])) ++ ([95,-188233430371,63,2827485341156,191,7,1,550919963055,0,1,63,9422117758830,255,8,1,146993485747,0,2,191,3231411818464,127,10768134581520,279,5,1,1696162319892,0,1,23,734967428735,287,6,1,1723052809945,0,2,279,-161342940318,31,881960914482,311,6,1,1695675474728,0,2,279,2921070984] ++ ([55,881960914482,319,7,1,1749943299998,0,3,311,-379874776890,287,-188233430371,63,1028954400229,351,7,1,1319126332637,0,2,287,2827485341156,95,1028954400229,383,8,1,1346016822690,0,3,351,-215123920424,319,3231411818464,127,1175947885976,447,8,1,403926477308,0,2,319,10768134581520,191,1175947885976,511,9] ++ [1,0,0,3,447,3635338295772,383,12114151404210,255,1322941371723])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,55,63,95,127,191,255,279,287,311,319,351,383,447,511],26,511,-15563408014301,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1507834255817,-9020715896064,11999199357684,[],[0,1,2,3,5,7,9,11,13,15,23,31,55,63,95,127,191,255,279,287,311,319,351,383,447,511]⟩] (HAppend.hAppend [⟨1,1507347410653,-9020715896064,11998712512520,[(0, 486845164)],[1,3,5,7,9,11,13,15,23,31,55,63,95,127,191,255,279,287,311,319,351,383,447,511]⟩] [⟨2,1507347410653,0,11998712512520,[(0, 486845164)],[2,3,7,11,15,23,31,55,63,95,127,191,255,279,287,311,319,351,383,447,511]⟩])) (HAppend.hAppend [⟨3,1506860565489,0,11997738822192,[(2, 973690328),(1, 973690328)],[3,7,11,15,23,31,55,63,95,127,191,255,279,287,311,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,1506860565489,-9020715896064,11997738822192,[(1, 973690328)],[5,7,13,15,23,31,55,63,95,127,191,255,279,287,311,319,351,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,1506373720325,0,11996278286700,[(5, 1460535492),(3, 1460535492)],[7,15,23,31,55,63,95,127,191,255,279,287,311,319,351,383,447,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨6,1506860565489,-9020715896064,11997738822192,[(1, 973690328)],[9,11,13,15,31,63,95,127,191,255,287,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,1506373720325,0,11996278286700,[(9, 1460535492),(3, 1460535492)],[11,15,31,63,95,127,191,255,287,319,351,383,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,1506373720325,-9020715896064,11996278286700,[(9, 1460535492),(5, 1460535492)],[13,15,31,63,95,127,191,255,287,319,351,383,447,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,1505886875161,0,11994330906044,[(13, 1947380656),(11, 1947380656),(7, 1947380656)],[15,31,63,95,127,191,255,287,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,1843155805639,0,13653298223217,[(7, 5416410703711)],[23,31,55,63,95,127,191,255,279,287,311,319,351,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨11,1870046295692,0,13815128008699,[(23, -134452450265),(15, -1820797102655)],[31,63,95,127,191,255,287,319,351,383,447,511]⟩] (List.replicate 23 (default : Site)))) (HAppend.hAppend [⟨12,1842668960475,0,13650863997397,[(23, 2434225820)],[55,63,127,191,255,311,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,1896936785745,0,13976470949017,[(55, -325606951620),(31, -161342940318)],[63,127,191,255,319,383,447,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨14,1466119818384,0,11902842522872,[(31, 2423558863848)],[95,127,255,351,383,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨15,1493010308437,0,12091075953243,[(95, -188233430371),(63, 2827485341156)],[127,255,383,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨16,550919963055,0,4554353190187,[(63, 9422117758830)],[191,255,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) (HAppend.hAppend [⟨17,146993485747,0,1322941371723,[(191, 3231411818464),(127, 10768134581520)],[255,511]⟩] (List.replicate 23 (default : Site)))) (HAppend.hAppend [⟨18,1696162319892,0,14026519171386,[(23, 734967428735)],[279,287,311,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨19,1723052809945,0,14215239446921,[(279, -161342940318),(31, 881960914482)],[287,319,351,383,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 23 (default : Site)) (HAppend.hAppend [⟨20,1695675474728,0,14023598100402,[(279, 2921070984),(55, 881960914482)],[311,319,383,447,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨21,1749943299998,0,14403472877292,[(311, -379874776890),(287, -188233430371),(63, 1028954400229)],[319,383,447,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨22,1319126332637,0,11899027483786,[(287, 2827485341156),(95, 1028954400229)],[351,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨23,1346016822690,0,12114151404210,[(351, -215123920424),(319, 3231411818464),(127, 1175947885976)],[383,511]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend [⟨24,403926477308,0,3635338295772,[(319, 10768134581520),(191, 1175947885976)],[447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨25,0,0,0,[(447, 3635338295772),(383, 12114151404210),(255, 1322941371723)],[511]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,55,63,95,127,191,255,279,287,311,319,351,383,447]⟩
def initial : Sparse.Cells := [(25, 171, 156774386874857),(24, 48, -126990928652057),(23, 84, -894476630629671),(22, 25, -281187903297516),(21, 34, -438433624819164),(20, 6, -55997606517573),(19, 14, -188880064586406),(18, 3, -28227326432613),(17, 39, -65437723491308),(16, 14, -71137150008237),(15, 25, -308743703479567),(14, 11, -143211131889813),(13, 14, -203046798631857),(12, 3, -30424926041358),(11, 11, -169870279392141),(10, 3, -30432228718818),(9, 8, -124468316501288),(8, 2, -49162405678762),(7, 3, -46681460829951),(6, 1, -24582663374873),(5, 3, -46681460829951),(4, 1, -24582663374873),(3, 2, -31123894957618),(2, 1, -15562921169137),(1, 1, -24583637065201),(0, 1, -24584123910365)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,5,[]⟩,⟨3,4,[]⟩,⟨5,14,[]⟩,⟨7,2,[]⟩,⟨9,33,[31,32]⟩,⟨11,6,[]⟩,⟨13,9,[]⟩,⟨15,3,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨191,2,[]⟩,⟨255,2,[1]⟩]
def batchB016 : List Choice := [⟨279,0,[]⟩,⟨287,0,[]⟩,⟨311,0,[]⟩,⟨319,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB016)⟩
end NOTTKernel.R06477

namespace NOTTKernel.R06477
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06477

namespace NOTTKernel.R06477
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06477

namespace NOTTKernel.R06477
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06477

namespace NOTTKernel.R06477
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06477

namespace NOTTKernel.R06477
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB016 : batchB016.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06477

namespace NOTTKernel.R06477
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB016)
end NOTTKernel.R06477

namespace NOTTKernel.R06477
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,23,31,63,23],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06477
