import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01990
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,2,7,5,71],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10050405702559,[],[[182906312713400000,4,4,5],[39193216292480000,7,5,6],[21676574543230000000,1,7],[1757964887745000000000,5,6,7],[332293614369000,13,3,5,6],[63007128200000000,1,0],[63007128200000000,1,1],[63007128200000000,1,2],[63007128200000000,1,3],[63007128200000000,1,4],[63007128200000000,1,5],[63007128200000000,1,6]]⟩
def wire : List Int := ((([8,2,-18055184010426,37,0,0,0,2211762444060,0,0,1,1,0,2205461731240,0,1,0,6300712820,2,1,1,2338617526896,0,1,0,-126855082836,3,2,1,2332316814076,0,2,2,12601425640,1,-253710165672,5,2,1,4931273297115,0,1,1,-5451623131750,7,3,1,5191284175607] ++ [0,2,5,-780032635476,3,-8576902084593,9,2,1,1866867404051,0,1,1,677188654378,11,3,1,1993722486887,0,2,9,-380565248508,3,1015782981567,13,3,1,4592678969926,0,2,9,-8177434697625,5,1015782981567,15,4,1,4852689848418,0,3,13,-1040043513968,11,-11435869446124,7,1354377308756,18,2]) ++ ([1,370097891287,0,1,2,3937039271218,19,3,1,363797178467,0,2,18,18902138460,3,5905558906827,23,4,1,3222764539998,0,2,19,-11435869446124,7,7874078542436,27,4,1,25202851278,0,2,19,1354377308756,11,7874078542436,31,5,1,2884170212809,0,3,27,-14294836807655,23,1692971635945,15,9842598178045] ++ [39,4,1,2319715388438,0,1,7,11486275148676,47,5,1,1981121061249,0,2,39,1692971635945,15,14357843935845,55,5,1,351195752829,0,2,39,9842598178045,23,14357843935845,63,6,1,12601425640,0,3,55,2031565963134,47,11811117813654,31,17229412723014,69,3,1,5328364438053,0,1,5,-1191273422814])) ++ (([71,4,1,5588375316545,0,2,69,-1040043513968,7,-1588364563752,77,4,1,4989770110864,0,2,69,1354377308756,13,-1588364563752,79,5,1,5249780989356,0,3,77,-1300054392460,71,1692971635945,15,-1985455704690,87,5,1,3619855680936,0,2,71,9842598178045,23,-1985455704690,95,6,1,3281261353747,0,3] ++ [87,2031565963134,79,11811117813654,31,-2382546845628,103,5,1,2716806529376,0,2,71,14357843935845,39,-1985455704690,111,6,1,2378212202187,0,3,103,2031565963134,79,17229412723014,47,-2382546845628,119,6,1,748286893767,0,3,103,11811117813654,87,17229412723014,55,-2382546845628,127,7,1,409692566578,0,4,119,2370160290323]) ++ ([111,13779637449263,95,20100981510183,63,-2779637986566,199,5,1,5178682749967,0,1,71,2048462832890,207,6,1,4840088422778,0,2,199,2031565963134,79,2458155399468,215,6,1,3210163114358,0,2,199,11811117813654,87,2458155399468,223,7,1,2871568787169,0,3,215,2370160290323,207,13779637449263,95,2867847966046,231,6] ++ [1,2307113962798,0,2,199,17229412723014,103,2458155399468,239,7,1,1968519635609,0,3,231,2370160290323,207,20100981510183,111,2867847966046,247,7,1,338594327189,0,3,231,13779637449263,215,20100981510183,119,2867847966046,255,8,1,0,0,4,247,2708754617512,239,15748157084872,223,22972550297352,127,3277540532624])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,39,47,55,63,69,71,77,79,87,95,103,111,119,127,199,207,215,223,231,239,247,255],37,255,-18055184010426,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2211762444060,0,8615942097015,[],[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,39,47,55,63,69,71,77,79,87,95,103,111,119,127,199,207,215,223,231,239,247,255]⟩] [⟨1,2205461731240,0,10438704511328,[(0, 6300712820)],[1,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,69,71,77,79,87,95,103,111,119,127,199,207,215,223,231,239,247,255]⟩]) (HAppend.hAppend [⟨2,2338617526896,0,8742797179851,[(0, -126855082836)],[2,3,7,11,15,18,19,23,27,31,39,47,55,63,71,79,87,95,103,111,119,127,199,207,215,223,231,239,247,255]⟩] [⟨3,2332316814076,0,10692414677000,[(2, 12601425640),(1, -253710165672)],[3,7,11,15,19,23,27,31,39,47,55,63,71,79,87,95,103,111,119,127,199,207,215,223,231,239,247,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,4931273297115,0,23078309200437,[(1, -5451623131750)],[5,7,13,15,23,31,39,47,55,63,69,71,77,79,87,95,103,111,119,127,199,207,215,223,231,239,247,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,5191284175607,0,23858341835913,[(5, -780032635476),(3, -8576902084593)],[7,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,199,207,215,223,231,239,247,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,1866867404051,0,10925991755345,[(1, 677188654378)],[9,11,13,15,27,31,47,63,77,79,95,111,127,207,223,239,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,1993722486887,0,11306557003853,[(9, -380565248508),(3, 1015782981567)],[11,15,27,31,47,63,79,95,111,127,207,223,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,4592678969926,0,25626820781589,[(9, -8177434697625),(5, 1015782981567)],[13,15,31,47,63,77,79,95,111,127,207,223,239,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,4852689848418,0,26666864295557,[(13, -1040043513968),(11, -11435869446124),(7, 1354377308756)],[15,31,47,63,79,95,111,127,207,223,239,255]⟩] (List.replicate 2 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨10,370097891287,0,4805757908633,[(2, 3937039271218)],[18,19,23,27,31,55,63,87,95,119,127,215,223,247,255]⟩] [⟨11,363797178467,0,4786855770173,[(18, 18902138460),(3, 5905558906827)],[19,23,27,31,55,63,87,95,119,127,215,223,247,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,3222764539998,0,16887312445037,[(19, -11435869446124),(7, 7874078542436)],[23,31,55,63,87,95,119,127,215,223,247,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,25202851278,0,3432478461417,[(19, 1354377308756),(11, 7874078542436)],[27,31,63,95,127,223,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨14,2884170212809,0,17727315269072,[(27, -14294836807655),(23, 1692971635945),(15, 9842598178045)],[31,63,95,127,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,2319715388438,0,12372066687237,[(7, 11486275148676)],[39,47,55,63,103,111,119,127,231,239,247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,1981121061249,0,12309020359712,[(39, 1692971635945),(15, 14357843935845)],[47,63,111,127,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨17,351195752829,0,2529468509192,[(39, 9842598178045),(23, 14357843935845)],[55,63,119,127,247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨18,12601425640,0,497902546058,[(55, 2031565963134),(47, 11811117813654),(31, 17229412723014)],[63,127,255]⟩] (List.replicate 5 (default : Site)))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨19,5328364438053,0,30705520819089,[(5, -1191273422814)],[69,71,77,79,87,95,103,111,119,127,199,207,215,223,231,239,247,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨20,5588375316545,0,31745564333057,[(69, -1040043513968),(7, -1588364563752)],[71,79,87,95,103,111,119,127,199,207,215,223,231,239,247,255]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨21,4989770110864,0,32986536312441,[(69, 1354377308756),(13, -1588364563752)],[77,79,95,111,127,207,223,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨22,5249780989356,0,34286590704901,[(77, -1300054392460),(71, 1692971635945),(15, -1985455704690)],[79,95,111,127,207,223,239,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨23,3619855680936,0,22806015306572,[(71, 9842598178045),(23, -1985455704690)],[87,95,119,127,215,223,247,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨24,3281261353747,0,23378522042807,[(87, 2031565963134),(79, 11811117813654),(31, -2382546845628)],[95,127,223,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨25,2716806529376,0,17387720397212,[(71, 14357843935845),(39, -1985455704690)],[103,111,119,127,231,239,247,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨26,2378212202187,0,17057177981887,[(103, 2031565963134),(79, 17229412723014),(47, -2382546845628)],[111,127,239,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨27,748286893767,0,5576602583558,[(103, 11811117813654),(87, 17229412723014),(55, -2382546845628)],[119,127,247,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨28,409692566578,0,3277540532624,[(119, 2370160290323),(111, 13779637449263),(95, 20100981510183),(63, -2779637986566)],[127,255]⟩]) (HAppend.hAppend (List.replicate 71 (default : Site)) [⟨29,5178682749967,0,33717804789789,[(71, 2048462832890)],[199,207,215,223,231,239,247,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨30,4840088422778,0,35849138595055,[(199, 2031565963134),(79, 2458155399468)],[207,223,239,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨31,3210163114358,0,22809736127695,[(199, 11811117813654),(87, 2458155399468)],[215,223,247,255]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨32,2871568787169,0,22972550297352,[(215, 2370160290323),(207, 13779637449263),(95, 2867847966046)],[223,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨33,2307113962798,0,16488392066775,[(199, 17229412723014),(103, 2458155399468)],[231,239,247,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨34,1968519635609,0,15748157084872,[(231, 2370160290323),(207, 20100981510183),(111, 2867847966046)],[239,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨35,338594327189,0,2708754617512,[(231, 13779637449263),(215, 20100981510183),(119, 2867847966046)],[247,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨36,0,0,0,[(247, 2708754617512),(239, 15748157084872),(223, 22972550297352),(127, 3277540532624)],[255]⟩])))))))).toArray,[2,3,5,7,9,11,13,15,18,19,23,27,31,39,47,55,63,69,71,77,79,87,95,103,111,119,127,199,207,215,223,231,239,247]⟩
def initial : Sparse.Cells := [(36, 336, 1641540434990336),(35, 51, 25762819972392),(34, 63, -467768503810197),(33, 11, -114460533114312),(32, 78, -1137605513576399),(31, 14, -236807805856540),(30, 19, -461631559052290),(29, 4, -100209440090752),(28, 144, -172953509326820),(27, 26, -130522641258407),(26, 33, -394305806410143),(25, 7, -100375831711892),(24, 45, -863214662740158),(23, 10, -208424391015084),(22, 15, -406420713806094),(21, 3, -74547984459560),(20, 4, -108403291422312),(19, 1, -24691779852170),(18, 40, -94621250787784),(17, 9, -55251448846497),(16, 11, -133963398177397),(15, 3, -43447548918890),(14, 20, -398201047842570),(13, 6, -63394368506756),(12, 6, -127478758076812),(11, 3, -38887011000830),(10, 1, -14244999822044),(9, 8, -210457515653102),(8, 2, -48033852788642),(7, 3, -52192725059502),(6, 1, -17371694643228),(5, 3, -77906374364918),(4, 1, -23500506429356),(3, 2, -36472031130900),(2, 1, -18182039093262),(1, 1, -18048883297606),(0, 1, -18055184010426)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,60,[]⟩,⟨3,20,[]⟩,⟨5,5,[]⟩,⟨7,6,[]⟩]
def batchB004 : List Choice := [⟨9,8,[]⟩,⟨11,4,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨18,41,[31,38]⟩,⟨19,23,[]⟩,⟨23,6,[]⟩,⟨27,3,[]⟩,⟨31,2,[]⟩]
def batchB013 : List Choice := [⟨39,6,[]⟩,⟨47,2,[]⟩,⟨55,8,[]⟩,⟨63,1,[]⟩,⟨69,0,[]⟩,⟨71,0,[]⟩,⟨77,0,[]⟩,⟨79,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩,⟨199,0,[]⟩,⟨207,0,[]⟩,⟨215,0,[]⟩,⟨223,0,[]⟩,⟨231,0,[]⟩,⟨239,0,[]⟩,⟨247,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB004 batchB013))⟩
end NOTTKernel.R01990

namespace NOTTKernel.R01990
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01990

namespace NOTTKernel.R01990
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01990

namespace NOTTKernel.R01990
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01990

namespace NOTTKernel.R01990
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01990

namespace NOTTKernel.R01990
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01990

namespace NOTTKernel.R01990
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB013 : batchB013.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01990

namespace NOTTKernel.R01990
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB004 passB013))
end NOTTKernel.R01990

namespace NOTTKernel.R01990
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,2,7,5,71],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01990
