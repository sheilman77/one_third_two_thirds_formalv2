import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R04254
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,3,7,111],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10044120605192,[],[[142634626736600000,4,3,4],[42868268663170000,7,4,5],[30623593372600000000,1,7],[1229982604706000000000,5,5,7],[55150756490000000,1,0],[55150756490000000,1,1],[55150756490000000,1,2],[55150756490000000,1,3],[55150756490000000,1,4],[55150756490000000,1,5],[55150756490000000,1,6]]⟩
def wire : List Int := (([8,2,-26887746611257,28,0,0,0,3100964866800,0,0,1,1,0,3199287799416,0,1,0,-98322932616,2,1,1,3095449791151,0,1,0,5515075649,3,2,1,5489246146097,0,2,2,-4787592709892,1,-4579916693362,5,2,1,3193772723767,0,1,1,11030151298,7,3,1,5587569078713] ++ ([0,2,5,-7181389064838,3,-294968797848,9,2,1,1663588448137,0,1,1,3071398702558,11,3,1,3953546794818,0,2,9,-6869875040043,3,4607098053837,13,3,1,1658073372488,0,2,9,16545226947,5,4607098053837,15,4,1,4051869727434,0,3,13,-9575185419784,11,-393291730464,7,6142797405116,23,4] ++ [1,1552244578226,0,1,7,16141298001948,31,5,1,16545226947,0,2,23,7678496756395,15,20176622502435,35,3,1,7310592727353,0,1,3,-5464039743768,39,4,1,7408915659969,0,2,35,-393291730464,7,-7285386325024,43,4,1,5774893376074,0,2,35,6142797405116,11,-7285386325024,47,5,1,5873216308690])) ++ ([0,3,43,-491614663080,39,7678496756395,15,-9106732906280,55,5,1,3373591159482,0,2,39,20176622502435,23,-9106732906280,63,6,1,1837891808203,0,3,55,9214196107674,47,24211947002922,31,-10928079487536,71,4,1,5582054003064,0,1,7,22060302596,79,5,1,4046354651785,0,2,71,7678496756395,15,27575378245] ++ ([87,5,1,1546729502577,0,2,71,20176622502435,23,27575378245,95,6,1,11030151298,0,3,87,9214196107674,79,24211947002922,31,33090453894,103,5,1,7403400584320,0,2,71,-9106732906280,39,27575378245,111,6,1,5867701233041,0,3,103,9214196107674,79,-10928079487536,47,33090453894,119,6,1,3368076083833] ++ [0,3,103,24211947002922,87,-10928079487536,55,33090453894,127,7,1,1832376732554,0,4,119,10749895458953,111,28247271503409,95,-12749426068792,63,38605529543,239,7,1,4035324500487,0,1,111,12826637127878,255,8,1,0,0,2,239,32282596003896,127,14659013860432])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,71,79,87,95,103,111,119,127,239,255],28,255,-26887746611257,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3100964866800,0,15533736325074,[],[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,71,79,87,95,103,111,119,127,239,255]⟩] (HAppend.hAppend [⟨1,3199287799416,0,15632059257690,[(0, -98322932616)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,71,79,87,95,103,111,119,127,239,255]⟩] [⟨2,3095449791151,0,20679911496137,[(0, 5515075649)],[2,3,7,11,15,23,31,35,39,43,47,55,63,71,79,87,95,103,111,119,127,239,255]⟩])) (HAppend.hAppend [⟨3,5489246146097,0,25467504206029,[(2, -4787592709892),(1, -4579916693362)],[3,7,11,15,23,31,35,39,43,47,55,63,71,79,87,95,103,111,119,127,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,3193772723767,0,17151213382022,[(1, 11030151298)],[5,7,13,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,5587569078713,0,25762473003877,[(5, -7181389064838),(3, -294968797848)],[7,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,239,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,1663588448137,0,12560660555132,[(1, 3071398702558)],[9,11,13,15,31,43,47,63,79,95,111,127,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,3953546794818,0,21726009017505,[(9, -6869875040043),(3, 4607098053837)],[11,15,31,43,47,63,79,95,111,127,239,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,1658073372488,0,12544115328185,[(9, 16545226947),(5, 4607098053837)],[13,15,31,47,63,79,95,111,127,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,4051869727434,0,22119300747969,[(13, -9575185419784),(11, -393291730464),(7, 6142797405116)],[15,31,47,63,79,95,111,127,239,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,1552244578226,0,9621175001929,[(7, 16141298001948)],[23,31,55,63,87,95,119,127,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨11,16545226947,0,1942678245534,[(23, 7678496756395),(15, 20176622502435)],[31,63,95,127,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,7310592727353,0,43695146269620,[(3, -5464039743768)],[35,39,43,47,55,63,103,111,119,127,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,7408915659969,0,44088438000084,[(35, -393291730464),(7, -7285386325024)],[39,47,55,63,103,111,119,127,239,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨14,5774893376074,0,38417951729817,[(35, 6142797405116),(11, -7285386325024)],[43,47,63,111,127,239,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨15,5873216308690,0,38909566392897,[(43, -491614663080),(39, 7678496756395),(15, -9106732906280)],[47,63,111,127,239,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨16,3373591159482,0,23911815497649,[(39, 20176622502435),(23, -9106732906280)],[55,63,119,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨17,1837891808203,0,14697619389975,[(55, 9214196107674),(47, 24211947002922),(31, -10928079487536)],[63,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨18,5582054003064,0,31300406401749,[(7, 22060302596)],[71,79,87,95,103,111,119,127,239,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨19,4046354651785,0,26121534794562,[(71, 7678496756395),(15, 27575378245)],[79,95,111,127,239,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨20,1546729502577,0,11123783899314,[(71, 20176622502435),(23, 27575378245)],[87,95,119,127,255]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨21,11030151298,0,1909587791640,[(87, 9214196107674),(79, 24211947002922),(31, 33090453894)],[95,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨22,7403400584320,0,49620856322307,[(71, -9106732906280),(39, 27575378245)],[103,111,119,127,239,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨23,5867701233041,0,42906285363841,[(103, 9214196107674),(79, -10928079487536),(47, 33090453894)],[111,127,239,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨24,3368076083833,0,25408909319385,[(103, 24211947002922),(87, -10928079487536),(55, 33090453894)],[119,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨25,1832376732554,0,14659013860432,[(119, 10749895458953),(111, 28247271503409),(95, -12749426068792),(63, 38605529543)],[127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 111 (default : Site)) [⟨26,4035324500487,0,32282596003896,[(111, 12826637127878)],[239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨27,0,0,0,[(239, 32282596003896),(127, 14659013860432)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,71,79,87,95,103,111,119,127,239]⟩
def initial : Sparse.Cells := [(27, 161, 683194238343689),(26, 37, -828022523569895),(25, 124, -1500957008924136),(24, 22, -449141165863270),(23, 37, -1302608097301381),(22, 8, -319887126397786),(21, 28, -166563325541204),(20, 6, -86861684516016),(19, 11, -305616159893892),(18, 3, -97915995628056),(17, 37, -508735640608295),(16, 8, -170784177678780),(15, 18, -631205133678291),(14, 5, -168540614391530),(13, 5, -194788808942115),(12, 2, -74163889970271),(11, 11, -96066069802316),(10, 3, -49558282530000),(9, 8, -230956257560981),(8, 2, -46266066953106),(7, 3, -84806160256419),(6, 1, -23914670841315),(5, 3, -97982176535844),(4, 1, -26975039392575),(3, 2, -63235810482735),(2, 1, -26882231535608),(1, 1, -26986069543873),(0, 1, -26887746611257)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,19,[]⟩,⟨3,18,[]⟩,⟨5,23,[]⟩,⟨7,16,[]⟩]
def batchB004 : List Choice := [⟨9,30,[]⟩,⟨11,7,[]⟩,⟨13,12,[]⟩,⟨15,6,[]⟩,⟨23,14,[]⟩,⟨31,4,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨71,4,[]⟩,⟨79,2,[]⟩]
def batchB018 : List Choice := [⟨87,4,[]⟩,⟨95,1,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB004 batchB018))⟩
end NOTTKernel.R04254

namespace NOTTKernel.R04254
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R04254

namespace NOTTKernel.R04254
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R04254

namespace NOTTKernel.R04254
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R04254

namespace NOTTKernel.R04254
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04254

namespace NOTTKernel.R04254
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04254

namespace NOTTKernel.R04254
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB018 : batchB018.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04254

namespace NOTTKernel.R04254
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB004 passB018))
end NOTTKernel.R04254

namespace NOTTKernel.R04254
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,3,7,111],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R04254
