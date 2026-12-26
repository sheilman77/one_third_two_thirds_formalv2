import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R05023
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,3,31,23,15,383],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10040002685460,[],[[35786666666670000,7,6,7],[333333333333300000,4,7,8],[18217019414660000000,1,9],[1270298327080000000000,5,8,9],[40002685460000000,1,0],[40002685460000000,1,1],[40002685460000000,1,2],[40002685460000000,1,3],[40002685460000000,1,4],[40002685460000000,1,5],[40002685460000000,1,6],[40002685460000000,1,7],[40002685460000000,1,8]]⟩
def wire : List Int := ((([10,2,-18434943303334,38,0,0,0,1857704358378,0,0,1,1,0,1853704089832,0,1,0,4000268546,2,1,1,1853704089832,0,1,0,4000268546,3,2,1,1849703821286,0,2,2,8000537092,1,8000537092,5,2,1,1849703821286,0,1,1,8000537092,7,3,1,1845703552740] ++ [0,2,5,12000805638,3,12000805638,9,2,1,1849703821286,0,1,1,8000537092,11,3,1,1845703552740,0,2,9,12000805638,3,12000805638,13,3,1,1845703552740,0,2,9,12000805638,5,12000805638,15,4,1,3354668277941,0,3,13,-6035858900804,11,-6035858900804,7,-6035858900804,23,4]) ++ ([1,2973847550861,0,1,7,-4512575992484,31,5,1,4482812276062,0,2,23,-7544823626005,15,-5640719990605,35,3,1,1845703552740,0,1,3,12000805638,39,4,1,1841703284194,0,2,35,16001074184,7,16001074184,43,4,1,1841703284194,0,2,35,16001074184,11,16001074184,47,5,1,3350668009395] ++ [0,3,43,-7544823626005,39,-7544823626005,15,20001342730,55,5,1,2969847282315,0,2,39,-5640719990605,23,20001342730,63,6,1,4478812007516,0,3,55,-9053788351206,47,-6768863988726,31,24001611276,95,6,1,10667740849,0,1,31,26832867211278,127,7,1,6667472303,0,2,95,28001879822,63,31305011746491])) ++ (([151,5,1,2972513948983,0,1,23,6668009390,159,6,1,4481478674184,0,2,151,-9053788351206,31,8001611268,183,6,1,2968513680437,0,2,151,24001611276,55,8001611268,191,7,1,4477478405638,0,3,183,-10562753076407,159,28001879822,63,9335213146,223,7,1,9334138971,0,2,159,31305011746491] ++ [95,9335213146,255,8,1,5333870425,0,3,223,32002148368,191,35777156281704,127,10668815024,271,5,1,3900738021902,0,1,15,-2730348719805,287,6,1,5028882020023,0,2,271,-6768863988726,31,-3276418463766,303,6,1,3896737753356,0,2,271,24001611276,47,-3276418463766,319,7,1,5024881751477,0,3]) ++ ([303,-7897007986847,287,28001879822,63,-3822488207727,351,7,1,556737484810,0,2,287,31305011746491,95,-3822488207727,383,8,1,552737216264,0,3,351,32002148368,319,35777156281704,127,-4368557951688,415,7,1,5027548418145,0,2,287,9335213146,159,-3822488207727,447,8,1,5023548149599,0,3,415,32002148368,319,10668815024] ++ [191,-4368557951688,479,8,1,555403882932,0,3,415,35777156281704,351,10668815024,223,-4368557951688,511,9,1,551403614386,0,4,479,36002416914,447,40249300816917,383,12002416902,255,-4914627695649,895,9,1,1333601878,0,1,383,4962632529474,1023,10,1,0,0,2,895,13336018780,511,5514036143860])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,151,159,183,191,223,255,271,287,303,319,351,383,415,447,479,511,895,1023],38,1023,-18434943303334,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1857704358378,0,15434881680453,[],[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,151,159,183,191,223,255,271,287,303,319,351,383,415,447,479,511,895,1023]⟩] [⟨1,1853704089832,0,15430881411907,[(0, 4000268546)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,151,159,183,191,223,255,271,287,303,319,351,383,415,447,479,511,895,1023]⟩]) (HAppend.hAppend [⟨2,1853704089832,0,15430881411907,[(0, 4000268546)],[2,3,7,11,15,23,31,35,39,43,47,55,63,95,127,151,159,183,191,223,255,271,287,303,319,351,383,415,447,479,511,895,1023]⟩] [⟨3,1849703821286,0,15422880874815,[(2, 8000537092),(1, 8000537092)],[3,7,11,15,23,31,35,39,43,47,55,63,95,127,151,159,183,191,223,255,271,287,303,319,351,383,415,447,479,511,895,1023]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,1849703821286,0,15422880874815,[(1, 8000537092)],[5,7,13,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255,271,287,303,319,351,383,415,447,479,511,895,1023]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,1845703552740,0,15410880069177,[(5, 12000805638),(3, 12000805638)],[7,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255,271,287,303,319,351,383,415,447,479,511,895,1023]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,1849703821286,0,15803701601895,[(1, 8000537092)],[9,11,13,15,31,43,47,63,95,127,159,191,223,255,271,287,303,319,351,383,415,447,479,511,895,1023]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,1845703552740,0,15791700796257,[(9, 12000805638),(3, 12000805638)],[11,15,31,43,47,63,95,127,159,191,223,255,271,287,303,319,351,383,415,447,479,511,895,1023]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨8,1845703552740,0,15791700796257,[(9, 12000805638),(5, 12000805638)],[13,15,31,47,63,95,127,159,191,223,255,271,287,303,319,351,383,415,447,479,511,895,1023]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨9,3354668277941,0,21827559697061,[(13, -6035858900804),(11, -6035858900804),(7, -6035858900804)],[15,31,47,63,95,127,159,191,223,255,271,287,303,319,351,383,415,447,479,511,895,1023]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,2973847550861,0,19923456061661,[(7, -4512575992484)],[23,31,55,63,95,127,151,159,183,191,223,255,287,319,351,383,415,447,479,511,895,1023]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,4482812276062,0,27468279687666,[(23, -7544823626005),(15, -5640719990605)],[31,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511,895,1023]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,1845703552740,0,17233915075430,[(3, 12000805638)],[35,39,43,47,55,63,127,183,191,255,303,319,383,447,511,895,1023]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,1841703284194,0,17217914001246,[(35, 16001074184),(7, 16001074184)],[39,47,55,63,127,183,191,255,303,319,383,447,511,895,1023]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨14,1841703284194,0,17598734728326,[(35, 16001074184),(11, 16001074184)],[43,47,63,127,191,255,303,319,383,447,511,895,1023]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,3350668009395,0,25143558354331,[(43, -7544823626005),(39, -7544823626005),(15, 20001342730)],[47,63,127,191,255,303,319,383,447,511,895,1023]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨16,2969847282315,0,22858633991851,[(39, -5640719990605),(23, 20001342730)],[55,63,127,183,191,255,319,383,447,511,895,1023]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,4478812007516,0,31912422343057,[(55, -9053788351206),(47, -6768863988726),(31, 24001611276)],[63,127,191,255,319,383,447,511,895,1023]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨18,10667740849,0,635412476388,[(31, 26832867211278)],[95,127,223,255,351,383,479,511,895,1023]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨19,6667472303,0,607410596566,[(95, 28001879822),(63, 31305011746491)],[127,255,383,511,895,1023]⟩])))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨20,2972513948983,0,22882633991864,[(23, 6668009390)],[151,159,183,191,223,255,415,447,479,511,1023]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨21,4481478674184,0,31936422343070,[(151, -9053788351206),(31, 8001611268)],[159,191,223,255,415,447,479,511,1023]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨22,2968513680437,0,25813811653508,[(151, 24001611276),(55, 8001611268)],[183,191,255,447,511,1023]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨23,4477478405638,0,36376564729915,[(183, -10562753076407),(159, 28001879822),(63, 9335213146)],[191,255,447,511,1023]⟩] (List.replicate 31 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨24,9334138971,0,631410596579,[(159, 31305011746491),(95, 9335213146)],[223,255,479,511,1023]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨25,5333870425,0,599408448211,[(223, 32002148368),(191, 35777156281704),(127, 10668815024)],[255,511,1023]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨26,3900738021902,0,29544118454387,[(15, -2730348719805)],[271,287,303,319,351,383,415,447,479,511,895,1023]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨27,5028882020023,0,36312982443113,[(271, -6768863988726),(31, -3276418463766)],[287,319,351,383,415,447,479,511,895,1023]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨28,3896737753356,0,32856116843111,[(271, 24001611276),(47, -3276418463766)],[303,319,383,447,511,895,1023]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨29,5024881751477,0,40753124829958,[(303, -7897007986847),(287, 28001879822),(63, -3822488207727)],[319,383,447,511,895,1023]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨30,556737484810,0,5007970696622,[(287, 31305011746491),(95, -3822488207727)],[351,383,479,511,895,1023]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨31,552737216264,0,4975968548254,[(351, 32002148368),(319, 35777156281704),(127, -4368557951688)],[383,511,895,1023]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨32,5027548418145,0,41327194842478,[(287, 9335213146),(159, -3822488207727)],[415,447,479,511,1023]⟩] (List.replicate 31 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨33,5023548149599,0,45763336960777,[(415, 32002148368),(319, 10668815024),(191, -4368557951688)],[447,511,1023]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨34,555403882932,0,5550038560774,[(415, 35777156281704),(351, 10668815024),(223, -4368557951688)],[479,511,1023]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨35,551403614386,0,5514036143860,[(479, 36002416914),(447, 40249300816917),(383, 12002416902),(255, -4914627695649)],[511,1023]⟩] (List.replicate 383 (default : Site))) (HAppend.hAppend [⟨36,1333601878,0,13336018780,[(383, 4962632529474)],[895,1023]⟩] (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨37,0,0,0,[(895, 13336018780),(511, 5514036143860)],[1023]⟩])))))))).toArray,[2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,151,159,183,191,223,255,271,287,303,319,351,383,415,447,479,511,895]⟩
def initial : Sparse.Cells := [(37, 720, 3409222978701180),(36, 160, 460184694002060),(35, 560, -140955718867280),(34, 88, -199637752893378),(33, 177, -6247358171279263),(32, 33, -1120980448924854),(31, 160, -333836510713780),(30, 30, -123909694488934),(29, 82, -2886760802127746),(28, 26, -731012750398762),(27, 19, -639713898111947),(26, 8, -217417194501336),(25, 135, 174136610944695),(24, 25, -26499882434342),(23, 62, -1970697240950119),(22, 11, -257503383369315),(21, 14, -427929084954503),(20, 3, -68750549025456),(19, 48, -48162111966844),(18, 11, -36943649275319),(17, 37, -1169811917989734),(16, 8, -188888852067831),(15, 18, -454812036439846),(14, 5, -91974703089370),(13, 5, -91974703089370),(12, 2, -36821883384116),(11, 11, -332105188599377),(10, 3, -68770553053626),(9, 8, -195574404742896),(8, 2, -36821883384116),(7, 3, -55232825076174),(6, 1, -18422942497696),(5, 3, -55232825076174),(4, 1, -18422942497696),(3, 2, -36845884995392),(2, 1, -18430943034788),(1, 1, -18430943034788),(0, 1, -18434943303334)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,19,[]⟩,⟨3,18,[]⟩,⟨5,18,[]⟩,⟨7,16,[]⟩,⟨9,17,[]⟩]
def batchB005 : List Choice := [⟨11,15,[]⟩,⟨13,15,[]⟩,⟨15,14,[]⟩,⟨23,14,[]⟩,⟨31,13,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩]
def batchB016 : List Choice := [⟨95,20,[]⟩,⟨127,3,[]⟩,⟨151,0,[]⟩,⟨159,0,[]⟩,⟨183,0,[]⟩,⟨191,0,[]⟩,⟨223,3,[]⟩,⟨255,0,[]⟩,⟨271,0,[]⟩,⟨287,0,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨415,0,[]⟩,⟨447,0,[]⟩,⟨479,0,[]⟩,⟨511,0,[]⟩,⟨895,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB005 batchB016))⟩
end NOTTKernel.R05023

namespace NOTTKernel.R05023
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R05023

namespace NOTTKernel.R05023
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R05023

namespace NOTTKernel.R05023
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R05023

namespace NOTTKernel.R05023
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05023

namespace NOTTKernel.R05023
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05023

namespace NOTTKernel.R05023
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB016 : batchB016.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05023

namespace NOTTKernel.R05023
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB005 passB016))
end NOTTKernel.R05023

namespace NOTTKernel.R05023
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,3,31,23,15,383],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R05023
