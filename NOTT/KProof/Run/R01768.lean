import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01768
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,23,127],5)
def packet : Insertion.Rows.Replay.Packet := ⟨94248000000000,942495875875040256,[1,1,1,2,1,3,1,3,2,8,3,11,3,11,6,28,3,14,9,51,51],[[30034879552683482400000,0,3,4],[681945548014130400000,0,4,5],[129003990161951520000000,1,7],[50197353570052920000000,22],[12043979876067955200000,23],[19844843800320000000,1,0],[19844843800320000000,1,1],[19844843800320000000,1,2],[19844843800320000000,1,3],[19844843800320000000,1,4],[19844843800320000000,1,5],[19844843800320000000,1,6],[1,33,7,0,501973535700529200000000000],[1,34,7,1,167324511900176400000000000],[1,33,11,0,361319396282038656000000000],[1,34,11,1,120439798760679552000000000],[1,33,13,1,1987679802144305808000000000],[1,34,13,0,993839901072152904000000000],[1,33,15,1,1124386870161737952000000000],[1,34,15,0,140548358770217244000000000],[1,33,23,0,501973535700529200000000000],[1,34,23,1,167324511900176400000000000],[1,33,31,1,622413334461208752000000000],[1,34,31,0,56583030405564432000000000],[1,33,39,0,501973535700529200000000000],[1,34,39,1,167324511900176400000000000],[1,33,47,1,622413334461208752000000000],[1,34,47,0,56583030405564432000000000],[1,33,55,0,1003947071401058400000000000],[1,34,55,1,167324511900176400000000000],[1,33,63,1,240879597521359104000000000],[1,34,63,0,8602842768619968000000000],[1,33,87,0,501973535700529200000000000],[1,34,87,1,167324511900176400000000000],[1,33,95,1,120439798760679552000000000],[1,34,95,0,8602842768619968000000000],[1,33,119,0,1505920607101587600000000000],[1,34,119,1,167324511900176400000000000],[1,33,127,0,1144601210819548944000000000],[1,34,127,1,22443160996461744000000000],[1,33,255,0,1144601210819548944000000000],[1,34,255,1,22443160996461744000000000]]⟩
def wire : List Int := (([8,5,-2376802623048,21,0,0,0,137024556562,0,0,1,1,0,137003500578,0,1,0,21055984,2,1,0,137003500578,0,1,0,21055984,3,2,0,136982444594,0,2,2,42111968,1,42111968,5,2,1,136982444594,0,1,1,42111968,7,3,1,136961388610] ++ [-1775364059717,2,5,63167952,3,63167952,9,2,1,136982444594,0,1,1,42111968,11,3,1,136961388610,-1277902966224,2,9,63167952,3,63167952,13,3,1,136961388610,10544944201173,2,9,63167952,5,63167952,15,4,1,136940332626,1491260915565,3,13,84223936,11,84223936,7,84223936,23,4]) ++ ([1,136940332626,-1775364059717,1,7,3186876469149,31,5,1,136919276642,600363195034,2,23,105279920,15,105279920,39,4,1,136940332626,-1775364059717,1,7,72440724659,47,5,1,136919276642,600363195034,2,39,105279920,15,72461780643,55,5,1,136919276642,-1775364059717,2,39,3186897525133,23,105279920,63,6,1,136898220658] ++ ([91278783301,3,55,126335904,47,126335904,31,126335904,87,5,1,136919276642,-1775364059717,1,23,105279920,95,6,1,136898220658,91278783301,2,87,126335904,31,126335904,119,6,1,136898220658,-1775364059717,2,87,126335904,55,126335904,127,7,1,136877164674,-238128777231,3,119,147391888,95,147391888,63,147391888] ++ [255,8,1,0,-238128777231,1,127,1095017317392])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,255],21,255,-2376802623048,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,137024556562,0,1095606884944,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,255]⟩] [⟨1,137003500578,0,1095585828960,[(0, 21055984)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,255]⟩]) (HAppend.hAppend [⟨2,137003500578,0,1095585828960,[(0, 21055984)],[2,3,7,11,15,23,31,39,47,55,63,87,95,119,127,255]⟩] [⟨3,136982444594,0,1095543716992,[(2, 42111968),(1, 42111968)],[3,7,11,15,23,31,39,47,55,63,87,95,119,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,136982444594,0,1095543716992,[(1, 42111968)],[5,7,13,15,23,31,39,47,55,63,87,95,119,127,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,136961388610,-1775364059717,1095480549040,[(5, 63167952),(3, 63167952)],[7,15,23,31,39,47,55,63,87,95,119,127,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,136982444594,0,1095543716992,[(1, 42111968)],[9,11,13,15,31,47,63,95,127,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,136961388610,-1277902966224,1095480549040,[(9, 63167952),(3, 63167952)],[11,15,31,47,63,95,127,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,136961388610,10544944201173,1095480549040,[(9, 63167952),(5, 63167952)],[13,15,31,47,63,95,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,136940332626,1491260915565,1095396325104,[(13, 84223936),(11, 84223936),(7, 84223936)],[15,31,47,63,95,127,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,136940332626,-1775364059717,1095396325104,[(7, 3186876469149)],[23,31,55,63,87,95,119,127,255]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨11,136919276642,600363195034,1095291045184,[(23, 105279920),(15, 105279920)],[31,63,95,127,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨12,136940332626,-1775364059717,1095396325104,[(7, 72440724659)],[39,47,55,63,119,127,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,136919276642,600363195034,1095291045184,[(39, 105279920),(15, 72461780643)],[47,63,127,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨14,136919276642,-1775364059717,1095291045184,[(39, 3186897525133),(23, 105279920)],[55,63,119,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,136898220658,91278783301,1095164709280,[(55, 126335904),(47, 126335904),(31, 126335904)],[63,127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨16,136919276642,-1775364059717,1095291045184,[(23, 105279920)],[87,95,119,127,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,136898220658,91278783301,1095164709280,[(87, 126335904),(31, 126335904)],[95,127,255]⟩] (List.replicate 23 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,136898220658,-1775364059717,1095164709280,[(87, 126335904),(55, 126335904)],[119,127,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨19,136877164674,-238128777231,1095017317392,[(119, 147391888),(95, 147391888),(63, 147391888)],[127,255]⟩] (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨20,0,-238128777231,0,[(127, 1095017317392)],[255]⟩]))))))).toArray,[5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127]⟩
def initial : Sparse.Cells := [(20, 51, 227524115318),(19, 51, -55618359071674),(18, 9, -8467320854823),(17, 14, -12870389825884),(16, 3, -2895175793376),(15, 28, -34288165377285),(14, 6, -5573282084583),(13, 11, -18741437962841),(12, 3, -12238798866606),(11, 11, -9976982735155),(10, 3, -2895491633136),(9, 8, -7082649181144),(8, 2, 16336535828058),(7, 3, -10963737760104),(6, 1, -2376739455096),(5, 3, -12456121040583),(4, 1, -2376739455096),(3, 2, -4753478910192),(2, 1, -2376781567064),(1, 1, -2376781567064),(0, 1, -2376802623048)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨5,31,[]⟩,⟨7,46,[]⟩,⟨9,14,[]⟩]
def batchB003 : List Choice := [⟨11,24,[]⟩,⟨13,0,[]⟩,⟨15,2,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨39,12,[]⟩,⟨47,2,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB003)⟩
end NOTTKernel.R01768

namespace NOTTKernel.R01768
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01768

namespace NOTTKernel.R01768
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01768

namespace NOTTKernel.R01768
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01768

namespace NOTTKernel.R01768
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01768

namespace NOTTKernel.R01768
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01768

namespace NOTTKernel.R01768
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB003)
end NOTTKernel.R01768

namespace NOTTKernel.R01768
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,23,127],5) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01768
