import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01318
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,31,13],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10003271890082,[],[[400046483952300000,0,1,2],[394542496934300000,0,2,3],[99147155718100000,0,5,6],[4331862179730000,7,2,3],[1962661980060000,7,5,6],[21659310898650000000,25,6,20,157],[4674128690000000,1,0],[4674128690000000,1,1],[4674128690000000,1,2],[4674128690000000,1,3],[4674128690000000,1,4],[4674128690000000,1,5],[4674128690000000,1,6]]⟩
def wire : List Int := (([7,4,-6190744567403,17,0,0,0,436458108054,0,0,1,1,1,543659129663,0,1,0,-107201021609,2,1,1,435990695185,0,1,0,467412869,3,2,1,543191716794,0,2,2,-214402043218,1,934825738,5,2,1,2337064344,0,1,1,5083108970161,7,3,1,1869651475] ++ [0,2,5,1402238607,3,1623966195957,9,2,1,976377934767,0,1,1,3079987359135,11,3,1,975910521898,0,2,9,1402238607,3,2647268554031,13,3,1,483837832963,0,2,9,5478085144935,5,-1444502305857,15,4,1,483370420094,0,3,13,1869651476,11,1970160407216,7,-1926003074476,23,4]) ++ ([1,1402238606,0,1,7,1869651476,31,5,1,482903007225,0,2,23,-2407503843095,15,2337064345,63,6,1,237387432836,0,1,31,1473093446334,77,4,1,246450400127,0,1,13,1941021288525,79,5,1,245982987258,0,2,77,2337064345,15,2178408721361,95,6,1,245515574389,0,2] ++ [79,2804477214,31,2415796154197,127,7,1,0,0,2,95,1718609020723,63,1661712029852]))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,63,77,79,95,127],17,127,-6190744567403,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,436458108054,0,2139202850175,[],[0,1,2,3,5,7,9,11,13,15,23,31,63,77,79,95,127]⟩] (HAppend.hAppend [⟨1,543659129663,0,2354072306262,[(0, -107201021609)],[1,3,5,7,9,11,13,15,23,31,63,77,79,95,127]⟩] [⟨2,435990695185,0,2138735437306,[(0, 467412869)],[2,3,7,11,15,23,31,63,79,95,127]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,543191716794,0,2353137480524,[(2, -214402043218),(1, 934825738)],[3,7,11,15,23,31,63,79,95,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,2337064344,0,730573523174,[(1, 5083108970161)],[5,7,13,15,23,31,63,77,79,95,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨5,1869651475,0,729171284567,[(5, 1402238607),(3, 1623966195957)],[7,15,23,31,63,79,95,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨6,976377934767,0,5108705186354,[(1, 3079987359135)],[9,11,13,15,31,63,77,79,95,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨7,975910521898,0,5107302947747,[(9, 1402238607),(3, 2647268554031)],[11,15,31,63,79,95,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨8,483837832963,0,3139012192007,[(9, 5478085144935),(5, -1444502305857)],[13,15,31,63,77,79,95,127]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨9,483370420094,0,3137142540531,[(13, 1869651476),(11, 1970160407216),(7, -1926003074476)],[15,31,63,79,95,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,1402238606,0,727301633091,[(7, 1869651476)],[23,31,63,95,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,482903007225,0,3134805476186,[(23, -2407503843095),(15, 2337064345)],[31,63,95,127]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨12,237387432836,0,1661712029852,[(31, 1473093446334)],[63,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 13 (default : Site)) [⟨13,246450400127,0,1723750562282,[(13, 1941021288525)],[77,79,95,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨14,245982987258,0,1721413497937,[(77, 2337064345),(15, 2178408721361)],[79,95,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨15,245515574389,0,1718609020723,[(79, 2804477214),(31, 2415796154197)],[95,127]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨16,0,0,0,[(95, 1718609020723),(63, 1661712029852)],[127]⟩])))))).toArray,[1,2,3,5,7,9,11,13,15,23,31,63,77,79,95]⟩
def initial : Sparse.Cells := [(16, 32, 17697726083404),(15, 21, -13456624078304),(14, 10, -639127035090),(13, 2, 3482830567400),(12, 11, -23215271601847),(11, 11, -39419299511521),(10, 3, -10661582994928),(9, 8, -21553901502068),(8, 2, -399212009650),(7, 3, -10623708844234),(6, 1, -3217958229877),(5, 3, -10667191949356),(4, 1, -1214836618851),(3, 2, -12701689961026),(2, 1, -6190277154534),(1, 1, -6297945589012),(0, 1, -6190744567403)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,49,[]⟩]
def hB001P00000_1 : List Nat := [1,48,50,77,79,80,93,96]
def hB001P00000_2 : List Nat := [102,105,106,110,116,119,120]
def batchB001 : List Choice := [⟨2,121,(HAppend.hAppend hB001P00000_1 hB001P00000_2)⟩]
def batchB002 : List Choice := [⟨3,41,[14,27,31,37,40]⟩,⟨5,24,[23]⟩,⟨7,28,[1,14,17,23,26,27]⟩]
def batchB005 : List Choice := [⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨23,7,[6]⟩,⟨31,2,[]⟩,⟨63,1,[]⟩,⟨77,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 batchB005))⟩
end NOTTKernel.R01318

namespace NOTTKernel.R01318
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01318

namespace NOTTKernel.R01318
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01318

namespace NOTTKernel.R01318
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01318

namespace NOTTKernel.R01318
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01318

namespace NOTTKernel.R01318
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB001P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(562949953421312, 11, 176001547889460933676002743103752024695848604861829299343021634047994680780113472307824092749835625110403420402268620538080728769407642396879821451105566498200822224791447332905177073444049959175811070002553127362344644413363327540931621107606677316545912555061001178700577835877614511439636538739862855600329101453914341554897428326011452718981868492507766800)] 8 9522579054656653480695810)]
theorem rootB001 : Sparse.beginGate view 2 = some sB001P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB001P00000_1 : Sparse.Jobs := [(Sparse.frame 125 [(1125899906842624, 5, 12012019028130629198526604625376129382332570687892235366200662346323909533647493167500586797657594126117578195445677640025547380610001857584464991625587511308954361872)] 3 264304663),(Sparse.frame 126 [(1125899906842624, 8, 85641637248717155130885025610498746343245228606235756277792114898524393289173202283705104255639369239323625848042028642379368407898388748138291564370813833396684581403332706522711514012291829920592276419540030000045434495669986538372288664345198815651212270894145552)] 2 129055),(Sparse.frame 127 [(562949953421312, 11, 176001547889460933676002743103752024695848604861829299343021634047994680780113472307824092749835625110403420402268620538080728769407642396879821451105566498200822224791447332905177073444049959175811070002553127362344644413363327540931621107606677316545912555061001178700577835877614511439636538739862855600329101453914341554897428326011452718981868492507766800)] 5 1108574105270283)]
theorem passB001P00000_1 : Sparse.Segment view sB001P00000_0 0 hB001P00000_1 sB001P00000_1 96 :=
  FilterStep.segment view sB001P00000_0 0 hB001P00000_1 sB001P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB001P00000_2 : Sparse.Segment view sB001P00000_1 96 hB001P00000_2 [] 121 :=
  FilterStep.segment view sB001P00000_1 96 hB001P00000_2 [] 25 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R01318

namespace NOTTKernel.R01318
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 2 rootB001 (Sparse.join passB001P00000_1 passB001P00000_2)
end NOTTKernel.R01318

namespace NOTTKernel.R01318
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01318

namespace NOTTKernel.R01318
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01318

namespace NOTTKernel.R01318
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 passB005))
end NOTTKernel.R01318

namespace NOTTKernel.R01318
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,31,13],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01318
