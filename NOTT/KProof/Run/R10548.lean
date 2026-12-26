import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10548
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,7,31,127],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10019137036040,[],[[50000000000000000,8,4,5],[28727624998750000000,1,7],[2129629629630000000000,5,5,7],[23921295050000000,1,0],[23921295050000000,1,1],[23921295050000000,1,2],[23921295050000000,1,3],[23921295050000000,1,4],[23921295050000000,1,5],[23921295050000000,1,6]]⟩
def wire : List Int := ([8,7,-21163809707877,14,0,0,0,2889507406410,0,0,1,1,0,2887115276905,0,1,0,2392129505,2,1,0,2887115276905,0,1,0,2392129505,3,2,1,2884723147400,0,2,2,4784259010,1,4784259010,5,2,1,2884723147400,0,1,1,4784259010,7,3,1,5011960647525] ++ ([0,2,5,-6381712500375,3,-6381712500375,15,4,1,5009568518020,0,1,7,9568518020,31,5,1,7176388515,0,1,15,25011960647525,39,4,1,5750309258760,0,1,7,-2953394444940,47,5,1,5747917129255,0,2,39,11960647525,15,-3691743056175,63,6,1,745524999750,0,2,47,30014352777030] ++ [31,-4430091667410,95,6,1,4784259010,0,1,31,14352777030,127,7,1,743132870245,0,2,95,-5168440278645,63,16744906535,255,8,1,0,0,1,127,5945062961960]))
def view : Image := ⟨[0,1,2,3,5,7,15,31,39,47,63,95,127,255],14,255,-21163809707877,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2889507406410,0,19437968514030,[],[0,1,2,3,5,7,15,31,39,47,63,95,127,255]⟩] (HAppend.hAppend [⟨1,2887115276905,0,19435576384525,[(0, 2392129505)],[1,3,5,7,15,31,39,47,63,95,127,255]⟩] [⟨2,2887115276905,0,19435576384525,[(0, 2392129505)],[2,3,7,15,31,39,47,63,95,127,255]⟩])) (HAppend.hAppend [⟨3,2884723147400,0,19430792125515,[(2, 4784259010),(1, 4784259010)],[3,7,15,31,39,47,63,95,127,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2884723147400,0,19430792125515,[(1, 4784259010)],[5,7,15,31,39,47,63,95,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,5011960647525,0,25812504625890,[(5, -6381712500375),(3, -6381712500375)],[7,15,31,39,47,63,95,127,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨6,5009568518020,0,25802936107870,[(7, 9568518020)],[15,31,47,63,95,127,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨7,7176388515,0,790975460345,[(15, 25011960647525)],[31,63,95,127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨8,5750309258760,0,35988121293050,[(7, -2953394444940)],[39,47,63,127,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨9,5747917129255,0,35976160645525,[(39, 11960647525),(15, -3691743056175)],[47,63,127,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨10,745524999750,0,5961807868495,[(47, 30014352777030),(31, -4430091667410)],[63,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨11,4784259010,0,776622683315,[(31, 14352777030)],[95,127,255]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨12,743132870245,0,5945062961960,[(95, -5168440278645),(63, 16744906535)],[127,255]⟩] (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨13,0,0,0,[(127, 5945062961960)],[255]⟩])))))).toArray,[3,5,7,15,31,39,47,63,95,127]⟩
def initial : Sparse.Cells := [(13, 12, 22623239007156),(12, 12, -48717516536364),(11, 3, -7507391631486),(10, 9, -25855508227758),(9, 6, -185100899925132),(8, 3, -91475220794031),(7, 3, -7550449962576),(6, 3, -82586331905151),(5, 3, -82615037459211),(4, 1, -21156633319362),(3, 2, -42313266638724),(2, 1, -21161417578372),(1, 1, -21161417578372),(0, 1, -21163809707877)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,3,[]⟩,⟨31,4,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨95,1,[]⟩,⟨127,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10548

namespace NOTTKernel.R10548
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10548

namespace NOTTKernel.R10548
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10548

namespace NOTTKernel.R10548
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10548

namespace NOTTKernel.R10548
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10548

namespace NOTTKernel.R10548
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10548

namespace NOTTKernel.R10548
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,7,31,127],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10548
