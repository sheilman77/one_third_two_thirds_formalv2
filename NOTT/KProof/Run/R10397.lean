import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10397
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,31,63,31],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10004363603721,[],[[792667747766800000,0,3,4],[5425199811840000,7,3,4],[50964485650300000,4,6,7],[4786377034600000,7,7,8],[2712599905920000000,32,8,200,1849,9245,3],[4848448580000000,1,0],[4848448580000000,1,1],[4848448580000000,1,2],[4848448580000000,1,3],[4848448580000000,1,4],[4848448580000000,1,5],[4848448580000000,1,6],[4848448580000000,1,7],[4848448580000000,1,8]]⟩
def wire : List Int := (([9,7,-7150082462688,21,0,0,0,546883584903,0,0,1,1,0,546398740045,0,1,0,484844858,2,1,0,546398740045,0,1,0,484844858,3,2,1,545913895187,0,2,2,969689716,1,969689716,5,2,1,545913895187,0,1,1,969689716,7,3,1,680272391653] ++ [0,2,5,-403075489398,3,-403075489398,15,4,1,2424224288,0,1,7,2711392669460,23,4,1,1222307527979,0,1,7,5758536932364,31,5,1,700526907363,0,2,23,2608903103080,15,-3490513415375,47,5,1,1939379430,0,1,15,2424224290,63,6,1,737144208059,0,2,47,-4411228971774]) ++ ([31,-219703804176,95,6,1,153295060449,0,1,31,3283391081484,127,7,1,189912361145,0,2,95,-256321104872,63,3830622928398,191,7,1,611598969496,0,1,63,878816669941,255,8,1,64367122582,0,2,191,4377854775312,127,1004361908504,287,6,1,636159784781,0,1,31,386202735492,319,7] ++ ([1,672777085477,0,2,287,-256321104872,63,450569858074,351,7,1,88927937867,0,2,287,3830622928398,95,450569858074,383,8,1,125545238563,0,3,351,-292938405568,319,4377854775312,127,514936980656,447,8,1,547231846914,0,2,319,1004361908504,191,514936980656,511,9,1,0,0,3,447,4925086622226] ++ [383,1129907147067,255,579304103238])))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,95,127,191,255,287,319,351,383,447,511],21,511,-7150082462688,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,546883584903,0,3315255907292,[],[0,1,2,3,5,7,15,23,31,47,63,95,127,191,255,287,319,351,383,447,511]⟩] [⟨1,546398740045,0,3314771062434,[(0, 484844858)],[1,3,5,7,15,23,31,47,63,95,127,191,255,287,319,351,383,447,511]⟩]) (HAppend.hAppend [⟨2,546398740045,0,3314771062434,[(0, 484844858)],[2,3,7,15,23,31,47,63,95,127,191,255,287,319,351,383,447,511]⟩] [⟨3,545913895187,0,3313801372718,[(2, 969689716),(1, 969689716)],[3,7,15,23,31,47,63,95,127,191,255,287,319,351,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,545913895187,0,3313801372718,[(1, 969689716)],[5,7,15,23,31,47,63,95,127,191,255,287,319,351,383,447,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,680272391653,0,3716876862116,[(5, -403075489398),(3, -403075489398)],[7,15,23,31,47,63,95,127,191,255,287,319,351,383,447,511]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,2424224288,0,1005484192656,[(7, 2711392669460)],[15,31,47,63,95,127,191,255,287,319,351,383,447,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨7,1222307527979,0,7179832784137,[(7, 5758536932364)],[23,31,63,95,127,191,255,287,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨8,700526907363,0,4570929681057,[(23, 2608903103080),(15, -3490513415375)],[31,63,95,127,191,255,287,319,351,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨9,1939379430,0,1003059968366,[(15, 2424224290)],[47,63,127,191,255,319,383,447,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨10,737144208059,0,5414288940140,[(47, -4411228971774),(31, -219703804176)],[63,127,191,255,319,383,447,511]⟩] (List.replicate 31 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨11,153295060449,0,1287538599573,[(31, 3283391081484)],[95,127,255,351,383,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨12,189912361145,0,1583666011742,[(95, -256321104872),(63, 3830622928398)],[127,255,383,511]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,611598969496,0,4957158878550,[(63, 878816669941)],[191,255,447,511]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨14,64367122582,0,579304103238,[(191, 4377854775312),(127, 1004361908504)],[255,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨15,636159784781,0,4667591669897,[(31, 386202735492)],[287,319,351,383,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨16,672777085477,0,5507761922379,[(287, -256321104872),(63, 450569858074)],[319,383,447,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨17,88927937867,0,836968741499,[(287, 3830622928398),(95, 450569858074)],[351,383,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,125545238563,0,1129907147067,[(351, -292938405568),(319, 4377854775312),(127, 514936980656)],[383,511]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨19,547231846914,0,4925086622226,[(319, 1004361908504),(191, 514936980656)],[447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨20,0,0,0,[(447, 4925086622226),(383, 1129907147067),(255, 579304103238)],[511]⟩]))))))).toArray,[3,5,7,15,23,31,47,63,95,127,191,255,287,319,351,383,447]⟩
def initial : Sparse.Cells := [(20, 90, 57135817734588),(19, 24, -93323296543464),(18, 42, -18348934627206),(17, 12, 2614194347718),(16, 15, -69321676078248),(15, 6, -20228046223533),(14, 24, -10753428682692),(13, 9, -43701481918680),(12, 15, -21518068369380),(11, 6, -2844916147581),(10, 9, -51610831948149),(9, 3, -14513659571286),(8, 6, -22545262636485),(7, 3, -5379499455444),(6, 3, -14520932244156),(5, 3, -22655110252536),(4, 1, -7148627928114),(3, 2, -14297255856228),(2, 1, -7149597617830),(1, 1, -7149597617830),(0, 1, -7150082462688)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,37,[]⟩,⟨5,35,[]⟩,⟨7,18,[]⟩]
def batchB003 : List Choice := [⟨15,28,[1]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,6,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩,⟨287,0,[]⟩,⟨319,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB003)⟩
end NOTTKernel.R10397

namespace NOTTKernel.R10397
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10397

namespace NOTTKernel.R10397
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10397

namespace NOTTKernel.R10397
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10397

namespace NOTTKernel.R10397
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10397

namespace NOTTKernel.R10397
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10397

namespace NOTTKernel.R10397
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB003)
end NOTTKernel.R10397

namespace NOTTKernel.R10397
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,31,63,31],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10397
