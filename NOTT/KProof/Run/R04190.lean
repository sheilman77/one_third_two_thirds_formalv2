import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R04190
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,2,31,35],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10050805315889,[],[[49521646220530000,7,4,5],[1020214203810000000,1,6],[30823753363230000000,1,7],[1876139950216000000000,5,5,7],[63506644860000000,1,0],[63506644860000000,1,1],[63506644860000000,1,2],[63506644860000000,1,3],[63506644860000000,1,4],[63506644860000000,1,5]]⟩
def wire : List Int := (([8,2,-28239303964995,28,0,0,0,3222500743619,0,0,1,1,0,3216150079133,0,1,0,6350664486,2,1,1,6323150546161,0,1,0,-3100649802542,3,2,1,6316799881675,0,2,2,12701328972,1,-6201299605084,5,2,1,3209799414647,0,1,1,12701328972,7,3,1,6310449217189] ++ ([0,2,5,-9301949407626,3,19051993458,9,2,1,3209799414647,0,1,1,12701328972,11,3,1,6310449217189,0,2,9,-9301949407626,3,19051993458,13,3,1,3203448750161,0,2,9,19051993458,5,19051993458,15,4,1,6304098552703,0,3,13,-12402599210168,11,25402657944,7,25402657944,23,4] ++ [1,121073413839,0,1,7,24757503213400,31,5,1,114722749353,0,2,23,31753322430,15,30946879016750,34,2,1,7516684603296,0,1,2,-2387068114270,35,3,1,7510333938810,0,2,34,19051993458,3,-3580602171405,39,4,1,7503983274324,0,2,35,25402657944,7,-4774136228540,43,4,1,7503983274324])) ++ ([0,2,35,25402657944,11,-4774136228540,47,5,1,7497632609838,0,3,43,31753322430,39,31753322430,15,-5967670285675,55,5,1,1314607470974,0,2,39,30946879016750,23,-5967670285675,63,6,1,1308256806488,0,3,55,38103986916,47,37136254820100,31,-7161204342810,95,6,1,12701328972,0,1,31,612128522286] ++ ([127,7,1,1206235386107,0,2,95,-8354738399945,63,714149942667,163,4,1,6304098552703,0,1,35,4824941544428,167,5,1,6297747888217,0,2,163,31753322430,39,6031176930535,171,5,1,6297747888217,0,2,163,31753322430,43,6031176930535,175,6,1,6291397223731,0,3,171,38103986916,167,38103986916] ++ [47,7237412316642,183,6,1,108372084867,0,2,167,37136254820100,55,7237412316642,191,7,1,102021420381,0,3,183,44454651402,175,43325630623450,63,8443647702749,255,8,1,0,0,2,191,816171363048,127,9649883088856])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,95,127,163,167,171,175,183,191,255],28,255,-28239303964995,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3222500743619,0,17413632332859,[],[0,1,2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,95,127,163,167,171,175,183,191,255]⟩] (HAppend.hAppend [⟨1,3216150079133,0,17407281668373,[(0, 6350664486)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,163,167,171,175,183,191,255]⟩] [⟨2,6323150546161,0,26728283069457,[(0, -3100649802542)],[2,3,7,11,15,23,31,34,35,39,43,47,55,63,95,127,163,167,171,175,183,191,255]⟩])) (HAppend.hAppend [⟨3,6316799881675,0,26715581740485,[(2, 12701328972),(1, -6201299605084)],[3,7,11,15,23,31,35,39,43,47,55,63,95,127,163,167,171,175,183,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,3209799414647,0,17394580339401,[(1, 12701328972)],[5,7,13,15,23,31,39,47,55,63,95,127,167,175,183,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,6310449217189,0,26696529747027,[(5, -9301949407626),(3, 19051993458)],[7,15,23,31,39,47,55,63,95,127,167,175,183,191,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨6,3209799414647,0,20470605011237,[(1, 12701328972)],[9,11,13,15,31,43,47,63,95,127,171,175,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,6310449217189,0,32879554885891,[(9, -9301949407626),(3, 19051993458)],[11,15,31,43,47,63,95,127,171,175,191,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,3203448750161,0,20451553017779,[(9, 19051993458),(5, 19051993458)],[13,15,31,47,63,95,127,175,191,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,6304098552703,0,32854152227947,[(13, -12402599210168),(11, 25402657944),(7, 25402657944)],[15,31,47,63,95,127,175,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,121073413839,0,1939026533627,[(7, 24757503213400)],[23,31,55,63,95,127,183,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨11,114722749353,0,1907273211197,[(23, 31753322430),(15, 30946879016750)],[31,63,95,127,191,255]⟩] (List.replicate 2 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,7516684603296,0,39089371999244,[(2, -2387068114270)],[34,35,39,43,47,55,63,127,163,167,171,175,183,191,255]⟩] [⟨13,7510333938810,0,39070320005786,[(34, 19051993458),(3, -3580602171405)],[35,39,43,47,55,63,127,163,167,171,175,183,191,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨14,7503983274324,0,39044917347842,[(35, 25402657944),(7, -4774136228540)],[39,47,55,63,127,167,175,183,191,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨15,7503983274324,0,46427827208327,[(35, 25402657944),(11, -4774136228540)],[43,47,63,127,171,175,191,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨16,7497632609838,0,46396073885897,[(43, 31753322430),(39, 31753322430),(15, -5967670285675)],[47,63,127,175,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨17,1314607470974,0,8098038331092,[(39, 30946879016750),(23, -5967670285675)],[55,63,127,183,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨18,1308256806488,0,9259819065797,[(55, 38103986916),(47, 37136254820100),(31, -7161204342810)],[63,127,191,255]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨19,12701328972,0,1295144688911,[(31, 612128522286)],[95,127,255]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨20,1206235386107,0,9649883088856,[(95, -8354738399945),(63, 714149942667)],[127,255]⟩] (List.replicate 35 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨21,6304098552703,0,38028634156980,[(35, 4824941544428)],[163,167,171,175,183,191,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨22,6297747888217,0,37996880834550,[(163, 31753322430),(39, 6031176930535)],[167,175,183,191,255]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨23,6297747888217,0,44179905973414,[(163, 31753322430),(43, 6031176930535)],[171,175,191,255]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨24,6291397223731,0,44141801986498,[(171, 38103986916),(167, 38103986916),(47, 7237412316642)],[175,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨25,108372084867,0,860626014450,[(167, 37136254820100),(55, 7237412316642)],[183,191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨26,102021420381,0,816171363048,[(183, 44454651402),(175, 43325630623450),(63, 8443647702749)],[191,255]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨27,0,0,0,[(191, 816171363048),(127, 9649883088856)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,95,127,163,167,171,175,183,191]⟩
def initial : Sparse.Cells := [(27, 147, 720257940659451),(26, 96, 548236745743672),(25, 18, 34049674939395),(24, 38, -1197709591097658),(23, 9, -279996016415043),(22, 9, -279996016415043),(21, 3, -92155854942033),(20, 51, -398475293468485),(19, 11, -62115775151409),(18, 40, -273023393624361),(17, 9, -85317312876240),(16, 20, -783151676364900),(15, 6, -224122483023510),(14, 6, -224122483023510),(13, 3, -106630679575317),(12, 1, -33727021881807),(11, 11, -68849188896555),(10, 3, -28973093096205),(9, 8, -287546387901640),(8, 2, -56402399956158),(7, 3, -103245602736405),(6, 1, -28220251971537),(5, 3, -103245602736405),(4, 1, -28220251971537),(3, 2, -65761505344158),(2, 1, -31339953767537),(1, 1, -28232953300509),(0, 1, -28239303964995)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,15,[]⟩,⟨3,15,[]⟩,⟨5,17,[]⟩,⟨7,15,[]⟩,⟨9,8,[]⟩,⟨11,6,[]⟩,⟨13,6,[]⟩,⟨15,5,[]⟩]
def batchB008 : List Choice := [⟨23,35,[1,2]⟩,⟨31,4,[]⟩,⟨34,0,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,1,[]⟩,⟨63,0,[]⟩,⟨95,1,[]⟩,⟨127,0,[]⟩,⟨163,0,[]⟩,⟨167,0,[]⟩,⟨171,0,[]⟩,⟨175,0,[]⟩,⟨183,0,[]⟩,⟨191,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB008)⟩
end NOTTKernel.R04190

namespace NOTTKernel.R04190
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R04190

namespace NOTTKernel.R04190
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R04190

namespace NOTTKernel.R04190
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R04190

namespace NOTTKernel.R04190
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04190

namespace NOTTKernel.R04190
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB008 : batchB008.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04190

namespace NOTTKernel.R04190
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB008)
end NOTTKernel.R04190

namespace NOTTKernel.R04190
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,2,31,35],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R04190
