import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10757
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,31,63,31,7],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10057787378946,[],[[33331911058010000,7,6,7],[33334044470990000,7,7,8],[6666808894198000000,32,8,500,4721,9442,3],[64208198830000000,1,0],[64208198830000000,1,1],[64208198830000000,1,2],[64208198830000000,1,3],[64208198830000000,1,4],[64208198830000000,1,5],[64208198830000000,1,6],[64208198830000000,1,7],[64208198830000000,1,8]]⟩
def wire : List Int := (([9,7,-27537556221222,21,0,0,0,3391191826044,0,0,1,1,0,3384771006161,0,1,0,6420819883,2,1,0,3384771006161,0,1,0,6420819883,3,2,1,3378350186278,0,2,2,12841639766,1,12841639766,5,2,1,3378350186278,0,1,1,12841639766,7,3,1,4200447041722] ++ [0,2,5,-2466290566332,3,-2466290566332,15,4,1,4194026221839,0,1,7,25683279532,31,5,1,5016070051303,0,1,15,-4110219147320,63,6,1,5009649231420,0,1,31,38524919298,127,7,1,841572656390,0,1,63,29176536025210,159,6,1,4180918214796,0,1,31,5010911019042,191,7]) ++ ([1,4174497394913,0,2,159,44945739181,63,5846062855549,255,8,1,6420819883,0,2,191,33344612600240,127,6681214692056,263,4,1,4194026221839,0,1,7,25683279532,271,5,1,4187605401956,0,2,263,32104099415,15,32104099415,287,6,1,5009649231420,0,2,271,-4932262976784,31,38524919298,319,7] ++ ([1,5003228411537,0,2,287,44945739181,63,44945739181,383,8,1,835151836507,0,2,319,33344612600240,127,51366559064,415,7,1,4174497394913,0,2,287,5846062855549,159,44945739181,447,8,1,4168076575030,0,3,415,51366559064,319,6681214692056,191,51366559064,511,9,1,0,0,3,447,37512689175270] ++ [383,7516366528563,255,57787378947])))
def view : Image := ⟨[0,1,2,3,5,7,15,31,63,127,159,191,255,263,271,287,319,383,415,447,511],21,511,-27537556221222,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3391191826044,0,29422499041040,[],[0,1,2,3,5,7,15,31,63,127,159,191,255,263,271,287,319,383,415,447,511]⟩] [⟨1,3384771006161,0,29416078221157,[(0, 6420819883)],[1,3,5,7,15,31,63,127,159,191,255,263,271,287,319,383,415,447,511]⟩]) (HAppend.hAppend [⟨2,3384771006161,0,29416078221157,[(0, 6420819883)],[2,3,7,15,31,63,127,159,191,255,263,271,287,319,383,415,447,511]⟩] [⟨3,3378350186278,0,29403236581391,[(2, 12841639766),(1, 12841639766)],[3,7,15,31,63,127,159,191,255,263,271,287,319,383,415,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,3378350186278,0,29403236581391,[(1, 12841639766)],[5,7,15,31,63,127,159,191,255,263,271,287,319,383,415,447,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,4200447041722,0,31869527147723,[(5, -2466290566332),(3, -2466290566332)],[7,15,31,63,127,159,191,255,263,271,287,319,383,415,447,511]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,4194026221839,0,31843843868191,[(7, 25683279532)],[15,31,63,127,159,191,255,271,287,319,383,415,447,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨7,5016070051303,0,35954063015511,[(15, -4110219147320)],[31,63,127,159,191,255,287,319,383,415,447,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨8,5009649231420,0,35915538096213,[(31, 38524919298)],[63,127,191,255,319,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨9,841572656390,0,6739002071003,[(63, 29176536025210)],[127,255,383,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨10,4180918214796,0,33447345718368,[(31, 5010911019042)],[159,191,255,415,447,511]⟩] (List.replicate 31 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨11,4174497394913,0,33402399979187,[(159, 44945739181),(63, 5846062855549)],[191,255,447,511]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨12,6420819883,0,57787378947,[(191, 33344612600240),(127, 6681214692056)],[255,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,4194026221839,0,36005765990615,[(7, 25683279532)],[263,271,287,319,383,415,447,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨14,4187605401956,0,35973661891200,[(263, 32104099415),(15, 32104099415)],[271,287,319,383,415,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨15,5009649231420,0,40905924867984,[(271, -4932262976784),(31, 38524919298)],[287,319,383,415,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨16,5003228411537,0,40860979128803,[(287, 44945739181),(63, 44945739181)],[319,383,447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) (HAppend.hAppend [⟨17,835151836507,0,7516366528563,[(319, 33344612600240),(127, 51366559064)],[383,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,4174497394913,0,37564055734334,[(287, 5846062855549),(159, 44945739181)],[415,447,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨19,4168076575030,0,37512689175270,[(415, 51366559064),(319, 6681214692056),(191, 51366559064)],[447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨20,0,0,0,[(447, 37512689175270),(383, 7516366528563),(255, 57787378947)],[511]⟩]))))))).toArray,[3,5,7,15,31,63,127,159,191,255,263,271,287,319,383,415,447]⟩
def initial : Sparse.Cells := [(20, 54, 396566539184160),(19, 30, -848964165545880),(18, 12, -345671369996106),(17, 15, -27071309216133),(16, 12, -412798582342650),(15, 9, -311246145383637),(14, 6, -179560781693748),(13, 3, -89876703145119),(12, 9, 33955754349105),(11, 6, -171593387574948),(10, 3, -87174627529953),(9, 3, -14562177753555),(8, 3, -102091785829185),(7, 3, -102207360587079),(6, 3, -89876703145119),(5, 3, -89953752983715),(4, 1, -27518293761573),(3, 2, -55036587523146),(2, 1, -27531135401339),(1, 1, -27531135401339),(0, 1, -27537556221222)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨63,0,[]⟩,⟨127,0,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩,⟨263,0,[]⟩,⟨271,0,[]⟩,⟨287,0,[]⟩,⟨319,0,[]⟩,⟨383,0,[]⟩,⟨415,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10757

namespace NOTTKernel.R10757
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10757

namespace NOTTKernel.R10757
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10757

namespace NOTTKernel.R10757
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10757

namespace NOTTKernel.R10757
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10757

namespace NOTTKernel.R10757
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10757

namespace NOTTKernel.R10757
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,31,63,31,7],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10757
