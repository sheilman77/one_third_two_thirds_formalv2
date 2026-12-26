import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00776
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,5,5,13],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10004924472658,[],[[446459939942200000,0,1,2],[209650267094000000,0,4,5],[281299498864800000,0,5,6],[386710661350000,7,4,5],[3602334991600000,4,5,6],[27560426246950000000,25,6,20,157],[7034960940000000,1,0],[7034960940000000,1,1],[7034960940000000,1,2],[7034960940000000,1,3],[7034960940000000,1,4],[7034960940000000,1,5],[7034960940000000,1,6]]⟩
def wire : List Int := (([7,4,-7454625546350,30,0,0,0,556132997594,0,0,1,1,1,555429501500,0,1,0,703496094,2,1,1,555429501500,0,1,0,703496094,3,2,1,554726005406,0,2,2,1406992188,1,1406992188,5,2,1,566960198768,0,1,1,4441538004886,7,3,1,566256702674] ++ ([0,2,5,2110488282,3,-34592091804,9,2,1,554726005406,0,1,1,1406992188,11,3,1,554022509312,0,2,9,2110488282,3,2110488282,13,3,1,568879202548,0,2,9,4422139807996,5,-5757011340,15,4,1,568175706454,0,3,13,2813984376,11,-56612788568,7,-7676015120,21,3] ++ [1,517973943052,0,1,5,146958767148,23,4,1,517270446958,0,2,21,2813984376,7,195945022864,29,4,1,519892946832,0,2,21,-7676015120,13,195945022864,31,5,1,519189450738,0,3,29,3517480470,23,-9595018900,15,244931278580,37,3,1,566281919020,0,1,5,2098537510184,39,4])) ++ (([1,565578422926,0,2,37,2813984376,7,2099215789932,45,4,1,568200922800,0,2,37,-7676015120,13,2099215789932,47,5,1,567497426706,0,3,45,3517480470,39,-9595018900,15,2099894069680,53,4,1,517295663304,0,2,37,195945022864,21,2713118992,55,5,1,516592167210,0,3,53,3517480470] ++ [39,244931278580,23,3391398740,61,5,1,519214667084,0,3,53,-9595018900,45,244931278580,29,3391398740,63,6,1,518511170990,0,4,61,4220976564,55,-11514022680,47,293917534296,31,4069678488,77,4,1,50368031558,0,1,13,4887039672608,79,5,1,49664535464,0,2,77,3517480470,15,5405550843598]) ++ ([93,5,1,1381775842,0,2,77,244931278580,29,5405550843598,95,6,1,678279748,0,3,93,4220976564,79,293917534296,31,5924062014588,109,5,1,49689751810,0,2,77,2099894069680,45,2592555854950,111,6,1,48986255716,0,3,109,4220976564,79,2100572349428,47,3111067025940,125,6,1,703496094] ++ [0,3,109,293917534296,93,4069678488,61,3111067025940,127,7,1,0,0,4,125,4924472658,111,342903790012,95,4747958236,63,3629578196930])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,21,23,29,31,37,39,45,47,53,55,61,63,77,79,93,95,109,111,125,127],30,127,-7454625546350,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,556132997594,0,3784918992332,[],[0,1,2,3,5,7,9,11,13,15,21,23,29,31,37,39,45,47,53,55,61,63,77,79,93,95,109,111,125,127]⟩] (HAppend.hAppend [⟨1,555429501500,0,3784215496238,[(0, 703496094)],[1,3,5,7,9,11,13,15,21,23,29,31,37,39,45,47,53,55,61,63,77,79,93,95,109,111,125,127]⟩] [⟨2,555429501500,0,3784215496238,[(0, 703496094)],[2,3,7,11,15,23,31,39,47,55,63,79,95,111,127]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,554726005406,0,3782808504050,[(2, 1406992188),(1, 1406992188)],[3,7,11,15,23,31,39,47,55,63,79,95,111,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,566960198768,0,3256068365838,[(1, 4441538004886)],[5,7,13,15,21,23,29,31,37,39,45,47,53,55,61,63,77,79,93,95,109,111,125,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,566256702674,0,3817400595854,[(5, 2110488282),(3, -34592091804)],[7,15,23,31,39,47,55,63,79,95,111,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,554726005406,0,3824076853712,[(1, 1406992188)],[9,11,13,15,29,31,45,47,61,63,77,79,93,95,109,111,125,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,554022509312,0,3821966365430,[(9, 2110488282),(3, 2110488282)],[11,15,31,47,63,79,95,111,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,568879202548,0,3315327920202,[(9, 4422139807996),(5, -5757011340)],[13,15,29,31,45,47,61,63,77,79,93,95,109,111,125,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,568175706454,0,3878579153998,[(13, 2813984376),(11, -56612788568),(7, -7676015120)],[15,31,47,63,79,95,111,127]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,517973943052,0,3109109598690,[(5, 146958767148)],[21,23,29,31,53,55,61,63,93,95,125,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨11,517270446958,0,3621455572990,[(21, 2813984376),(7, 195945022864)],[23,31,55,63,95,127]⟩] (List.replicate 5 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨12,519892946832,0,3119382897338,[(21, -7676015120),(13, 195945022864)],[29,31,61,63,93,95,125,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨13,519189450738,0,3633647875418,[(29, 3517480470),(23, -9595018900),(15, 244931278580)],[31,63,95,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨14,566281919020,0,2883721846784,[(5, 2098537510184)],[37,39,45,47,53,55,61,63,109,111,125,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨15,565578422926,0,3444375797052,[(37, 2813984376),(7, 2099215789932)],[39,47,55,63,111,127]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨16,568200922800,0,2891397861904,[(37, -7676015120),(13, 2099215789932)],[45,47,61,63,109,111,125,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,567497426706,0,3453970815952,[(45, 3517480470),(39, -9595018900),(15, 2099894069680)],[47,63,111,127]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨18,517295663304,0,3106396479698,[(37, 195945022864),(21, 2713118992)],[53,55,61,63,125,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,516592167210,0,3618064174250,[(53, 3517480470),(39, 244931278580),(23, 3391398740)],[55,63,127]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨20,519214667084,0,3115991498598,[(53, -9595018900),(45, 244931278580),(29, 3391398740)],[61,63,125,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨21,518511170990,0,3629578196930,[(61, 4220976564),(55, -11514022680),(47, 293917534296),(31, 4069678488)],[63,127]⟩]) (HAppend.hAppend (List.replicate 13 (default : Site)) [⟨22,50368031558,0,253900213380,[(13, 4887039672608)],[77,79,93,95,109,111,125,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨23,49664535464,0,298665492532,[(77, 3517480470),(15, 5405550843598)],[79,95,111,127]⟩] (List.replicate 13 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨24,1381775842,0,8968934800,[(77, 244931278580),(29, 5405550843598)],[93,95,125,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨25,678279748,0,4747958236,[(93, 4220976564),(79, 293917534296),(31, 5924062014588)],[95,127]⟩] (List.replicate 13 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨26,49689751810,0,298842006954,[(77, 2099894069680),(45, 2592555854950)],[109,111,125,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨27,48986255716,0,342903790012,[(109, 4220976564),(79, 2100572349428),(47, 3111067025940)],[111,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 13 (default : Site)) [⟨28,703496094,0,4924472658,[(109, 293917534296),(93, 4069678488),(61, 3111067025940)],[125,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨29,0,0,0,[(125, 4924472658),(111, 342903790012),(95, 4747958236),(63, 3629578196930)],[127]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,21,23,29,31,37,39,45,47,53,55,61,63,77,79,93,95,109,111,125]⟩
def initial : Sparse.Cells := [(29, 126, 124550879340080),(28, 18, 37056063799840),(27, 30, 35860181957390),(26, 5, 12931411465420),(25, 30, 30700284092150),(24, 5, 11902350571992),(23, 10, 405548432874),(22, 2, 3725563038434),(21, 48, -163803596917224),(20, 8, -14156170509012),(19, 10, -35437425121264),(18, 2, -3580613671552),(17, 15, -45169611707104),(16, 3, -2771607277224),(15, 4, -12597873037846),(14, 1, -913846535186),(13, 15, -73428825357316),(12, 3, -8529727554396),(11, 4, -20259264082086),(10, 1, -2865425278222),(9, 8, -46571456315284),(8, 2, -6048516306782),(7, 3, -22351213709358),(6, 1, -7452515058068),(5, 3, -17984487856832),(4, 1, -3012384045370),(3, 2, -14905030116136),(2, 1, -7453922050256),(1, 1, -7453922050256),(0, 1, -7454625546350)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,35,[]⟩]
def batchB001 : List Choice := [⟨2,78,[1,35,77]⟩]
def batchB002 : List Choice := [⟨3,26,[]⟩,⟨5,8,[]⟩,⟨7,8,[]⟩,⟨9,11,[]⟩,⟨11,8,[]⟩,⟨13,4,[]⟩,⟨15,2,[]⟩,⟨21,4,[]⟩,⟨23,2,[]⟩,⟨29,2,[]⟩,⟨31,1,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨45,0,[]⟩,⟨47,0,[]⟩,⟨53,0,[]⟩,⟨55,0,[]⟩,⟨61,0,[]⟩,⟨63,0,[]⟩,⟨77,0,[]⟩]
def batchB022 : List Choice := [⟨79,0,[]⟩,⟨93,0,[]⟩,⟨95,0,[]⟩,⟨109,0,[]⟩,⟨111,0,[]⟩,⟨125,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 batchB022))⟩
end NOTTKernel.R00776

namespace NOTTKernel.R00776
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00776

namespace NOTTKernel.R00776
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00776

namespace NOTTKernel.R00776
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00776

namespace NOTTKernel.R00776
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00776

namespace NOTTKernel.R00776
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00776

namespace NOTTKernel.R00776
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00776

namespace NOTTKernel.R00776
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB022 : batchB022.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00776

namespace NOTTKernel.R00776
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 passB022))
end NOTTKernel.R00776

namespace NOTTKernel.R00776
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,5,5,13],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00776
