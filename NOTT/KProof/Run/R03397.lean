import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R03397
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,5,7,2,87],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10076712853792,[],[[66864006497400000,4,4,5],[46656799675130000,7,5,6],[27962481018520000000,1,7],[1879020972385000000000,5,6,7],[95891067240000000,1,0],[95891067240000000,1,1],[95891067240000000,1,2],[95891067240000000,1,3],[95891067240000000,1,4],[95891067240000000,1,5],[95891067240000000,1,6]]⟩
def wire : List Int := (([8,2,-24718260125251,33,0,0,0,2863371848917,0,0,1,1,0,2853782742193,0,1,0,9589106724,2,1,1,5892458470504,0,1,0,-3029086621587,3,2,1,5882869363780,0,2,2,19178213448,1,-6058173243174,5,2,1,2892870632200,0,1,1,-78175780014,7,3,1,5970634250518] ++ ([0,2,5,-9233290854954,3,-263294660214,9,2,1,2844193635469,0,1,1,19178213448,11,3,1,5873280257056,0,2,9,-9087259864761,3,28767320172,13,3,1,2883281525476,0,2,9,-117263670021,5,28767320172,15,4,1,5961045143794,0,3,13,-12311054473272,11,-351059546952,7,38356426896,21,3] ++ [1,2165964463772,0,1,5,2180718505284,23,4,1,5243728082090,0,2,21,-12311054473272,7,2907624673712,29,4,1,2156375357048,0,2,21,38356426896,13,2907624673712,31,5,1,5234138975366,0,3,29,-15388818091590,23,47945533620,15,3634530842140,39,4,1,755673488600,0,1,7,20859843047672,47,5])) ++ (([1,746084381876,0,2,39,47945533620,15,26074803809590,55,5,1,28767320172,0,2,39,3634530842140,23,26074803809590,63,6,1,19178213448,0,3,55,57534640344,47,4361437010568,31,31289764571508,66,2,1,6790507386523,0,1,2,-1796097832038,67,3,1,6780918279799,0,2,66,28767320172,3,-2694146748057] ++ [71,4,1,6868683166537,0,2,67,-351059546952,7,-3592195664076,75,4,1,6771329173075,0,2,67,38356426896,11,-3592195664076,79,5,1,6859094059813,0,3,75,-438824433690,71,47945533620,15,-4490244580095,87,5,1,6141776998109,0,2,71,3634530842140,23,-4490244580095,95,6,1,6132187891385,0,3]) ++ ([87,57534640344,79,4361437010568,31,-5388293496114,103,5,1,1653722404619,0,2,71,26074803809590,39,-4490244580095,111,6,1,1644133297895,0,3,103,57534640344,79,31289764571508,47,-5388293496114,119,6,1,926816236191,0,3,103,4361437010568,87,31289764571508,55,-5388293496114,127,7,1,917227129467,0,4,119,67123747068] ++ [111,5088343178996,95,36504725333426,63,-6286342412133,215,6,1,5224549868642,0,1,87,5503362776802,223,7,1,5214960761918,0,2,215,67123747068,95,6420589906269,247,7,1,9589106724,0,2,215,36504725333426,119,6420589906269,255,8,1,0,0,3,247,76712853792,223,41719686095344,127,7337817035736])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,21,23,29,31,39,47,55,63,66,67,71,75,79,87,95,103,111,119,127,215,223,247,255],33,255,-24718260125251,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2863371848917,0,16301505625515,[],[0,1,2,3,5,7,9,11,13,15,21,23,29,31,39,47,55,63,66,67,71,75,79,87,95,103,111,119,127,215,223,247,255]⟩] (HAppend.hAppend [⟨1,2853782742193,0,16291916518791,[(0, 9589106724)],[1,3,5,7,9,11,13,15,21,23,29,31,39,47,55,63,67,71,75,79,87,95,103,111,119,127,215,223,247,255]⟩] [⟨2,5892458470504,0,25359266706993,[(0, -3029086621587)],[2,3,7,11,15,23,31,39,47,55,63,66,67,71,75,79,87,95,103,111,119,127,215,223,247,255]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,5882869363780,0,25340088493545,[(2, 19178213448),(1, -6058173243174)],[3,7,11,15,23,31,39,47,55,63,67,71,75,79,87,95,103,111,119,127,215,223,247,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,2892870632200,0,16370092298805,[(1, -78175780014)],[5,7,13,15,21,23,29,31,39,47,55,63,71,79,87,95,103,111,119,127,215,223,247,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨5,5970634250518,0,25603383153759,[(5, -9233290854954),(3, -263294660214)],[7,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,215,223,247,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨6,2844193635469,0,19059397300468,[(1, 19178213448)],[9,11,13,15,29,31,47,63,75,79,95,111,127,223,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨7,5873280257056,0,31136655896809,[(9, -9087259864761),(3, 28767320172)],[11,15,31,47,63,75,79,95,111,127,223,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨8,2883281525476,0,19176660970489,[(9, -117263670021),(5, 28767320172)],[13,15,29,31,47,63,79,95,111,127,223,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨9,5961045143794,0,31487715443761,[(13, -12311054473272),(11, -351059546952),(7, 38356426896)],[15,31,47,63,79,95,111,127,223,255]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨10,2165964463772,0,14872758600265,[(5, 2180718505284)],[21,23,29,31,55,63,87,95,119,127,215,223,247,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨11,5243728082090,0,27183813073537,[(21, -12311054473272),(7, 2907624673712)],[23,31,55,63,87,95,119,127,215,223,247,255]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨12,2156375357048,0,16952421103521,[(21, 38356426896),(13, 2907624673712)],[29,31,63,95,127,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨13,5234138975366,0,32341239195111,[(29, -15388818091590),(23, 47945533620),(15, 3634530842140)],[31,63,95,127,223,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,755673488600,0,4743540106087,[(7, 20859843047672)],[39,47,55,63,103,111,119,127,247,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,746084381876,0,5412911634171,[(39, 47945533620),(15, 26074803809590)],[47,63,111,127,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,28767320172,0,1109009263947,[(39, 3634530842140),(23, 26074803809590)],[55,63,119,127,247,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,19178213448,0,1051474623603,[(55, 57534640344),(47, 4361437010568),(31, 31289764571508)],[63,127,255]⟩] (List.replicate 2 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨18,6790507386523,0,36611251353439,[(2, -1796097832038)],[66,67,71,75,79,87,95,103,111,119,127,215,223,247,255]⟩] [⟨19,6780918279799,0,36582484033267,[(66, 28767320172),(3, -2694146748057)],[67,71,75,79,87,95,103,111,119,127,215,223,247,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨20,6868683166537,0,36933543580219,[(67, -351059546952),(7, -3592195664076)],[71,79,87,95,103,111,119,127,215,223,247,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨21,6771329173075,0,43277100352550,[(67, 38356426896),(11, -3592195664076)],[75,79,95,111,127,223,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨22,6859094059813,0,43715924786240,[(75, -438824433690),(71, 47945533620),(15, -4490244580095)],[79,95,111,127,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨23,6141776998109,0,37787067331569,[(71, 3634530842140),(23, -4490244580095)],[87,95,119,127,215,223,247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨24,6132187891385,0,43842542369162,[(87, 57534640344),(79, 4361437010568),(31, -5388293496114)],[95,127,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨25,1653722404619,0,10858739770629,[(71, 26074803809590),(39, -4490244580095)],[103,111,119,127,247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨26,1644133297895,0,12426160214732,[(103, 57534640344),(79, 31289764571508),(47, -5388293496114)],[111,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨27,926816236191,0,6497302760061,[(103, 4361437010568),(87, 31289764571508),(55, -5388293496114)],[119,127,247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨28,917227129467,0,7337817035736,[(119, 67123747068),(111, 5088343178996),(95, 36504725333426),(63, -6286342412133)],[127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 87 (default : Site)) [⟨29,5224549868642,0,36581438187218,[(87, 5503362776802)],[215,223,247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨30,5214960761918,0,41719686095344,[(215, 67123747068),(95, 6420589906269)],[223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨31,9589106724,0,76712853792,[(215, 36504725333426),(119, 6420589906269)],[247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨32,0,0,0,[(247, 76712853792),(223, 41719686095344),(127, 7337817035736)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,21,23,29,31,39,47,55,63,66,67,71,75,79,87,95,103,111,119,127,215,223,247]⟩
def initial : Sparse.Cells := [(32, 235, 1778793169480571),(31, 36, 153881019698385),(30, 55, -1431731899450783),(29, 10, -258625702965934),(28, 144, -297346001893447),(27, 26, -119475868232935),(26, 40, -294004180059953),(25, 9, -85753610460750),(24, 45, -1462703979737634),(23, 10, -313659330733954),(22, 20, -693191475933005),(21, 6, -196273732086036),(20, 6, -198269488952007),(19, 3, -93397983549909),(18, 1, -29543444578876),(17, 33, -61704258850314),(16, 7, -34495451375625),(15, 11, -82100968402200),(14, 3, -30462210625998),(13, 15, -462832857243765),(12, 3, -66317358472406),(11, 4, -119236048514407),(10, 1, -22606128293257),(9, 8, -260381024853782),(8, 2, -49564835953469),(7, 3, -92214230824587),(6, 1, -24689492805079),(5, 3, -93041739769014),(4, 1, -24786846798541),(3, 2, -58495012795091),(2, 1, -27747346746838),(1, 1, -24708671018527),(0, 1, -24718260125251)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,4,[]⟩,⟨3,5,[]⟩,⟨5,14,[]⟩,⟨7,10,[]⟩,⟨9,3,[]⟩,⟨11,0,[]⟩,⟨13,2,[]⟩,⟨15,0,[]⟩,⟨21,6,[]⟩,⟨23,4,[]⟩,⟨29,1,[]⟩,⟨31,0,[]⟩,⟨39,18,[]⟩,⟨47,4,[]⟩,⟨55,4,[]⟩,⟨63,1,[]⟩,⟨66,0,[]⟩,⟨67,0,[]⟩,⟨71,0,[]⟩,⟨75,0,[]⟩]
def batchB020 : List Choice := [⟨79,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩,⟨215,0,[]⟩,⟨223,0,[]⟩,⟨247,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB020)⟩
end NOTTKernel.R03397

namespace NOTTKernel.R03397
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R03397

namespace NOTTKernel.R03397
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R03397

namespace NOTTKernel.R03397
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R03397

namespace NOTTKernel.R03397
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03397

namespace NOTTKernel.R03397
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB020 : batchB020.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03397

namespace NOTTKernel.R03397
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB020)
end NOTTKernel.R03397

namespace NOTTKernel.R03397
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,5,7,2,87],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R03397
