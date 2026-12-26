import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01227
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,9],4)
def packet : Insertion.Rows.Replay.Packet := ⟨17160000000000,171619923109652160,[1,1,1,2,1,3,1,3,2,8,3,11,1,4,3,15,26],[[4263210285986652000000,0,1,2],[7895917417749504000000,0,2,3],[53549339023408800000000,1,5],[1116427739464323000000000,11,1],[33205182753600000000,1,0],[33205182753600000000,1,1],[33205182753600000000,1,2],[33205182753600000000,1,3],[33205182753600000000,1,4],[1,33,1,1,1116427739464323000000000],[1,34,1,1,43540681839108597000000000],[1,33,3,1,1116427739464323000000000],[1,34,3,0,558213869732161500000000],[1,33,5,1,1116427739464323000000000],[1,34,5,0,1116427739464323000000000],[1,33,7,1,2232855478928646000000000],[1,34,7,0,744285159642882000000000],[1,33,9,1,1116427739464323000000000],[1,34,9,0,1116427739464323000000000],[1,33,11,1,2232855478928646000000000],[1,34,11,0,744285159642882000000000],[1,33,13,1,2232855478928646000000000],[1,34,13,0,1116427739464323000000000],[1,33,15,1,6698566436785938000000000],[1,34,15,0,837320804598242250000000],[1,33,23,1,2232855478928646000000000],[1,34,23,0,744285159642882000000000],[1,33,31,1,8931421915714584000000000],[1,34,31,0,811947446883144000000000],[1,33,41,1,1116427739464323000000000],[1,34,41,0,1116427739464323000000000],[1,33,43,1,3349283218392969000000000],[1,34,43,0,837320804598242250000000],[1,33,45,1,3349283218392969000000000],[1,34,45,0,1116427739464323000000000],[1,33,47,1,13397132873571876000000000],[1,34,47,0,893142191571458400000000],[1,33,63,1,22328554789286460000000000],[1,34,63,0,858790568818710000000000]]⟩
def wire : List Int := (([6,4,-4665484273813,17,0,0,0,313026602198,0,0,1,1,1,312833098802,-2537335771510,1,0,193503396,2,1,1,312833098802,0,1,0,193503396,3,2,1,312639595406,32529945788,2,2,387006792,1,387006792,5,2,1,312639595406,65059891577,1,1,2484775285339,7,3,1,312446092010] ++ [43373261051,2,5,580510188,3,580510188,9,2,1,312639595406,65059891577,1,1,4601737483336,11,3,1,312446092010,43373261051,2,9,580510188,3,4601930986732,13,3,1,312446092010,65059891577,2,9,2484968788735,5,580510188,15,4,1,312252588614,48794918682,3,13,774013584,11,774013584,7,774013584,23,4]) ++ ([1,312252588614,43373261051,1,7,774013584,31,5,1,312059085218,47316284783,2,23,967516980,15,967516980,41,3,1,580510188,65059891577,1,9,936177255654,43,4,1,387006792,48794918682,2,41,774013584,11,1248236340872,45,4,1,387006792,65059891577,2,41,2485162292131,13,1248236340872,47,5,1,193503396] ++ [52047913261,3,45,967516980,43,967516980,15,1560295426090,63,6,1,0,50046070443,2,47,1161020376,31,1872354511308]))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,41,43,45,47,63],17,63,-4665484273813,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,313026602198,0,1563391480426,[],[0,1,2,3,5,7,9,11,13,15,23,31,41,43,45,47,63]⟩] (HAppend.hAppend [⟨1,312833098802,-2537335771510,1563197977030,[(0, 193503396)],[1,3,5,7,9,11,13,15,23,31,41,43,45,47,63]⟩] [⟨2,312833098802,0,1563197977030,[(0, 193503396)],[2,3,7,11,15,23,31,43,47,63]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,312639595406,32529945788,1562810970238,[(2, 387006792),(1, 387006792)],[3,7,11,15,23,31,43,47,63]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,312639595406,65059891577,1250945388416,[(1, 2484775285339)],[5,7,13,15,23,31,45,47,63]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨5,312446092010,43373261051,1562230460050,[(5, 580510188),(3, 580510188)],[7,15,23,31,47,63]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨6,312639595406,65059891577,939079806594,[(1, 4601737483336)],[9,11,13,15,31,41,43,45,47,63]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨7,312446092010,43373261051,1250364878228,[(9, 580510188),(3, 4601930986732)],[11,15,31,43,47,63]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨8,312446092010,65059891577,1250364878228,[(9, 2484968788735),(5, 580510188)],[13,15,31,45,47,63]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨9,312252588614,48794918682,1561456446466,[(13, 774013584),(11, 774013584),(7, 774013584)],[15,31,47,63]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,312252588614,43373261051,1873322028288,[(7, 774013584)],[23,31,63]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,312059085218,47316284783,1872354511308,[(23, 967516980),(15, 967516980)],[31,63]⟩]) (HAppend.hAppend (List.replicate 9 (default : Site)) [⟨12,580510188,65059891577,2902550940,[(9, 936177255654)],[41,43,45,47,63]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨13,387006792,48794918682,2128537356,[(41, 774013584),(11, 1248236340872)],[43,47,63]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨14,387006792,65059891577,2128537356,[(41, 2485162292131),(13, 1248236340872)],[45,47,63]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨15,193503396,52047913261,1161020376,[(45, 967516980),(43, 967516980),(15, 1560295426090)],[47,63]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨16,0,50046070443,0,[(47, 1161020376),(31, 1872354511308)],[63]⟩])))))).toArray,[1,2,3,5,7,9,11,13,15,23,31,41,43,45,47]⟩
def initial : Sparse.Cells := [(16, 26, 10533305824186),(15, 15, 12344955692794),(14, 3, 6290919143943),(13, 4, 4624368348822),(12, 1, 937683860150),(11, 11, -22424964798626),(10, 3, -11376139657859),(9, 8, -11059467827551),(8, 2, 371600309918),(7, 3, -58798547526),(6, 1, 1506604496),(5, 3, -11378461698611),(4, 1, -2115455593501),(3, 2, -9264747635674),(2, 1, -4665290770417),(1, 1, -7202626541927),(0, 1, -4665484273813)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def hB000P00000_1 : List Nat := [1,2,47,59,60,73,77,82,83,84,92]
def hB000P00000_2 : List Nat := [98,102,107,116,120,121,122,123,133,141,142]
def batchB000 : List Choice := [⟨1,146,(HAppend.hAppend hB000P00000_1 hB000P00000_2)⟩]
def batchB001 : List Choice := [⟨2,49,[25,26,27,28,38,44,45]⟩,⟨3,26,[5,6,7,15,21,22]⟩,⟨5,12,[]⟩]
def batchB004 : List Choice := [⟨7,21,[1,2,3,11,16,17]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨23,6,[1,2]⟩,⟨31,0,[]⟩,⟨41,0,[]⟩,⟨43,0,[]⟩,⟨45,0,[]⟩,⟨47,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB004))⟩
end NOTTKernel.R01227

