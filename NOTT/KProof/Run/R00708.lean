import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00708
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,3,13,47],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10017636100740,[],[[205575425009100000,0,4,5],[58788674879800000,4,1,2],[35197237899900000,7,2,3],[1918317605560000000000,5,3,5],[316911421131000000000,5,5,6],[80070309221450000000,25,6,20,157],[25194429630000000,1,0],[25194429630000000,1,1],[25194429630000000,1,2],[25194429630000000,1,3],[25194429630000000,1,4],[25194429630000000,1,5],[25194429630000000,1,6]]⟩
def wire : List Int := (([7,4,-11950348113770,19,0,0,0,1661840440480,0,0,1,1,1,4495264106393,0,1,0,-2833423665913,2,1,1,1028636093407,0,1,0,633204347073,3,2,1,3862059759320,0,2,2,-5666847331826,1,1266408694146,5,2,1,643282118924,0,1,1,7703963974938,7,3,1,10077771851] ++ [0,2,5,1899613041219,3,11555945962407,9,2,1,4175833242300,0,1,1,638861728186,11,3,1,3542628895227,0,2,9,1899613041219,3,958292592279,13,3,1,640762675962,0,2,9,10605211699014,5,7558328886,15,4,1,7558328889,0,3,13,2532817388292,11,14140282265352,7,10077771848,19,3]) ++ ([1,3859540316357,0,1,3,7558328889,23,4,1,7558328888,0,2,19,15407927949876,7,10077771852,27,4,1,3540109452264,0,2,19,1277723456372,11,10077771852,31,5,1,5038885926,0,3,27,17675352831690,23,12597214810,15,12597214815,45,4,1,1922737996297,0,1,13,-3072147031249,47,5] ++ [1,1289533649224,0,2,45,3166021735365,15,-4354122351584,63,6,1,1287014206261,0,2,47,15116657778,31,-7691851922010,111,6,1,2519442963,0,1,47,7722085237566,127,7,1,0,0,2,111,17636100741,63,9009099443827]))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,19,23,27,31,45,47,63,111,127],19,127,-11950348113770,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1661840440480,0,7862225486133,[],[0,1,2,3,5,7,9,11,13,15,19,23,27,31,45,47,63,111,127]⟩] [⟨1,4495264106393,0,10943499524636,[(0, -2833423665913)],[1,3,5,7,9,11,13,15,19,23,27,31,45,47,63,111,127]⟩]) (HAppend.hAppend [⟨2,1028636093407,0,7229021139060,[(0, 633204347073)],[2,3,7,11,15,19,23,27,31,47,63,111,127]⟩] [⟨3,3862059759320,0,12895868470886,[(2, -5666847331826),(1, 1266408694146)],[3,7,11,15,19,23,27,31,47,63,111,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,643282118924,0,3239535549698,[(1, 7703963974938)],[5,7,13,15,23,31,45,47,63,111,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,10077771851,0,1339922508479,[(5, 1899613041219),(3, 11555945962407)],[7,15,23,31,47,63,111,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,4175833242300,0,14467873823938,[(1, 638861728186)],[9,11,13,15,27,31,45,47,63,111,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,3542628895227,0,15470127001984,[(9, 1899613041219),(3, 958292592279)],[11,15,27,31,47,63,111,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,640762675962,0,3862662124924,[(9, 10605211699014),(5, 7558328886)],[13,15,31,45,47,63,111,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,7558328889,0,1329844736632,[(13, 2532817388292),(11, 14140282265352),(7, 10077771848)],[15,31,47,63,111,127]⟩] (List.replicate 3 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨10,3859540316357,0,16737772686503,[(3, 7558328889)],[19,23,27,31,63,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨11,7558328888,0,1329844736627,[(19, 15407927949876),(7, 10077771852)],[23,31,63,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,3540109452264,0,18992600353507,[(19, 1277723456372),(11, 10077771852)],[27,31,63,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨13,5038885926,0,1317247521817,[(27, 17675352831690),(23, 12597214810),(15, 12597214815)],[31,63,127]⟩] (List.replicate 13 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,1922737996297,0,10905743073672,[(13, -3072147031249)],[45,47,63,111,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨15,1289533649224,0,7739721338307,[(45, 3166021735365),(15, -4354122351584)],[47,63,111,127]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨16,1287014206261,0,9009099443827,[(47, 15116657778),(31, -7691851922010)],[63,127]⟩] (List.replicate 47 (default : Site))) (HAppend.hAppend [⟨17,2519442963,0,17636100741,[(47, 7722085237566)],[111,127]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨18,0,0,0,[(111, 17636100741),(63, 9009099443827)],[127]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,19,23,27,31,45,47,63,111]⟩
def initial : Sparse.Cells := [(18, 38, 58950706717644),(17, 10, 15468719170168),(16, 28, -208949157887090),(15, 10, -61752133205492),(14, 2, -16756241890840),(13, 18, -8894856663198),(12, 5, -68730623307762),(11, 5, -12209805333746),(10, 2, -30486237526282),(9, 8, -16494955972710),(8, 2, -10611947828342),(7, 3, -40830066009780),(6, 1, -14144910051497),(5, 3, -12569657022772),(4, 1, -7079807804745),(3, 2, -30501354184060),(2, 1, -11317143766697),(1, 1, -14783771779683),(0, 1, -11950348113770)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,32,[]⟩,⟨2,14,[]⟩,⟨3,13,[]⟩]
def batchB003 : List Choice := [⟨5,69,[]⟩,⟨7,20,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩]
def batchB007 : List Choice := [⟨13,9,[]⟩,⟨15,3,[]⟩,⟨19,0,[]⟩,⟨23,3,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨45,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨111,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB003 batchB007))⟩
end NOTTKernel.R00708

namespace NOTTKernel.R00708
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00708

namespace NOTTKernel.R00708
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00708

namespace NOTTKernel.R00708
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00708

namespace NOTTKernel.R00708
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00708

namespace NOTTKernel.R00708
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00708

namespace NOTTKernel.R00708
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB007 : batchB007.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00708

namespace NOTTKernel.R00708
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB003 passB007))
end NOTTKernel.R00708

namespace NOTTKernel.R00708
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,3,13,47],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00708
