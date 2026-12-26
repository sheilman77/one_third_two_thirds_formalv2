import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06406
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,23,13,127],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10023616209112,[],[[443298969072200000,0,5,6],[139175257731950000,2,5,6],[2783505154639000000,27,8688],[29520261390000000,1,0],[29520261390000000,1,1],[29520261390000000,1,2],[29520261390000000,1,3],[29520261390000000,1,4],[29520261390000000,1,5],[29520261390000000,1,6],[29520261390000000,1,7]]⟩
def wire : List Int := (([8,6,-23950715737687,19,0,0,0,2807121363751,-16701030927834,0,1,1,0,2804169337612,-16701030927834,1,0,2952026139,2,1,1,2804169337612,0,1,0,2952026139,3,2,1,2801217311473,0,2,2,5904052278,1,5904052278,5,2,1,2801217311473,-16701030927834,1,1,5904052278,7,3,1,2798265285334] ++ [0,2,5,8856078417,3,8856078417,9,2,1,2801217311473,-16701030927834,1,1,5904052278,11,3,1,2798265285334,0,2,9,8856078417,3,8856078417,13,3,1,2798265285334,-16701030927834,2,9,8856078417,5,8856078417,15,4,1,2795313259195,0,3,13,11808104556,11,11808104556,7,11808104556,23,4]) ++ ([1,2795313259195,0,1,7,11808104556,31,5,1,2792361233056,0,2,23,14760130695,15,14760130695,55,5,1,8856078417,0,1,23,13932285903890,63,6,1,5904052278,0,2,55,17712156834,31,16718743084668,77,4,1,5578818413834,-16701030927834,1,13,-6689222823278,79,5,1,5575866387695,0,2] ++ [77,14760130695,15,-9469775951778,95,6,1,5572914361556,0,2,79,17712156834,31,-12250329080278,127,7,1,2786457180778,0,2,95,19505200265446,63,-19463871899500,255,8,1,0,0,1,127,22291657446224]))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,55,63,77,79,95,127,255],19,255,-23950715737687,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2807121363751,-16701030927834,16807303868838,[],[0,1,2,3,5,7,9,11,13,15,23,31,55,63,77,79,95,127,255]⟩] [⟨1,2804169337612,-16701030927834,16804351842699,[(0, 2952026139)],[1,3,5,7,9,11,13,15,23,31,55,63,77,79,95,127,255]⟩]) (HAppend.hAppend [⟨2,2804169337612,0,16804351842699,[(0, 2952026139)],[2,3,7,11,15,23,31,55,63,79,95,127,255]⟩] [⟨3,2801217311473,0,16798447790421,[(2, 5904052278),(1, 5904052278)],[3,7,11,15,23,31,55,63,79,95,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2801217311473,-16701030927834,16798447790421,[(1, 5904052278)],[5,7,13,15,23,31,55,63,77,79,95,127,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,2798265285334,0,16789591712004,[(5, 8856078417),(3, 8856078417)],[7,15,23,31,55,63,79,95,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,2801217311473,-16701030927834,19581952945060,[(1, 5904052278)],[9,11,13,15,31,63,77,79,95,127,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,2798265285334,0,19573096866643,[(9, 8856078417),(3, 8856078417)],[11,15,31,63,79,95,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,2798265285334,-16701030927834,19573096866643,[(9, 8856078417),(5, 8856078417)],[13,15,31,63,77,79,95,127,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,2795313259195,0,19561288762087,[(13, 11808104556),(11, 11808104556),(7, 11808104556)],[15,31,63,79,95,127,255]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨10,2795313259195,0,16777783607448,[(7, 11808104556)],[23,31,55,63,95,127,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨11,2792361233056,0,19546528631392,[(23, 14760130695),(15, 14760130695)],[31,63,95,127,255]⟩] (List.replicate 23 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,8856078417,0,2845497703558,[(23, 13932285903890)],[55,63,127,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨13,5904052278,0,2827785546724,[(55, 17712156834),(31, 16718743084668)],[63,127,255]⟩] (List.replicate 13 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,5578818413834,-16701030927834,41829329999199,[(13, -6689222823278)],[77,79,95,127,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨15,5575866387695,0,41814569868504,[(77, 14760130695),(15, -9469775951778)],[79,95,127,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨16,5572914361556,0,41796857711670,[(79, 17712156834),(31, -12250329080278)],[95,127,255]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨17,2786457180778,0,22291657446224,[(95, 19505200265446),(63, -19463871899500)],[127,255]⟩] (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨18,0,0,0,[(127, 22291657446224)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,55,63,77,79,95,127]⟩
def initial : Sparse.Cells := [(18, 35, 82454811394401),(17, 35, -697753199223439),(16, 21, -725889991087812),(15, 10, -328342703971472),(14, 2, -94646514663930),(13, 14, -108978207116993),(12, 3, -29966728717221),(11, 11, -262970788801622),(10, 3, -71763586428891),(9, 8, -191369563810376),(8, 2, -81268069017374),(7, 3, -71799010742559),(6, 1, -40642890587104),(5, 3, -71799010742559),(4, 1, -40642890587104),(3, 2, -47883719318540),(2, 1, -23947763711548),(1, 1, -40648794639382),(0, 1, -40651746665521)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,35,[]⟩,⟨3,27,[]⟩]
def batchB002 : List Choice := [⟨5,75,[]⟩,⟨7,19,[]⟩]
def batchB004 : List Choice := [⟨9,43,[]⟩,⟨11,4,[]⟩,⟨13,14,[]⟩,⟨15,3,[]⟩,⟨23,12,[]⟩,⟨31,2,[]⟩,⟨55,4,[]⟩,⟨63,1,[]⟩,⟨77,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB002 batchB004))⟩
end NOTTKernel.R06406

namespace NOTTKernel.R06406
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06406

namespace NOTTKernel.R06406
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06406

namespace NOTTKernel.R06406
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06406

namespace NOTTKernel.R06406
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06406

namespace NOTTKernel.R06406
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06406

namespace NOTTKernel.R06406
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06406

namespace NOTTKernel.R06406
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB002 passB004))
end NOTTKernel.R06406

namespace NOTTKernel.R06406
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,23,13,127],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06406
