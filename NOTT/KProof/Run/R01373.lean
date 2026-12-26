import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01373
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,7,79],5)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10058378944433,[],[[28110595810750000,7,4,5],[35944702094630000,7,5,6],[19285514772930000000,1,7],[1673216100224000000000,5,6,7],[72973680540000000,1,0],[72973680540000000,1,1],[72973680540000000,1,2],[72973680540000000,1,3],[72973680540000000,1,4],[72973680540000000,1,5],[72973680540000000,1,6]]⟩
def wire : List Int := (([8,5,-16191036837190,28,0,0,0,1979633053669,0,0,1,1,0,1972335685615,0,1,0,7297368054,2,1,0,1972335685615,0,1,0,7297368054,3,2,0,1965038317561,0,2,2,14594736108,1,14594736108,5,2,1,1965038317561,0,1,1,14594736108,7,3,1,5223051479171] ++ ([0,2,5,-9774039484830,3,-9774039484830,9,2,1,1965038317561,0,1,1,14594736108,11,3,1,1957740949507,0,2,9,21892104162,3,21892104162,13,3,1,1957740949507,0,2,9,21892104162,5,21892104162,15,4,1,5215754111117,0,3,13,-13032052646440,11,-13032052646440,7,29189472216,23,4] ++ [1,1706005671166,0,1,7,14068183232020,31,5,1,1698708303112,0,2,23,36486840270,15,17585229040025,39,4,1,3538937912167,0,1,7,6736454268016,47,5,1,3531640544113,0,2,39,36486840270,15,8420567835020,55,5,1,21892104162,0,2,39,17585229040025,23,8420567835020,63,6,1,14594736108])) ++ ([0,3,55,43784208324,47,21102274848030,31,10104681402024,71,4,1,5463792120132,0,1,7,-962962563844,79,5,1,5456494752078,0,2,71,36486840270,15,-1203703204805,87,5,1,1946746312127,0,2,71,17585229040025,23,-1203703204805,95,6,1,1939448944073,0,3,87,43784208324,79,21102274848030,31,-1444443845766] ++ ([103,5,1,3779678553128,0,2,71,8420567835020,39,-1203703204805,111,6,1,3772381185074,0,3,103,43784208324,79,10104681402024,47,-1444443845766,119,6,1,262632745123,0,3,103,21102274848030,87,10104681402024,55,-1444443845766,127,7,1,255335377069,0,4,119,51081576378,111,24619320656035,95,11788794969028,63,-1685184486727] ++ [207,6,1,5201159375009,0,1,79,1532012262414,223,7,1,1684113567004,0,2,207,24619320656035,95,1787347639483,239,7,1,3517045808005,0,2,207,11788794969028,111,1787347639483,255,8,1,0,0,3,239,28136366464040,223,13472908536032,127,2042683016552])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,207,223,239,255],28,255,-16191036837190,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1979633053669,0,13137886424521,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,207,223,239,255]⟩] (HAppend.hAppend [⟨1,1972335685615,0,13130589056467,[(0, 7297368054)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,207,223,239,255]⟩] [⟨2,1972335685615,0,13130589056467,[(0, 7297368054)],[2,3,7,11,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,207,223,239,255]⟩])) (HAppend.hAppend [⟨3,1965038317561,0,13115994320359,[(2, 14594736108),(1, 14594736108)],[3,7,11,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,1965038317561,0,13115994320359,[(1, 14594736108)],[5,7,13,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,207,223,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,5223051479171,0,22890033805189,[(5, -9774039484830),(3, -9774039484830)],[7,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,207,223,239,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,1965038317561,0,15037248429596,[(1, 14594736108)],[9,11,13,15,31,47,63,79,95,111,127,207,223,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,1957740949507,0,15015356325434,[(9, 21892104162),(3, 21892104162)],[11,15,31,47,63,79,95,111,127,207,223,239,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,1957740949507,0,15015356325434,[(9, 21892104162),(5, 21892104162)],[13,15,31,47,63,79,95,111,127,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,5215754111117,0,28047408971874,[(13, -13032052646440),(11, -13032052646440),(7, 29189472216)],[15,31,47,63,79,95,111,127,207,223,239,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,1706005671166,0,8821850573169,[(7, 14068183232020)],[23,31,55,63,87,95,119,127,223,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨11,1698708303112,0,10462179931849,[(23, 36486840270),(15, 17585229040025)],[31,63,95,127,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨12,3538937912167,0,17986511778174,[(7, 6736454268016)],[39,47,55,63,103,111,119,127,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,3531640544113,0,21459773377855,[(39, 36486840270),(15, 8420567835020)],[47,63,111,127,239,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,21892104162,0,401282738149,[(39, 17585229040025),(23, 8420567835020)],[55,63,119,127,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨15,14594736108,0,357498529825,[(55, 43784208324),(47, 21102274848030),(31, 10104681402024)],[63,127,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨16,5463792120132,0,29783675034979,[(7, -962962563844)],[71,79,87,95,103,111,119,127,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨17,5456494752078,0,34933752833610,[(71, 36486840270),(15, -1203703204805)],[79,95,111,127,207,223,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨18,1946746312127,0,12198445994954,[(71, 17585229040025),(23, -1203703204805)],[87,95,119,127,223,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨19,1939448944073,0,13831477985580,[(87, 43784208324),(79, 21102274848030),(31, -1444443845766)],[95,127,223,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨20,3779678553128,0,23196039440960,[(71, 8420567835020),(39, -1203703204805)],[103,111,119,127,239,255]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨21,3772381185074,0,26662003672587,[(103, 43784208324),(79, 10104681402024),(47, -1444443845766)],[111,127,239,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨22,262632745123,0,2093764592930,[(103, 21102274848030),(87, 10104681402024),(55, -1444443845766)],[119,127,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨23,255335377069,0,2042683016552,[(119, 51081576378),(111, 24619320656035),(95, 11788794969028),(63, -1685184486727)],[127,255]⟩] (List.replicate 79 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨24,5201159375009,0,38092229192067,[(79, 1532012262414)],[207,223,239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨25,1684113567004,0,13472908536032,[(207, 24619320656035),(95, 1787347639483)],[223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨26,3517045808005,0,28136366464040,[(207, 11788794969028),(111, 1787347639483)],[239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨27,0,0,0,[(239, 28136366464040),(223, 13472908536032),(127, 2042683016552)],[255]⟩]))))))).toArray,[5,7,9,11,13,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,207,223,239]⟩
def initial : Sparse.Cells := [(27, 180, 1022574809012980),(26, 39, -666127033898215),(25, 39, -259216076395993),(24, 11, -297024981189638),(23, 102, 116802526616076),(22, 18, -20539629857124),(21, 28, -548824531273409),(20, 6, -116688036303987),(19, 28, -283049356328264),(18, 6, -67198865796960),(17, 11, -313877116076192),(16, 3, -80718440345106),(15, 28, -3945496173339),(14, 6, -15227802181905),(13, 11, -213784697262012),(12, 3, -57620189849526),(11, 11, -118472220729960),(10, 3, -35625002957514),(9, 8, -223638510613456),(8, 2, -32294505257732),(7, 3, -48441757886598),(6, 1, -16169144733028),(5, 3, -77829552653574),(4, 1, -16169144733028),(3, 2, -32338289466056),(2, 1, -16183739469136),(1, 1, -16183739469136),(0, 1, -16191036837190)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨5,1,[]⟩,⟨7,0,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨23,5,[]⟩,⟨31,0,[]⟩,⟨39,4,[]⟩,⟨47,0,[]⟩,⟨55,5,[]⟩,⟨63,0,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩,⟨207,0,[]⟩,⟨223,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R01373

namespace NOTTKernel.R01373
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01373

namespace NOTTKernel.R01373
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01373

namespace NOTTKernel.R01373
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01373

namespace NOTTKernel.R01373
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01373

namespace NOTTKernel.R01373
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R01373

namespace NOTTKernel.R01373
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,7,79],5) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01373
