import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R08172
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,5,11,95],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10004525322216,[],[[227014249278100000,0,3,4],[278670969626500000,0,4,5],[464842363590300000,0,5,6],[2952898403280000000,1,7],[5656652770000000,1,0],[5656652770000000,1,1],[5656652770000000,1,2],[5656652770000000,1,3],[5656652770000000,1,4],[5656652770000000,1,5],[5656652770000000,1,6]]⟩
def wire : List Int := (([8,7,-6023787219454,24,0,0,0,299249497267,0,0,1,1,0,298683831990,0,1,0,565665277,2,1,0,298683831990,0,1,0,565665277,3,2,1,298118166713,0,2,2,1131330554,1,1131330554,5,2,1,298118166713,0,1,1,1131330554,7,3,1,297552501436] ++ [0,2,5,1696995831,3,1696995831,11,3,1,297552501436,0,1,3,1696995831,15,4,1,296986836159,0,2,11,2262661108,7,2262661108,21,3,1,297552501436,0,1,5,2271839488612,23,4,1,296986836159,0,2,21,2262661108,7,2272405153889,31,5,1,296421170882,0,2]) ++ ([23,2828326385,15,2828326385,37,3,1,297552501436,0,1,5,2788406692096,39,4,1,296986836159,0,2,37,2262661108,7,2788972357373,47,5,1,296421170882,0,2,39,2828326385,15,2789538022650,53,4,1,296986836159,0,2,37,2272405153889,21,2262661108,55,5,1,296421170882,0,3] ++ ([53,2828326385,39,2272970819166,23,2828326385,63,6,1,295855505605,0,3,55,3393991662,47,3393991662,31,3393991662,75,4,1,296986836159,0,1,11,4650686297011,79,5,1,296421170882,0,2,75,2828326385,15,4651251962288,95,6,1,295855505605,0,2,79,3393991662,31,4651817627565,111,6] ++ [1,295855505605,0,2,79,2790103687927,47,3393991662,127,7,1,295289840328,0,3,111,3959656939,95,3959656939,63,3959656939,223,7,1,565665277,0,1,95,2067028882296,255,8,1,0,0,2,223,4525322216,127,2362318722624])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,75,79,95,111,127,223,255],24,255,-6023787219454,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,299249497267,0,2378157350380,[],[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,75,79,95,111,127,223,255]⟩] [⟨1,298683831990,0,2377591685103,[(0, 565665277)],[1,3,5,7,11,15,21,23,31,37,39,47,53,55,63,75,79,95,111,127,223,255]⟩]) (HAppend.hAppend [⟨2,298683831990,0,2377591685103,[(0, 565665277)],[2,3,7,11,15,23,31,39,47,55,63,75,79,95,111,127,223,255]⟩] (HAppend.hAppend [⟨3,298118166713,0,2376460354549,[(2, 1131330554),(1, 1131330554)],[3,7,11,15,23,31,39,47,55,63,75,79,95,111,127,223,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,298118166713,0,2376460354549,[(1, 1131330554)],[5,7,15,21,23,31,37,39,47,53,55,63,79,95,111,127,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,297552501436,0,2374763358718,[(5, 1696995831),(3, 1696995831)],[7,15,23,31,39,47,55,63,79,95,111,127,223,255]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨6,297552501436,0,2374763358718,[(3, 1696995831)],[11,15,31,47,63,75,79,95,111,127,223,255]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,296986836159,0,2372500697610,[(11, 2262661108),(7, 2262661108)],[15,31,47,63,79,95,111,127,223,255]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨8,297552501436,0,2374763358718,[(5, 2271839488612)],[21,23,31,53,55,63,95,127,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,296986836159,0,2372500697610,[(21, 2262661108),(7, 2272405153889)],[23,31,55,63,95,127,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,296421170882,0,2369672371225,[(23, 2828326385),(15, 2828326385)],[31,63,95,127,223,255]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend [⟨11,297552501436,0,2374763358718,[(5, 2788406692096)],[37,39,47,53,55,63,111,127,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨12,296986836159,0,2372500697610,[(37, 2262661108),(7, 2788972357373)],[39,47,55,63,111,127,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,296421170882,0,2369672371225,[(39, 2828326385),(15, 2789538022650)],[47,63,111,127,255]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨14,296986836159,0,2372500697610,[(37, 2272405153889),(21, 2262661108)],[53,55,63,127,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨15,296421170882,0,2369672371225,[(53, 2828326385),(39, 2272970819166),(23, 2828326385)],[55,63,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,295855505605,0,2366278379563,[(55, 3393991662),(47, 3393991662),(31, 3393991662)],[63,127,255]⟩])) (HAppend.hAppend (List.replicate 11 (default : Site)) (HAppend.hAppend [⟨17,296986836159,0,2077776522559,[(11, 4650686297011)],[75,79,95,111,127,223,255]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨18,296421170882,0,2074948196174,[(75, 2828326385),(15, 4651251962288)],[79,95,111,127,223,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨19,295855505605,0,2071554204512,[(79, 3393991662),(31, 4651817627565)],[95,127,223,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨20,295855505605,0,2366278379563,[(79, 2790103687927),(47, 3393991662)],[111,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨21,295289840328,0,2362318722624,[(111, 3959656939),(95, 3959656939),(63, 3959656939)],[127,255]⟩] (List.replicate 95 (default : Site)))) (HAppend.hAppend [⟨22,565665277,0,4525322216,[(95, 2067028882296)],[223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨23,0,0,0,[(223, 4525322216),(127, 2362318722624)],[255]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,37,39,47,53,55,63,75,79,95,111,127,223]⟩
def initial : Sparse.Cells := [(23, 76, 33049490678909),(22, 16, 20337278284116),(21, 60, -129099316118103),(20, 16, -19064211386631),(19, 16, -12735183832620),(18, 7, -9568150230772),(17, 2, -2739413861562),(16, 28, -97537500315192),(15, 10, -23518048993855),(14, 2, -4709266451541),(13, 9, -29057332896306),(12, 4, -12925683481676),(11, 1, -3233683531527),(10, 9, -45057150191567),(9, 4, -14991952295612),(8, 1, -3750250735011),(7, 5, -30090652833420),(6, 2, -12040786455584),(5, 3, -18061179683376),(4, 1, -6022090223623),(3, 2, -12044180447246),(2, 1, -6023221554177),(1, 1, -6023221554177),(0, 1, -6023787219454)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,77,[]⟩]
def batchB001 : List Choice := [⟨5,62,[]⟩,⟨7,26,[]⟩]
def batchB003 : List Choice := [⟨11,29,[]⟩,⟨15,10,[]⟩,⟨21,18,[]⟩,⟨23,10,[]⟩,⟨31,4,[]⟩,⟨37,6,[]⟩,⟨39,4,[]⟩,⟨47,2,[]⟩,⟨53,3,[]⟩]
def batchB012 : List Choice := [⟨55,2,[]⟩,⟨63,1,[]⟩,⟨75,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB003 batchB012))⟩
end NOTTKernel.R08172

namespace NOTTKernel.R08172
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R08172

namespace NOTTKernel.R08172
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R08172

namespace NOTTKernel.R08172
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R08172

namespace NOTTKernel.R08172
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08172

namespace NOTTKernel.R08172
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08172

namespace NOTTKernel.R08172
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08172

namespace NOTTKernel.R08172
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB012 : batchB012.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08172

namespace NOTTKernel.R08172
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB003 passB012))
end NOTTKernel.R08172

namespace NOTTKernel.R08172
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,5,11,95],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R08172
