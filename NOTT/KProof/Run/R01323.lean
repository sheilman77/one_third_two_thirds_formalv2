import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01323
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,31,23,5],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10035797241208,[],[[35752179474050000,7,5,6],[31304563175720000,7,6,7],[164716286751150000000,25,7,20,173],[44746551510000000,1,0],[44746551510000000,1,1],[44746551510000000,1,2],[44746551510000000,1,3],[44746551510000000,1,4],[44746551510000000,1,5],[44746551510000000,1,6],[44746551510000000,1,7]]⟩
def wire : List Int := (([8,4,-25819620019137,26,0,0,0,3330122976229,0,0,1,1,1,3325648321078,0,1,0,4474655151,2,1,1,3325648321078,0,1,0,4474655151,3,2,1,3321173665927,0,2,2,8949310302,1,8949310302,5,2,1,4099248583660,0,1,1,-1547200525164,7,3,1,4094773928509] ++ ([0,2,5,13423965453,3,-2320800787746,9,2,1,3321173665927,0,1,1,8949310302,11,3,1,3316699010776,0,2,9,13423965453,3,13423965453,13,3,1,4094773928509,0,2,9,-2320800787746,5,13423965453,15,4,1,4090299273358,0,3,13,17898620604,11,-3094401050328,7,17898620604,23,4] ++ [1,4978919694186,0,1,7,-3536583062708,31,5,1,4974445039035,0,2,23,22373275755,15,-4420728828385,63,6,1,506132015652,0,1,31,26809878140298,87,5,1,4641131751136,0,1,23,1688939715250,95,6,1,4636657095985,0,2,87,26847930906,31,2026727658300,127,7,1,168344072602,0,2])) ++ ([95,31278191163681,63,2364515601350,133,3,1,3930904511058,0,1,5,505032217806,135,4,1,3926429855907,0,2,133,17898620604,7,673376290408,141,4,1,3926429855907,0,2,133,17898620604,13,673376290408,143,5,1,3921955200756,0,3,141,22373275755,135,22373275755,15,841720363010,151,5,1,4810575621584] ++ ([0,2,135,-4420728828385,23,841720363010,159,6,1,4806100966433,0,3,151,26847930906,143,-5304874594062,31,1010064435612,191,7,1,337787943050,0,2,159,31278191163681,63,1178408508214,215,6,1,4472787678534,0,2,151,2026727658300,87,1010064435612,223,7,1,4468313023383,0,3,215,31322586057,159,2364515601350] ++ [95,1178408508214,255,8,1,0,0,3,223,35746504187064,191,2702303544400,127,1346752580816])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,63,87,95,127,133,135,141,143,151,159,191,215,223,255],26,255,-25819620019137,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3330122976229,0,23032864374657,[],[0,1,2,3,5,7,9,11,13,15,23,31,63,87,95,127,133,135,141,143,151,159,191,215,223,255]⟩] (HAppend.hAppend [⟨1,3325648321078,0,23028389719506,[(0, 4474655151)],[1,3,5,7,9,11,13,15,23,31,63,87,95,127,133,135,141,143,151,159,191,215,223,255]⟩] [⟨2,3325648321078,0,23028389719506,[(0, 4474655151)],[2,3,7,11,15,23,31,63,87,95,127,135,143,151,159,191,215,223,255]⟩])) (HAppend.hAppend [⟨3,3321173665927,0,23019440409204,[(2, 8949310302),(1, 8949310302)],[3,7,11,15,23,31,63,87,95,127,135,143,151,159,191,215,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,4099248583660,0,26131740080136,[(1, -1547200525164)],[5,7,13,15,23,31,63,87,95,127,133,135,141,143,151,159,191,215,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,4094773928509,0,26118316114683,[(5, 13423965453),(3, -2320800787746)],[7,15,23,31,63,87,95,127,135,143,151,159,191,215,223,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨6,3321173665927,0,23019440409204,[(1, 8949310302)],[9,11,13,15,31,63,95,127,141,143,159,191,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,3316699010776,0,23006016443751,[(9, 13423965453),(3, 13423965453)],[11,15,31,63,95,127,143,159,191,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,4094773928509,0,26118316114683,[(9, -2320800787746),(5, 13423965453)],[13,15,31,63,95,127,141,143,159,191,223,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,4090299273358,0,26100417494079,[(13, 17898620604),(11, -3094401050328),(7, 17898620604)],[15,31,63,95,127,143,159,191,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,4978919694186,0,30543519598219,[(7, -3536583062708)],[23,31,63,87,95,127,151,159,191,215,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨11,4974445039035,0,30521146322464,[(23, 22373275755),(15, -4420728828385)],[31,63,95,127,159,191,223,255]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨12,506132015652,0,3711268182166,[(31, 26809878140298)],[63,127,191,255]⟩] (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨13,4641131751136,0,32651791675403,[(23, 1688939715250)],[87,95,127,215,223,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨14,4636657095985,0,32624943744497,[(87, 26847930906),(31, 2026727658300)],[95,127,223,255]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨15,168344072602,0,1346752580816,[(95, 31278191163681),(63, 2364515601350)],[127,255]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨16,3930904511058,0,28715892010378,[(5, 505032217806)],[133,135,141,143,151,159,191,215,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨17,3926429855907,0,28697993389774,[(133, 17898620604),(7, 673376290408)],[135,143,151,159,191,215,223,255]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend [⟨18,3926429855907,0,28697993389774,[(133, 17898620604),(13, 673376290408)],[141,143,159,191,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨19,3921955200756,0,28675620114019,[(141, 22373275755),(135, 22373275755),(15, 841720363010)],[143,159,191,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨20,4810575621584,0,34007342638987,[(135, -4420728828385),(23, 841720363010)],[151,159,191,215,223,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨21,4806100966433,0,33980494708081,[(151, 26847930906),(143, -5304874594062),(31, 1010064435612)],[159,191,223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨22,337787943050,0,2702303544400,[(159, 31278191163681),(63, 1178408508214)],[191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 23 (default : Site)) (HAppend.hAppend [⟨23,4472787678534,0,35777826773121,[(151, 2026727658300),(87, 1010064435612)],[215,223,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨24,4468313023383,0,35746504187064,[(215, 31322586057),(159, 2364515601350),(95, 1178408508214)],[223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨25,0,0,0,[(223, 35746504187064),(191, 2702303544400),(127, 1346752580816)],[255]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,23,31,63,87,95,127,133,135,141,143,151,159,191,215,223]⟩
def initial : Sparse.Cells := [(25, 126, 441151418940984),(24, 57, -1666195353170950),(23, 10, -289721179539259),(22, 44, -64491374301789),(21, 33, -1049380599558057),(20, 7, -217792620805264),(19, 15, -408151267871100),(18, 3, -80968581235051),(17, 4, -108422201786073),(16, 1, -26857313671344),(15, 25, -18282762722925),(14, 14, -421933533893750),(13, 3, -89145845648931),(12, 11, -60253576735559),(11, 11, -355162236278837),(10, 3, -94212664794681),(9, 8, -225650860684341),(8, 2, -55475918765127),(7, 3, -77378316264693),(6, 1, -25806196053684),(5, 3, -83602915606557),(4, 1, -27362345889150),(3, 2, -51612392107368),(2, 1, -25815145363986),(1, 1, -25815145363986),(0, 1, -25819620019137)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨63,2,[1]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨133,0,[]⟩,⟨135,0,[]⟩,⟨141,0,[]⟩,⟨143,0,[]⟩,⟨151,0,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨215,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R01323

namespace NOTTKernel.R01323
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01323

namespace NOTTKernel.R01323
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01323

namespace NOTTKernel.R01323
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01323

namespace NOTTKernel.R01323
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01323

namespace NOTTKernel.R01323
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R01323

namespace NOTTKernel.R01323
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,31,23,5],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01323