namespace NOTTKernel.R01227
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01227

namespace NOTTKernel.R01227
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01227

namespace NOTTKernel.R01227
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01227

namespace NOTTKernel.R01227
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(281474976710656, 15, 69652939034620721751875744487631176948784945600644962697389709523662069648444200766861828373899686425155129049370110018754655057888117507610631972218705798299781927078860490311610418209741047864288877681775828045650087964356803243917139429748558608635094857649842133510077296252557141588155386042794470207111849584684792647797531851899798798088832125277750134528629348816470343426863733130529373204974198661707925188434918033786956419405505038744240917875078012503977435258621091856)] 10 19655704726458985604199202428929)]
theorem rootB000 : Sparse.beginGate view 1 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 126 [(562949953421312, 9, 1059423751176124074944918450562593622426237121784188117733313227167718380872736246879033848553764346930206212975095201456680150043997898285241209645158407675825315340500062243922323100087607552227729059859139924447948235616531182030247116146256170757517648197008647282524700771175301449271386128)] 3 130070543),(Sparse.frame 127 [(281474976710656, 15, 69652939034620721751875744487631176948784945600644962697389709523662069648444200766861828373899686425155129049370110018754655057888117507610631972218705798299781927078860490311610418209741047864288877681775828045650087964356803243917139429748558608635094857649842133510077296252557141588155386042794470207111849584684792647797531851899798798088832125277750134528629348816470343426863733130529373204974198661707925188434918033786956419405505038744240917875078012503977435258621091856)] 8 4686285192122217560815621)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 hB000P00000_1 sB000P00000_1 96 :=
  FilterStep.segment view sB000P00000_0 0 hB000P00000_1 sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 hB000P00000_2 [] 146 :=
  FilterStep.segment view sB000P00000_1 96 hB000P00000_2 [] 50 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R01227

namespace NOTTKernel.R01227
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 1 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R01227

namespace NOTTKernel.R01227
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01227

namespace NOTTKernel.R01227
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01227

namespace NOTTKernel.R01227
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB001 passB004))
end NOTTKernel.R01227

namespace NOTTKernel.R01227
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,9],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01227
