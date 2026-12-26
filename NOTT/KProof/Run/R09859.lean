import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09859
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,5,3,15,13,5],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10008670022921,[],[[729589372165500000,0,1,2],[75768675058800000,4,1,2],[5793345372550000,7,5,6],[6650882160840000,7,6,7],[70199677441900000,6,7],[10837528650000000,1,0],[10837528650000000,1,1],[10837528650000000,1,2],[10837528650000000,1,3],[10837528650000000,1,4],[10837528650000000,1,5],[10837528650000000,1,6],[10837528650000000,1,7]]⟩
def wire : List Int := (([8,7,-8600349193645,31,0,0,0,765826392777,0,0,1,1,0,819902235355,0,1,0,-54075842578,2,1,0,-48103706118,0,1,0,813930098895,3,2,1,5972136460,0,2,2,-108151685156,1,1627860197790,5,2,1,1751939013765,0,1,1,5431820164835,7,3,1,938008914870] ++ ([0,2,5,2441790296685,3,-2796110335230,13,3,1,1894848860135,0,1,5,-428729539110,15,4,1,1080918761240,0,2,13,3255720395580,7,-571639385480,19,3,1,4888383595,0,1,3,3251258595,23,4,1,936925162005,0,2,19,-3728147113640,7,4335011460,31,5,1,1079835008375,0,2] ++ [23,-714549231850,15,5418764325,47,5,1,356506871886,0,1,15,3622059446770,63,6,1,355423119021,0,2,47,6502517190,31,4346471336124,77,4,1,1642703752334,0,1,13,1008580431204,79,5,1,828773653439,0,2,77,4069650494475,15,1260725539005,95,6,1,827689900574,0,2,79,6502517190])) ++ (([31,1512870646806,111,6,1,104361764085,0,2,79,4346471336124,47,1512870646806,127,7,1,103278011220,0,3,111,7586270055,95,5070883225478,63,1765015754607,133,3,1,1648661002545,0,1,5,309834033660,135,4,1,834730903650,0,2,133,3255720395580,7,413112044880,141,4,1,1791570848915,0,2] ++ [133,-571639385480,13,413112044880,143,5,1,977640750020,0,3,141,4069650494475,135,-714549231850,15,516390056100,151,5,1,833647150785,0,2,135,5418764325,23,516390056100,159,6,1,976556997155,0,3,151,-857459078220,143,6502517190,31,619668067320,175,6,1,253228860666,0,2,143,4346471336124,47,619668067320]) ++ ([191,7,1,252145107801,0,3,175,7586270055,159,5070883225478,63,722946078540,205,5,1,1539425741114,0,2,141,1260725539005,77,516390056100,207,6,1,725495642219,0,3,205,4883580593370,143,1512870646806,79,619668067320,223,7,1,724411889354,0,3,207,7586270055,159,1765015754607,95,722946078540,239,7] ++ [1,1083752865,0,3,207,5070883225478,175,1765015754607,111,722946078540,255,8,1,0,0,4,239,8670022920,223,5795295114832,191,2017160862408,127,826224089760])))
def view : Image := ⟨[0,1,2,3,5,7,13,15,19,23,31,47,63,77,79,95,111,127,133,135,141,143,151,159,175,191,205,207,223,239,255],31,255,-8600349193645,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,765826392777,0,3204044507335,[],[0,1,2,3,5,7,13,15,19,23,31,47,63,77,79,95,111,127,133,135,141,143,151,159,175,191,205,207,223,239,255]⟩] (HAppend.hAppend [⟨1,819902235355,0,4126126291386,[(0, -54075842578)],[1,3,5,7,13,15,19,23,31,47,63,77,79,95,111,127,133,135,141,143,151,159,175,191,205,207,223,239,255]⟩] [⟨2,-48103706118,0,2390114408440,[(0, 813930098895)],[2,3,7,15,19,23,31,47,63,79,95,111,127,135,143,151,159,175,191,207,223,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,5972136460,0,2498266093596,[(2, -108151685156),(1, 1627860197790)],[3,7,15,19,23,31,47,63,79,95,111,127,135,143,151,159,175,191,207,223,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,1751939013765,0,7736697106241,[(1, 5431820164835)],[5,7,13,15,23,31,47,63,77,79,95,111,127,133,135,141,143,151,159,175,191,205,207,223,239,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,938008914870,0,5294906809556,[(5, 2441790296685),(3, -2796110335230)],[7,15,23,31,47,63,79,95,111,127,135,143,151,159,175,191,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨6,1894848860135,0,9122266590616,[(5, -428729539110)],[13,15,31,47,63,77,79,95,111,127,141,143,159,175,191,205,207,223,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,1080918761240,0,5866546195036,[(13, 3255720395580),(7, -571639385480)],[15,31,47,63,79,95,111,127,143,159,175,191,207,223,239,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨8,4888383595,0,2495014835001,[(3, 3251258595)],[19,23,31,63,95,127,151,159,191,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨9,936925162005,0,6223161948641,[(19, -3728147113640),(7, 4335011460)],[23,31,63,95,127,151,159,191,223,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,1079835008375,0,6937711180491,[(23, -714549231850),(15, 5418764325)],[31,63,95,127,159,191,223,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨11,356506871886,0,2244486748266,[(15, 3622059446770)],[47,63,111,127,175,191,239,255]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨12,355423119021,0,2591239844367,[(47, 6502517190),(31, 4346471336124)],[63,127,191,255]⟩] (List.replicate 13 (default : Site))) (HAppend.hAppend [⟨13,1642703752334,0,9147737932059,[(13, 1008580431204)],[77,79,95,111,127,205,207,223,239,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨14,828773653439,0,5078087437584,[(77, 4069650494475),(15, 1260725539005)],[79,95,111,127,207,223,239,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨15,827689900574,0,5897107315238,[(79, 6502517190),(31, 1512870646806)],[95,127,223,255]⟩] (List.replicate 15 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨16,104361764085,0,731616101460,[(79, 4346471336124),(47, 1512870646806)],[111,127,239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨17,103278011220,0,826224089760,[(111, 7586270055),(95, 5070883225478),(63, 1765015754607)],[127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨18,1648661002545,0,8661328277381,[(5, 309834033660)],[133,135,141,143,151,159,175,191,205,207,223,239,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨19,834730903650,0,5405607881801,[(133, 3255720395580),(7, 413112044880)],[135,143,151,159,175,191,207,223,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨20,1791570848915,0,10189807608126,[(133, -571639385480),(13, 413112044880)],[141,143,159,175,191,205,207,223,239,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨21,977640750020,0,6120157113651,[(141, 4069650494475),(135, -714549231850),(15, 516390056100)],[143,159,175,191,207,223,239,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨22,833647150785,0,6230585009666,[(135, 5418764325),(23, 516390056100)],[151,159,191,223,255]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨23,976556997155,0,7088044087886,[(151, -857459078220),(143, 6502517190),(31, 619668067320)],[159,191,223,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨24,253228860666,0,1773685777527,[(143, 4346471336124),(47, 619668067320)],[175,191,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨25,252145107801,0,2017160862408,[(175, 7586270055),(159, 5070883225478),(63, 722946078540)],[191,255]⟩]) (HAppend.hAppend (List.replicate 13 (default : Site)) [⟨26,1539425741114,0,9963133841768,[(141, 1260725539005),(77, 516390056100)],[205,207,223,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨27,725495642219,0,5079553248398,[(205, 4883580593370),(143, 1512870646806),(79, 619668067320)],[207,223,239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨28,724411889354,0,5795295114832,[(207, 7586270055),(159, 1765015754607),(95, 722946078540)],[223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨29,1083752865,0,8670022920,[(207, 5070883225478),(175, 1765015754607),(111, 722946078540)],[239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨30,0,0,0,[(239, 8670022920),(223, 5795295114832),(191, 2017160862408),(127, 826224089760)],[255]⟩]))))))).toArray,[3,5,7,13,15,19,23,31,47,63,77,79,95,111,127,133,135,141,143,151,159,175,191,205,207,223,239]⟩
def initial : Sparse.Cells := [(30, 192, 263185531204410),(29, 41, 86082249138716),(28, 60, -223029272602983),(27, 18, -32877217721645),(26, 3, -6327545434010),(25, 55, -70292350179165),(24, 14, -5465636126006),(23, 28, -175935870720068),(22, 9, -60760352990761),(21, 10, -42492556508746),(20, 2, -6722632588826),(19, 4, -19711885171010),(18, 1, -2912770837728),(17, 36, -18336187645598),(16, 9, 1932469656405),(15, 14, -73894423250816),(14, 5, -16934904363659),(13, 1, -2642753979294),(12, 13, -40380080448265),(11, 4, -8916465247780),(10, 9, -70607867294361),(9, 5, -43652093157551),(8, 2, -14914633101149),(7, 4, -23404703034860),(6, 1, -3651334410498),(5, 3, -21294170863502),(4, 1, -3222604871388),(3, 2, -14921135618339),(2, 1, -7786419094750),(1, 1, -8654425036223),(0, 1, -8600349193645)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,30,[]⟩,⟨5,3,[]⟩,⟨7,2,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨19,10,[]⟩,⟨23,4,[]⟩,⟨31,2,[]⟩,⟨47,0,[]⟩,⟨63,1,[]⟩,⟨77,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨133,0,[]⟩,⟨135,0,[]⟩,⟨141,0,[]⟩,⟨143,0,[]⟩,⟨151,0,[]⟩,⟨159,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨205,0,[]⟩,⟨207,0,[]⟩,⟨223,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R09859

namespace NOTTKernel.R09859
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09859

namespace NOTTKernel.R09859
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09859

namespace NOTTKernel.R09859
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09859

namespace NOTTKernel.R09859
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09859

namespace NOTTKernel.R09859
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R09859

namespace NOTTKernel.R09859
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,5,3,15,13,5],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09859
