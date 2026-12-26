import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R08132
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,5,11,15,159],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10016285748842,[],[[15601329844840000,7,4,5],[202808973127600000,4,5,6],[332819999182000000,4,6,7],[20298992589250000000,1,8],[1055487561145000000000,5,7,8],[18095276490000000,1,0],[18095276490000000,1,1],[18095276490000000,1,2],[18095276490000000,1,3],[18095276490000000,1,4],[18095276490000000,1,5],[18095276490000000,1,6],[18095276490000000,1,7]]⟩
def wire : List Int := ((([9,7,-18511767611572,34,0,0,0,2044375480113,0,0,1,1,0,2042565952464,0,1,0,1809527649,2,1,0,2042565952464,0,1,0,1809527649,3,2,1,2040756424815,0,2,2,3619055298,1,3619055298,5,2,1,2576172410546,0,1,1,-1067212916164,7,3,1,2574362882897] ++ [0,2,5,5428582947,3,-1600819374246,11,3,1,2428884789008,0,1,3,-1164385092579,15,4,1,4260271767640,0,2,11,-7325547914528,7,-6743635538972,21,3,1,626458845120,0,1,5,5849140696278,23,4,1,624649317471,0,2,21,7238110596,7,7798854261704,31,5,1,2310558202214,0,2]) ++ ([23,-8429544423715,15,9748567827130,37,3,1,1958761203669,0,1,5,1852233620631,39,4,1,1956951676020,0,2,37,7238110596,7,2469644827508,47,5,1,3642860560763,0,2,39,-8429544423715,15,3087056034385,53,4,1,9047638243,0,2,37,7798854261704,21,2469644827508,55,5,1,7238110594,0,3] ++ [53,9047638245,39,9748567827130,23,3087056034385,63,6,1,1693146995337,0,3,55,-10115453308458,47,11698281392556,31,3704467241262,75,4,1,737027108974,0,1,11,6767430720136,79,5,1,2568414087606,0,2,75,-9156934893160,15,8459288400170,95,6,1,618700522180,0,2,79,11698281392556,31,10151146080204,111,6])) ++ (([1,1951002880729,0,2,79,3704467241262,47,10151146080204,127,7,1,1289315303,0,3,111,13647994957982,95,4321878448139,63,11843003760238,143,5,1,5233394150117,0,1,15,-4865611912385,159,6,1,3283680584691,0,2,143,11698281392556,31,-5838734294862,175,6,1,4615982943240,0,2,143,3704467241262,47,-5838734294862] ++ [191,7,1,2666269377814,0,3,175,13647994957982,159,4321878448139,63,-6811856677339,207,6,1,3541536470083,0,2,143,10151146080204,79,-5838734294862,223,7,1,1591822904657,0,3,207,13647994957982,159,11843003760238,95,-6811856677339,239,7,1,2924125263206,0,3,207,4321878448139,175,11843003760238,111,-6811856677339,255,8]) ++ ([1,974411697780,0,4,239,15597708523408,223,4939289655016,191,13534861440272,127,-7784979059816,415,7,1,2309268886911,0,1,159,6820881884460,447,8,1,1691857680034,0,2,415,4939289655016,191,7795293582240,479,8,1,617411206877,0,2,415,13534861440272,223,7795293582240,511,9,1,0,0,3,479,5556700861893] ++ [447,15226719120306,255,8769705280020])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,75,79,95,111,127,143,159,175,191,207,223,239,255,415,447,479,511],34,511,-18511767611572,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2044375480113,0,9974706445500,[],[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,75,79,95,111,127,143,159,175,191,207,223,239,255,415,447,479,511]⟩] [⟨1,2042565952464,0,9972896917851,[(0, 1809527649)],[1,3,5,7,11,15,21,23,31,37,39,47,53,55,63,75,79,95,111,127,143,159,175,191,207,223,239,255,415,447,479,511]⟩]) (HAppend.hAppend [⟨2,2042565952464,0,12000986649125,[(0, 1809527649)],[2,3,7,11,15,23,31,39,47,55,63,75,79,95,111,127,143,159,175,191,207,223,239,255,415,447,479,511]⟩] [⟨3,2040756424815,0,11997367593827,[(2, 3619055298),(1, 3619055298)],[3,7,11,15,23,31,39,47,55,63,75,79,95,111,127,143,159,175,191,207,223,239,255,415,447,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2576172410546,0,11040109834015,[(1, -1067212916164)],[5,7,15,21,23,31,37,39,47,53,55,63,79,95,111,127,143,159,175,191,207,223,239,255,415,447,479,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,2574362882897,0,13598186968073,[(5, 5428582947),(3, -1600819374246)],[7,15,23,31,39,47,55,63,79,95,111,127,143,159,175,191,207,223,239,255,415,447,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,2428884789008,0,14615381887875,[(3, -1164385092579)],[11,15,31,47,63,75,79,95,111,127,143,159,175,191,207,223,239,255,415,447,479,511]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,4260271767640,0,25206318575677,[(11, -7325547914528),(7, -6743635538972)],[15,31,47,63,79,95,111,127,143,159,175,191,207,223,239,255,415,447,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,626458845120,0,5190969137737,[(5, 5849140696278)],[21,23,31,53,55,63,95,127,159,191,223,255,415,447,479,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,624649317471,0,5799332706369,[(21, 7238110596),(7, 7798854261704)],[23,31,55,63,95,127,159,191,223,255,415,447,479,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,2310558202214,0,15457750748547,[(23, -8429544423715),(15, 9748567827130)],[31,63,95,127,159,191,223,255,415,447,479,511]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨11,1958761203669,0,10520178571933,[(5, 1852233620631)],[37,39,47,53,55,63,111,127,175,191,239,255,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨12,1956951676020,0,12460844499114,[(37, 7238110596),(7, 2469644827508)],[39,47,55,63,111,127,175,191,239,255,447,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,3642860560763,0,24526011372998,[(39, -8429544423715),(15, 3087056034385)],[47,63,111,127,175,191,239,255,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨14,9047638243,0,2721324310229,[(37, 7798854261704),(21, 2469644827508)],[53,55,63,127,191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨15,7238110594,0,2712276671984,[(53, 9047638245),(39, 9748567827130),(23, 3087056034385)],[55,63,127,191,255,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,1693146995337,0,12827729980442,[(55, -10115453308458),(47, 11698281392556),(31, 3704467241262)],[63,127,191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 11 (default : Site)) [⟨17,737027108974,0,7847951167739,[(11, 6767430720136)],[75,79,95,111,127,207,223,239,255,479,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨18,2568414087606,0,17004886060899,[(75, -9156934893160),(15, 8459288400170)],[79,95,111,127,207,223,239,255,479,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨19,618700522180,0,5306604668343,[(79, 11698281392556),(31, 10151146080204)],[95,127,223,255,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨20,1951002880729,0,14632721178186,[(79, 3704467241262),(47, 10151146080204)],[111,127,239,255,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨21,1289315303,0,984726220204,[(111, 13647994957982),(95, 4321878448139),(63, 11843003760238)],[127,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨22,5233394150117,0,36893279596927,[(15, -4865611912385)],[143,159,175,191,207,223,239,255,415,447,479,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨23,3283680584691,0,25194998204371,[(143, 11698281392556),(31, -5838734294862)],[159,191,223,255,415,447,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨24,4615982943240,0,35952561678274,[(143, 3704467241262),(47, -5838734294862)],[175,191,239,255,447,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨25,2666269377814,0,22304566720292,[(175, 13647994957982),(159, 4321878448139),(63, -6811856677339)],[191,255,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨26,3541536470083,0,26999989402115,[(143, 10151146080204),(79, -5838734294862)],[207,223,239,255,479,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨27,1591822904657,0,13351994444133,[(207, 13647994957982),(159, 11843003760238),(95, -6811856677339)],[223,255,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨28,2924125263206,0,24367413803428,[(207, 4321878448139),(175, 11843003760238),(111, -6811856677339)],[239,255,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨29,974411697780,0,8769705280020,[(239, 15597708523408),(223, 4939289655016),(191, 13534861440272),(127, -7784979059816)],[255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 159 (default : Site)) [⟨30,2309268886911,0,19091562302165,[(159, 6820881884460)],[415,447,479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨31,1691857680034,0,15226719120306,[(415, 4939289655016),(191, 7795293582240)],[447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨32,617411206877,0,5556700861893,[(415, 13534861440272),(223, 7795293582240)],[479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨33,0,0,0,[(479, 5556700861893),(447, 15226719120306),(255, 8769705280020)],[511]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,37,39,47,53,55,63,75,79,95,111,127,143,159,175,191,207,223,239,255,415,447,479]⟩
def initial : Sparse.Cells := [(33, 326, 553546545065440),(32, 56, -225975674994884),(31, 70, -839746961453776),(30, 14, -225997561883180),(29, 200, -1511717461177328),(28, 42, -831291860347156),(27, 42, -516868503729592),(26, 12, -284286503635069),(25, 56, -1119435895346260),(24, 14, -414751073364050),(23, 14, -321489908265620),(22, 5, -158337569473187),(21, 60, -197528622314400),(20, 16, -240929170531613),(19, 16, -131680377130595),(18, 7, -135833524498868),(17, 2, -25806586802136),(16, 28, -444041154436792),(15, 10, -90028990511704),(14, 2, -21184468594053),(13, 9, -222387231443415),(12, 4, -70094824009218),(11, 1, -17724937379456),(10, 9, -169095137101455),(9, 4, -50110288630983),(8, 1, -13728030303809),(7, 5, -134009509911262),(6, 2, -39341448242408),(5, 3, -59786059222882),(4, 1, -19577171000087),(3, 2, -37012678057250),(2, 1, -18509958083923),(1, 1, -18509958083923),(0, 1, -18511767611572)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,32,[]⟩]
def batchB001 : List Choice := [⟨5,79,[]⟩]
def batchB002 : List Choice := [⟨7,25,[]⟩,⟨11,6,[]⟩,⟨15,8,[]⟩]
def batchB005 : List Choice := [⟨21,72,[]⟩]
def batchB006 : List Choice := [⟨23,23,[]⟩,⟨31,6,[]⟩,⟨37,32,[]⟩,⟨39,11,[]⟩,⟨47,4,[]⟩]
def batchB011 : List Choice := [⟨53,22,[]⟩,⟨55,8,[]⟩,⟨63,2,[]⟩,⟨75,7,[]⟩,⟨79,6,[]⟩,⟨95,4,[]⟩,⟨111,2,[]⟩,⟨127,1,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨207,0,[]⟩,⟨223,0,[]⟩,⟨239,0,[]⟩,⟨255,0,[]⟩,⟨415,0,[]⟩,⟨447,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB002)) (HAppend.hAppend batchB005 (HAppend.hAppend batchB006 batchB011)))⟩
end NOTTKernel.R08132

namespace NOTTKernel.R08132
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R08132

namespace NOTTKernel.R08132
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R08132

namespace NOTTKernel.R08132
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R08132

namespace NOTTKernel.R08132
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08132

namespace NOTTKernel.R08132
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08132

namespace NOTTKernel.R08132
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08132

namespace NOTTKernel.R08132
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08132

namespace NOTTKernel.R08132
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB006 : batchB006.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08132

namespace NOTTKernel.R08132
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB011 : batchB011.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08132

namespace NOTTKernel.R08132
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 (Sparse.both passB001 passB002)) (Sparse.both passB005 (Sparse.both passB006 passB011)))
end NOTTKernel.R08132

namespace NOTTKernel.R08132
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,5,11,15,159],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R08132
