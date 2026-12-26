import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01153
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,23,31,191],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10042926941944,[],[[33704685597900000,3,3,4,3],[501580749754500000,4,6,7],[232357282323800000000,26,8,20,177],[47696602160000000,1,0],[47696602160000000,1,1],[47696602160000000,1,2],[47696602160000000,1,3],[47696602160000000,1,4],[47696602160000000,1,5],[47696602160000000,1,6],[47696602160000000,1,7],[47696602160000000,1,8]]⟩
def wire : List Int := (([9,4,-39300766904724,26,0,0,0,4690072588417,0,0,1,1,1,4716648285808,0,1,0,-26575697391,2,1,1,4685302928201,0,1,0,4769660216,3,2,1,4711878625592,0,2,2,-53151394782,1,9539320432,5,2,1,4711878625592,0,1,1,9539320432,7,3,1,4707108965376] ++ ([0,2,5,14308980648,3,14308980648,9,2,1,4343486412007,0,1,1,746323747602,11,3,1,4338716751791,0,2,9,14308980648,3,1119485621403,13,3,1,4338716751791,0,2,9,14308980648,5,1119485621403,15,4,1,4333947091575,0,3,13,19078640864,11,19078640864,7,1492647495204,23,4] ++ [1,5404536946961,0,1,7,-2789711926340,31,5,1,5396525858982,0,2,23,40055439895,15,-5312893837035,39,4,1,4702339305160,0,1,7,19078640864,47,5,1,4329177431359,0,2,39,1865809369005,15,23848301080,55,5,1,5399767286745,0,2,39,-3487139907925,23,23848301080,63,6,1,5391756198766])) ++ ([0,3,55,48066527874,47,-6375472604442,31,28617961296,87,5,1,18809003379,0,1,23,26928639717910,95,6,1,10797915400,0,2,87,48066527874,31,32314367661492,119,6,1,14039343163,0,2,87,28617961296,55,32314367661492,127,7,1,6028255184,0,3,119,56077615853,95,33387621512,63,37700095605074] ++ ([159,6,1,10042412910490,0,1,31,-27875322309048,191,7,1,10037643250274,0,2,159,33387621512,63,-32521209360556,223,7,1,4656684966908,0,2,159,37700095605074,95,-32521209360556,255,8,1,4651915306692,0,3,223,38157281728,191,43085823548656,127,-37167096412064,447,8,1,5385727943582,0,1,191,37215322453536] ++ [511,9,1,0,0,2,447,48471551492238,255,41867237760228])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,159,191,223,255,447,511],26,511,-39300766904724,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,4690072588417,0,28886450535202,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,159,191,223,255,447,511]⟩] (HAppend.hAppend [⟨1,4716648285808,0,28944371590200,[(0, -26575697391)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,159,191,223,255,447,511]⟩] [⟨2,4685302928201,0,28881680874986,[(0, 4769660216)],[2,3,7,11,15,23,31,39,47,55,63,87,95,119,127,159,191,223,255,447,511]⟩])) (HAppend.hAppend [⟨3,4711878625592,0,28934832269768,[(2, -53151394782),(1, 9539320432)],[3,7,11,15,23,31,39,47,55,63,87,95,119,127,159,191,223,255,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,4711878625592,0,28934832269768,[(1, 9539320432)],[5,7,13,15,23,31,39,47,55,63,87,95,119,127,159,191,223,255,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,4707108965376,0,28920523289120,[(5, 14308980648),(3, 14308980648)],[7,15,23,31,39,47,55,63,87,95,119,127,159,191,223,255,447,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨6,4343486412007,0,31768390415645,[(1, 746323747602)],[9,11,13,15,31,47,63,95,127,159,191,223,255,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,4338716751791,0,31754081434997,[(9, 14308980648),(3, 1119485621403)],[11,15,31,47,63,95,127,159,191,223,255,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,4338716751791,0,31754081434997,[(9, 14308980648),(5, 1119485621403)],[13,15,31,47,63,95,127,159,191,223,255,447,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,4333947091575,0,31735002794133,[(13, 19078640864),(11, 19078640864),(7, 1492647495204)],[15,31,47,63,95,127,159,191,223,255,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,5404536946961,0,31710235215460,[(7, -2789711926340)],[23,31,55,63,87,95,119,127,159,191,223,255,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨11,5396525858982,0,37047896631168,[(23, 40055439895),(15, -5312893837035)],[31,63,95,127,159,191,223,255,447,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨12,4702339305160,0,33583446717584,[(7, 19078640864)],[39,47,55,63,119,127,191,255,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,4329177431359,0,36024764348796,[(39, 1865809369005),(15, 23848301080)],[47,63,127,191,255,447,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨14,5399767286745,0,37070586625509,[(39, -3487139907925),(23, 23848301080)],[55,63,119,127,191,255,447,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨15,5391756198766,0,42400236953238,[(55, 48066527874),(47, -6375472604442),(31, 28617961296)],[63,127,191,255,447,511]⟩] (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨16,18809003379,0,4781595497550,[(23, 26928639717910)],[87,95,119,127,223,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,10797915400,0,4733528969676,[(87, 48066527874),(31, 32314367661492)],[95,127,223,255,511]⟩] (List.replicate 23 (default : Site)))) (HAppend.hAppend [⟨18,14039343163,0,4756218964017,[(87, 28617961296),(55, 32314367661492)],[119,127,255,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨19,6028255184,0,4700141348164,[(119, 56077615853),(95, 33387621512),(63, 37700095605074)],[127,255,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨20,10042412910490,0,79605490647030,[(31, -27875322309048)],[159,191,223,255,447,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨21,10037643250274,0,84953061308884,[(159, 33387621512),(63, -32521209360556)],[191,255,447,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨22,4656684966908,0,41905395041956,[(159, 37700095605074),(95, -32521209360556)],[223,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨23,4651915306692,0,41867237760228,[(223, 38157281728),(191, 43085823548656),(127, -37167096412064)],[255,511]⟩] (List.replicate 191 (default : Site)))) (HAppend.hAppend [⟨24,5385727943582,0,48471551492238,[(191, 37215322453536)],[447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨25,0,0,0,[(447, 48471551492238),(255, 41867237760228)],[511]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,159,191,223,255,447]⟩
def initial : Sparse.Cells := [(25, 154, 717367294189147),(24, 39, -1454438907702299),(23, 115, -4533316648732056),(22, 25, -984791543964034),(21, 39, -2905836483390203),(20, 11, -780450704472812),(19, 51, -428467754803339),(18, 9, -106138416231549),(17, 14, -163744960099252),(16, 3, -45525044886002),(15, 28, -1215159180658455),(14, 6, -254585431198387),(13, 11, -417224588479422),(12, 3, -117884592338120),(11, 11, -473822159073284),(10, 3, -126310964039732),(9, 8, -305128210656957),(8, 2, -76765027534145),(7, 3, -114994690552032),(6, 1, -38581018854513),(5, 3, -117941828260712),(4, 1, -39317803281683),(3, 2, -78666951920973),(2, 1, -39295997244508),(1, 1, -39327342602115),(0, 1, -39300766904724)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,94,[]⟩]
def batchB001 : List Choice := [⟨2,78,[]⟩]
def batchB002 : List Choice := [⟨3,59,[]⟩]
def batchB003 : List Choice := [⟨5,59,[]⟩]
def batchB004 : List Choice := [⟨7,42,[]⟩,⟨9,11,[]⟩,⟨11,9,[]⟩,⟨13,9,[]⟩,⟨15,8,[]⟩]
def batchB009 : List Choice := [⟨23,24,[]⟩,⟨31,6,[]⟩,⟨39,8,[]⟩,⟨47,3,[]⟩,⟨55,6,[]⟩,⟨63,2,[]⟩,⟨87,20,[]⟩,⟨95,4,[]⟩,⟨119,4,[]⟩,⟨127,1,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB002)) (HAppend.hAppend batchB003 (HAppend.hAppend batchB004 batchB009)))⟩
end NOTTKernel.R01153

namespace NOTTKernel.R01153
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01153

namespace NOTTKernel.R01153
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01153

namespace NOTTKernel.R01153
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01153

namespace NOTTKernel.R01153
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01153

namespace NOTTKernel.R01153
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01153

namespace NOTTKernel.R01153
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01153

namespace NOTTKernel.R01153
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01153

namespace NOTTKernel.R01153
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01153

namespace NOTTKernel.R01153
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB009 : batchB009.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01153

namespace NOTTKernel.R01153
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 (Sparse.both passB001 passB002)) (Sparse.both passB003 (Sparse.both passB004 passB009)))
end NOTTKernel.R01153

namespace NOTTKernel.R01153
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,23,31,191],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01153
