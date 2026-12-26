import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00928
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,3,23,119],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10027452144224,[],[[144608572084800000,3,3,4,3],[42769571395760000,7,4,5],[1877964332612000000000,5,5,7],[119949640348200000000,25,7,20,173],[34315180280000000,1,0],[34315180280000000,1,1],[34315180280000000,1,2],[34315180280000000,1,3],[34315180280000000,1,4],[34315180280000000,1,5],[34315180280000000,1,6],[34315180280000000,1,7]]⟩
def wire : List Int := (([8,4,-18848697630043,24,0,0,0,2426444951186,0,0,1,1,1,2557499405197,0,1,0,-131054454011,2,1,1,2423013433158,0,1,0,3431518028,3,2,1,5495069916823,0,2,2,-6144112967330,1,-5875141023252,5,2,1,2554067887169,0,1,1,6863036056,7,3,1,5491638398795] ++ [0,2,5,-8812711534878,3,10294554084,9,2,1,973496194283,0,1,1,3168006421828,11,3,1,3911066705909,0,2,9,-8812711534878,3,4752009632742,13,3,1,970064676255,0,2,9,10294554084,5,4752009632742,15,4,1,3907635187881,0,3,13,-11750282046504,11,13726072112,7,6336012843656,23,4]) ++ ([1,1594297764998,0,1,7,15589362535188,31,5,1,10294554084,0,2,23,7920016054570,15,19486703168985,35,3,1,6012666873147,0,1,3,-1552790868972,39,4,1,6009235355119,0,2,35,13726072112,7,-2070387825296,43,4,1,4428663662233,0,2,35,6336012843656,11,-2070387825296,47,5,1,4425232144205] ++ ([0,3,43,17157590140,39,7920016054570,15,-2587984781620,55,5,1,2111894721322,0,2,39,19486703168985,23,-2587984781620,63,6,1,527891510408,0,3,55,9504019265484,47,23384043802782,31,-3105581737944,87,5,1,1590866246970,0,1,23,17157590140,95,6,1,6863036056,0,2,87,9504019265484,31,20589108168] ++ [119,6,1,2108463203294,0,2,87,-3105581737944,55,20589108168,127,7,1,524459992380,0,3,119,11088022476398,95,-3623178694268,63,24020626196,247,7,1,1584003210914,0,1,119,3671219946660,255,8,1,0,0,2,247,12672025687312,127,4195679939040])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,87,95,119,127,247,255],24,255,-18848697630043,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2426444951186,0,11376757997322,[],[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,87,95,119,127,247,255]⟩] [⟨1,2557499405197,0,11507812451333,[(0, -131054454011)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,87,95,119,127,247,255]⟩]) (HAppend.hAppend [⟨2,2423013433158,0,17968650529452,[(0, 3431518028)],[2,3,7,11,15,23,31,35,39,43,47,55,63,87,95,119,127,247,255]⟩] (HAppend.hAppend [⟨3,5495069916823,0,24112763496782,[(2, -6144112967330),(1, -5875141023252)],[3,7,11,15,23,31,35,39,43,47,55,63,87,95,119,127,247,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,2554067887169,0,13081521108163,[(1, 6863036056)],[5,7,13,15,23,31,39,47,55,63,87,95,119,127,247,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,5491638398795,0,24102468942698,[(5, -8812711534878),(3, 10294554084)],[7,15,23,31,39,47,55,63,87,95,119,127,247,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨6,973496194283,0,8339806029505,[(1, 3168006421828)],[9,11,13,15,31,43,47,63,95,127,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,3911066705909,0,20093519594037,[(9, -8812711534878),(3, 4752009632742)],[11,15,31,43,47,63,95,127,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨8,970064676255,0,8329511475421,[(9, 10294554084),(5, 4752009632742)],[13,15,31,47,63,95,127,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,3907635187881,0,20079793521925,[(13, -11750282046504),(11, 13726072112),(7, 6336012843656)],[15,31,47,63,95,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,1594297764998,0,8513106407510,[(7, 15589362535188)],[23,31,55,63,87,95,119,127,247,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨11,10294554084,0,593090352940,[(23, 7920016054570),(15, 19486703168985)],[31,63,95,127,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,6012666873147,0,33224149071817,[(3, -1552790868972)],[35,39,43,47,55,63,119,127,247,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,6009235355119,0,33210422999705,[(35, 13726072112),(7, -2070387825296)],[39,47,55,63,119,127,247,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨14,4428663662233,0,27620901958158,[(35, 6336012843656),(11, -2070387825296)],[43,47,63,127,255]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨15,4425232144205,0,27603744368018,[(43, 17157590140),(39, 7920016054570),(15, -2587984781620)],[47,63,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,2111894721322,0,13723719830720,[(39, 19486703168985),(23, -2587984781620)],[55,63,119,127,247,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,527891510408,0,4219700565236,[(55, 9504019265484),(47, 23384043802782),(31, -3105581737944)],[63,127,255]⟩] (List.replicate 23 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨18,1590866246970,0,10076520510256,[(23, 17157590140)],[87,95,119,127,247,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨19,6863036056,0,572501244772,[(87, 9504019265484),(31, 20589108168)],[95,127,255]⟩] (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨20,2108463203294,0,15283702415438,[(87, -3105581737944),(55, 20589108168)],[119,127,247,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨21,524459992380,0,4195679939040,[(119, 11088022476398),(95, -3623178694268),(63, 24020626196)],[127,255]⟩] (List.replicate 119 (default : Site)))) (HAppend.hAppend [⟨22,1584003210914,0,12672025687312,[(119, 3671219946660)],[247,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨23,0,0,0,[(247, 12672025687312),(127, 4195679939040)],[255]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,87,95,119,127,247]⟩
def initial : Sparse.Cells := [(23, 73, 196413142548693),(22, 11, -77472819693951),(21, 62, -125638476538268),(20, 11, -117856239107211),(19, 14, -30286379488012),(18, 3, -30789723285375),(17, 37, -49628366632923),(16, 8, -77914483473348),(15, 18, -406262232427202),(14, 5, -111453701831442),(13, 5, -136742848917618),(12, 2, -52949853924595),(11, 11, -28235194188937),(10, 3, -30841196055795),(9, 8, -177047671648732),(8, 2, -30022330523398),(7, 3, -64964710118271),(6, 1, -15811745662226),(5, 3, -77609283661359),(4, 1, -18972889047998),(3, 2, -49844272186651),(2, 1, -18845266112015),(1, 1, -18979752084054),(0, 1, -18848697630043)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,10,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,2,[]⟩,⟨7,0,[]⟩,⟨9,10,[]⟩,⟨11,4,[]⟩,⟨13,6,[]⟩,⟨15,5,[]⟩,⟨23,6,[]⟩,⟨31,4,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨87,2,[]⟩,⟨95,1,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩,⟨247,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R00928

namespace NOTTKernel.R00928
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00928

namespace NOTTKernel.R00928
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00928

namespace NOTTKernel.R00928
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00928

namespace NOTTKernel.R00928
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00928

namespace NOTTKernel.R00928
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R00928

namespace NOTTKernel.R00928
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,3,23,119],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00928
