import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10361
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,31,15,3],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10019919489751,[],[[560588352852300000,0,7,8],[64675655495100000,4,5,6],[13087323482870000,7,6,7],[11820737092790000,7,7,8],[125655385896000000,6,8],[22132766390000000,1,0],[22132766390000000,1,1],[22132766390000000,1,2],[22132766390000000,1,3],[22132766390000000,1,4],[22132766390000000,1,5],[22132766390000000,1,6],[22132766390000000,1,7],[22132766390000000,1,8]]⟩
def wire : List Int := ((([9,7,-14389367336032,34,0,0,0,1276473348708,0,0,1,1,0,1274260072069,0,1,0,2213276639,2,1,0,1274260072069,0,1,0,2213276639,3,2,1,1682710724755,0,2,2,-816901305372,1,-816901305372,5,2,1,1272046795430,0,1,1,4426553278,7,3,1,1680497448116] ++ [0,2,5,-1225351958058,3,6639829917,15,4,1,2050653473845,0,1,7,-1480624102916,23,4,1,1678284171477,0,1,7,8853106556,31,5,1,2095524074407,0,2,23,-2086199514650,15,-224353002810,47,5,1,1354599765055,0,1,15,3480268543950,63,6,1,1399470365617,0,2,47,-269223603372]) ++ ([31,4176322252740,95,6,1,1058965702065,0,1,31,6219350234052,127,7,1,362911993275,0,2,95,4872375961530,63,7255908606394,143,5,1,1881294415773,0,1,15,846795290360,159,6,1,1926165016335,0,2,143,-269223603372,31,1016154348432,175,6,1,1185240706983,0,2,143,4176322252740,47,1016154348432] ++ [191,7,1,1230111307545,0,3,175,-314094203934,159,4872375961530,63,1185513406504,223,7,1,889606643993,0,2,159,7255908606394,95,1185513406504,255,8,1,193552935203,0,3,223,5568429670320,191,8292466978736,127,1354872464576,259,3,1,1489157789552,0,1,3,6186542334132,263,4,1,1486944512913,0,2])) ++ (([259,8853106556,7,6380095269335,271,5,1,1857100538642,0,2,263,-1850780128645,15,6573648204538,279,5,1,1484731236274,0,2,263,11066383195,23,6573648204538,287,6,1,1901971139204,0,3,279,-2503439417580,271,-269223603372,31,6767201139741,303,6,1,1161046829852,0,2,271,4176322252740,47,6767201139741,319,7] ++ [1,1205917430414,0,3,303,-314094203934,287,4872375961530,63,6960754074944,351,7,1,865412766862,0,2,287,7255908606394,95,6960754074944,383,8,1,169359058072,0,3,351,5568429670320,319,8292466978736,127,7154307010147,399,6,1,1687741480570,0,2,271,1016154348432,143,1161317611218,415,7,1,1732612081132,0,3]) ++ ([399,-314094203934,287,1185513406504,159,1354870546421,431,7,1,991687771780,0,3,399,4872375961530,303,1185513406504,175,1354870546421,447,8,1,1036558372342,0,4,431,-358964804496,415,5568429670320,319,1354872464576,191,1548423481624,479,8,1,696053708790,0,3,415,8292466978736,351,1354872464576,223,1548423481624,511,9,1,0] ++ [0,4,479,6264483379110,447,9329025351078,383,1524231522648,255,1741976416827])))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,95,127,143,159,175,191,223,255,259,263,271,279,287,303,319,351,383,399,415,431,447,479,511],34,511,-14389367336032,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1276473348708,0,10864466197318,[],[0,1,2,3,5,7,15,23,31,47,63,95,127,143,159,175,191,223,255,259,263,271,279,287,303,319,351,383,399,415,431,447,479,511]⟩] [⟨1,1274260072069,0,10862252920679,[(0, 2213276639)],[1,3,5,7,15,23,31,47,63,95,127,143,159,175,191,223,255,259,263,271,279,287,303,319,351,383,399,415,431,447,479,511]⟩]) (HAppend.hAppend [⟨2,1274260072069,0,11272916850004,[(0, 2213276639)],[2,3,7,15,23,31,47,63,95,127,143,159,175,191,223,255,259,263,271,279,287,303,319,351,383,399,415,431,447,479,511]⟩] [⟨3,1682710724755,0,12089818155376,[(2, -816901305372),(1, -816901305372)],[3,7,15,23,31,47,63,95,127,143,159,175,191,223,255,259,263,271,279,287,303,319,351,383,399,415,431,447,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,1272046795430,0,10857826367401,[(1, 4426553278)],[5,7,15,23,31,47,63,95,127,143,159,175,191,223,255,263,271,279,287,303,319,351,383,399,415,431,447,479,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,1680497448116,0,12083178325459,[(5, -1225351958058),(3, 6639829917)],[7,15,23,31,47,63,95,127,143,159,175,191,223,255,263,271,279,287,303,319,351,383,399,415,431,447,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,2050653473845,0,13563802428375,[(7, -1480624102916)],[15,31,47,63,95,127,143,159,175,191,223,255,271,287,303,319,351,383,399,415,431,447,479,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨7,1678284171477,0,12102375562335,[(7, 8853106556)],[23,31,63,95,127,159,191,223,255,279,287,319,351,383,415,447,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨8,2095524074407,0,14188575076985,[(23, -2086199514650),(15, -224353002810)],[31,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨9,1354599765055,0,10083533884425,[(15, 3480268543950)],[47,63,127,175,191,255,303,319,383,431,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨10,1399470365617,0,10352757487797,[(47, -269223603372),(31, 4176322252740)],[63,127,191,255,319,383,447,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨11,1058965702065,0,7969224842933,[(31, 6219350234052)],[95,127,223,255,351,383,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨12,362911993275,0,3096848881403,[(95, 4872375961530),(63, 7255908606394)],[127,255,383,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨13,1881294415773,0,13896671444369,[(15, 846795290360)],[143,159,175,191,223,255,399,415,431,447,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨14,1926165016335,0,14566314693541,[(143, -269223603372),(31, 1016154348432)],[159,191,223,255,415,447,479,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨15,1185240706983,0,9720349191629,[(143, 4176322252740),(47, 1016154348432)],[175,191,255,431,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨16,1230111307545,0,10034443395563,[(175, -314094203934),(159, 4872375961530),(63, 1185513406504)],[191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨17,889606643993,0,7310406087147,[(159, 7255908606394),(95, 1185513406504)],[223,255,479,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨18,193552935203,0,1741976416827,[(223, 5568429670320),(191, 8292466978736),(127, 1354872464576)],[255,511]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨19,1489157789552,0,11836999528101,[(3, 6186542334132)],[259,263,271,279,287,303,319,351,383,399,415,431,447,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨20,1486944512913,0,11828146421545,[(259, 8853106556),(7, 6380095269335)],[263,271,279,287,303,319,351,383,399,415,431,447,479,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨21,1857100538642,0,13678926550190,[(263, -1850780128645),(15, 6573648204538)],[271,287,303,319,351,383,399,415,431,447,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨22,1484731236274,0,11845130381782,[(263, 11066383195),(23, 6573648204538)],[279,287,319,351,383,415,447,479,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨23,1901971139204,0,14348569799362,[(279, -2503439417580),(271, -269223603372),(31, 6767201139741)],[287,319,351,383,415,447,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨24,1161046829852,0,9502604297450,[(271, 4176322252740),(47, 6767201139741)],[303,319,383,431,447,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨25,1205917430414,0,9816698501384,[(303, -314094203934),(287, 4872375961530),(63, 6960754074944)],[319,383,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨26,865412766862,0,7092661192968,[(287, 7255908606394),(95, 6960754074944)],[351,383,479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨27,169359058072,0,1524231522648,[(351, 5568429670320),(319, 8292466978736),(127, 7154307010147)],[383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨28,1687741480570,0,13842436508112,[(271, 1016154348432),(143, 1161317611218)],[399,415,431,447,479,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨29,1732612081132,0,14556950357846,[(399, -314094203934),(287, 1185513406504),(159, 1354870546421)],[415,447,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨30,991687771780,0,8970060546582,[(399, 4872375961530),(303, 1185513406504),(175, 1354870546421)],[431,447,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨31,1036558372342,0,9329025351078,[(431, -358964804496),(415, 5568429670320),(319, 1354872464576),(191, 1548423481624)],[447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨32,696053708790,0,6264483379110,[(415, 8292466978736),(351, 1354872464576),(223, 1548423481624)],[479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨33,0,0,0,[(479, 6264483379110),(447, 9329025351078),(383, 1524231522648),(255, 1741976416827)],[511]⟩]))))))).toArray,[3,5,7,15,23,31,47,63,95,127,143,159,175,191,223,255,259,263,271,279,287,303,319,351,383,399,415,431,447,479]⟩
def initial : Sparse.Cells := [(33, 360, 759951410474354),(32, 85, -308818063449546),(31, 136, -894648295580143),(30, 28, -189863310064431),(29, 42, -473165324122573),(28, 11, -121148892796673),(27, 85, 150657162490605),(26, 28, -105510768057798),(25, 42, -264740555387873),(24, 11, -71149479215870),(23, 22, -240868591643244),(22, 8, -71080019258630),(21, 8, -84857683446246),(20, 5, -44879944574018),(19, 2, -18035026061266),(18, 54, -212094333891258),(17, 15, -139588365608575),(16, 24, -284768944703986),(15, 6, -72330944378788),(14, 9, -145967933300259),(13, 3, -47904396971537),(12, 15, -90605763091801),(11, 6, -66036690204886),(10, 9, -119106506113641),(9, 3, -40003977210767),(8, 6, -103352791609198),(7, 3, -45976351214201),(6, 3, -50444782842617),(5, 3, -46002910533869),(4, 1, -14382727506115),(3, 2, -30408110729530),(2, 1, -14387154059393),(1, 1, -14387154059393),(0, 1, -14389367336032)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,24,[9,11,12,13,20,21,22,23]⟩,⟨5,24,[9,11,12,13,20,21,22,23]⟩,⟨7,23,[8,10,11,12,19,20,21,22]⟩]
def batchB003 : List Choice := [⟨15,22,[6,8,9,10,11,18,19,20,21]⟩,⟨23,24,[9,11,12,13,14,19,20,21,22,23]⟩,⟨31,24,[8,10,11,12,13,14,19,20,21,22,23]⟩]
def batchB006 : List Choice := [⟨47,31,[3,4,6,7,8,9,10,11,13,14,15,16,17,18,19,23,24,25,26,27,28,29,30]⟩,⟨63,29,[2,3,5,6,7,8,9,10,12,13,14,15,16,17,18,21,22,23,24,25,26,27,28]⟩]
def batchB008 : List Choice := [⟨95,55,[1,3,5,6,7,8,9,10,13,14,15,16,17,18,19,21,22,26,27,28,29,30,31,32,33,35,36,37,38,39,40,41,42,43,46,47,48,49,50,51,52,53,54]⟩]
def batchB009 : List Choice := [⟨127,45,[1,2,3,5,6,7,8,9,10,11,12,14,15,16,17,18,19,20,21,22,24,25,26,27,28,29,30,31,32,33,35,36,37,38,39,40,41,42,43,44]⟩,⟨143,11,[6,7,8,9,10]⟩,⟨159,10,[4,5,6,7,8,9]⟩,⟨175,10,[3,4,5,6,7,8,9]⟩,⟨191,10,[2,3,4,5,6,7,8,9]⟩]
def batchB014 : List Choice := [⟨223,11,[2,3,4,5,6,7,8,9,10]⟩,⟨255,11,[1,2,3,4,5,6,7,8,9,10]⟩,⟨259,0,[]⟩,⟨263,0,[]⟩,⟨271,0,[]⟩,⟨279,0,[]⟩,⟨287,0,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨399,0,[]⟩,⟨415,0,[]⟩,⟨431,0,[]⟩,⟨447,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 (HAppend.hAppend batchB003 batchB006)) (HAppend.hAppend batchB008 (HAppend.hAppend batchB009 batchB014)))⟩
end NOTTKernel.R10361

namespace NOTTKernel.R10361
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10361

namespace NOTTKernel.R10361
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10361

namespace NOTTKernel.R10361
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10361

namespace NOTTKernel.R10361
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10361

namespace NOTTKernel.R10361
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10361

namespace NOTTKernel.R10361
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB006 : batchB006.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10361

namespace NOTTKernel.R10361
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB008 : batchB008.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10361

namespace NOTTKernel.R10361
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB009 : batchB009.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10361

namespace NOTTKernel.R10361
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB014 : batchB014.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10361

namespace NOTTKernel.R10361
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 (Sparse.both passB003 passB006)) (Sparse.both passB008 (Sparse.both passB009 passB014)))
end NOTTKernel.R10361

namespace NOTTKernel.R10361
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,31,15,3],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10361
