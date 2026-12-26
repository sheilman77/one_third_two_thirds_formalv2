import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10313
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,15,47,191],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10020097168389,[],[[342730273897800000,4,4,5],[169865063667900000,4,6,7],[1116491016390000000000,5,5,7],[18787778039760000000,32,8,200,1849,9245,3],[22330187100000000,1,0],[22330187100000000,1,1],[22330187100000000,1,2],[22330187100000000,1,3],[22330187100000000,1,4],[22330187100000000,1,5],[22330187100000000,1,6],[22330187100000000,1,7],[22330187100000000,1,8]]⟩
def wire : List Int := (([9,7,-32872936328704,21,0,0,0,3777652776338,0,0,1,1,0,3775419757628,0,1,0,2233018710,2,1,0,3775419757628,0,1,0,2233018710,3,2,1,3773186738918,0,2,2,4466037420,1,4466037420,5,2,1,3773186738918,0,1,1,4466037420,7,3,1,4020461359606] ++ [0,2,5,-741823862064,3,-741823862064,15,4,1,5507888763035,0,1,7,-5949709613716,23,4,1,341417962521,0,1,7,14716173588340,31,5,1,1828845365950,0,2,23,-7437137017145,15,18395216985425,47,5,1,6574130577477,0,1,15,-5331209072210,63,6,1,2895087180392,0,2,47,22074260382510]) ++ ([31,-6397450886652,79,5,1,3683343341296,0,1,15,9122727108695,95,6,1,4299944211,0,2,79,22074260382510,31,10947272530434,111,6,1,4749585155738,0,2,79,-6397450886652,47,10947272530434,127,7,1,1070541758653,0,3,111,25753303779595,95,-7463692701094,63,12771817952173,175,6,1,9263377445486,0,1] ++ ([47,-16135481208054,191,7,1,5584334048401,0,2,175,25753303779595,63,-18824728076063,239,7,1,7438832023747,0,2,175,12771817952173,111,-18824728076063,255,8,1,3759788626662,0,3,239,29432347176680,191,14596363373912,127,-21513974944072,447,8,1,1824545421739,0,1,191,30078309013296,511,9,1,0,0,2] ++ [447,16420908795651,255,33838097639958])))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,79,95,111,127,175,191,239,255,447,511],21,511,-32872936328704,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3777652776338,0,22351614290487,[],[0,1,2,3,5,7,15,23,31,47,63,79,95,111,127,175,191,239,255,447,511]⟩] [⟨1,3775419757628,0,22349381271777,[(0, 2233018710)],[1,3,5,7,15,23,31,47,63,79,95,111,127,175,191,239,255,447,511]⟩]) (HAppend.hAppend [⟨2,3775419757628,0,22349381271777,[(0, 2233018710)],[2,3,7,15,23,31,47,63,79,95,111,127,175,191,239,255,447,511]⟩] [⟨3,3773186738918,0,22344915234357,[(2, 4466037420),(1, 4466037420)],[3,7,15,23,31,47,63,79,95,111,127,175,191,239,255,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,3773186738918,0,22344915234357,[(1, 4466037420)],[5,7,15,23,31,47,63,79,95,111,127,175,191,239,255,447,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,4020461359606,0,23086739096421,[(5, -741823862064),(3, -741823862064)],[7,15,23,31,47,63,79,95,111,127,175,191,239,255,447,511]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,5507888763035,0,34202919510651,[(7, -5949709613716)],[15,31,47,63,79,95,111,127,175,191,239,255,447,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨7,341417962521,0,8370565508081,[(7, 14716173588340)],[23,31,63,95,127,191,255,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨8,1828845365950,0,15807702525226,[(23, -7437137017145),(15, 18395216985425)],[31,63,95,127,191,255,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨9,6574130577477,0,47170201030569,[(15, -5331209072210)],[47,63,111,127,175,191,239,255,447,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨10,2895087180392,0,25095940648059,[(47, 22074260382510),(31, -6397450886652)],[63,127,191,255,447,511]⟩] (List.replicate 15 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨11,3683343341296,0,26934690377302,[(15, 9122727108695)],[79,95,111,127,239,255,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨12,4299944211,0,4860429994792,[(79, 22074260382510),(31, 10947272530434)],[95,127,255,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,4749585155738,0,38077426475481,[(79, -6397450886652),(47, 10947272530434)],[111,127,239,255,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨14,1070541758653,0,12324122695886,[(111, 25753303779595),(95, -7463692701094),(63, 12771817952173)],[127,255,511]⟩] (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨15,9263377445486,0,72252521588542,[(47, -16135481208054)],[175,191,239,255,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨16,5584334048401,0,46499217808947,[(175, 25753303779595),(63, -18824728076063)],[191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 47 (default : Site)) (HAppend.hAppend [⟨17,7438832023747,0,63270444816638,[(175, 12771817952173),(111, -18824728076063)],[239,255,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,3759788626662,0,33838097639958,[(239, 29432347176680),(191, 14596363373912),(127, -21513974944072)],[255,511]⟩] (List.replicate 191 (default : Site))) (HAppend.hAppend [⟨19,1824545421739,0,16420908795651,[(191, 30078309013296)],[447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨20,0,0,0,[(447, 16420908795651),(255, 33838097639958)],[511]⟩]))))))).toArray,[3,5,7,15,23,31,47,63,79,95,111,127,175,191,239,255,447]⟩
def initial : Sparse.Cells := [(20, 57, 124102241006931),(19, 12, -163599914885274),(18, 45, -1432063143453717),(17, 9, -470028903135036),(16, 12, -524539623044826),(15, 3, -183073383085854),(14, 24, -361206703693191),(13, 6, -212322605449323),(12, 9, -101873449567959),(11, 3, -91305130918977),(10, 9, -249303598613190),(9, 3, -134666939461692),(8, 6, -142474734979116),(7, 3, -56675662638894),(6, 3, -118673312245062),(5, 3, -100824183403914),(4, 1, -32866237272574),(3, 2, -65732474545148),(2, 1, -32870703309994),(1, 1, -32870703309994),(0, 1, -32872936328704)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,26,[]⟩,⟨5,26,[]⟩,⟨7,22,[]⟩,⟨15,6,[]⟩]
def batchB004 : List Choice := [⟨23,23,[]⟩,⟨31,10,[]⟩,⟨47,0,[]⟩,⟨63,2,[]⟩,⟨79,6,[]⟩,⟨95,4,[]⟩,⟨111,0,[]⟩,⟨127,1,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨239,0,[]⟩,⟨255,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB004)⟩
end NOTTKernel.R10313

namespace NOTTKernel.R10313
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10313

namespace NOTTKernel.R10313
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10313

namespace NOTTKernel.R10313
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10313

namespace NOTTKernel.R10313
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10313

namespace NOTTKernel.R10313
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10313

namespace NOTTKernel.R10313
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB004)
end NOTTKernel.R10313

namespace NOTTKernel.R10313
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,15,47,191],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10313
