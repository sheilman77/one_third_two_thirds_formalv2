import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R04299
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,3,11,95],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10016856650383,[],[[28525921159990000,7,4,5],[317955753864200000,4,5,6],[510995142903000000000,5,3,6],[26706694770370000000,1,7],[788292806716000000000,5,6,7],[21070812980000000,1,0],[21070812980000000,1,1],[21070812980000000,1,2],[21070812980000000,1,3],[21070812980000000,1,4],[21070812980000000,1,5],[21070812980000000,1,6]]⟩
def wire : List Int := (([8,2,-22889653015162,26,0,0,0,2685419046121,0,0,1,1,0,3194307107726,0,1,0,-508888061605,2,1,1,2683311964823,0,1,0,2107081298,3,2,1,4132683585673,0,2,2,-2898743241700,1,-1876752955894,5,2,1,3192200026428,0,1,1,4214162596,7,3,1,4130576504375] ++ ([0,2,5,-2815129433841,3,6321243894,9,2,1,2170209740622,0,1,1,2048194734208,11,3,1,4128350814099,0,2,9,-5874423220431,3,12998314722,13,3,1,2168102659324,0,2,9,6321243894,5,3072292101312,15,4,1,4126243732801,0,3,13,-7832564293908,11,8428325192,7,17331086296,23,4] ++ [1,566865536647,0,1,7,14254843870912,31,5,1,562532765073,0,2,23,21663857870,15,17818554838640,35,3,1,3572139292919,0,1,3,1681632878262,39,4,1,3570032211621,0,2,35,8428325192,7,2242177171016,43,4,1,3567806521345,0,2,35,17331086296,11,2242177171016,47,5,1,3565699440047])) ++ ([0,3,43,10535406490,39,21663857870,15,2802721463770,55,5,1,6321243893,0,2,39,17818554838640,23,2802721463770,63,6,1,1988472319,0,3,55,25996629444,47,21382265806368,31,3363265756524,75,4,1,6008739012101,0,1,11,-7521552792008,79,5,1,6006631930803,0,2,75,10535406490,15,-9401940990010] ++ ([95,6,1,2442920963075,0,2,79,21382265806368,31,-11282329188012,107,5,1,5448194719347,0,2,75,2802721463770,43,-9401940990010,111,6,1,5446087638049,0,3,107,12642487788,79,3363265756524,47,-11282329188012,127,7,1,1882376670321,0,3,111,24945976774096,95,3923810049278,63,-13162717386014,223,7,1,560544292754] ++ [0,1,95,13176636692247,255,8,1,0,0,2,223,4484354342032,127,15059013362568])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,75,79,95,107,111,127,223,255],26,255,-22889653015162,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2685419046121,0,15660054607830,[],[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,75,79,95,107,111,127,223,255]⟩] (HAppend.hAppend [⟨1,3194307107726,0,16168942669435,[(0, -508888061605)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,75,79,95,107,111,127,223,255]⟩] [⟨2,2683311964823,0,16087435942874,[(0, 2107081298)],[2,3,7,11,15,23,31,35,39,43,47,55,63,75,79,95,107,111,127,223,255]⟩])) (HAppend.hAppend [⟨3,4132683585673,0,18986179184574,[(2, -2898743241700),(1, -1876752955894)],[3,7,11,15,23,31,35,39,43,47,55,63,75,79,95,107,111,127,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,3192200026428,0,16164728506839,[(1, 4214162596)],[5,7,13,15,23,31,39,47,55,63,79,95,111,127,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,4130576504375,0,18979857940680,[(5, -2815129433841),(3, 6321243894)],[7,15,23,31,39,47,55,63,79,95,111,127,223,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨6,2170209740622,0,15251873521704,[(1, 2048194734208)],[9,11,13,15,31,43,47,63,75,79,95,107,111,127,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,4128350814099,0,23086544896910,[(9, -5874423220431),(3, 12998314722)],[11,15,31,43,47,63,75,79,95,107,111,127,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,2168102659324,0,15245552277810,[(9, 6321243894),(5, 3072292101312)],[13,15,31,47,63,79,95,111,127,223,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,4126243732801,0,23078116571718,[(13, -7832564293908),(11, 8428325192),(7, 17331086296)],[15,31,47,63,79,95,111,127,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,566865536647,0,4725014069768,[(7, 14254843870912)],[23,31,55,63,95,127,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨11,562532765073,0,5259561733078,[(23, 21663857870),(15, 17818554838640)],[31,63,95,127,223,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨12,3572139292919,0,19749275769830,[(3, 1681632878262)],[35,39,43,47,55,63,107,111,127,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,3570032211621,0,19740847444638,[(35, 8428325192),(7, 2242177171016)],[39,47,55,63,111,127,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨14,3567806521345,0,23289097189412,[(35, 17331086296),(11, 2242177171016)],[43,47,63,107,111,127,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨15,3565699440047,0,23278561782922,[(43, 10535406490),(39, 21663857870),(15, 2802721463770)],[47,63,111,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,6321243893,0,1922292605998,[(39, 17818554838640),(23, 2802721463770)],[55,63,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,1988472319,0,1896295976554,[(55, 25996629444),(47, 21382265806368),(31, 3363265756524)],[63,127,255]⟩] (List.replicate 11 (default : Site)))) (HAppend.hAppend [⟨18,6008739012101,0,39053792247137,[(11, -7521552792008)],[75,79,95,107,111,127,223,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨19,6006631930803,0,39043256840647,[(75, 10535406490),(15, -9401940990010)],[79,95,111,127,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨20,2442920963075,0,17660991034279,[(79, 21382265806368),(31, -11282329188012)],[95,127,223,255]⟩] (List.replicate 11 (default : Site)))) (HAppend.hAppend [⟨21,5448194719347,0,40017632624452,[(75, 2802721463770),(43, -9401940990010)],[107,111,127,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨22,5446087638049,0,40004990136664,[(107, 12642487788),(79, 3363265756524),(47, -11282329188012)],[111,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨23,1882376670321,0,15059013362568,[(111, 24945976774096),(95, 3923810049278),(63, -13162717386014)],[127,255]⟩] (List.replicate 95 (default : Site)))) (HAppend.hAppend [⟨24,560544292754,0,4484354342032,[(95, 13176636692247)],[223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨25,0,0,0,[(223, 4484354342032),(127, 15059013362568)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,75,79,95,107,111,127,223]⟩
def initial : Sparse.Cells := [(25, 118, 185474141667040),(24, 22, -92449388310230),(23, 96, -1266397548353962),(22, 37, -1240991198545702),(21, 8, -258624034984367),(20, 22, -382335395539664),(19, 11, -388781599693501),(18, 3, -100825014517795),(17, 37, -165375372711746),(16, 8, -55206253227921),(15, 18, -427600701707686),(14, 5, -119197479907832),(13, 5, -118213326356718),(12, 2, -47698317451701),(11, 11, -104653098648079),(10, 3, -34493865455713),(9, 8, -212772663475096),(8, 2, -41666059911524),(7, 3, -78260356141771),(6, 1, -21350346342559),(5, 3, -77258397068449),(4, 1, -23394326914171),(3, 2, -51061583208225),(2, 1, -22887545933864),(1, 1, -23398541076767),(0, 1, -22889653015162)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,24,[]⟩,⟨3,23,[]⟩,⟨5,26,[]⟩]
def batchB003 : List Choice := [⟨7,24,[]⟩,⟨9,10,[]⟩,⟨11,8,[]⟩,⟨13,7,[]⟩,⟨15,6,[]⟩,⟨23,20,[]⟩,⟨31,4,[]⟩,⟨35,8,[]⟩]
def batchB011 : List Choice := [⟨39,6,[]⟩,⟨43,3,[]⟩,⟨47,2,[]⟩,⟨55,4,[]⟩,⟨63,1,[]⟩,⟨75,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨107,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB003 batchB011))⟩
end NOTTKernel.R04299

namespace NOTTKernel.R04299
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R04299

namespace NOTTKernel.R04299
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R04299

namespace NOTTKernel.R04299
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R04299

namespace NOTTKernel.R04299
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04299

namespace NOTTKernel.R04299
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04299

namespace NOTTKernel.R04299
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB011 : batchB011.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04299

namespace NOTTKernel.R04299
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB003 passB011))
end NOTTKernel.R04299

namespace NOTTKernel.R04299
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,3,11,95],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R04299
