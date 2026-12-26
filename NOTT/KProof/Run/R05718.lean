import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R05718
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,11,23,183],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10010173163492,[],[[47523845766900000,4,5,6],[111696187924800000,4,6,7],[2360638287005000000000,5,7,8],[3686523089074000,12,4,7],[2360638287005000000,27,9418],[11303514990000000,1,0],[11303514990000000,1,1],[11303514990000000,1,2],[11303514990000000,1,3],[11303514990000000,1,4],[11303514990000000,1,5],[11303514990000000,1,6],[11303514990000000,1,7],[11303514990000000,1,8]]⟩
def wire : List Int := (([9,6,-13363770483011,30,0,0,0,2370811450493,-14163829722030,0,1,1,0,2369681098994,-14163829722030,1,0,1130351499,2,1,1,2369681098994,0,1,0,1130351499,3,2,1,2368550747495,0,2,2,2260702998,1,2260702998,5,2,1,2368550747495,-14163829722030,1,1,2260702998,7,3,1,2402017755715] ++ ([0,2,5,-100401024660,3,-100401024660,9,2,1,2368550747495,-14163829722030,1,1,2260702998,11,3,1,2483332580524,0,2,9,-344345499087,3,-344345499087,13,3,1,2367420395996,-14163829722030,2,9,3391054497,5,3391054497,15,4,1,2516799588744,0,3,13,-597516770992,11,-133868032880,7,-459127332116,23,4] ++ [1,1156317426957,0,1,7,4982801315032,31,5,1,1271099259986,0,2,23,-573909165145,15,6228501643790,39,4,1,1891051586829,0,1,7,2043864675544,47,5,1,2005833419858,0,2,39,-573909165145,15,2554830844430,55,5,1,645351258071,0,2,39,6228501643790,23,2554830844430,63,6,1,760133091100])) ++ (([0,3,55,-688690998174,47,7474201972548,31,3065797013316,75,4,1,1724566622919,0,1,11,3035063830420,79,5,1,1758033631139,0,2,75,-167335041100,15,3793829788025,95,6,1,512333302381,0,2,79,7474201972548,31,4552595745630,111,6,1,1247067462253,0,2,79,3065797013316,47,4552595745630,127,7] ++ [1,1367133495,0,3,111,8719902301306,95,3576763182202,63,5311361703235,151,5,1,1156080644961,0,1,23,1183909980,159,6,1,1270862477990,0,2,151,-688690998174,31,1420691976,183,6,1,645114476075,0,2,151,3065797013316,55,1420691976,191,7,1,759896309104,0,3,183,-803472831203,159,3576763182202]) ++ ([63,1657473972,223,7,1,512096520385,0,2,159,5311361703235,95,1657473972,255,8,1,1130351499,0,3,223,4087729351088,191,6070127660840,127,1894255968,439,7,1,643984124576,0,1,183,7912460493,447,8,1,758765957605,0,2,439,-918254664232,191,9042811992,511,9,1,0,0,2] ++ [447,6828893618445,255,10173163491])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,75,79,95,111,127,151,159,183,191,223,255,439,447,511],30,511,-13363770483011,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2370811450493,-14163829722030,12075360313819,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,75,79,95,111,127,151,159,183,191,223,255,439,447,511]⟩] (HAppend.hAppend [⟨1,2369681098994,-14163829722030,12074229962320,[(0, 1130351499)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,75,79,95,111,127,151,159,183,191,223,255,439,447,511]⟩] [⟨2,2369681098994,0,12074229962320,[(0, 1130351499)],[2,3,7,11,15,23,31,39,47,55,63,75,79,95,111,127,151,159,183,191,223,255,439,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,2368550747495,0,12071969259322,[(2, 2260702998),(1, 2260702998)],[3,7,11,15,23,31,39,47,55,63,75,79,95,111,127,151,159,183,191,223,255,439,447,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,2368550747495,-14163829722030,12071969259322,[(1, 2260702998)],[5,7,13,15,23,31,39,47,55,63,79,95,111,127,151,159,183,191,223,255,439,447,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,2402017755715,0,12172370283982,[(5, -100401024660),(3, -100401024660)],[7,15,23,31,39,47,55,63,79,95,111,127,151,159,183,191,223,255,439,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,2368550747495,-14163829722030,13586415864442,[(1, 2260702998)],[9,11,13,15,31,47,63,75,79,95,111,127,159,191,223,255,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,2483332580524,0,13930761363529,[(9, -344345499087),(3, -344345499087)],[11,15,31,47,63,75,79,95,111,127,159,191,223,255,447,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,2367420395996,-14163829722030,13772411220089,[(9, 3391054497),(5, 3391054497)],[13,15,31,47,63,79,95,111,127,159,191,223,255,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,2516799588744,0,14369927991081,[(13, -597516770992),(11, -133868032880),(7, -459127332116)],[15,31,47,63,79,95,111,127,159,191,223,255,447,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,1156317426957,0,7189568968950,[(7, 4982801315032)],[23,31,55,63,95,127,151,159,183,191,223,255,439,447,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨11,1271099259986,0,8141426347291,[(23, -573909165145),(15, 6228501643790)],[31,63,95,127,159,191,223,255,447,511]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨12,1891051586829,0,10863239768310,[(7, 2043864675544)],[39,47,55,63,111,127,183,191,255,439,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,2005833419858,0,12797631095242,[(39, -573909165145),(15, 2554830844430)],[47,63,111,127,191,255,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,645351258071,0,4634738124520,[(39, 6228501643790),(23, 2554830844430)],[55,63,127,183,191,255,439,447,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,760133091100,0,5323429122694,[(55, -688690998174),(47, 7474201972548),(31, 3065797013316)],[63,127,191,255,447,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 11 (default : Site)) (HAppend.hAppend [⟨16,1724566622919,0,10895697533109,[(11, 3035063830420)],[75,79,95,111,127,223,255,511]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,1758033631139,0,11063032574209,[(75, -167335041100),(15, 3793829788025)],[79,95,111,127,223,255,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨18,512333302381,0,3588830601661,[(79, 7474201972548),(31, 4552595745630)],[95,127,223,255,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,1247067462253,0,8731969720765,[(79, 3065797013316),(47, 4552595745630)],[111,127,255,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨20,1367133495,0,12067419459,[(111, 8719902301306),(95, 3576763182202),(63, 5311361703235)],[127,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨21,1156080644961,0,8342625006444,[(23, 1183909980)],[151,159,183,191,223,255,439,447,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨22,1270862477990,0,9409264217814,[(151, -688690998174),(31, 1420691976)],[159,191,223,255,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 23 (default : Site)) (HAppend.hAppend [⟨23,645114476075,0,5276827993128,[(151, 3065797013316),(55, 1420691976)],[183,191,255,439,447,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨24,759896309104,0,6080300824331,[(183, -803472831203),(159, 3576763182202),(63, 1657473972)],[191,255,447,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨25,512096520385,0,4097902514579,[(159, 5311361703235),(95, 1657473972)],[223,255,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨26,1130351499,0,10173163491,[(223, 4087729351088),(191, 6070127660840),(127, 1894255968)],[255,511]⟩] (HAppend.hAppend (List.replicate 183 (default : Site)) [⟨27,643984124576,0,5910638954213,[(183, 7912460493)],[439,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨28,758765957605,0,6828893618445,[(439, -918254664232),(191, 9042811992)],[447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨29,0,0,0,[(447, 6828893618445),(255, 10173163491)],[511]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,39,47,55,63,75,79,95,111,127,151,159,183,191,223,255,439,447]⟩
def initial : Sparse.Cells := [(29, 219, 237596486463420),(28, 60, -316710718299946),(27, 9, -49487945630901),(26, 159, 142956054661597),(25, 36, -111159719106358),(24, 51, -259419664102549),(23, 9, -49559157775338),(22, 14, -115992995354144),(21, 3, -25430385684486),(20, 72, 56664284098800),(19, 22, -156260882889784),(18, 22, -69562252024888),(17, 11, -113344862637974),(16, 3, -32008983291543),(15, 28, -136757349314284),(14, 6, -33334687282656),(13, 11, -126718340600216),(12, 3, -34250747332890),(11, 11, -88512164286872),(10, 3, -25433937414426),(9, 8, -111184512527331),(8, 2, -55041636192094),(7, 3, -41114174782803),(6, 1, -27524209150544),(5, 3, -40382341359522),(4, 1, -27524209150544),(3, 2, -26720758857028),(2, 1, -13362640131512),(1, 1, -27526469853542),(0, 1, -27527600205041)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,13,[]⟩,⟨7,0,[]⟩,⟨9,6,[]⟩,⟨11,0,[]⟩,⟨13,1,[]⟩,⟨15,0,[]⟩,⟨23,2,[]⟩,⟨31,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,1,[]⟩,⟨63,0,[]⟩,⟨75,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨151,0,[]⟩,⟨159,0,[]⟩,⟨183,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨439,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R05718

namespace NOTTKernel.R05718
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R05718

namespace NOTTKernel.R05718
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R05718

namespace NOTTKernel.R05718
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R05718

namespace NOTTKernel.R05718
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05718

namespace NOTTKernel.R05718
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R05718

namespace NOTTKernel.R05718
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,11,23,183],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R05718
