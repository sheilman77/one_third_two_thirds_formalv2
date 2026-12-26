import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R05662
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,7,87],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10056308829992,[],[[7086710980760000,7,4,5],[43608159760320000,7,5,6],[2204071348747000000000,5,6,7],[284848474930000,12,3,6],[2441593102215000000,27,8688],[70386037490000000,1,0],[70386037490000000,1,1],[70386037490000000,1,2],[70386037490000000,1,3],[70386037490000000,1,4],[70386037490000000,1,5],[70386037490000000,1,6],[70386037490000000,1,7]]⟩
def wire : List Int := (([8,6,-19211212241605,28,0,0,0,2497901932205,-14649558613290,0,1,1,0,2490863328456,-14649558613290,1,0,7038603749,2,1,1,2490863328456,0,1,0,7038603749,3,2,1,2483824724707,0,2,2,14077207498,1,14077207498,5,2,1,2483824724707,-14649558613290,1,1,14077207498,7,3,1,5940878481975] ++ ([0,2,5,-10371161271804,3,-10371161271804,9,2,1,2198976249777,-14649558613290,1,1,583774157358,11,3,1,2191937646028,0,2,9,21115811247,3,875661236037,13,3,1,2191937646028,-14649558613290,2,9,21115811247,5,875661236037,15,4,1,5648991403296,0,3,13,-13828215029072,11,-13828215029072,7,1167548314716,23,4] ++ [1,5049028578724,0,1,7,3567399613004,31,5,1,4757141500045,0,2,23,1459435393395,15,4459249516255,39,4,1,1197814189428,0,1,7,18972257170188,47,5,1,905927110749,0,2,39,1459435393395,15,23715321462735,55,5,1,305964286177,0,2,39,4459249516255,23,23715321462735,63,6,1,14077207498])) ++ ([0,3,55,1751322472074,47,5351099419506,31,28458385755282,71,4,1,6171361631694,0,1,7,-921932598876,79,5,1,5879474553015,0,2,71,1459435393395,15,-1152415748595,87,5,1,5279511728443,0,2,71,4459249516255,23,-1152415748595,95,6,1,4987624649764,0,3,87,1751322472074,79,5351099419506,31,-1382898898314] ++ ([103,5,1,1428297339147,0,2,71,23715321462735,39,-1152415748595,111,6,1,1136410260468,0,3,103,1751322472074,79,28458385755282,47,-1382898898314,119,6,1,536447435896,0,3,103,5351099419506,87,28458385755282,55,-1382898898314,127,7,1,244560357217,0,4,119,2043209550753,111,6242949322757,95,33201450047829,63,-1613382048033] ++ [215,6,1,5034951371226,0,1,87,1467362143302,223,7,1,4743064292547,0,2,215,2043209550753,95,1711922500519,247,7,1,291887078679,0,2,215,33201450047829,119,1711922500519,255,8,1,0,0,3,247,2335096629432,223,37944514340376,127,1956482857736])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,215,223,247,255],28,255,-19211212241605,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2497901932205,-14649558613290,15175884507663,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,215,223,247,255]⟩] (HAppend.hAppend [⟨1,2490863328456,-14649558613290,15168845903914,[(0, 7038603749)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,215,223,247,255]⟩] [⟨2,2490863328456,0,15168845903914,[(0, 7038603749)],[2,3,7,11,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,215,223,247,255]⟩])) (HAppend.hAppend [⟨3,2483824724707,0,15154768696416,[(2, 14077207498),(1, 14077207498)],[3,7,11,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,215,223,247,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2483824724707,-14649558613290,15154768696416,[(1, 14077207498)],[5,7,13,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,215,223,247,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,5940878481975,0,25525929968220,[(5, -10371161271804),(3, -10371161271804)],[7,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,215,223,247,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,2198976249777,-14649558613290,15602422474119,[(1, 583774157358)],[9,11,13,15,31,47,63,79,95,111,127,223,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,2191937646028,0,15581306662872,[(9, 21115811247),(3, 875661236037)],[11,15,31,47,63,79,95,111,127,223,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,2191937646028,-14649558613290,15581306662872,[(9, 21115811247),(5, 875661236037)],[13,15,31,47,63,79,95,111,127,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,5648991403296,0,29409521691944,[(13, -13828215029072),(11, -13828215029072),(7, 1167548314716)],[15,31,47,63,79,95,111,127,223,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,5049028578724,0,25809744744512,[(7, 3567399613004)],[23,31,55,63,87,95,119,127,215,223,247,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨11,4757141500045,0,28801486564985,[(23, 1459435393395),(15, 4459249516255)],[31,63,95,127,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨12,1197814189428,0,6553672798032,[(7, 18972257170188)],[39,47,55,63,103,111,119,127,247,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,905927110749,0,5694200229209,[(39, 1459435393395),(15, 23715321462735)],[47,63,111,127,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,305964286177,0,2094423281777,[(39, 4459249516255),(23, 23715321462735)],[55,63,119,127,247,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨15,14077207498,0,343100809703,[(55, 1751322472074),(47, 5351099419506),(31, 28458385755282)],[63,127,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨16,6171361631694,0,33066113290730,[(7, -921932598876)],[71,79,87,95,103,111,119,127,215,223,247,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨17,5879474553015,0,36657817935775,[(71, 1459435393395),(15, -1152415748595)],[79,95,111,127,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨18,5279511728443,0,32458078163771,[(71, 4459249516255),(23, -1152415748595)],[87,95,119,127,215,223,247,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨19,4987624649764,0,35157932905565,[(87, 1751322472074),(79, 5351099419506),(31, -1382898898314)],[95,127,223,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨20,1428297339147,0,9350791827995,[(71, 23715321462735),(39, -1152415748595)],[103,111,119,127,247,255]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨21,1136410260468,0,8199432180493,[(103, 1751322472074),(79, 28458385755282),(47, -1382898898314)],[111,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨22,536447435896,0,3999692408489,[(103, 5351099419506),(87, 28458385755282),(55, -1382898898314)],[119,127,247,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨23,244560357217,0,1956482857736,[(119, 2043209550753),(111, 6242949322757),(95, 33201450047829),(63, -1613382048033)],[127,255]⟩] (List.replicate 87 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨24,5034951371226,0,35536546677261,[(87, 1467362143302)],[215,223,247,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨25,4743064292547,0,37944514340376,[(215, 2043209550753),(95, 1711922500519)],[223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨26,291887078679,0,2335096629432,[(215, 33201450047829),(119, 1711922500519)],[247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨27,0,0,0,[(247, 2335096629432),(223, 37944514340376),(127, 1956482857736)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,215,223,247]⟩
def initial : Sparse.Cells := [(27, 160, 888747468588650),(26, 24, 33612989796714),(25, 34, -823013902118062),(24, 6, -150706471007796),(23, 102, 132431322741774),(22, 18, -45703844491806),(21, 28, -174074431981396),(20, 6, -55527855356616),(19, 28, -732500518429316),(18, 6, -159510643867608),(17, 11, -342754666940852),(16, 3, -91449570903114),(15, 28, -11336139300746),(14, 6, -25224862926426),(13, 11, -84130199943020),(12, 3, -31767001595922),(11, 11, -284393348186412),(10, 3, -77981574267474),(9, 8, -246464076229163),(8, 2, -66212836090152),(7, 3, -55228154057893),(6, 1, -33269958093788),(5, 3, -88683773106486),(4, 1, -33839655043648),(3, 2, -38380192860716),(2, 1, -19204173637856),(1, 1, -33853732251146),(0, 1, -33860770854895)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,5,[]⟩,⟨3,4,[]⟩,⟨5,18,[]⟩,⟨7,2,[]⟩,⟨9,10,[]⟩,⟨11,1,[]⟩,⟨13,3,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨39,14,[]⟩,⟨47,4,[]⟩,⟨55,4,[]⟩,⟨63,1,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩,⟨215,0,[]⟩,⟨223,0,[]⟩,⟨247,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R05662

namespace NOTTKernel.R05662
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R05662

namespace NOTTKernel.R05662
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R05662

namespace NOTTKernel.R05662
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R05662

namespace NOTTKernel.R05662
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05662

namespace NOTTKernel.R05662
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R05662

namespace NOTTKernel.R05662
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,7,87],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R05662
