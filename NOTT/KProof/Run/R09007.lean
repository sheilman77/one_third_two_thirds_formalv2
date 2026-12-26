import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09007
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,5,21,127],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10062195078917,[],[[48746476556600000,7,5,6],[2576152530050000000,1,7],[27598956652490000000,1,8],[2121662554735000000000,5,6,8],[69105643240000000,1,0],[69105643240000000,1,1],[69105643240000000,1,2],[69105643240000000,1,3],[69105643240000000,1,4],[69105643240000000,1,5],[69105643240000000,1,6]]⟩
def wire : List Int := (([9,7,-29639093377122,31,0,0,0,3065884868521,0,0,1,1,0,3058974304197,0,1,0,6910564324,2,1,0,3058974304197,0,1,0,6910564324,3,2,1,3052063739873,0,2,2,13821128648,1,13821128648,5,2,1,6385319969423,0,1,1,-6652691330452,7,3,1,6378409405099] ++ ([0,2,5,20731692972,3,-9979036995678,11,3,1,3045153175549,0,1,3,20731692972,15,4,1,6371498840775,0,2,11,-13305382660904,7,27642257296,21,3,1,6378409405099,0,1,5,20731692972,23,4,1,6371498840775,0,2,21,27642257296,7,27642257296,31,5,1,6364588276451,0,2] ++ [23,34552821620,15,34552821620,47,5,1,278346945977,0,1,15,30465759473990,63,6,1,271436381653,0,2,47,41463385944,31,36558911368788,69,3,1,7009731951289,0,1,5,-1873235945598,71,4,1,7002821386965,0,2,69,27642257296,7,-2497647927464,79,5,1,6995910822641,0,2,71,34552821620])) ++ (([15,-3122059909330,85,4,1,7002821386965,0,2,69,27642257296,21,-2497647927464,87,5,1,6995910822641,0,3,85,34552821620,71,34552821620,23,-3122059909330,95,6,1,6989000258317,0,3,87,41463385944,79,41463385944,31,-3746471891196,111,6,1,902758927843,0,2,79,36558911368788,47,-3746471891196,127,7] ++ [1,895848363519,0,3,111,48373950268,95,42652063263586,63,-4370883873062,149,4,1,6120794152094,0,1,21,1030461012020,151,5,1,6113883587770,0,2,149,34552821620,23,1288076265025,159,6,1,6106973023446,0,2,151,41463385944,31,1545691518030,191,7,1,13821128648,0,2,159,42652063263586,63,1803306771035]) ++ ([213,5,1,6745206133960,0,2,149,-3122059909330,85,1288076265025,215,6,1,6738295569636,0,3,213,41463385944,151,-3746471891196,87,1545691518030,223,7,1,6731385005312,0,3,215,48373950268,159,-4370883873062,95,1803306771035,255,8,1,638233110514,0,3,223,48745215158384,191,-4995295854928,127,2060922024040,383,8] ++ [1,257615253005,0,1,127,5105864884112,511,9,1,0,0,2,383,2318537277045,255,5744097994626])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,149,151,159,191,213,215,223,255,383,511],31,511,-29639093377122,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3065884868521,0,19795412495707,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,149,151,159,191,213,215,223,255,383,511]⟩] (HAppend.hAppend [⟨1,3058974304197,0,19788501931383,[(0, 6910564324)],[1,3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,149,151,159,191,213,215,223,255,383,511]⟩] [⟨2,3058974304197,0,19788501931383,[(0, 6910564324)],[2,3,7,11,15,23,31,47,63,71,79,87,95,111,127,151,159,191,215,223,255,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,3052063739873,0,19774680802735,[(2, 13821128648),(1, 13821128648)],[3,7,11,15,23,31,47,63,71,79,87,95,111,127,151,159,191,215,223,255,383,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,6385319969423,0,33107705720935,[(1, -6652691330452)],[5,7,15,21,23,31,47,63,69,71,79,85,87,95,111,127,149,151,159,191,213,215,223,255,383,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,6378409405099,0,33086974027963,[(5, 20731692972),(3, -9979036995678)],[7,15,23,31,47,63,71,79,87,95,111,127,151,159,191,215,223,255,383,511]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,3045153175549,0,19753949109763,[(3, 20731692972)],[11,15,31,47,63,79,95,111,127,159,191,223,255,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,6371498840775,0,33059331770667,[(11, -13305382660904),(7, 27642257296)],[15,31,47,63,79,95,111,127,159,191,223,255,383,511]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,6378409405099,0,39173215358437,[(5, 20731692972)],[21,23,31,63,85,87,95,127,149,151,159,191,213,215,223,255,383,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,6371498840775,0,39145573101141,[(21, 27642257296),(7, 27642257296)],[23,31,63,87,95,127,151,159,191,215,223,255,383,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,6364588276451,0,39111020279521,[(23, 34552821620),(15, 34552821620)],[31,63,95,127,159,191,223,255,383,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨11,278346945977,0,2593572296677,[(15, 30465759473990)],[47,63,111,127,191,255,383,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨12,271436381653,0,2552108910733,[(47, 41463385944),(31, 36558911368788)],[63,127,191,255,383,511]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨13,7009731951289,0,44093882559129,[(5, -1873235945598)],[69,71,79,85,87,95,111,127,213,215,223,255,383,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨14,7002821386965,0,44066240301833,[(69, 27642257296),(7, -2497647927464)],[71,79,87,95,111,127,215,223,255,383,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨15,6995910822641,0,44031687480213,[(71, 34552821620),(15, -3122059909330)],[79,95,111,127,223,255,383,511]⟩] (List.replicate 5 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨16,7002821386965,0,50152481632307,[(69, 27642257296),(21, -2497647927464)],[85,87,95,127,213,215,223,255,383,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨17,6995910822641,0,50117928810687,[(85, 34552821620),(71, 34552821620),(23, -3122059909330)],[87,95,127,215,223,255,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨18,6989000258317,0,50076465424743,[(87, 41463385944),(79, 41463385944),(31, -3746471891196)],[95,127,223,255,383,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨19,902758927843,0,7472776111425,[(79, 36558911368788),(47, -3746471891196)],[111,127,255,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨20,895848363519,0,7424402161157,[(111, 48373950268),(95, 42652063263586),(63, -4370883873062)],[127,255,383,511]⟩] (List.replicate 21 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨21,6120794152094,0,43476881610848,[(21, 1030461012020)],[149,151,159,191,213,215,223,255,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨22,6113883587770,0,43442328789228,[(149, 34552821620),(23, 1288076265025)],[151,159,191,215,223,255,511]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨23,6106973023446,0,43400865403284,[(151, 41463385944),(31, 1545691518030)],[159,191,223,255,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨24,13821128648,0,748802139698,[(159, 42652063263586),(63, 1803306771035)],[191,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 21 (default : Site)) [⟨25,6745206133960,0,54579150489222,[(149, -3122059909330),(85, 1288076265025)],[213,215,223,255,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨26,6738295569636,0,54537687103278,[(213, 41463385944),(151, -3746471891196),(87, 1545691518030)],[215,223,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨27,6731385005312,0,54489313153010,[(215, 48373950268),(159, -4370883873062),(95, 1803306771035)],[223,255,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨28,638233110514,0,5744097994626,[(223, 48745215158384),(191, -4995295854928),(127, 2060922024040)],[255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨29,257615253005,0,2318537277045,[(127, 5105864884112)],[383,511]⟩]) (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨30,0,0,0,[(383, 2318537277045),(255, 5744097994626)],[511]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,149,151,159,191,213,215,223,255,383]⟩
def initial : Sparse.Cells := [(30, 200, 1339867981417170),(29, 56, 66261349469508),(28, 144, 316618433206998),(27, 60, -2394222251871888),(26, 18, -699350283504046),(25, 3, -112671847026832),(24, 28, 30251510208354),(23, 14, -520024372374234),(22, 5, -181659336787566),(21, 1, -35233681438258),(20, 56, -219667084040764),(19, 14, -116291876135406),(18, 28, -1165018542464544),(17, 10, -401868045571800),(16, 2, -76892258209294),(15, 9, -377736478026258),(14, 4, -161082351423878),(13, 1, -38158110088848),(12, 14, -72099297902106),(11, 5, -48853240972260),(10, 9, -352483576178658),(9, 4, -151612513231028),(8, 1, -36264142450278),(7, 5, -201182038342210),(6, 2, -59195259982356),(5, 3, -115458939809934),(4, 1, -36284874143250),(3, 2, -59236723368300),(2, 1, -29632182812798),(1, 1, -29632182812798),(0, 1, -29639093377122)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,12,[]⟩,⟨5,11,[]⟩,⟨7,10,[]⟩,⟨11,13,[]⟩,⟨15,10,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,16,[]⟩,⟨63,3,[]⟩,⟨69,0,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨85,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨149,0,[]⟩,⟨151,0,[]⟩,⟨159,0,[]⟩]
def batchB021 : List Choice := [⟨191,0,[]⟩,⟨213,0,[]⟩,⟨215,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨383,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB021)⟩
end NOTTKernel.R09007

namespace NOTTKernel.R09007
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09007

namespace NOTTKernel.R09007
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09007

namespace NOTTKernel.R09007
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09007

namespace NOTTKernel.R09007
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09007

namespace NOTTKernel.R09007
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB021 : batchB021.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09007

namespace NOTTKernel.R09007
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB021)
end NOTTKernel.R09007

namespace NOTTKernel.R09007
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,5,21,127],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09007
