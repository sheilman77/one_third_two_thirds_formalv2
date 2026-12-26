import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01054
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,11,75],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10040458166520,[],[[78318668051700000,4,5,6],[441725675333000000000,5,3,6],[825887129648000000000,5,6,7],[3803869754659000,12,4,6],[207266537992150000000,25,7,20,173],[50572708150000000,1,0],[50572708150000000,1,1],[50572708150000000,1,2],[50572708150000000,1,3],[50572708150000000,1,4],[50572708150000000,1,5],[50572708150000000,1,6],[50572708150000000,1,7]]⟩
def wire : List Int := (([8,4,-30598853971229,26,0,0,0,4185788926361,0,0,1,1,1,4622457330879,0,1,0,-436668404518,2,1,1,4180731655546,0,1,0,5057270815,3,2,1,4617400060064,0,2,2,-873336809036,1,10114541630,5,2,1,4617400060064,0,1,1,10114541630,7,3,1,4669358779591] ++ ([0,2,5,-155876158581,3,-155876158581,9,2,1,3733948709398,0,1,1,1777017242962,11,3,1,4611794558573,0,2,9,-2633537547525,3,16816504473,13,3,1,3728891438583,0,2,9,15171812445,5,2665525864443,15,4,1,4663753278100,0,3,13,-3739447358068,11,-207834878108,7,22422005964,23,4] ++ [1,860431754117,0,1,7,15235708101896,31,5,1,854826252626,0,2,23,28027507455,15,19044635127370,39,4,1,3824098837918,0,1,7,3381039766692,47,5,1,3818493336427,0,2,39,28027507455,15,4226299708365,55,5,1,15171812444,0,2,39,19044635127370,23,4226299708365,63,6,1,9566310953])) ++ ([0,3,55,33633008946,47,22853562152844,31,5071559650038,75,4,1,7926729148630,0,1,11,-13259738360228,79,5,1,7978687868157,0,2,75,-259793597635,15,-16574672950285,95,6,1,4169760842683,0,2,79,22853562152844,31,-19889607540342,111,6,1,7133427926484,0,2,79,5071559650038,47,-19889607540342,127,7] ++ ([1,3324500901010,0,3,111,26662489178318,95,5916819591711,63,-23204542130399,203,5,1,4602228247620,0,1,75,16622504505050,207,6,1,4654186967147,0,2,203,-311752317162,79,19947005406060,223,7,1,845259941673,0,2,207,26662489178318,95,23271506307070,239,7,1,3808927025474,0,2,207,5916819591711,111,23271506307070] ++ [255,8,1,0,0,3,239,30471416203792,223,6762079533384,127,26596007208080])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,75,79,95,111,127,203,207,223,239,255],26,255,-30598853971229,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,4185788926361,0,21862950200086,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,75,79,95,111,127,203,207,223,239,255]⟩] (HAppend.hAppend [⟨1,4622457330879,0,22741344279937,[(0, -436668404518)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,75,79,95,111,127,203,207,223,239,255]⟩] [⟨2,4180731655546,0,21857892929271,[(0, 5057270815)],[2,3,7,11,15,23,31,39,47,55,63,75,79,95,111,127,203,207,223,239,255]⟩])) (HAppend.hAppend [⟨3,4617400060064,0,22731229738307,[(2, -873336809036),(1, 10114541630)],[3,7,11,15,23,31,39,47,55,63,75,79,95,111,127,203,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,4617400060064,0,22731229738307,[(1, 10114541630)],[5,7,13,15,23,31,39,47,55,63,79,95,111,127,207,223,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,4669358779591,0,22887105896888,[(5, -155876158581),(3, -155876158581)],[7,15,23,31,39,47,55,63,79,95,111,127,207,223,239,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨6,3733948709398,0,23783384309466,[(1, 1777017242962)],[9,11,13,15,31,47,63,75,79,95,111,127,203,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,4611794558573,0,27299824976981,[(9, -2633537547525),(3, 16816504473)],[11,15,31,47,63,75,79,95,111,127,203,207,223,239,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,3728891438583,0,23768212497021,[(9, 15171812445),(5, 2665525864443)],[13,15,31,47,63,79,95,111,127,207,223,239,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,4663753278100,0,27507659855089,[(13, -3739447358068),(11, -207834878108),(7, 22422005964)],[15,31,47,63,79,95,111,127,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,860431754117,0,7651397794992,[(7, 15235708101896)],[23,31,55,63,95,127,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨11,854826252626,0,8463024727719,[(23, 28027507455),(15, 19044635127370)],[31,63,95,127,223,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨12,3824098837918,0,22469733213997,[(7, 3381039766692)],[39,47,55,63,111,127,239,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,3818493336427,0,26245027230525,[(39, 28027507455),(15, 4226299708365)],[47,63,111,127,239,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨14,15171812444,0,3425098086627,[(39, 19044635127370),(23, 4226299708365)],[55,63,127,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨15,9566310953,0,3391465077681,[(55, 33633008946),(47, 22853562152844),(31, 5071559650038)],[63,127,255]⟩] (HAppend.hAppend (List.replicate 11 (default : Site)) [⟨16,7926729148630,0,49735320899590,[(11, -13259738360228)],[75,79,95,111,127,203,207,223,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨17,7978687868157,0,52887147993298,[(75, -259793597635),(15, -16574672950285)],[79,95,111,127,207,223,239,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨18,4169760842683,0,30033585840454,[(79, 22853562152844),(31, -19889607540342)],[95,127,223,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨19,7133427926484,0,53258496386398,[(79, 5071559650038),(47, -19889607540342)],[111,127,239,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨20,3324500901010,0,26596007208080,[(111, 26662489178318),(95, 5916819591711),(63, -23204542130399)],[127,255]⟩] (List.replicate 75 (default : Site)))) (HAppend.hAppend [⟨21,4602228247620,0,33112816394540,[(75, 16622504505050)],[203,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨22,4654186967147,0,33424568711702,[(203, -311752317162),(79, 19947005406060)],[207,223,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨23,845259941673,0,6762079533384,[(207, 26662489178318),(95, 23271506307070)],[223,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨24,3808927025474,0,30471416203792,[(207, 5916819591711),(111, 23271506307070)],[239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨25,0,0,0,[(239, 30471416203792),(223, 6762079533384),(127, 26596007208080)],[255]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,75,79,95,111,127,203,207,223,239]⟩
def initial : Sparse.Cells := [(25, 144, 565014943202795),(24, 36, -780857234837627),(23, 36, -140705144736611),(22, 14, -387262657847031),(21, 3, -84262652580465),(20, 72, -1768741042743063),(19, 22, -988403190030090),(18, 22, -638690474141572),(17, 11, -521481807781740),(16, 3, -134130166095615),(15, 28, -208664991860867),(14, 6, -62308107193885),(13, 11, -303922855455006),(12, 3, -83842458353351),(11, 11, -149812167097354),(10, 3, -48278453347739),(9, 8, -253974877290940),(8, 2, -57603215290014),(7, 3, -94350951014931),(6, 1, -29258505132785),(5, 3, -93985577653427),(4, 1, -31025407834117),(3, 2, -62492541343567),(2, 1, -30593796700414),(1, 1, -31035522375747),(0, 1, -30598853971229)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,28,[]⟩,⟨2,25,[]⟩,⟨3,24,[]⟩]
def batchB003 : List Choice := [⟨5,24,[]⟩,⟨7,22,[]⟩,⟨9,9,[]⟩,⟨11,7,[]⟩,⟨13,7,[]⟩,⟨15,6,[]⟩]
def batchB009 : List Choice := [⟨23,20,[]⟩,⟨31,4,[]⟩,⟨39,6,[]⟩,⟨47,2,[]⟩,⟨55,4,[]⟩,⟨63,1,[]⟩,⟨75,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨203,0,[]⟩,⟨207,0,[]⟩,⟨223,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB003 batchB009))⟩
end NOTTKernel.R01054

namespace NOTTKernel.R01054
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01054

namespace NOTTKernel.R01054
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01054

namespace NOTTKernel.R01054
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01054

namespace NOTTKernel.R01054
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01054

namespace NOTTKernel.R01054
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01054

namespace NOTTKernel.R01054
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB009 : batchB009.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01054

namespace NOTTKernel.R01054
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB003 passB009))
end NOTTKernel.R01054

namespace NOTTKernel.R01054
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,11,75],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01054
