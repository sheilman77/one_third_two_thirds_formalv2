import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10357
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,23,127],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10004538256239,[],[[913160250671400000,0,3,4],[17905102954300000,0,5,6],[6899137457720000000,1,7],[5672820300000000,1,0],[5672820300000000,1,1],[5672820300000000,1,2],[5672820300000000,1,3],[5672820300000000,1,4],[5672820300000000,1,5],[5672820300000000,1,6]]⟩
def wire : List Int := ([8,7,-9585842177246,15,0,0,0,693884719982,0,0,1,1,0,693317437952,0,1,0,567282030,2,1,0,693317437952,0,1,0,567282030,3,2,1,692750155922,0,2,2,1134564060,1,1134564060,5,2,1,692750155922,0,1,1,1134564060,7,3,1,692182873892] ++ ([0,2,5,1701846090,3,1701846090,15,4,1,691615591862,0,1,7,2269128120,23,4,1,691615591862,0,1,7,9133871634834,31,5,1,691048309832,0,2,23,2836410150,15,2836410150,47,5,1,691048309832,0,1,15,2836410150,63,6,1,690481027802,0,2,47,3403692180] ++ [31,3403692180,87,5,1,691048309832,0,1,23,181887439693,95,6,1,690481027802,0,2,87,3403692180,31,182454721723,127,7,1,689913745772,0,2,95,3970974210,63,3970974210,255,8,1,0,0,1,127,5519309966176]))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,87,95,127,255],15,255,-9585842177246,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,693884719982,0,5535193863016,[],[0,1,2,3,5,7,15,23,31,47,63,87,95,127,255]⟩] (HAppend.hAppend [⟨1,693317437952,0,5534626580986,[(0, 567282030)],[1,3,5,7,15,23,31,47,63,87,95,127,255]⟩] [⟨2,693317437952,0,5534626580986,[(0, 567282030)],[2,3,7,15,23,31,47,63,87,95,127,255]⟩])) (HAppend.hAppend [⟨3,692750155922,0,5533492016926,[(2, 1134564060),(1, 1134564060)],[3,7,15,23,31,47,63,87,95,127,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,692750155922,0,5533492016926,[(1, 1134564060)],[5,7,15,23,31,47,63,87,95,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,692182873892,0,5531790170836,[(5, 1701846090),(3, 1701846090)],[7,15,23,31,47,63,87,95,127,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,691615591862,0,5529521042716,[(7, 2269128120)],[15,31,47,63,95,127,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨7,691615591862,0,5529521042716,[(7, 9133871634834)],[23,31,63,87,95,127,255]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,691048309832,0,5526684632566,[(23, 2836410150),(15, 2836410150)],[31,63,95,127,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨9,691048309832,0,5526684632566,[(15, 2836410150)],[47,63,127,255]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨10,690481027802,0,5523280940386,[(47, 3403692180),(31, 3403692180)],[63,127,255]⟩] (List.replicate 23 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨11,691048309832,0,5526684632566,[(23, 181887439693)],[87,95,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨12,690481027802,0,5523280940386,[(87, 3403692180),(31, 182454721723)],[95,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨13,689913745772,0,5519309966176,[(95, 3970974210),(63, 3970974210)],[127,255]⟩]) (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨14,0,0,0,[(127, 5519309966176)],[255]⟩])))))).toArray,[3,5,7,15,23,31,47,63,87,95,127]⟩
def initial : Sparse.Cells := [(14, 18, 10884212170173),(13, 18, -88463367220995),(12, 9, -29764288985373),(11, 3, -800038231617),(10, 9, -58770555771402),(9, 3, -28731998840388),(8, 6, -30069190160634),(7, 3, -1345700550696),(6, 3, -28740508070838),(5, 3, -28747315455198),(4, 1, -9584140331156),(3, 2, -19168280662312),(2, 1, -9585274895216),(1, 1, -9585274895216),(0, 1, -9585842177246)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,20,[]⟩,⟨5,17,[]⟩,⟨7,12,[]⟩,⟨15,8,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,2,[]⟩,⟨63,1,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10357

namespace NOTTKernel.R10357
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10357

namespace NOTTKernel.R10357
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10357

namespace NOTTKernel.R10357
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10357

namespace NOTTKernel.R10357
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10357

namespace NOTTKernel.R10357
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10357

namespace NOTTKernel.R10357
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,23,127],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10357
