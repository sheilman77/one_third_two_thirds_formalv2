import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10280
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,15,23,159],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10056466506268,[],[[5000000000000000,28,5,7,3],[25000000000000000000,32,8,200,1849,9245,3],[62740562520000000,1,0],[62740562520000000,1,1],[62740562520000000,1,2],[62740562520000000,1,3],[62740562520000000,1,4],[62740562520000000,1,5],[62740562520000000,1,6],[62740562520000000,1,7],[62740562520000000,1,8]]⟩
def wire : List Int := (([9,7,-39761126989921,24,0,0,0,5056466506268,0,0,1,1,0,5050192450016,0,1,0,6274056252,2,1,0,5050192450016,0,1,0,6274056252,3,2,1,5043918393764,0,2,2,12548112504,1,12548112504,5,2,1,5043918393764,0,1,1,12548112504,7,3,1,5037644337512] ++ [0,2,5,18822168756,3,18822168756,15,4,1,5031370281260,0,1,7,25096225008,23,4,1,5031370281260,0,1,7,25096225008,31,5,1,5025096225008,0,2,23,31370281260,15,31370281260,47,5,1,25096225008,0,1,15,25031370281260,63,6,1,18822168756,0,2,47,37644337512]) ++ ([31,30037644337512,79,5,1,5025096225008,0,1,15,31370281260,95,6,1,5018822168756,0,2,79,37644337512,31,37644337512,111,6,1,18822168756,0,2,79,30037644337512,47,37644337512,127,7,1,12548112504,0,3,111,43918393764,95,35043918393764,63,43918393764,151,5,1,10025096225008,0,1] ++ ([23,-24968629718740,159,6,1,10018822168756,0,2,151,37644337512,31,-29962355662488,191,7,1,5012548112504,0,2,159,35043918393764,63,-34956081606236,223,7,1,10012548112504,0,2,159,43918393764,95,-34956081606236,255,8,1,5006274056252,0,3,223,40050192450016,191,50192450016,127,-39949807549984,415,7,1,5012548112504] ++ [0,1,159,35043918393764,447,8,1,6274056252,0,2,415,40050192450016,191,40050192450016,479,8,1,5006274056252,0,2,415,50192450016,223,40050192450016,511,9,1,0,0,3,479,45056466506268,447,56466506268,255,45056466506268])))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,79,95,111,127,151,159,191,223,255,415,447,479,511],24,511,-39761126989921,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,5056466506268,0,30282332531340,[],[0,1,2,3,5,7,15,23,31,47,63,79,95,111,127,151,159,191,223,255,415,447,479,511]⟩] [⟨1,5050192450016,0,30276058475088,[(0, 6274056252)],[1,3,5,7,15,23,31,47,63,79,95,111,127,151,159,191,223,255,415,447,479,511]⟩]) (HAppend.hAppend [⟨2,5050192450016,0,30276058475088,[(0, 6274056252)],[2,3,7,15,23,31,47,63,79,95,111,127,151,159,191,223,255,415,447,479,511]⟩] (HAppend.hAppend [⟨3,5043918393764,0,30263510362584,[(2, 12548112504),(1, 12548112504)],[3,7,15,23,31,47,63,79,95,111,127,151,159,191,223,255,415,447,479,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,5043918393764,0,30263510362584,[(1, 12548112504)],[5,7,15,23,31,47,63,79,95,111,127,151,159,191,223,255,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,5037644337512,0,30244688193828,[(5, 18822168756),(3, 18822168756)],[7,15,23,31,47,63,79,95,111,127,151,159,191,223,255,415,447,479,511]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨6,5031370281260,0,30219591968820,[(7, 25096225008)],[15,31,47,63,79,95,111,127,159,191,223,255,415,447,479,511]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,5031370281260,0,35219591968820,[(7, 25096225008)],[23,31,63,95,127,151,159,191,223,255,415,447,479,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨8,5025096225008,0,35188221687560,[(23, 31370281260),(15, 31370281260)],[31,63,95,127,159,191,223,255,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨9,25096225008,0,5188221687560,[(15, 25031370281260)],[47,63,111,127,191,255,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨10,18822168756,0,5150577350048,[(47, 37644337512),(31, 30037644337512)],[63,127,191,255,447,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨11,5025096225008,0,35188221687560,[(15, 31370281260)],[79,95,111,127,223,255,479,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,5018822168756,0,40150577350048,[(79, 37644337512),(31, 37644337512)],[95,127,223,255,479,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨13,18822168756,0,5150577350048,[(79, 30037644337512),(47, 37644337512)],[111,127,255,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨14,12548112504,0,5106658956284,[(111, 43918393764),(95, 35043918393764),(63, 43918393764)],[127,255,511]⟩] (List.replicate 23 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨15,10025096225008,0,75188221687560,[(23, -24968629718740)],[151,159,191,223,255,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,10018822168756,0,75150577350048,[(151, 37644337512),(31, -29962355662488)],[159,191,223,255,415,447,479,511]⟩])) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨17,5012548112504,0,40106658956284,[(159, 35043918393764),(63, -34956081606236)],[191,255,447,511]⟩] (List.replicate 31 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨18,10012548112504,0,85106658956284,[(159, 43918393764),(95, -34956081606236)],[223,255,479,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨19,5006274056252,0,45056466506268,[(223, 40050192450016),(191, 50192450016),(127, -39949807549984)],[255,511]⟩] (HAppend.hAppend (List.replicate 159 (default : Site)) [⟨20,5012548112504,0,40106658956284,[(159, 35043918393764)],[415,447,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨21,6274056252,0,56466506268,[(415, 40050192450016),(191, 40050192450016)],[447,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨22,5006274056252,0,45056466506268,[(415, 50192450016),(223, 40050192450016)],[479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨23,0,0,0,[(479, 45056466506268),(447, 56466506268),(255, 45056466506268)],[511]⟩]))))))).toArray,[3,5,7,15,23,31,47,63,79,95,111,127,151,159,191,223,255,415,447,479]⟩
def initial : Sparse.Cells := [(23, 114, 689417431721766),(22, 27, -857452046050923),(21, 27, 72547953949077),(20, 9, -296269080733785),(19, 60, -2447115657890940),(18, 18, -1282538161467570),(17, 18, -712538161467570),(16, 9, -611664346277661),(15, 3, -194001048438423),(14, 24, -215050881956760),(13, 6, -72776230851774),(12, 9, -356664346277661),(11, 3, -119001048438423),(10, 9, -101664346277661),(9, 3, -44001048438423),(8, 6, -238002096876846),(7, 3, -119095159282203),(6, 3, -119095159282203),(5, 3, -119170447957227),(4, 1, -39742304821165),(3, 2, -79484609642330),(2, 1, -39754852933669),(1, 1, -39754852933669),(0, 1, -39761126989921)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,27,[]⟩,⟨5,27,[]⟩,⟨7,26,[]⟩]
def batchB003 : List Choice := [⟨15,24,[]⟩,⟨23,7,[]⟩,⟨31,6,[]⟩,⟨47,20,[]⟩,⟨63,4,[]⟩,⟨79,6,[]⟩,⟨95,2,[]⟩,⟨111,4,[]⟩,⟨127,1,[]⟩,⟨151,0,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨415,0,[]⟩,⟨447,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB003)⟩
end NOTTKernel.R10280

namespace NOTTKernel.R10280
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10280

namespace NOTTKernel.R10280
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10280

namespace NOTTKernel.R10280
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10280

namespace NOTTKernel.R10280
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10280

namespace NOTTKernel.R10280
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10280

namespace NOTTKernel.R10280
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB003)
end NOTTKernel.R10280

namespace NOTTKernel.R10280
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,15,23,159],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10280
