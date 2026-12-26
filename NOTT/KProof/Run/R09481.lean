import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09481
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,31,31,159],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10055204284015,[],[[25000000000000000,7,6,7],[2500000000000000000000,5,7,8],[2500000000000000,28,5,7,5],[25000000000000000000,32,8,100,953,9530,5],[61338093350000000,1,0],[61338093350000000,1,1],[61338093350000000,1,2],[61338093350000000,1,3],[61338093350000000,1,4],[61338093350000000,1,5],[61338093350000000,1,6],[61338093350000000,1,7],[61338093350000000,1,8]]⟩
def wire : List Int := (([9,7,-19931724256391,23,0,0,0,2555204284015,0,0,1,1,0,2549070474680,0,1,0,6133809335,2,1,0,2549070474680,0,1,0,6133809335,3,2,1,2542936665345,0,2,2,12267618670,1,12267618670,5,2,1,2542936665345,0,1,1,12267618670,7,3,1,2536802856010] ++ [0,2,5,18401428005,3,18401428005,11,3,1,2536802856010,0,1,3,18401428005,15,4,1,2530669046675,0,2,11,24535237340,7,24535237340,21,3,1,2536802856010,0,1,5,18401428005,23,4,1,2530669046675,0,2,21,24535237340,7,24535237340,31,5,1,5645910237340,0,2]) ++ ([23,-15576205953325,15,-15576205953325,47,5,1,24535237340,0,1,15,12530669046675,63,6,1,3139776428005,0,2,47,-18691447143990,31,15036802856010,95,6,1,2518401428005,0,1,31,18765052856010,127,7,1,12267618670,0,2,95,17542936665345,63,21892561665345,159,6,1,5639776428005,0,1,31,36802856010] ++ ([191,7,1,3133642618670,0,2,159,17542936665345,63,42936665345,223,7,1,2512267618670,0,2,159,21892561665345,95,42936665345,255,8,1,6133809335,0,3,223,20049070474680,191,25020070474680,127,49070474680,415,7,1,5633642618670,0,1,159,42936665345,447,8,1,3127508809335,0,2,415,20049070474680] ++ [191,49070474680,479,8,1,2506133809335,0,2,415,25020070474680,223,49070474680,511,9,1,0,0,3,479,22555204284015,447,28147579284015,255,55204284015])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,95,127,159,191,223,255,415,447,479,511],23,511,-19931724256391,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2555204284015,0,15897396420075,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,95,127,159,191,223,255,415,447,479,511]⟩] [⟨1,2549070474680,0,15891262610740,[(0, 6133809335)],[1,3,5,7,11,15,21,23,31,47,63,95,127,159,191,223,255,415,447,479,511]⟩]) (HAppend.hAppend [⟨2,2549070474680,0,15891262610740,[(0, 6133809335)],[2,3,7,11,15,23,31,47,63,95,127,159,191,223,255,415,447,479,511]⟩] (HAppend.hAppend [⟨3,2542936665345,0,15878994992070,[(2, 12267618670),(1, 12267618670)],[3,7,11,15,23,31,47,63,95,127,159,191,223,255,415,447,479,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,2542936665345,0,15878994992070,[(1, 12267618670)],[5,7,15,21,23,31,47,63,95,127,159,191,223,255,415,447,479,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,2536802856010,0,15860593564065,[(5, 18401428005),(3, 18401428005)],[7,15,23,31,47,63,95,127,159,191,223,255,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,2536802856010,0,15860593564065,[(3, 18401428005)],[11,15,31,47,63,95,127,159,191,223,255,415,447,479,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,2530669046675,0,15836058326725,[(11, 24535237340),(7, 24535237340)],[15,31,47,63,95,127,159,191,223,255,415,447,479,511]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨8,2536802856010,0,20860593564065,[(5, 18401428005)],[21,23,31,63,95,127,159,191,223,255,415,447,479,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,2530669046675,0,20836058326725,[(21, 24535237340),(7, 24535237340)],[23,31,63,95,127,159,191,223,255,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,5645910237340,0,36412264280050,[(23, -15576205953325),(15, -15576205953325)],[31,63,95,127,159,191,223,255,415,447,479,511]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨11,24535237340,0,3305389280050,[(15, 12530669046675)],[47,63,127,191,255,447,511]⟩] (List.replicate 15 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨12,3139776428005,0,21996836424040,[(47, -18691447143990),(31, 15036802856010)],[63,127,191,255,447,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨13,2518401428005,0,17647211424040,[(31, 18765052856010)],[95,127,223,255,479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨14,12267618670,0,104274758695,[(95, 17542936665345),(63, 21892561665345)],[127,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨15,5639776428005,0,41996836424040,[(31, 36802856010)],[159,191,223,255,415,447,479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨16,3133642618670,0,25075274758695,[(159, 17542936665345),(63, 42936665345)],[191,255,447,511]⟩] (List.replicate 31 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨17,2512267618670,0,20104274758695,[(159, 21892561665345),(95, 42936665345)],[223,255,479,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨18,6133809335,0,55204284015,[(223, 20049070474680),(191, 25020070474680),(127, 49070474680)],[255,511]⟩] (HAppend.hAppend (List.replicate 159 (default : Site)) [⟨19,5633642618670,0,47575274758695,[(159, 42936665345)],[415,447,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨20,3127508809335,0,28147579284015,[(415, 20049070474680),(191, 49070474680)],[447,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨21,2506133809335,0,22555204284015,[(415, 25020070474680),(223, 49070474680)],[479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨22,0,0,0,[(479, 22555204284015),(447, 28147579284015),(255, 55204284015)],[511]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,47,63,95,127,159,191,223,255,415,447,479]⟩
def initial : Sparse.Cells := [(22, 123, 731261051133132),(21, 27, -363640242248937),(20, 32, -610775902850592),(19, 9, -318301673355099),(18, 64, 192431069298816),(17, 18, -271402471710198),(16, 23, -474044484685253),(15, 9, -318688103343204),(14, 23, 404515314747),(13, 9, -150133853343204),(12, 14, -313843924644984),(11, 5, -36698585581830),(10, 9, -319019329047294),(9, 4, -79481544652164),(8, 1, -19894921400381),(7, 5, -99351930815205),(6, 2, -39789842800762),(5, 3, -59684764201143),(4, 1, -19913322828386),(3, 2, -39826645656772),(2, 1, -19925590447056),(1, 1, -19925590447056),(0, 1, -19931724256391)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,5,[]⟩,⟨5,4,[]⟩,⟨7,3,[]⟩,⟨11,3,[]⟩,⟨15,2,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,1,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨415,0,[]⟩,⟨447,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R09481

namespace NOTTKernel.R09481
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09481

namespace NOTTKernel.R09481
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09481

namespace NOTTKernel.R09481
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09481

namespace NOTTKernel.R09481
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09481

namespace NOTTKernel.R09481
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R09481

namespace NOTTKernel.R09481
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,31,31,159],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09481
