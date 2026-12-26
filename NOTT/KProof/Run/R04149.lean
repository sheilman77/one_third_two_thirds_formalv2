import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R04149
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,2,31,31,31,511],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10025703267030,[],[[34512585241590000,7,6,7],[32743707379210000,7,7,8],[22722283656490000000,1,9],[1004712698974000000000,5,8,9],[25703267030000000,1,0],[25703267030000000,1,1],[25703267030000000,1,2],[25703267030000000,1,3],[25703267030000000,1,4],[25703267030000000,1,5],[25703267030000000,1,6],[25703267030000000,1,7],[25703267030000000,1,8]]⟩
def wire : List Int := ((([10,2,-23718996355617,34,0,0,0,2295361305974,0,0,1,1,0,2292790979271,0,1,0,2570326703,2,1,1,2292790979271,0,1,0,2570326703,3,2,1,2290220652568,0,2,2,5140653406,1,5140653406,5,2,1,2290220652568,0,1,1,5140653406,7,3,1,2287650325865] ++ [0,2,5,7710980109,3,7710980109,9,2,1,2290220652568,0,1,1,5140653406,11,3,1,2287650325865,0,2,9,7710980109,3,7710980109,13,3,1,2287650325865,0,2,9,7710980109,5,7710980109,15,4,1,2285079999162,0,3,13,10281306812,11,10281306812,7,10281306812,23,4]) ++ ([1,2285079999162,0,1,7,10281306812,31,5,1,4958877524524,0,2,23,-13368987626810,15,-13368987626810,34,2,1,2290220652568,0,1,2,5140653406,35,3,1,2287650325865,0,2,34,7710980109,3,7710980109,39,4,1,2285079999162,0,2,35,10281306812,7,10281306812,43,4,1,2285079999162] ++ [0,2,35,10281306812,11,10281306812,47,5,1,2282509672459,0,3,43,12851633515,39,12851633515,15,12851633515,55,5,1,2282509672459,0,2,39,12851633515,23,12851633515,63,6,1,4956307197821,0,3,55,-16042785152172,47,-16042785152172,31,15421960218,95,6,1,647238367483,0,1,31,25869834942246])) ++ (([127,7,1,644668040780,0,2,95,17992286921,63,30181474099287,159,6,1,4319350137149,0,1,31,3837164324250,191,7,1,4316779810446,0,2,159,17992286921,63,4476691711625,223,7,1,7710980108,0,2,159,30181474099287,95,4476691711625,255,8,1,5140653405,0,3,223,20562613624,191,34493113256328] ++ [127,5116219099000,287,6,1,6221252537794,0,1,31,-7574250079620,319,7,1,6218682211091,0,2,287,17992286921,63,-8836625092890,351,7,1,1909613380753,0,2,287,30181474099287,95,-8836625092890,383,8,1,1907043054050,0,3,351,20562613624,319,34493113256328,127,-10099000106160,415,7,1,5581725150419,0,2]) ++ ([287,4476691711625,159,-8836625092890,447,8,1,5579154823716,0,3,415,20562613624,319,5116219099000,191,-10099000106160,479,8,1,1270085993378,0,3,415,34493113256328,351,5116219099000,223,-10099000106160,511,9,1,1267515666675,0,4,479,23132940327,447,38804752413369,383,5755746486375,255,-11361375119430,1023,10,1,0,0,1] ++ [511,12675156666750])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511,1023],34,1023,-23718996355617,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2295361305974,0,18337586455035,[],[0,1,2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511,1023]⟩] (HAppend.hAppend [⟨1,2292790979271,0,18335016128332,[(0, 2570326703)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511,1023]⟩] [⟨2,2292790979271,0,18335016128332,[(0, 2570326703)],[2,3,7,11,15,23,31,34,35,39,43,47,55,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511,1023]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,2290220652568,0,18329875474926,[(2, 5140653406),(1, 5140653406)],[3,7,11,15,23,31,35,39,43,47,55,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511,1023]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,2290220652568,0,18329875474926,[(1, 5140653406)],[5,7,13,15,23,31,39,47,55,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511,1023]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨5,2287650325865,0,18322164494817,[(5, 7710980109),(3, 7710980109)],[7,15,23,31,39,47,55,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511,1023]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨6,2290220652568,0,18329875474926,[(1, 5140653406)],[9,11,13,15,31,43,47,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511,1023]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨7,2287650325865,0,18322164494817,[(9, 7710980109),(3, 7710980109)],[11,15,31,43,47,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511,1023]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨8,2287650325865,0,18322164494817,[(9, 7710980109),(5, 7710980109)],[13,15,31,47,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511,1023]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨9,2285079999162,0,18311883188005,[(13, 10281306812),(11, 10281306812),(7, 10281306812)],[15,31,47,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511,1023]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨10,2285079999162,0,18311883188005,[(7, 10281306812)],[23,31,55,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511,1023]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨11,4958877524524,0,31680870814815,[(23, -13368987626810),(15, -13368987626810)],[31,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511,1023]⟩] (List.replicate 2 (default : Site))) (HAppend.hAppend [⟨12,2290220652568,0,20599533513871,[(2, 5140653406)],[34,35,39,43,47,55,63,127,191,255,319,383,447,511,1023]⟩] [⟨13,2287650325865,0,20591822533762,[(34, 7710980109),(3, 7710980109)],[35,39,43,47,55,63,127,191,255,319,383,447,511,1023]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨14,2285079999162,0,20581541226950,[(35, 10281306812),(7, 10281306812)],[39,47,55,63,127,191,255,319,383,447,511,1023]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨15,2285079999162,0,20581541226950,[(35, 10281306812),(11, 10281306812)],[43,47,63,127,191,255,319,383,447,511,1023]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨16,2282509672459,0,20568689593435,[(43, 12851633515),(39, 12851633515),(15, 12851633515)],[47,63,127,191,255,319,383,447,511,1023]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨17,2282509672459,0,20568689593435,[(39, 12851633515),(23, 12851633515)],[55,63,127,191,255,319,383,447,511,1023]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨18,4956307197821,0,36611474745607,[(55, -16042785152172),(47, -16042785152172),(31, 15421960218)],[63,127,191,255,319,383,447,511,1023]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨19,647238367483,0,5811035872569,[(31, 25869834942246)],[95,127,223,255,351,383,479,511,1023]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨20,644668040780,0,6430000646320,[(95, 17992286921),(63, 30181474099287)],[127,255,383,511,1023]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨21,4319350137149,0,31515818260231,[(31, 3837164324250)],[159,191,223,255,415,447,479,511,1023]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨22,4316779810446,0,35806894803648,[(159, 17992286921),(63, 4476691711625)],[191,255,447,511,1023]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨23,7710980108,0,1334344160944,[(159, 30181474099287),(95, 4476691711625)],[223,255,479,511,1023]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨24,5140653405,0,1313781547320,[(223, 20562613624),(191, 34493113256328),(127, 5116219099000)],[255,511,1023]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨25,6221252537794,0,47995982805364,[(31, -7574250079620)],[287,319,351,383,415,447,479,511,1023]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨26,6218682211091,0,52924016409453,[(287, 17992286921),(63, -8836625092890)],[319,383,447,511,1023]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨27,1909613380753,0,17814508706077,[(287, 30181474099287),(95, -8836625092890)],[351,383,479,511,1023]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨28,1907043054050,0,18430903153125,[(351, 20562613624),(319, 34493113256328),(127, -10099000106160)],[383,511,1023]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨29,5581725150419,0,47191402863405,[(287, 4476691711625),(159, -8836625092890)],[415,447,479,511,1023]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨30,5579154823716,0,51479909080119,[(415, 20562613624),(319, 5116219099000),(191, -10099000106160)],[447,511,1023]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨31,1270085993378,0,12698289607077,[(415, 34493113256328),(351, 5116219099000),(223, -10099000106160)],[479,511,1023]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨32,1267515666675,0,12675156666750,[(479, 23132940327),(447, 38804752413369),(383, 5755746486375),(255, -11361375119430)],[511,1023]⟩]) (HAppend.hAppend (List.replicate 511 (default : Site)) [⟨33,0,0,0,[(511, 12675156666750)],[1023]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511]⟩
def initial : Sparse.Cells := [(33, 438, 1299129371407488),(32, 438, -4252589248629012),(31, 66, -741888839826750),(30, 124, -5307564499927383),(29, 22, -904437386241719),(28, 124, -2013680242536981),(27, 22, -379325403179481),(26, 51, -2403757945221701),(25, 11, -491001838745187),(24, 124, -307673789158416),(23, 22, -107353359887246),(22, 51, -1745699714598531),(21, 11, -365476280302617),(20, 51, -475149042294095),(19, 11, -123116903504661),(18, 40, -1559489017917045),(17, 9, -213123973095648),(16, 20, -473608829101440),(15, 6, -142159758531522),(14, 6, -142159758531522),(13, 3, -71110723186197),(12, 1, -23711285375508),(11, 11, -407685087869367),(10, 3, -71079879265761),(9, 8, -189546344708696),(8, 2, -47407148790798),(7, 3, -71110723186197),(6, 1, -23711285375508),(5, 3, -71110723186197),(4, 1, -23711285375508),(3, 2, -47422570751016),(2, 1, -23716426028914),(1, 1, -23716426028914),(0, 1, -23718996355617)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,26,[]⟩,⟨3,24,[]⟩,⟨5,22,[]⟩,⟨7,20,[]⟩]
def batchB004 : List Choice := [⟨9,20,[]⟩,⟨11,18,[]⟩,⟨13,17,[]⟩,⟨15,16,[]⟩,⟨23,16,[]⟩]
def batchB009 : List Choice := [⟨31,14,[]⟩,⟨34,8,[]⟩,⟨35,7,[]⟩,⟨39,5,[]⟩,⟨43,4,[]⟩,⟨47,3,[]⟩,⟨55,3,[]⟩,⟨63,2,[]⟩,⟨95,18,[]⟩,⟨127,4,[]⟩,⟨159,4,[]⟩,⟨191,0,[]⟩,⟨223,4,[]⟩,⟨255,1,[]⟩,⟨287,0,[]⟩,⟨319,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨415,0,[]⟩]
def batchB028 : List Choice := [⟨447,0,[]⟩,⟨479,0,[]⟩,⟨511,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB004) (HAppend.hAppend batchB009 batchB028))⟩
end NOTTKernel.R04149

namespace NOTTKernel.R04149
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R04149

namespace NOTTKernel.R04149
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R04149

namespace NOTTKernel.R04149
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R04149

namespace NOTTKernel.R04149
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04149

namespace NOTTKernel.R04149
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04149

namespace NOTTKernel.R04149
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB009 : batchB009.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04149

namespace NOTTKernel.R04149
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB028 : batchB028.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04149

namespace NOTTKernel.R04149
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB004) (Sparse.both passB009 passB028))
end NOTTKernel.R04149

namespace NOTTKernel.R04149
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,2,31,31,31,511],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R04149
