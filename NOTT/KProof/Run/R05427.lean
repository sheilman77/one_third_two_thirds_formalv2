import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R05427
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,3,31,31,127,95,639],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10021980702470,[],[[18805740117410000,7,4,5],[77040141661500000,4,7,8],[36745122858220000,7,8,9],[26529736740350000000,1,10],[1023536857467000000000,5,9,10],[19982456790000000,1,0],[19982456790000000,1,1],[19982456790000000,1,2],[19982456790000000,1,3],[19982456790000000,1,4],[19982456790000000,1,5],[19982456790000000,1,6],[19982456790000000,1,7],[19982456790000000,1,8],[19982456790000000,1,9]]⟩
def wire : List Int := ((([11,2,-30777548163720,36,0,0,0,2672956130821,0,0,1,1,0,2670957885142,0,1,0,1998245679,2,1,1,2670957885142,0,1,0,1998245679,3,2,1,3136376310082,0,2,2,-930836849880,1,-930836849880,5,2,1,2668959639463,0,1,1,3996491358,7,3,1,3134378064403] ++ [0,2,5,-1396255274820,3,5994737037,9,2,1,2668959639463,0,1,1,3996491358,11,3,1,3134378064403,0,2,9,-1396255274820,3,5994737037,13,3,1,2666961393784,0,2,9,5994737037,5,5994737037,15,4,1,3132379818724,0,3,13,-1861673699760,11,7992982716,7,7992982716,23,4]) ++ ([1,784389136365,0,1,7,9399955712152,31,5,1,838476113816,0,2,23,-270434887255,15,11469518524540,35,3,1,5014952076144,0,1,3,-5635727298186,39,4,1,5012953830465,0,2,35,7992982716,7,-7514303064248,43,4,1,5012953830465,0,2,35,7992982716,11,-7514303064248,47,5,1,5010955584786] ++ [0,3,43,9991228395,39,9991228395,15,-9392878830310,55,5,1,2662964902427,0,2,39,11749944640190,23,-9392878830310,63,6,1,2717051879878,0,3,55,-324521864706,47,13763422229448,31,-11271454596372,95,6,1,2773314754246,0,1,31,-11609031842580,127,7,1,4707975743438,0,2,95,-13542626924344,63,-13936467044920])) ++ (([159,6,1,9991228393,0,1,31,4970909312538,191,7,1,1888566994455,0,2,159,-13150030362434,63,5799394197961,223,7,1,1944829868823,0,2,159,-13543870483010,95,5799394197961,255,8,1,3879490858015,0,3,223,-15477287913536,191,-15927390908480,127,6627879083384,383,8,1,832481376782,0,1,127,31003954933248] ++ [511,9,1,3996491359,0,2,383,7456363968807,255,34879449299904,607,7,1,4398755079455,0,1,95,-11378082276463,639,8,1,6333416068647,0,2,607,-15477287913536,127,-13003522601672,735,8,1,3570270194032,0,2,607,6627879083384,223,-13003522601672,767,9,1,5504931183224,0,3,735,-17411948902728,639,7456363968807]) ++ ([255,-14628962926881,895,9,1,2457921701991,0,2,639,34879449299904,383,-14628962926881,1023,10,1,1629436816568,0,3,895,8284848854230,767,38754943666560,511,-16254403252090,1663,9,1,4703979252079,0,1,639,14664931349112,1791,10,1,3875494366656,0,2,1663,8284848854230,767,16294368165680,1919,10,1,828484885423,0,2] ++ [1663,38754943666560,895,16294368165680,2047,11,1,0,0,3,1919,9113333739653,1791,42630438033216,1023,17923804982248])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,159,191,223,255,383,511,607,639,735,767,895,1023,1663,1791,1919,2047],36,2047,-30777548163720,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2672956130821,0,20181599358800,[],[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,159,191,223,255,383,511,607,639,735,767,895,1023,1663,1791,1919,2047]⟩] [⟨1,2670957885142,0,20179601113121,[(0, 1998245679)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,159,191,223,255,383,511,607,639,735,767,895,1023,1663,1791,1919,2047]⟩]) (HAppend.hAppend [⟨2,2670957885142,0,20647017783740,[(0, 1998245679)],[2,3,7,11,15,23,31,35,39,43,47,55,63,95,127,159,191,223,255,383,511,607,639,735,767,895,1023,1663,1791,1919,2047]⟩] [⟨3,3136376310082,0,21577854633620,[(2, -930836849880),(1, -930836849880)],[3,7,11,15,23,31,35,39,43,47,55,63,95,127,159,191,223,255,383,511,607,639,735,767,895,1023,1663,1791,1919,2047]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2668959639463,0,20175604621763,[(1, 3996491358)],[5,7,13,15,23,31,39,47,55,63,95,127,159,191,223,255,383,511,607,639,735,767,895,1023,1663,1791,1919,2047]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,3134378064403,0,21571859896583,[(5, -1396255274820),(3, 5994737037)],[7,15,23,31,39,47,55,63,95,127,159,191,223,255,383,511,607,639,735,767,895,1023,1663,1791,1919,2047]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,2668959639463,0,22056178633503,[(1, 3996491358)],[9,11,13,15,31,43,47,63,95,127,159,191,223,255,383,511,607,639,735,767,895,1023,1663,1791,1919,2047]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,3134378064403,0,23919850578942,[(9, -1396255274820),(3, 5994737037)],[11,15,31,43,47,63,95,127,159,191,223,255,383,511,607,639,735,767,895,1023,1663,1791,1919,2047]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,2666961393784,0,22050183896466,[(9, 5994737037),(5, 5994737037)],[13,15,31,47,63,95,127,159,191,223,255,383,511,607,639,735,767,895,1023,1663,1791,1919,2047]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,3132379818724,0,23911857596226,[(13, -1861673699760),(11, 7992982716),(7, 7992982716)],[15,31,47,63,95,127,159,191,223,255,383,511,607,639,735,767,895,1023,1663,1791,1919,2047]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨10,784389136365,0,12171904184431,[(7, 9399955712152)],[23,31,55,63,95,127,159,191,223,255,383,511,607,639,735,767,895,1023,1663,1791,1919,2047]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨11,838476113816,0,12442339071686,[(23, -270434887255),(15, 11469518524540)],[31,63,95,127,159,191,223,255,383,511,607,639,735,767,895,1023,1663,1791,1919,2047]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,5014952076144,0,37626669345493,[(3, -5635727298186)],[35,39,43,47,55,63,127,191,255,383,511,639,767,895,1023,1663,1791,1919,2047]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨13,5012953830465,0,37618676362777,[(35, 7992982716),(7, -7514303064248)],[39,47,55,63,127,191,255,383,511,639,767,895,1023,1663,1791,1919,2047]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,5012953830465,0,39966667045136,[(35, 7992982716),(11, -7514303064248)],[43,47,63,127,191,255,383,511,639,767,895,1023,1663,1791,1919,2047]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨15,5010955584786,0,39956675816741,[(43, 9991228395),(39, 9991228395),(15, -9392878830310)],[47,63,127,191,255,383,511,639,767,895,1023,1663,1791,1919,2047]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨16,2662964902427,0,25868731722587,[(39, 11749944640190),(23, -9392878830310)],[55,63,127,191,255,383,511,639,767,895,1023,1663,1791,1919,2047]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨17,2717051879878,0,26193253587293,[(55, -324521864706),(47, 13763422229448),(31, -11271454596372)],[63,127,191,255,383,511,639,767,895,1023,1663,1791,1919,2047]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨18,2773314754246,0,26587093707869,[(31, -11609031842580)],[95,127,223,255,383,511,607,639,735,767,895,1023,1663,1791,1919,2047]⟩])))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨19,4707975743438,0,40129720632213,[(95, -13542626924344),(63, -13936467044920)],[127,255,383,511,639,767,895,1023,1663,1791,1919,2047]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨20,9991228393,0,7471429759148,[(31, 4970909312538)],[159,191,223,255,511,735,767,1023,1791,2047]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨21,1888566994455,0,20621460121582,[(159, -13150030362434),(63, 5799394197961)],[191,255,511,767,1023,1791,2047]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨22,1944829868823,0,21071563116526,[(159, -13543870483010),(95, 5799394197961)],[223,255,511,735,767,1023,1791,2047]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨23,3879490858015,0,36548851030062,[(223, -15477287913536),(191, -15927390908480),(127, 6627879083384)],[255,511,767,1023,1791,2047]⟩]) (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨24,832481376782,0,9125765698965,[(127, 31003954933248)],[383,511,895,1023,1919,2047]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨25,3996491359,0,1669401730158,[(383, 7456363968807),(255, 34879449299904)],[511,1023,2047]⟩]) (HAppend.hAppend (List.replicate 95 (default : Site)) (HAppend.hAppend [⟨26,4398755079455,0,44809863291701,[(95, -11378082276463)],[607,639,735,767,895,1023,1663,1791,1919,2047]⟩] (List.replicate 31 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨27,6333416068647,0,60287151205237,[(607, -15477287913536),(127, -13003522601672)],[639,767,895,1023,1663,1791,1919,2047]⟩] (List.replicate 95 (default : Site))) (HAppend.hAppend [⟨28,3570270194032,0,39266799746080,[(607, 6627879083384),(223, -13003522601672)],[735,767,1023,1791,2047]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨29,5504931183224,0,56678748648808,[(735, -17411948902728),(639, 7456363968807),(255, -14628962926881)],[767,1023,1791,2047]⟩] (List.replicate 127 (default : Site))) (HAppend.hAppend [⟨30,2457921701991,0,25407701905333,[(639, 34879449299904),(383, -14628962926881)],[895,1023,1919,2047]⟩] (List.replicate 127 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨31,1629436816568,0,17923804982248,[(895, 8284848854230),(767, 38754943666560),(511, -16254403252090)],[1023,2047]⟩] (List.replicate 639 (default : Site))) (HAppend.hAppend [⟨32,4703979252079,0,47868277406213,[(639, 14664931349112)],[1663,1791,1919,2047]⟩] (List.replicate 127 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨33,3875494366656,0,42630438033216,[(1663, 8284848854230),(767, 16294368165680)],[1791,2047]⟩] (List.replicate 127 (default : Site))) (HAppend.hAppend [⟨34,828484885423,0,9113333739653,[(1663, 38754943666560),(895, 16294368165680)],[1919,2047]⟩] (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨35,0,0,0,[(1919, 9113333739653),(1791, 42630438033216),(1023, 17923804982248)],[2047]⟩])))))))).toArray,[2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,159,191,223,255,383,511,607,639,735,767,895,1023,1663,1791,1919]⟩
def initial : Sparse.Cells := [(35, 918, 2508688257253040),(34, 166, -1070583819331396),(33, 269, -9794226265593557),(32, 59, -2498031065643625),(31, 483, -8264100695965293),(30, 107, -2602591823742571),(29, 210, -11206818597142302),(28, 33, -1322540393098988),(27, 59, -3363262015241233),(26, 11, -485625829810791),(25, 166, -781476332613690),(24, 48, -595027096705386),(23, 118, -4660129723799712),(22, 22, -623743735968637),(21, 48, -1166292152627385),(20, 11, -178087572063400),(19, 48, -2083216933501290),(18, 11, -360466924769698),(17, 37, -1058131831901768),(16, 8, -229577383039592),(15, 18, -716946299013182),(14, 5, -192779744122797),(13, 5, -192779744122797),(12, 2, -74684228132214),(11, 11, -232767574501318),(10, 3, -67368725626815),(9, 8, -256343692409058),(8, 2, -61531117379292),(7, 3, -95568592763271),(6, 1, -30771553426683),(5, 3, -95568592763271),(4, 1, -30771553426683),(3, 2, -63412773535842),(2, 1, -30775549918041),(1, 1, -30775549918041),(0, 1, -30777548163720)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,92,[]⟩]
def batchB001 : List Choice := [⟨3,73,[]⟩]
def batchB002 : List Choice := [⟨5,86,[]⟩]
def batchB003 : List Choice := [⟨7,52,[]⟩]
def batchB004 : List Choice := [⟨9,53,[]⟩,⟨11,31,[]⟩]
def batchB006 : List Choice := [⟨13,30,[]⟩,⟨15,23,[]⟩,⟨23,35,[]⟩]
def batchB009 : List Choice := [⟨31,18,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,7,[]⟩,⟨63,6,[]⟩,⟨95,6,[]⟩,⟨127,4,[]⟩,⟨159,7,[]⟩,⟨191,3,[]⟩,⟨223,3,[]⟩,⟨255,2,[]⟩,⟨383,4,[]⟩,⟨511,1,[]⟩,⟨607,0,[]⟩,⟨639,0,[]⟩,⟨735,0,[]⟩,⟨767,0,[]⟩,⟨895,0,[]⟩,⟨1023,0,[]⟩,⟨1663,0,[]⟩,⟨1791,0,[]⟩,⟨1919,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB002)) (HAppend.hAppend (HAppend.hAppend batchB003 batchB004) (HAppend.hAppend batchB006 batchB009)))⟩
end NOTTKernel.R05427

namespace NOTTKernel.R05427
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R05427

namespace NOTTKernel.R05427
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R05427

namespace NOTTKernel.R05427
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R05427

namespace NOTTKernel.R05427
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05427

namespace NOTTKernel.R05427
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05427

namespace NOTTKernel.R05427
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05427

namespace NOTTKernel.R05427
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05427

namespace NOTTKernel.R05427
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05427

namespace NOTTKernel.R05427
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB006 : batchB006.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05427

namespace NOTTKernel.R05427
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB009 : batchB009.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05427

namespace NOTTKernel.R05427
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 (Sparse.both passB001 passB002)) (Sparse.both (Sparse.both passB003 passB004) (Sparse.both passB006 passB009)))
end NOTTKernel.R05427

namespace NOTTKernel.R05427
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,3,31,31,127,95,639],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R05427
