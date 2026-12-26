import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R03552
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,5,7,31,127],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10008353898225,[],[[642671083741900000,0,1,2],[178664458129100000,4,1,2],[1786644581291000000,27,8688],[10442372780000000,1,0],[10442372780000000,1,1],[10442372780000000,1,2],[10442372780000000,1,3],[10442372780000000,1,4],[10442372780000000,1,5],[10442372780000000,1,6],[10442372780000000,1,7]]⟩
def wire : List Int := (([8,6,-17021089304640,21,0,0,0,1925066205031,-10719867487746,0,1,1,0,2054089693271,-10719867487746,1,0,-129023488240,2,1,1,7309660945,0,1,0,1917756544086,3,2,1,136333149185,0,2,2,-258046976480,1,3835513088172,5,2,1,3709622311767,-10719867487746,1,1,3115645600427,7,3,1,1791865767681] ++ [0,2,5,5753269632258,3,-4966597855488,9,2,1,2053045455993,-10719867487746,1,1,2088474556,11,3,1,135288911907,0,2,9,5753269632258,3,3132711834,13,3,1,3708578074489,-10719867487746,2,9,1460112981931,5,3132711834,15,4,1,1790821530403,0,3,13,7671026176344,11,-6622130473984,7,4176949112,21,3]) ++ ([1,3708578074489,-10719867487746,1,5,3132711834,23,4,1,1790821530403,0,2,21,7671026176344,7,4176949112,29,4,1,3707533837211,-10719867487746,2,21,4176949112,13,4176949112,31,5,1,1789777293125,0,3,29,9588782720430,23,5221186390,15,5221186390,39,4,1,1790821530403,0,1,7,4176949112,47,5] ++ ([1,1789777293125,0,2,39,5221186390,15,5221186390,55,5,1,1789777293125,0,2,39,5221186390,23,5221186390,63,6,1,1788733055847,0,3,55,6265423668,47,6265423668,31,6265423668,95,6,1,1788733055847,0,1,31,6265423668,127,7,1,1787688818569,0,2,95,7309660946,63,7309660946] ++ [255,8,1,0,0,1,127,14301510548552])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,21,23,29,31,39,47,55,63,95,127,255],21,255,-17021089304640,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1925066205031,-10719867487746,9361018625012,[],[0,1,2,3,5,7,9,11,13,15,21,23,29,31,39,47,55,63,95,127,255]⟩] [⟨1,2054089693271,-10719867487746,11536822145578,[(0, -129023488240)],[1,3,5,7,9,11,13,15,21,23,29,31,39,47,55,63,95,127,255]⟩]) (HAppend.hAppend [⟨2,7309660945,0,7443262080926,[(0, 1917756544086)],[2,3,7,11,15,23,31,39,47,55,63,95,127,255]⟩] [⟨3,136333149185,0,7701309057406,[(2, -258046976480),(1, 3835513088172)],[3,7,11,15,23,31,39,47,55,63,95,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,3709622311767,-10719867487746,20077753400926,[(1, 3115645600427)],[5,7,13,15,21,23,29,31,39,47,55,63,95,127,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,1791865767681,0,14324483768668,[(5, 5753269632258),(3, -4966597855488)],[7,15,23,31,39,47,55,63,95,127,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,2053045455993,-10719867487746,13451445977830,[(1, 2088474556)],[9,11,13,15,29,31,47,63,95,127,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,135288911907,0,7698176345572,[(9, 5753269632258),(3, 3132711834)],[11,15,31,47,63,95,127,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,3708578074489,-10719867487746,21991332995900,[(9, 1460112981931),(5, 3132711834)],[13,15,29,31,47,63,95,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,1790821530403,0,14320306819556,[(13, 7671026176344),(11, -6622130473984),(7, 4176949112)],[15,31,47,63,95,127,255]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨10,3708578074489,-10719867487746,21991332995900,[(5, 3132711834)],[21,23,29,31,55,63,95,127,255]⟩] (List.replicate 1 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨11,1790821530403,0,14320306819556,[(21, 7671026176344),(7, 4176949112)],[23,31,55,63,95,127,255]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨12,3707533837211,-10719867487746,23903868353596,[(21, 4176949112),(13, 4176949112)],[29,31,63,95,127,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,1789777293125,0,14315085633166,[(29, 9588782720430),(23, 5221186390),(15, 5221186390)],[31,63,95,127,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨14,1790821530403,0,14320306819556,[(7, 4176949112)],[39,47,55,63,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,1789777293125,0,14315085633166,[(39, 5221186390),(15, 5221186390)],[47,63,127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,1789777293125,0,14315085633166,[(39, 5221186390),(23, 5221186390)],[55,63,127,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,1788733055847,0,14308820209498,[(55, 6265423668),(47, 6265423668),(31, 6265423668)],[63,127,255]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,1788733055847,0,14308820209498,[(31, 6265423668)],[95,127,255]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨19,1787688818569,0,14301510548552,[(95, 7309660946),(63, 7309660946)],[127,255]⟩] (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨20,0,0,0,[(127, 14301510548552)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,21,23,29,31,39,47,55,63,95,127]⟩
def initial : Sparse.Cells := [(20, 48, 40372177033649),(19, 48, -646100329296847),(18, 15, -189239111323150),(17, 33, -457212081699105),(16, 7, -100079443730699),(15, 11, -168006304271280),(14, 3, -46877841865577),(13, 15, -189333092678170),(12, 3, -75897651913533),(11, 4, -53238150169852),(10, 1, -24751201968365),(9, 8, -121185895455993),(8, 2, -51158980792504),(7, 3, -40064468704140),(6, 1, -27867891806070),(5, 3, -46890372712913),(4, 1, -24754334680199),(3, 2, -28675979441742),(2, 1, -15103332760554),(1, 1, -27869980280626),(0, 1, -27740956792386)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,37,[]⟩,⟨3,10,[]⟩,⟨5,1,[]⟩,⟨7,0,[]⟩,⟨9,11,[]⟩,⟨11,2,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨29,0,[]⟩,⟨31,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R03552

namespace NOTTKernel.R03552
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R03552

namespace NOTTKernel.R03552
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R03552

namespace NOTTKernel.R03552
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R03552

namespace NOTTKernel.R03552
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03552

namespace NOTTKernel.R03552
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R03552

namespace NOTTKernel.R03552
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,5,7,31,127],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R03552
