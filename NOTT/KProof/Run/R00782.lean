import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00782
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,5,5,37],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10072841334342,[],[[107417137827400000,4,1,2],[35428702853320000,7,4,5],[1954626040491000000000,5,5,6],[920044025531000,12,3,5],[125414413518600000000,25,6,20,157],[104059049060000000,1,0],[104059049060000000,1,1],[104059049060000000,1,2],[104059049060000000,1,3],[104059049060000000,1,4],[104059049060000000,1,5],[104059049060000000,1,6]]⟩
def wire : List Int := (([7,4,-17226947922758,30,0,0,0,2659329281050,0,0,1,1,1,2727123052483,0,1,0,-67793771433,2,1,1,1496552321532,0,1,0,1162776959518,3,2,1,1564346092965,0,2,2,-135587542866,1,2325553919036,5,2,1,6547895299424,0,1,1,-7641544493882,7,3,1,5385118339906] ++ ([0,2,5,3488330878554,3,-11462316740823,9,2,1,1796673122046,0,1,1,1860899860874,11,3,1,633896162528,0,2,9,3488330878554,3,2791349791311,13,3,1,5617445368987,0,2,9,-11462316740823,5,2791349791311,15,4,1,4454668409469,0,3,13,4651107838072,11,-15283088987764,7,3721799721748,21,3] ++ [1,2114038699767,0,1,5,13301569798971,23,4,1,951261740249,0,2,21,4651107838072,7,17735426398628,29,4,1,1183588769330,0,2,21,3721799721748,13,17735426398628,31,5,1,20811809812,0,3,29,5813884797590,23,4652249652185,15,22169282998285,37,3,1,7091151624399,0,1,5,-1629768974925,39,4])) ++ (([1,5928374664881,0,2,37,4651107838072,7,-2173025299900,45,4,1,6160701693962,0,2,37,3721799721748,13,-2173025299900,47,5,1,4997924734444,0,3,45,5813884797590,39,4652249652185,15,-2716281624875,53,4,1,2657295024742,0,2,37,17735426398628,21,-2173025299900,55,5,1,1494518065224,0,3,53,5813884797590] ++ [39,22169282998285,23,-2716281624875,61,5,1,1726845094305,0,3,53,4652249652185,45,22169282998285,29,-2716281624875,63,6,1,564068134787,0,4,61,6976661757108,55,5582699582622,47,26603139597942,31,-3259537949850,101,4,1,6527083489612,0,1,37,2256272539148,103,5,1,5364306530094,0,2,101,5813884797590,39,2820340673935]) ++ ([109,5,1,5596633559175,0,2,101,4652249652185,45,2820340673935,111,6,1,4433856599657,0,3,109,6976661757108,103,5582699582622,47,3384408808722,117,5,1,2093226889955,0,2,101,22169282998285,53,2820340673935,119,6,1,930449930437,0,3,117,6976661757108,103,26603139597942,55,3384408808722,125,6,1,1162776959518] ++ [0,3,117,5582699582622,109,26603139597942,61,3384408808722,127,7,1,0,0,4,125,8139438716626,119,6513149513059,111,31036996197599,63,3948476943509])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,21,23,29,31,37,39,45,47,53,55,61,63,101,103,109,111,117,119,125,127],30,127,-17226947922758,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2659329281050,0,11393672212143,[],[0,1,2,3,5,7,9,11,13,15,21,23,29,31,37,39,45,47,53,55,61,63,101,103,109,111,117,119,125,127]⟩] (HAppend.hAppend [⟨1,2727123052483,0,12692036714527,[(0, -67793771433)],[1,3,5,7,9,11,13,15,21,23,29,31,37,39,45,47,53,55,61,63,101,103,109,111,117,119,125,127]⟩] [⟨2,1496552321532,0,10230895252625,[(0, 1162776959518)],[2,3,7,11,15,23,31,39,47,55,63,103,111,119,127]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,1564346092965,0,10366482795491,[(2, -135587542866),(1, 2325553919036)],[3,7,11,15,23,31,39,47,55,63,103,111,119,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,6547895299424,0,23293866282887,[(1, -7641544493882)],[5,7,13,15,21,23,29,31,37,39,45,47,53,55,61,63,101,103,109,111,117,119,125,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,5385118339906,0,23076615044472,[(5, 3488330878554),(3, -11462316740823)],[7,15,23,31,39,47,55,63,103,111,119,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,1796673122046,0,11063463882734,[(1, 1860899860874)],[9,11,13,15,29,31,45,47,61,63,109,111,125,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,633896162528,0,7575133004180,[(9, 3488330878554),(3, 2791349791311)],[11,15,31,47,63,111,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,5617445368987,0,24238250189877,[(9, -11462316740823),(5, 2791349791311)],[13,15,29,31,45,47,61,63,109,111,125,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,4454668409469,0,22858221991944,[(13, 4651107838072),(11, -15283088987764),(7, 3721799721748)],[15,31,47,63,111,127]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,2114038699767,0,9992296483916,[(5, 13301569798971)],[21,23,29,31,53,55,61,63,117,119,125,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨11,951261740249,0,5341188645844,[(21, 4651107838072),(7, 17735426398628)],[23,31,55,63,119,127]⟩] (List.replicate 5 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨12,1183588769330,0,6502823791249,[(21, 3721799721748),(13, 17735426398628)],[29,31,61,63,125,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨13,20811809812,0,688938993659,[(29, 5813884797590),(23, 4652249652185),(15, 22169282998285)],[31,63,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨14,7091151624399,0,33080487722349,[(5, -1629768974925)],[37,39,45,47,53,55,61,63,101,103,109,111,117,119,125,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨15,5928374664881,0,31700459524416,[(37, 4651107838072),(7, -2173025299900)],[39,47,55,63,103,111,119,127]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨16,6160701693962,0,33094421698902,[(37, 3721799721748),(13, -2173025299900)],[45,47,61,63,109,111,125,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,4997924734444,0,30551616541451,[(45, 5813884797590),(39, 4652249652185),(15, -2716281624875)],[47,63,111,127]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨18,2657295024742,0,15345061323721,[(37, 17735426398628),(21, -2173025299900)],[53,55,61,63,117,119,125,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,1494518065224,0,9531176526131,[(53, 5813884797590),(39, 22169282998285),(23, -2716281624875)],[55,63,119,127]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨20,1726845094305,0,10925138700617,[(53, 4652249652185),(45, 22169282998285),(29, -2716281624875)],[61,63,125,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨21,564068134787,0,3948476943509,[(61, 6976661757108),(55, 5582699582622),(47, 26603139597942),(31, -3259537949850)],[63,127]⟩]) (HAppend.hAppend (List.replicate 37 (default : Site)) [⟨22,6527083489612,0,35659094268452,[(37, 2256272539148)],[101,103,109,111,117,119,125,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨23,5364306530094,0,33116289111001,[(101, 5813884797590),(39, 2820340673935)],[103,111,119,127]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨24,5596633559175,0,34742578314568,[(101, 4652249652185),(45, 2820340673935)],[109,111,125,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨25,4433856599657,0,31036996197599,[(109, 6976661757108),(103, 5582699582622),(47, 3384408808722)],[111,127]⟩] (List.replicate 5 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨26,2093226889955,0,13489811270167,[(101, 22169282998285),(53, 2820340673935)],[117,119,125,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨27,930449930437,0,6513149513059,[(117, 6976661757108),(103, 26603139597942),(55, 3384408808722)],[119,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨28,1162776959518,0,8139438716626,[(117, 5582699582622),(109, 26603139597942),(61, 3384408808722)],[125,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨29,0,0,0,[(125, 8139438716626),(119, 6513149513059),(111, 31036996197599),(63, 3948476943509)],[127]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,21,23,29,31,37,39,45,47,53,55,61,63,101,103,109,111,117,119,125]⟩
def initial : Sparse.Cells := [(29, 105, 674613742117386),(28, 15, -9019599965193),(27, 18, -9031528899561),(26, 3, -19138188731067),(25, 24, -445414327442140),(24, 4, -87427911961812),(23, 5, -111190093427572),(22, 1, -24309782623850),(21, 48, -35663875590980),(20, 8, -52689426881724),(19, 10, -66493018089176),(18, 2, -22638370453372),(17, 15, -353382599125128),(16, 3, -76231401011952),(15, 4, -103975558297052),(14, 1, -26566055162998),(13, 15, -24893146099416),(12, 3, -21483158841000),(11, 4, -29318864427572),(10, 1, -11634716389102),(9, 8, -187496039818634),(8, 2, -49041094970902),(7, 3, -37531757653402),(6, 1, -15433841833317),(5, 3, -75541535072426),(4, 1, -24936286188073),(3, 2, -31168946281261),(2, 1, -16064170963240),(1, 1, -17294741694191),(0, 1, -17226947922758)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,4,[]⟩,⟨2,10,[]⟩,⟨3,4,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨9,2,[]⟩,⟨11,1,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨21,4,[]⟩,⟨23,2,[]⟩,⟨29,2,[]⟩,⟨31,1,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨45,0,[]⟩,⟨47,0,[]⟩,⟨53,0,[]⟩,⟨55,0,[]⟩,⟨61,0,[]⟩,⟨63,0,[]⟩,⟨101,0,[]⟩,⟨103,0,[]⟩,⟨109,0,[]⟩,⟨111,0,[]⟩,⟨117,0,[]⟩,⟨119,0,[]⟩,⟨125,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R00782

namespace NOTTKernel.R00782
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00782

namespace NOTTKernel.R00782
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00782

namespace NOTTKernel.R00782
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00782

namespace NOTTKernel.R00782
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00782

namespace NOTTKernel.R00782
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R00782

namespace NOTTKernel.R00782
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,5,5,37],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00782
