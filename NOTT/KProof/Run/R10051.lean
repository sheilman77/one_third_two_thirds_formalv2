import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10051
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,5,3,31],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10002169533913,[],[[480053971258800000,0,1,2],[425429987218000000,0,3,4],[22472229560300000,0,4,5],[18010952990750000,2,1,2],[3605289932310000000,1,6],[3099334160000000,1,0],[3099334160000000,1,1],[3099334160000000,1,2],[3099334160000000,1,3],[3099334160000000,1,4],[3099334160000000,1,5]]⟩
def wire : List Int := (([7,7,-5880230253198,17,0,0,0,362388593727,0,0,1,1,0,362078660311,0,1,0,309933416,2,1,0,1859600496,0,1,0,360528993231,3,2,1,1549667080,0,2,2,619866832,1,721057986462,5,2,1,721987786710,0,1,1,4080721459790,7,3,1,361458793479] ++ [0,2,5,1081586979693,3,-1079727379197,15,4,1,361148860063,0,1,7,1239733664,21,3,1,721677853294,0,1,5,4255229672428,23,4,1,361148860063,0,2,21,1442115972924,7,4255539605844,31,5,1,360838926647,0,2,23,1549667080,15,1549667080,35,3,1,1239733664,0,1]) ++ ([3,225652095851,39,4,1,361148860063,0,2,35,-1439636505596,7,225962029267,47,5,1,360838926647,0,2,39,1549667080,15,226271962683,55,5,1,360838926647,0,2,39,4255849539260,23,1549667080,63,6,1,360528993231,0,3,55,1859600496,47,1859600496,31,1859600496,95,6,1,309933416] ++ [0,1,31,2163173959386,127,7,1,0,0,2,95,2169533912,63,2523702952617]))
def view : Image := ⟨[0,1,2,3,5,7,15,21,23,31,35,39,47,55,63,95,127],17,127,-5880230253198,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,362388593727,0,1449554374908,[],[0,1,2,3,5,7,15,21,23,31,35,39,47,55,63,95,127]⟩] (HAppend.hAppend [⟨1,362078660311,0,1809463501307,[(0, 309933416)],[1,3,5,7,15,21,23,31,35,39,47,55,63,95,127]⟩] [⟨2,1859600496,0,1089025381677,[(0, 360528993231)],[2,3,7,15,23,31,35,39,47,55,63,95,127]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,1549667080,0,1088405514845,[(2, 619866832),(1, 721057986462)],[3,7,15,23,31,35,39,47,55,63,95,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,721987786710,0,3249719873735,[(1, 4080721459790)],[5,7,15,21,23,31,39,47,55,63,95,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨5,361458793479,0,2168132894042,[(5, 1081586979693),(3, -1079727379197)],[7,15,23,31,39,47,55,63,95,127]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨6,361148860063,0,2166893160378,[(7, 1239733664)],[15,31,47,63,95,127]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨7,721677853294,0,3609009133302,[(5, 4255229672428)],[21,23,31,55,63,95,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨8,361148860063,0,2166893160378,[(21, 1442115972924),(7, 4255539605844)],[23,31,55,63,95,127]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨9,360838926647,0,2165343493298,[(23, 1549667080),(15, 1549667080)],[31,63,95,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨10,1239733664,0,1087475714597,[(3, 225652095851)],[35,39,47,55,63,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨11,361148860063,0,2527112220193,[(35, -1439636505596),(7, 225962029267)],[39,47,55,63,127]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨12,360838926647,0,2525562553113,[(39, 1549667080),(15, 226271962683)],[47,63,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,360838926647,0,2525562553113,[(39, 4255849539260),(23, 1549667080)],[55,63,127]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,360528993231,0,2523702952617,[(55, 1859600496),(47, 1859600496),(31, 1859600496)],[63,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨15,309933416,0,2169533912,[(31, 2163173959386)],[95,127]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨16,0,0,0,[(95, 2169533912),(63, 2523702952617)],[127]⟩])))))).toArray,[3,5,7,15,21,23,31,35,39,47,55,63,95]⟩
def initial : Sparse.Cells := [(16, 31, 14473930229167),(15, 7, 4711529458850),(14, 24, -50821656829875),(13, 9, -1587835220928),(12, 8, -38847763763999),(11, 5, -25983036823292),(10, 2, -10226639534753),(9, 7, -10430688256852),(8, 4, 3109755237744),(7, 1, 2456030812436),(6, 3, -13551291164156),(5, 3, -13555010365148),(4, 1, -1799198859992),(3, 2, -10677943726455),(2, 1, -5519701259967),(1, 1, -5879920319782),(0, 1, -5880230253198)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,80,[1,31,32,50,57,58,59,79]⟩,⟨5,11,[]⟩]
def batchB002 : List Choice := [⟨7,12,[6]⟩,⟨15,4,[1]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨35,14,[13]⟩,⟨39,6,[]⟩,⟨47,3,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB002)⟩
end NOTTKernel.R10051

namespace NOTTKernel.R10051
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10051

namespace NOTTKernel.R10051
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10051

namespace NOTTKernel.R10051
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10051

namespace NOTTKernel.R10051
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10051

namespace NOTTKernel.R10051
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10051

namespace NOTTKernel.R10051
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB002)
end NOTTKernel.R10051

namespace NOTTKernel.R10051
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,5,3,31],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10051
