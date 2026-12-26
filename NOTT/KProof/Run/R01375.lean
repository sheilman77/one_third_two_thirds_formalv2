import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01375
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,7,95],5)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10031396597879,[],[[18453649464170000,7,4,5],[34178859117170000,7,5,6],[17128675305930000000,1,7],[1708942955858000000000,5,6,7],[1318863230149000,13,3,5,6],[39245747350000000,1,0],[39245747350000000,1,1],[39245747350000000,1,2],[39245747350000000,1,3],[39245747350000000,1,4],[39245747350000000,1,5],[39245747350000000,1,6]]⟩
def wire : List Int := (([8,5,-12626517353191,26,0,0,0,1740339553736,0,0,1,1,0,1736414979001,0,1,0,3924574735,2,1,0,1736414979001,0,1,0,3924574735,3,2,0,1732490404266,0,2,2,7849149470,1,7849149470,5,2,1,1732490404266,0,1,1,7849149470,7,3,1,4745689786179] ++ ([0,2,5,-9039598145739,3,-9039598145739,9,2,1,413627174117,0,1,1,2645575609768,11,3,1,409702599382,0,2,9,11773724205,3,3968363414652,13,3,1,409702599382,0,2,9,11773724205,5,3968363414652,15,4,1,3422901981295,0,3,13,-12052797527652,11,-12052797527652,7,5291151219536,23,4] ++ [1,2437734807596,0,1,7,9231819914332,31,5,1,1114947002712,0,2,23,6613939024420,15,11539774892915,39,4,1,3638591932936,0,1,7,4428391412972,47,5,1,2315804128052,0,2,39,6613939024420,15,5535489266215,55,5,1,1330636954353,0,2,39,11539774892915,23,5535489266215,63,6,1,7849149469])) ++ ([0,3,55,7936726829304,47,13847729871498,31,6642587119458,71,4,1,4741765211445,0,1,7,15698298936,79,5,1,3418977406561,0,2,71,6613939024420,15,19622873670,87,5,1,2433810232862,0,2,71,11539774892915,23,19622873670,95,6,1,1111022427978,0,3,87,7936726829304,79,13847729871498,31,23547448404] ++ ([103,5,1,3634667358202,0,2,71,5535489266215,39,19622873670,111,6,1,2311879553318,0,3,103,7936726829304,79,6642587119458,47,23547448404,119,6,1,1326712379619,0,3,103,13847729871498,87,6642587119458,55,23547448404,127,7,1,3924574735,0,4,119,9259514634188,111,16155684850081,95,7749684972701,63,27472023138] ++ [223,7,1,1107097853243,0,1,95,27472023145,255,8,1,0,0,2,223,8856782825944,127,31396597880])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,223,255],26,255,-12626517353191,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1740339553736,0,8849707014447,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,223,255]⟩] (HAppend.hAppend [⟨1,1736414979001,0,8845782439712,[(0, 3924574735)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,223,255]⟩] [⟨2,1736414979001,0,10164645669861,[(0, 3924574735)],[2,3,7,11,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,223,255]⟩])) (HAppend.hAppend [⟨3,1732490404266,0,10156796520391,[(2, 7849149470),(1, 7849149470)],[3,7,11,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,1732490404266,0,10156796520391,[(1, 7849149470)],[5,7,13,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,4745689786179,0,22547214679228,[(5, -9039598145739),(3, -9039598145739)],[7,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,223,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨6,413627174117,0,6200206829944,[(1, 2645575609768)],[9,11,13,15,31,47,63,79,95,111,127,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,409702599382,0,6188433105739,[(9, 11773724205),(3, 3968363414652)],[11,15,31,47,63,79,95,111,127,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,409702599382,0,6188433105739,[(9, 11773724205),(5, 3968363414652)],[13,15,31,47,63,79,95,111,127,223,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,3422901981295,0,18241230633391,[(13, -12052797527652),(11, -12052797527652),(7, 5291151219536)],[15,31,47,63,79,95,111,127,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,2437734807596,0,13315394764896,[(7, 9231819914332)],[23,31,55,63,87,95,119,127,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨11,1114947002712,0,6701455740476,[(23, 6613939024420),(15, 11539774892915)],[31,63,95,127,223,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨12,3638591932936,0,19535370343237,[(7, 4428391412972)],[39,47,55,63,103,111,119,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,2315804128052,0,13906598492516,[(39, 6613939024420),(15, 5535489266215)],[47,63,111,127,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨14,1330636954353,0,7995595450322,[(39, 11539774892915),(23, 5535489266215)],[55,63,119,127,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨15,7849149469,0,58868621018,[(55, 7936726829304),(47, 13847729871498),(31, 6642587119458)],[63,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,4741765211445,0,27257583292800,[(7, 15698298936)],[71,79,87,95,103,111,119,127,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,3418977406561,0,21628811442079,[(71, 6613939024420),(15, 19622873670)],[79,95,111,127,223,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨18,2433810232862,0,15717808399885,[(71, 11539774892915),(23, 19622873670)],[87,95,119,127,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨19,1111022427978,0,7781081570581,[(87, 7936726829304),(79, 13847729871498),(31, 23547448404)],[95,127,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨20,3634667358202,0,23138641103566,[(71, 5535489266215),(39, 19622873670)],[103,111,119,127,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨21,2311879553318,0,16187081447961,[(103, 7936726829304),(79, 6642587119458),(47, 23547448404)],[111,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨22,1326712379619,0,9290911232068,[(103, 13847729871498),(87, 6642587119458),(55, 23547448404)],[119,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨23,3924574735,0,31396597880,[(119, 9259514634188),(111, 16155684850081),(95, 7749684972701),(63, 27472023138)],[127,255]⟩] (List.replicate 95 (default : Site)))) (HAppend.hAppend [⟨24,1107097853243,0,8856782825944,[(95, 27472023145)],[223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨25,0,0,0,[(223, 8856782825944),(127, 31396597880)],[255]⟩]))))))).toArray,[5,7,9,11,13,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,223]⟩
def initial : Sparse.Cells := [(25, 130, 401430302254327),(24, 28, -147002727966921),(23, 102, 297240658111056),(22, 18, -82070185354650),(21, 28, -321896227789281),(20, 6, -99928445092971),(19, 28, -147771944614981),(18, 6, -67505302708791),(17, 11, -200140317200542),(16, 3, -64915930427367),(15, 28, 12188180768824),(14, 6, -37719624189048),(13, 11, -142775306718074),(12, 3, -51677851085259),(11, 11, -80330736200394),(10, 3, -37267565581179),(9, 8, -155223186835795),(8, 2, -18611623658817),(7, 3, -27258003873151),(6, 1, -9977017168688),(5, 3, -64963025324175),(4, 1, -12614743628986),(3, 2, -25229487257972),(2, 1, -12622592778456),(1, 1, -12622592778456),(0, 1, -12626517353191)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨5,2,[]⟩,⟨7,0,[]⟩,⟨9,7,[]⟩,⟨11,1,[]⟩,⟨13,1,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R01375

namespace NOTTKernel.R01375
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01375

namespace NOTTKernel.R01375
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01375

namespace NOTTKernel.R01375
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01375

namespace NOTTKernel.R01375
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01375

namespace NOTTKernel.R01375
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R01375

namespace NOTTKernel.R01375
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,7,95],5) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01375
