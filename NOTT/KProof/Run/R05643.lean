import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R05643
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,5,111],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10084546275904,[],[[38459644912150000,7,4,5],[30770177543920000,7,5,6],[5439441071530000000,1,7],[1273319719670000000000,5,6,7],[1270322212058000000,27,8688],[105682844880000000,1,0],[105682844880000000,1,1],[105682844880000000,1,2],[105682844880000000,1,3],[105682844880000000,1,4],[105682844880000000,1,5],[105682844880000000,1,6]]⟩
def wire : List Int := (([8,6,-14218006730263,28,0,0,0,1888244310625,-7621933272348,0,1,1,0,1877676026137,-7621933272348,1,0,10568284488,2,1,1,1877676026137,0,1,0,10568284488,3,2,1,1867107741649,0,2,2,21136568976,1,21136568976,5,2,1,3905220224174,-7621933272348,1,1,-4055088396074,7,3,1,4850566413978] ++ ([0,2,5,-2836038569412,3,-8950376016987,9,2,1,1867107741649,-7621933272348,1,1,21136568976,11,3,1,1856539457161,0,2,9,31704853464,3,31704853464,13,3,1,3894651939686,-7621933272348,2,9,-6082632594111,5,31704853464,15,4,1,4839998129490,0,3,13,-3781384759216,11,-11933834689316,7,42273137952,23,4] ++ [1,38119163984,0,1,7,19249788999976,31,5,1,27550879496,0,2,23,52841422440,15,24062236249970,39,4,1,4844152103459,0,1,7,25657242076,47,5,1,4833583818971,0,2,39,52841422440,15,32071552595,55,5,1,31704853465,0,2,39,24062236249970,23,32071552595,63,6,1,21136568977])) ++ ([0,3,55,63409706928,47,28874683499964,31,38485863114,69,3,1,4425030254738,-7621933272348,1,5,-1559430091692,71,4,1,5370376444542,0,2,69,-3781384759216,7,-2079240122256,77,4,1,4414461970250,-7621933272348,2,69,42273137952,13,-2079240122256,79,5,1,5359808160054,0,3,77,-4726730949020,71,52841422440,15,-2599050152820] ++ ([87,5,1,557929194548,0,2,71,24062236249970,23,-2599050152820,95,6,1,547360910060,0,3,87,63409706928,79,28874683499964,31,-3118860183384,103,5,1,5363962134023,0,2,71,32071552595,39,-2599050152820,111,6,1,5353393849535,0,3,103,63409706928,79,38485863114,47,-3118860183384,119,6,1,551514884029] ++ [0,3,103,28874683499964,87,38485863114,55,-3118860183384,127,7,1,540946599541,0,4,119,73977991416,111,33687130749958,95,44900173633,63,-3638670213948,239,7,1,4812447249994,0,1,111,3786626196787,255,8,1,0,0,2,239,38499577999952,127,4327572796328])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,69,71,77,79,87,95,103,111,119,127,239,255],28,255,-14218006730263,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1888244310625,-7621933272348,11111347704387,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,69,71,77,79,87,95,103,111,119,127,239,255]⟩] (HAppend.hAppend [⟨1,1877676026137,-7621933272348,11100779419899,[(0, 10568284488)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,69,71,77,79,87,95,103,111,119,127,239,255]⟩] [⟨2,1877676026137,0,11100779419899,[(0, 10568284488)],[2,3,7,11,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,239,255]⟩])) (HAppend.hAppend [⟨3,1867107741649,0,11079642850923,[(2, 21136568976),(1, 21136568976)],[3,7,11,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,3905220224174,-7621933272348,17193980298498,[(1, -4055088396074)],[5,7,13,15,23,31,39,47,55,63,69,71,77,79,87,95,103,111,119,127,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,4850566413978,0,20030018867910,[(5, -2836038569412),(3, -8950376016987)],[7,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,239,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,1867107741649,-7621933272348,12887494859612,[(1, 21136568976)],[9,11,13,15,31,47,63,77,79,95,111,127,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,1856539457161,0,12855790006148,[(9, 31704853464),(3, 31704853464)],[11,15,31,47,63,79,95,111,127,239,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,3894651939686,-7621933272348,21008239936248,[(9, -6082632594111),(5, 31704853464)],[13,15,31,47,63,77,79,95,111,127,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,4839998129490,0,24789624695464,[(13, -3781384759216),(11, -11933834689316),(7, 42273137952)],[15,31,47,63,79,95,111,127,239,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,38119163984,0,780229867934,[(7, 19249788999976)],[23,31,55,63,87,95,119,127,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨11,27550879496,0,727388445494,[(23, 52841422440),(15, 24062236249970)],[31,63,95,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨12,4844152103459,0,24814548539278,[(7, 25657242076)],[39,47,55,63,103,111,119,127,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,4833583818971,0,29563586082344,[(39, 52841422440),(15, 32071552595)],[47,63,111,127,239,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,31704853465,0,752312289308,[(39, 24062236249970),(23, 32071552595)],[55,63,119,127,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨15,21136568977,0,688902582380,[(55, 63409706928),(47, 28874683499964),(31, 38485863114)],[63,127,255]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend [⟨16,4425030254738,-7621933272348,24716734167643,[(5, -1559430091692)],[69,71,77,79,87,95,103,111,119,127,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨17,5370376444542,0,28498118926859,[(69, -3781384759216),(7, -2079240122256)],[71,79,87,95,103,111,119,127,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨18,4414461970250,-7621933272348,28520425520905,[(69, 42273137952),(13, -2079240122256)],[77,79,95,111,127,239,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨19,5359808160054,0,33247156469925,[(77, -4726730949020),(71, 52841422440),(15, -2599050152820)],[79,95,111,127,239,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨20,557929194548,0,4435882676889,[(71, 24062236249970),(23, -2599050152820)],[87,95,119,127,255]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨21,547360910060,0,4372472969961,[(87, 63409706928),(79, 28874683499964),(31, -3118860183384)],[95,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨22,5363962134023,0,33276234287708,[(71, 32071552595),(39, -2599050152820)],[103,111,119,127,239,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨23,5353393849535,0,38014703546286,[(103, 63409706928),(79, 38485863114),(47, -3118860183384)],[111,127,239,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨24,551514884029,0,4401550787744,[(103, 28874683499964),(87, 38485863114),(55, -3118860183384)],[119,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨25,540946599541,0,4327572796328,[(119, 73977991416),(111, 33687130749958),(95, 44900173633),(63, -3638670213948)],[127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 111 (default : Site)) [⟨26,4812447249994,0,38499577999952,[(111, 3786626196787)],[239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨27,0,0,0,[(239, 38499577999952),(127, 4327572796328)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,39,47,55,63,69,71,77,79,87,95,103,111,119,127,239]⟩
def initial : Sparse.Cells := [(27, 147, 1223371588321654),(26, 33, -724942269330543),(25, 114, 184484484872389),(24, 20, -11516095717459),(23, 33, -849900933824514),(22, 7, -172176796979043),(21, 33, -13651202355864),(20, 7, -18383742915843),(19, 15, -385985055038271),(18, 3, -85303720316440),(17, 4, -97212983258358),(16, 1, -27443890205889),(15, 28, 46798902453947),(14, 6, -4634580263815),(13, 11, -258452775685182),(12, 3, -67294949472605),(11, 11, -8539062832482),(10, 3, -9622554198905),(9, 8, -191572922900657),(8, 2, -53743623003991),(7, 3, -42463791070005),(6, 1, -21808235149147),(5, 3, -67371921198833),(4, 1, -25884460114197),(3, 2, -28372603753598),(2, 1, -14207438445775),(1, 1, -21829371718123),(0, 1, -21839940002611)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,15,[]⟩,⟨3,6,[]⟩,⟨5,15,[]⟩,⟨7,0,[]⟩,⟨9,3,[]⟩,⟨11,0,[]⟩,⟨13,1,[]⟩,⟨15,0,[]⟩,⟨23,19,[]⟩,⟨31,1,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨69,0,[]⟩,⟨71,0,[]⟩,⟨77,0,[]⟩,⟨79,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R05643

namespace NOTTKernel.R05643
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R05643

namespace NOTTKernel.R05643
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R05643

namespace NOTTKernel.R05643
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R05643

namespace NOTTKernel.R05643
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05643

namespace NOTTKernel.R05643
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R05643

namespace NOTTKernel.R05643
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,5,111],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R05643
