import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R04227
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,3,5,87],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10045064014121,[],[[16356733160400000,4,3,4],[34086302957220000,7,4,5],[333651823133900000,4,5,6],[15512750724330000000,1,7],[1545642070668000000000,5,6,7],[56330017650000000,1,0],[56330017650000000,1,1],[56330017650000000,1,2],[56330017650000000,1,3],[56330017650000000,1,4],[56330017650000000,1,5],[56330017650000000,1,6]]⟩
def wire : List Int := (([8,2,-12234516455793,32,0,0,0,1590706084784,0,0,1,1,0,1596980784760,0,1,0,-6274699976,2,1,1,1585073083019,0,1,0,5633001765,3,2,1,2681461370239,0,2,2,-2192776574440,1,-2168961170958,5,2,1,3379888380905,0,1,1,-3565815192290,7,3,1,4476276668125] ++ ([0,2,5,-3289164861660,3,-5384445893658,9,2,1,1415872749651,0,1,1,362216070218,11,3,1,2500353335130,0,2,9,-3253441756437,3,543324105327,13,3,1,3198780345796,0,2,9,-5348722788435,5,543324105327,15,4,1,4295168633016,0,3,13,-4385553148880,11,-7179261191544,7,724432140436,23,4] ++ [1,366457940500,0,1,7,16439274910500,31,5,1,185349905391,0,2,23,905540175545,15,20549093638125,35,3,1,2505041905616,0,1,3,529258393869,39,4,1,4299857203502,0,2,35,-7179261191544,7,705677858492,43,4,1,2323933870507,0,2,35,724432140436,11,705677858492,47,5,1,4118749168393])) ++ (([0,3,43,-8974076489430,39,905540175545,15,882097323115,55,5,1,190038475877,0,2,39,20549093638125,23,882097323115,63,6,1,8930440768,0,3,55,1086648210654,47,24658912365750,31,1058516787738,69,3,1,3376590941902,0,1,5,9892317009,71,4,1,4472979229122,0,2,69,-4385553148880,7,13189756012] ++ [77,4,1,3195482906793,0,2,69,724432140436,13,13189756012,79,5,1,4291871194013,0,3,77,-5481941436100,71,905540175545,15,16487195015,87,5,1,363160501497,0,2,71,20549093638125,23,16487195015,95,6,1,182052466388,0,3,87,1086648210654,79,24658912365750,31,19784634018,103,5,1,4296559764499]) ++ ([0,2,71,882097323115,39,16487195015,111,6,1,4115451729390,0,3,103,1086648210654,79,1058516787738,47,19784634018,119,6,1,186741036874,0,3,103,24658912365750,87,1058516787738,55,19784634018,127,7,1,5633001765,0,4,119,1267756245763,111,28768731093375,95,1234936252361,63,23082073021,215,6,1,357527499732] ++ [0,1,87,33798010590,223,7,1,176419464623,0,2,215,1267756245763,95,39431012355,247,7,1,181108035109,0,2,215,1234936252361,119,39431012355,255,8,1,0,0,3,247,1448864280872,223,1411355716984,127,45064014120])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,69,71,77,79,87,95,103,111,119,127,215,223,247,255],32,255,-12234516455793,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1590706084784,0,10899888494591,[],[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,69,71,77,79,87,95,103,111,119,127,215,223,247,255]⟩] (HAppend.hAppend [⟨1,1596980784760,0,10918070896308,[(0, -6274699976)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,69,71,77,79,87,95,103,111,119,127,215,223,247,255]⟩] [⟨2,1585073083019,0,10894255492826,[(0, 5633001765)],[2,3,7,11,15,23,31,35,39,43,47,55,63,71,79,87,95,103,111,119,127,215,223,247,255]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,2681461370239,0,13087032067266,[(2, -2192776574440),(1, -2168961170958)],[3,7,11,15,23,31,35,39,43,47,55,63,71,79,87,95,103,111,119,127,215,223,247,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,3379888380905,0,15182313099264,[(1, -3565815192290)],[5,7,13,15,23,31,39,47,55,63,69,71,77,79,87,95,103,111,119,127,215,223,247,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨5,4476276668125,0,18471477960924,[(5, -3289164861660),(3, -5384445893658)],[7,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,215,223,247,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨6,1415872749651,0,11243053565023,[(1, 362216070218)],[9,11,13,15,31,43,47,63,77,79,95,111,127,223,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨7,2500353335130,0,14496495321460,[(9, -3253441756437),(3, 543324105327)],[11,15,31,43,47,63,79,95,111,127,223,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨8,3198780345796,0,17290203364124,[(9, -5348722788435),(5, 543324105327)],[13,15,31,47,63,77,79,95,111,127,223,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨9,4295168633016,0,21675756513004,[(13, -4385553148880),(11, -7179261191544),(7, 724432140436)],[15,31,47,63,79,95,111,127,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,366457940500,0,2032203050424,[(7, 16439274910500)],[23,31,55,63,87,95,119,127,215,223,247,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,185349905391,0,1126662874879,[(23, 905540175545),(15, 20549093638125)],[31,63,95,127,223,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,2505041905616,0,14524626744376,[(3, 529258393869)],[35,39,43,47,55,63,103,111,119,127,247,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,4299857203502,0,21703887935920,[(35, -7179261191544),(7, 705677858492)],[39,47,55,63,103,111,119,127,247,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨14,2323933870507,0,15752981963461,[(35, 724432140436),(11, 705677858492)],[43,47,63,111,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨15,4118749168393,0,24727058452891,[(43, -8974076489430),(39, 905540175545),(15, 882097323115)],[47,63,111,127,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,190038475877,0,1154794297795,[(39, 20549093638125),(23, 882097323115)],[55,63,119,127,247,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,8930440768,0,68146087141,[(55, 1086648210654),(47, 24658912365750),(31, 1058516787738)],[63,127,255]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨18,3376590941902,0,18530188966380,[(5, 9892317009)],[69,71,77,79,87,95,103,111,119,127,215,223,247,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨19,4472979229122,0,22915742115260,[(69, -4385553148880),(7, 13189756012)],[71,79,87,95,103,111,119,127,215,223,247,255]⟩] (List.replicate 5 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,3195482906793,0,20456971196131,[(69, 724432140436),(13, 13189756012)],[77,79,95,111,127,223,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨21,4291871194013,0,25938912632231,[(77, -5481941436100),(71, 905540175545),(15, 16487195015)],[79,95,111,127,223,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨22,363160501497,0,2366648477135,[(71, 20549093638125),(23, 16487195015)],[87,95,119,127,215,223,247,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨23,182052466388,0,1280000266481,[(87, 1086648210654),(79, 24658912365750),(31, 19784634018)],[95,127,223,255]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨24,4296559764499,0,25971732625633,[(71, 882097323115),(39, 16487195015)],[103,111,119,127,247,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨25,4115451729390,0,28813795107495,[(103, 1086648210654),(79, 1058516787738),(47, 19784634018)],[111,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨26,186741036874,0,1312820259883,[(103, 24658912365750),(87, 1058516787738),(55, 19784634018)],[119,127,247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨27,5633001765,0,45064014120,[(119, 1267756245763),(111, 28768731093375),(95, 1234936252361),(63, 23082073021)],[127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 87 (default : Site)) [⟨28,357527499732,0,2679111962747,[(87, 33798010590)],[215,223,247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨29,176419464623,0,1411355716984,[(215, 1267756245763),(95, 39431012355)],[223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨30,181108035109,0,1448864280872,[(215, 1234936252361),(119, 39431012355)],[247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨31,0,0,0,[(247, 1448864280872),(223, 1411355716984),(127, 45064014120)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,69,71,77,79,87,95,103,111,119,127,215,223,247]⟩
def initial : Sparse.Cells := [(31, 207, 907186594505481),(30, 31, 50747856608672),(29, 40, 70443619034945),(28, 7, -5734601673179),(27, 136, 678497391555152),(26, 24, 46891560218804),(25, 42, -810469921627604),(24, 9, -173938407723888),(23, 33, 66002703580068),(22, 7, -5971187747309),(21, 15, -301266051711993),(20, 3, -47536482495308),(19, 4, -78838773264124),(18, 1, -15796714031050),(17, 37, 95753260534132),(16, 8, -2696950188059),(15, 18, -361279171316003),(14, 5, -67083778697638),(13, 5, -98710459727299),(12, 2, -27772895567457),(11, 11, -4467910895656),(10, 3, -9378250620730),(9, 8, -162199029906561),(8, 2, -32490580116718),(7, 3, -42876780986529),(6, 1, -11878575085551),(5, 3, -58696075352230),(4, 1, -15806606348059),(3, 2, -28831412355195),(2, 1, -12228883454028),(1, 1, -12240791155769),(0, 1, -12234516455793)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨23,1,[]⟩,⟨31,0,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨69,0,[]⟩,⟨71,0,[]⟩,⟨77,0,[]⟩,⟨79,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩,⟨215,0,[]⟩,⟨223,0,[]⟩,⟨247,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R04227

namespace NOTTKernel.R04227
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R04227

namespace NOTTKernel.R04227
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R04227

namespace NOTTKernel.R04227
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R04227

namespace NOTTKernel.R04227
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04227

namespace NOTTKernel.R04227
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R04227

namespace NOTTKernel.R04227
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,3,5,87],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R04227
