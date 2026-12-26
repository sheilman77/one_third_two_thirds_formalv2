import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06722
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,1,11,17],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10035591542770,[],[[238861944026800000,4,2,3],[38056902798660000,7,3,4],[20650295516990000000,1,6],[1745745234277000000000,5,4,6],[50845061100000000,1,0],[50845061100000000,1,1],[50845061100000000,1,2],[50845061100000000,1,3],[50845061100000000,1,4],[50845061100000000,1,5]]⟩
def wire : List Int := (([7,3,-15215111443350,26,0,0,0,2095536588357,0,0,1,1,1,4955993130837,0,1,0,-2860456542480,2,1,1,2090452082247,0,1,0,5084506110,3,2,1,5124800119979,0,2,2,-6068696075464,1,-337613978284,5,2,1,2388397689208,0,1,1,5135190883258,7,3,1,2557204678350] ++ ([0,2,5,-506420967426,3,7702786324887,11,3,1,2582848959959,0,1,3,7625853480060,15,4,1,15253518330,0,2,11,10270381766516,7,10167804640080,17,2,1,5265108436039,0,1,1,-618230610404,19,3,1,5433915425181,0,2,17,-506420967426,3,-927345915606,21,3,1,2697512994410,0,2] ++ [17,7702786324887,5,-927345915606,23,4,1,2866319983552,0,3,21,-675227956568,19,10270381766516,7,-1236461220808,27,4,1,2891964265161,0,2,19,10167804640080,11,-1236461220808,31,5,1,324368823532,0,3,27,12837977208145,23,12709755800100,15,-1545576526010,43,4,1,2577764453849,0,1,11,20338024440,47,5])) ++ ([1,10169012220,0,2,43,12837977208145,15,25422530550,59,5,1,2886879759051,0,2,43,-1545576526010,27,25422530550,63,6,1,319284317422,0,3,59,15405572649774,47,-1854691831212,31,30507036660,81,3,1,4945824118617,0,1,17,957852952266,83,4,1,5114631107759,0,2,81,-675227956568,19,1277137269688] ++ ([85,4,1,2378228676988,0,2,81,10270381766516,21,1277137269688,87,5,1,2547035666130,0,3,85,-844034945710,83,12837977208145,23,1596421587110,91,5,1,2572679947739,0,2,83,12709755800100,27,1596421587110,95,6,1,5084506110,0,3,91,15405572649774,87,15251706960120,31,1915705904532,123,6,1,2567595441629] ++ [0,2,91,30507036660,59,1915705904532,127,7,1,0,0,3,123,17973168091403,95,35591542770,63,2234990221954])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,17,19,21,23,27,31,43,47,59,63,81,83,85,87,91,95,123,127],26,127,-15215111443350,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2095536588357,0,12212700316905,[],[0,1,2,3,5,7,11,15,17,19,21,23,27,31,43,47,59,63,81,83,85,87,91,95,123,127]⟩] (HAppend.hAppend [⟨1,4955993130837,0,15202295477204,[(0, -2860456542480)],[1,3,5,7,11,15,17,19,21,23,27,31,43,47,59,63,81,83,85,87,91,95,123,127]⟩] [⟨2,2090452082247,0,12207615810795,[(0, 5084506110)],[2,3,7,11,15,19,23,27,31,43,47,59,63,83,87,91,95,123,127]⟩])) (HAppend.hAppend [⟨3,5124800119979,0,18276311886259,[(2, -6068696075464),(1, -337613978284)],[3,7,11,15,19,23,27,31,43,47,59,63,83,87,91,95,123,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2388397689208,0,10067104593946,[(1, 5135190883258)],[5,7,15,21,23,31,47,63,85,87,95,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,2557204678350,0,10573525561372,[(5, -506420967426),(3, 7702786324887)],[7,15,23,31,47,63,87,95,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨6,2582848959959,0,10676102687808,[(3, 7625853480060)],[11,15,27,31,43,47,59,63,91,95,123,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,15253518330,0,405720921292,[(11, 10270381766516),(7, 10167804640080)],[15,31,47,63,95,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,5265108436039,0,21688611615721,[(1, -618230610404)],[17,19,21,23,27,31,59,63,81,83,85,87,91,95,123,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,5433915425181,0,24931435013918,[(17, -506420967426),(3, -927345915606)],[19,23,27,31,59,63,83,87,91,95,123,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨10,2697512994410,0,13985825290834,[(17, 7702786324887),(5, -927345915606)],[21,23,31,63,85,87,95,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨11,2866319983552,0,14661053247402,[(21, -675227956568),(19, 10270381766516),(7, -1236461220808)],[23,31,63,87,95,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨12,2891964265161,0,14789274655447,[(19, 10167804640080),(11, -1236461220808)],[27,31,59,63,91,95,123,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,324368823532,0,1951297447302,[(27, 12837977208145),(23, 12709755800100),(15, -1545576526010)],[31,63,95,127]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 11 (default : Site)) (HAppend.hAppend [⟨14,2577764453849,0,13218275598887,[(11, 20338024440)],[43,47,59,63,123,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨15,10169012220,0,380298390742,[(43, 12837977208145),(15, 25422530550)],[47,63,127]⟩] (HAppend.hAppend (List.replicate 11 (default : Site)) [⟨16,2886879759051,0,17640562871728,[(43, -1545576526010),(27, 25422530550)],[59,63,123,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨17,319284317422,0,2234990221954,[(59, 15405572649774),(47, -1854691831212),(31, 30507036660)],[63,127]⟩] (List.replicate 17 (default : Site)))) (HAppend.hAppend [⟨18,4945824118617,0,24713645323696,[(17, 957852952266)],[81,83,85,87,91,95,123,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨19,5114631107759,0,28125275711035,[(81, -675227956568),(19, 1277137269688)],[83,87,91,95,123,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨20,2378228676988,0,14443263557180,[(81, 10270381766516),(21, 1277137269688)],[85,87,95,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨21,2547035666130,0,15287298502890,[(85, -844034945710),(83, 12837977208145),(23, 1596421587110)],[87,95,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨22,2572679947739,0,15441164192544,[(83, 12709755800100),(27, 1596421587110)],[91,95,123,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨23,5084506110,0,35591542770,[(91, 15405572649774),(87, 15251706960120),(31, 1915705904532)],[95,127]⟩] (List.replicate 27 (default : Site)))) (HAppend.hAppend [⟨24,2567595441629,0,17973168091403,[(91, 30507036660),(59, 1915705904532)],[123,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨25,0,0,0,[(123, 17973168091403),(95, 35591542770),(63, 2234990221954)],[127]⟩]))))))).toArray,[1,2,3,5,7,11,15,17,19,21,23,27,31,43,47,59,63,81,83,85,87,91,95,123]⟩
def initial : Sparse.Cells := [(25, 90, 388934963438480),(24, 16, -144497550552164),(23, 42, 179420691768638),(22, 9, -73661969936976),(21, 15, -141092802432702),(20, 3, -29770024627601),(19, 4, -75326578163162),(18, 1, -17735945643968),(17, 32, -6573399139310),(16, 7, -84520085276852),(15, 7, -9725605859246),(14, 2, -24399521967818),(13, 18, -7733000393026),(12, 5, -57156522909764),(11, 8, -97587376334269),(10, 2, -24858735289525),(9, 3, -60746816371690),(8, 1, -18693798596234),(7, 5, -11129150960468),(6, 2, -24440198016698),(5, 3, -37733130397042),(4, 1, -12940377102572),(3, 2, -39691904976818),(2, 1, -15210026937240),(1, 1, -18075567985830),(0, 1, -15215111443350)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,0,[]⟩,⟨2,1,[]⟩,⟨3,0,[]⟩,⟨5,6,[]⟩,⟨7,5,[]⟩,⟨11,4,[]⟩,⟨15,5,[]⟩,⟨17,0,[]⟩,⟨19,0,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨43,0,[]⟩,⟨47,1,[]⟩,⟨59,0,[]⟩,⟨63,0,[]⟩,⟨81,0,[]⟩,⟨83,0,[]⟩,⟨85,0,[]⟩,⟨87,0,[]⟩,⟨91,0,[]⟩,⟨95,0,[]⟩,⟨123,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R06722

namespace NOTTKernel.R06722
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06722

namespace NOTTKernel.R06722
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06722

namespace NOTTKernel.R06722
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06722

namespace NOTTKernel.R06722
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06722

namespace NOTTKernel.R06722
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R06722

namespace NOTTKernel.R06722
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,1,11,17],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06722
