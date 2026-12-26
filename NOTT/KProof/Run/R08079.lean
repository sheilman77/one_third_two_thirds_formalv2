import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R08079
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,5,7,127],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10031278623496,[],[[170031541322100000,4,3,4],[29699038013020000,7,4,5],[276656152892600000,4,5,6],[17279483462040000000,1,7],[839180738284000000000,5,6,7],[39098279370000000,1,0],[39098279370000000,1,1],[39098279370000000,1,2],[39098279370000000,1,3],[39098279370000000,1,4],[39098279370000000,1,5],[39098279370000000,1,6]]⟩
def wire : List Int := (([8,7,-13593701380493,26,0,0,0,1755317141759,0,0,1,1,0,1751407313822,0,1,0,3909827937,2,1,0,1751407313822,0,1,0,3909827937,3,2,1,1871280447968,0,2,2,-239746268292,1,-239746268292,5,2,1,2810855717088,0,1,1,-2118896806532,7,3,1,3971315268824] ++ ([0,2,5,-3481378655208,3,-6300104462568,11,3,1,43272244728,0,1,3,5484024609720,15,4,1,2143307065584,0,2,11,-8400139283424,7,7312032812960,21,3,1,675404949174,0,1,5,6406352303742,23,4,1,1835864500910,0,2,21,-4641838206944,7,8541803071656,31,5,1,7856297670,0,2] ++ [23,9140041016200,15,10677253839570,37,3,1,2808882482222,0,1,5,5919704598,39,4,1,3969342033958,0,2,37,-4641838206944,7,7892939464,47,5,1,2141333830718,0,2,39,9140041016200,15,9866174330,53,4,1,673431714308,0,2,37,8541803071656,21,7892939464,55,5,1,1833891266044,0,3])) ++ ([53,-5802297758680,39,10677253839570,23,9866174330,63,6,1,5883062804,0,3,55,10968049219440,47,12812704607484,31,11839409196,71,4,1,4854199813940,0,1,7,-3531538180464,79,5,1,3026191610700,0,2,71,9140041016200,15,-4414422725580,87,5,1,2718749046026,0,2,71,10677253839570,23,-4414422725580,95,6] ++ ([1,890740842786,0,3,87,10968049219440,79,12812704607484,31,-5297307270696,103,5,1,4852226579074,0,2,71,9866174330,39,-4414422725580,111,6,1,3024218375834,0,3,103,10968049219440,79,11839409196,47,-5297307270696,119,6,1,2716775811160,0,3,103,12812704607484,87,11839409196,55,-5297307270696,127,7,1,888767607920] ++ [0,4,119,12796057422680,111,14948155375398,95,13812644062,63,-6180191815812,255,8,1,0,0,1,127,7110140863360])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,71,79,87,95,103,111,119,127,255],26,255,-13593701380493,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1755317141759,0,8467091182255,[],[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,71,79,87,95,103,111,119,127,255]⟩] (HAppend.hAppend [⟨1,1751407313822,0,8463181354318,[(0, 3909827937)],[1,3,5,7,11,15,21,23,31,37,39,47,53,55,63,71,79,87,95,103,111,119,127,255]⟩] [⟨2,1751407313822,0,8463181354318,[(0, 3909827937)],[2,3,7,11,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,255]⟩])) (HAppend.hAppend [⟨3,1871280447968,0,8702927622610,[(2, -239746268292),(1, -239746268292)],[3,7,11,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2810855717088,0,11846343569742,[(1, -2118896806532)],[5,7,15,21,23,31,37,39,47,53,55,63,71,79,87,95,103,111,119,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,3971315268824,0,18623632544600,[(5, -3481378655208),(3, -6300104462568)],[7,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨6,43272244728,0,3218903012890,[(3, 5484024609720)],[11,15,31,47,63,79,95,111,127,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,2143307065584,0,11619042296314,[(11, -8400139283424),(7, 7312032812960)],[15,31,47,63,79,95,111,127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨8,675404949174,0,5439991266000,[(5, 6406352303742)],[21,23,31,53,55,63,87,95,119,127,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,1835864500910,0,10081829472944,[(21, -4641838206944),(7, 8541803071656)],[23,31,55,63,87,95,119,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,7856297670,0,941788456744,[(23, 9140041016200),(15, 10677253839570)],[31,63,95,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨11,2808882482222,0,14637503579964,[(5, 5919704598)],[37,39,47,53,55,63,103,111,119,127,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨12,3969342033958,0,22575252106558,[(37, -4641838206944),(7, 7892939464)],[39,47,55,63,103,111,119,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,2141333830718,0,13742653655032,[(39, 9140041016200),(15, 9866174330)],[47,63,111,127,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨14,673431714308,0,6095700508308,[(37, 8541803071656),(21, 7892939464)],[53,55,63,119,127,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨15,1833891266044,0,11897998266988,[(53, -5802297758680),(39, 10677253839570),(23, 9866174330)],[55,63,119,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,5883062804,0,929949047548,[(55, 10968049219440),(47, 12812704607484),(31, 11839409196)],[63,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,4854199813940,0,28769256566432,[(7, -3531538180464)],[71,79,87,95,103,111,119,127,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨18,3026191610700,0,19936658114906,[(71, 9140041016200),(15, -4414422725580)],[79,95,111,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨19,2718749046026,0,18092002726862,[(71, 10677253839570),(23, -4414422725580)],[87,95,119,127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨20,890740842786,0,7123953507422,[(87, 10968049219440),(79, 12812704607484),(31, -5297307270696)],[95,127,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨21,4852226579074,0,32718902893524,[(71, 9866174330),(39, -4414422725580)],[103,111,119,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨22,3024218375834,0,22058296238758,[(103, 10968049219440),(79, 11839409196),(47, -5297307270696)],[111,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨23,2716775811160,0,19906198286040,[(103, 12812704607484),(87, 11839409196),(55, -5297307270696)],[119,127,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨24,888767607920,0,7110140863360,[(119, 12796057422680),(111, 14948155375398),(95, 13812644062),(63, -6180191815812)],[127,255]⟩] (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨25,0,0,0,[(127, 7110140863360)],[255]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,37,39,47,53,55,63,71,79,87,95,103,111,119,127]⟩
def initial : Sparse.Cells := [(25, 100, 302014220545832),(24, 100, -408999865790168),(23, 24, -346931535263896),(22, 24, -388112901404880),(21, 7, -167442338126020),(20, 24, -136362552505216),(19, 7, -103438012134580),(18, 8, -135700514833172),(17, 3, -70043966122520),(16, 28, -30740116384800),(15, 10, -112849920413096),(14, 2, -16455408698716),(13, 9, -114165342819072),(12, 4, -79770279624170),(11, 1, -15702768654490),(10, 9, -28826241497152),(9, 4, -47768116628450),(8, 1, -9302336055346),(7, 5, -71004558131352),(6, 2, -16691026422256),(5, 3, -59449351581128),(4, 1, -15708688359088),(3, 2, -27659075641696),(2, 1, -13589791552556),(1, 1, -13589791552556),(0, 1, -13593701380493)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,10,[]⟩,⟨5,10,[]⟩,⟨7,6,[]⟩,⟨11,12,[]⟩,⟨15,4,[]⟩,⟨21,8,[]⟩,⟨23,4,[]⟩,⟨31,4,[]⟩,⟨37,2,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨53,1,[]⟩,⟨55,0,[]⟩,⟨63,1,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R08079

namespace NOTTKernel.R08079
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R08079

namespace NOTTKernel.R08079
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R08079

namespace NOTTKernel.R08079
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R08079

namespace NOTTKernel.R08079
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08079

namespace NOTTKernel.R08079
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R08079

namespace NOTTKernel.R08079
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,5,7,127],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R08079
