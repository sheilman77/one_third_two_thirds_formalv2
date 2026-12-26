import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01794
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,31,23,255],5)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10013199506156,[],[[123233285926700000,3,5,6,5],[43838335703670000,7,6,7],[25831752156390000000,1,8],[1802124966523000000000,5,7,8],[14666117950000000,1,0],[14666117950000000,1,1],[14666117950000000,1,2],[14666117950000000,1,3],[14666117950000000,1,4],[14666117950000000,1,5],[14666117950000000,1,6],[14666117950000000,1,7]]⟩
def wire : List Int := (([9,5,-24825777660363,25,0,0,0,2594908109997,0,0,1,1,0,2593441498202,0,1,0,1466611795,2,1,0,2593441498202,0,1,0,1466611795,3,2,0,2591974886407,0,2,2,2933223590,1,2933223590,5,2,1,2591974886407,0,1,1,2933223590,7,3,1,2705115230524] ++ [0,2,5,-339421032351,3,-339421032351,9,2,1,2591974886407,0,1,1,2933223590,11,3,1,2590508274612,0,2,9,4399835385,3,4399835385,13,3,1,2590508274612,0,2,9,4399835385,5,4399835385,15,4,1,2703648618729,0,3,13,-452561376468,11,-452561376468,7,5866447180,23,4]) ++ ([1,5595375419167,0,1,7,-11561040754572,31,5,1,5593908807372,0,2,23,7333058975,15,-14451300943215,39,4,1,1356708803551,0,1,7,5393625707892,47,5,1,1355242191756,0,2,39,7333058975,15,6742032134865,55,5,1,4246968992194,0,2,39,-14451300943215,23,6742032134865,63,6,1,4245502380399] ++ ([0,3,55,8799670770,47,-17341561131858,31,8090438561838,95,6,1,1351339650563,0,1,31,25455414940854,127,7,1,2933223590,0,2,95,9438844988811,63,29697984097663,151,5,1,6373492444693,0,1,23,-3890585127630,159,6,1,6372025832898,0,2,151,8799670770,31,-4668702153156,183,6,1,5025086017720] ++ [0,2,151,8090438561838,55,-4668702153156,191,7,1,5023619405925,0,3,183,10266282565,159,9438844988811,63,-5446819178682,223,7,1,2129456676089,0,2,159,29697984097663,95,-5446819178682,255,8,1,781050249116,0,3,223,10787251415784,191,33940553254472,127,-6224936204208,511,9,1,0,0,1,255,7029452242044])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255,511],25,511,-24825777660363,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2594908109997,0,18226876573542,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255,511]⟩] [⟨1,2593441498202,0,18225409961747,[(0, 1466611795)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255,511]⟩]) (HAppend.hAppend [⟨2,2593441498202,0,18225409961747,[(0, 1466611795)],[2,3,7,11,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255,511]⟩] (HAppend.hAppend [⟨3,2591974886407,0,18222476738157,[(2, 2933223590),(1, 2933223590)],[3,7,11,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,2591974886407,0,18222476738157,[(1, 2933223590)],[5,7,13,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,2705115230524,0,18561897770508,[(5, -339421032351),(3, -339421032351)],[7,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255,511]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨6,2591974886407,0,19454809597423,[(1, 2933223590)],[9,11,13,15,31,47,63,95,127,159,191,223,255,511]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,2590508274612,0,19450409762038,[(9, 4399835385),(3, 4399835385)],[11,15,31,47,63,95,127,159,191,223,255,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,2590508274612,0,19450409762038,[(9, 4399835385),(5, 4399835385)],[13,15,31,47,63,95,127,159,191,223,255,511]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,2703648618729,0,19902971138506,[(13, -452561376468),(11, -452561376468),(7, 5866447180)],[15,31,47,63,95,127,159,191,223,255,511]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨10,5595375419167,0,35706109026476,[(7, -11561040754572)],[23,31,55,63,95,127,151,159,183,191,223,255,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,5593908807372,0,35698775967501,[(23, 7333058975),(15, -14451300943215)],[31,63,95,127,159,191,223,255,511]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨12,1356708803551,0,13168272062616,[(7, 5393625707892)],[39,47,55,63,127,183,191,255,511]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨13,1355242191756,0,13160939003641,[(39, 7333058975),(15, 6742032134865)],[47,63,127,191,255,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨14,4246968992194,0,30511299806269,[(39, -14451300943215),(23, 6742032134865)],[55,63,127,183,191,255,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,4245502380399,0,30502500135499,[(55, 8799670770),(47, -17341561131858),(31, 8090438561838)],[63,127,191,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨16,1351339650563,0,10243361026647,[(31, 25455414940854)],[95,127,223,255,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨17,2933223590,0,804516037836,[(95, 9438844988811),(63, 29697984097663)],[127,255,511]⟩] (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨18,6373492444693,0,47523487426261,[(23, -3890585127630)],[151,159,183,191,223,255,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨19,6372025832898,0,47514687755491,[(151, 8799670770),(31, -4668702153156)],[159,191,223,255,511]⟩] (List.replicate 23 (default : Site)))) (HAppend.hAppend [⟨20,5025086017720,0,40980271779081,[(151, 8090438561838),(55, -4668702153156)],[183,191,255,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨21,5023619405925,0,40970005496516,[(183, 10266282565),(159, 9438844988811),(63, -5446819178682)],[191,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨22,2129456676089,0,17816703657828,[(159, 29697984097663),(95, -5446819178682)],[223,255,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨23,781050249116,0,7029452242044,[(223, 10787251415784),(191, 33940553254472),(127, -6224936204208)],[255,511]⟩] (HAppend.hAppend (List.replicate 255 (default : Site)) [⟨24,0,0,0,[(255, 7029452242044)],[511]⟩]))))))).toArray,[5,7,9,11,13,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255]⟩
def initial : Sparse.Cells := [(24, 115, 164410985388675),(23, 115, -643976022446385),(22, 25, -392433110670325),(21, 51, -1868207320407117),(20, 9, -318173016161079),(19, 14, -600733020156249),(18, 3, -121837274218593),(17, 39, -141212580777503),(16, 11, -147556856915856),(15, 28, -929026573473132),(14, 6, -192594844709064),(13, 11, -207155757253218),(12, 3, -59301519448311),(11, 11, -427566421265250),(10, 3, -110165518835703),(9, 8, -201812494060752),(8, 2, -49633955979186),(7, 3, -74450933968779),(6, 1, -24821377824978),(5, 3, -75482396571987),(4, 1, -24821377824978),(3, 2, -49642755649956),(2, 1, -24824311048568),(1, 1, -24824311048568),(0, 1, -24825777660363)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨5,12,[]⟩,⟨7,10,[]⟩,⟨9,9,[]⟩,⟨11,7,[]⟩,⟨13,7,[]⟩,⟨15,6,[]⟩,⟨23,0,[]⟩,⟨31,4,[]⟩,⟨39,5,[]⟩,⟨47,3,[]⟩,⟨55,3,[]⟩,⟨63,2,[]⟩,⟨95,4,[]⟩,⟨127,1,[]⟩,⟨151,0,[]⟩,⟨159,0,[]⟩,⟨183,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R01794

namespace NOTTKernel.R01794
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01794

namespace NOTTKernel.R01794
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01794

namespace NOTTKernel.R01794
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01794

namespace NOTTKernel.R01794
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01794

namespace NOTTKernel.R01794
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R01794

namespace NOTTKernel.R01794
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,31,23,255],5) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01794
