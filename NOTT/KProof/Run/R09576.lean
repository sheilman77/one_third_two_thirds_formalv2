import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09576
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,31,127,3],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10060675083586,[],[[52239946508740000,7,7,8],[477600534912600000,6,8],[67416759540000000,1,0],[67416759540000000,1,1],[67416759540000000,1,2],[67416759540000000,1,3],[67416759540000000,1,4],[67416759540000000,1,5],[67416759540000000,1,6],[67416759540000000,1,7],[67416759540000000,1,8]]⟩
def wire : List Int := (([9,7,-47527382270296,27,0,0,0,4836680432710,0,0,1,1,0,4829938756756,0,1,0,6741675954,2,1,0,4829938756756,0,1,0,6741675954,3,2,1,6565789448746,0,2,2,-3471701383980,1,-3471701383980,5,2,1,4823197080802,0,1,1,13483351908,7,3,1,6559047772792] ++ ([0,2,5,-5207552075970,3,20225027862,11,3,1,6559047772792,0,1,3,20225027862,15,4,1,6552306096838,0,2,11,26966703816,7,26966703816,21,3,1,4816455404848,0,1,5,20225027862,23,4,1,6552306096838,0,2,21,-6943402767960,7,26966703816,31,5,1,6545564420884,0,2] ++ [23,33708379770,15,33708379770,47,5,1,6545564420884,0,1,15,33708379770,63,6,1,6538822744930,0,2,47,40450055724,31,40450055724,95,6,1,6538822744930,0,1,31,40450055724,127,7,1,6532081068976,0,2,95,47191731678,63,47191731678,255,8,1,2920871674,0,1,127,52233281578416])) ++ ([259,3,1,6562868577072,0,1,3,8762615022,263,4,1,6556126901118,0,2,259,26966703816,7,11683486696,267,4,1,6556126901118,0,2,259,26966703816,11,11683486696,271,5,1,6549385225164,0,3,267,33708379770,263,33708379770,15,14604358370,279,5,1,6549385225164,0,2,263,33708379770] ++ ([23,14604358370,287,6,1,6542643549210,0,3,279,40450055724,271,40450055724,31,17525230044,303,6,1,6542643549210,0,2,271,40450055724,47,17525230044,319,7,1,6535901873256,0,3,303,47191731678,287,47191731678,63,20446101718,351,7,1,6535901873256,0,2,287,47191731678,95,20446101718,383,8] ++ [1,6529160197302,0,3,351,53933407632,319,53933407632,127,23366973392,511,9,1,0,0,2,383,58762441775718,255,26287845066])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,95,127,255,259,263,267,271,279,287,303,319,351,383,511],27,511,-47527382270296,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,4836680432710,0,45477966878418,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,95,127,255,259,263,267,271,279,287,303,319,351,383,511]⟩] (HAppend.hAppend [⟨1,4829938756756,0,45471225202464,[(0, 6741675954)],[1,3,5,7,11,15,21,23,31,47,63,95,127,255,259,263,267,271,279,287,303,319,351,383,511]⟩] [⟨2,4829938756756,0,48956409938352,[(0, 6741675954)],[2,3,7,11,15,23,31,47,63,95,127,255,259,263,267,271,279,287,303,319,351,383,511]⟩])) (HAppend.hAppend [⟨3,6565789448746,0,52428111322332,[(2, -3471701383980),(1, -3471701383980)],[3,7,11,15,23,31,47,63,95,127,255,259,263,267,271,279,287,303,319,351,383,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,4823197080802,0,45457741850556,[(1, 13483351908)],[5,7,15,21,23,31,47,63,95,127,255,263,271,279,287,303,319,351,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,6559047772792,0,52407886294470,[(5, -5207552075970),(3, 20225027862)],[7,15,23,31,47,63,95,127,255,263,271,279,287,303,319,351,383,511]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨6,6559047772792,0,52407886294470,[(3, 20225027862)],[11,15,31,47,63,95,127,255,267,271,287,303,319,351,383,511]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,6552306096838,0,52380919590654,[(11, 26966703816),(7, 26966703816)],[15,31,47,63,95,127,255,271,287,303,319,351,383,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨8,4816455404848,0,45437516822694,[(5, 20225027862)],[21,23,31,63,95,127,255,279,287,319,351,383,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,6552306096838,0,52380919590654,[(21, -6943402767960),(7, 26966703816)],[23,31,63,95,127,255,279,287,319,351,383,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,6545564420884,0,52347211210884,[(23, 33708379770),(15, 33708379770)],[31,63,95,127,255,287,319,351,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨11,6545564420884,0,52347211210884,[(15, 33708379770)],[47,63,127,255,303,319,383,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,6538822744930,0,52306761155160,[(47, 40450055724),(31, 40450055724)],[63,127,255,319,383,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨13,6538822744930,0,52306761155160,[(31, 40450055724)],[95,127,255,351,383,511]⟩] (List.replicate 31 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,6532081068976,0,52259569423482,[(95, 47191731678),(63, 47191731678)],[127,255,383,511]⟩] (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨15,2920871674,0,26287845066,[(127, 52233281578416)],[255,511]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨16,6562868577072,0,58964692054338,[(3, 8762615022)],[259,263,267,271,279,287,303,319,351,383,511]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨17,6556126901118,0,58937725350522,[(259, 26966703816),(7, 11683486696)],[263,271,279,287,303,319,351,383,511]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨18,6556126901118,0,58937725350522,[(259, 26966703816),(11, 11683486696)],[267,271,287,303,319,351,383,511]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨19,6549385225164,0,58904016970752,[(267, 33708379770),(263, 33708379770),(15, 14604358370)],[271,287,303,319,351,383,511]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,6549385225164,0,58904016970752,[(263, 33708379770),(23, 14604358370)],[279,287,319,351,383,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨21,6542643549210,0,58863566915028,[(279, 40450055724),(271, 40450055724),(31, 17525230044)],[287,319,351,383,511]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨22,6542643549210,0,58863566915028,[(271, 40450055724),(47, 17525230044)],[303,319,383,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨23,6535901873256,0,58816375183350,[(303, 47191731678),(287, 47191731678),(63, 20446101718)],[319,383,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨24,6535901873256,0,58816375183350,[(287, 47191731678),(95, 20446101718)],[351,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨25,6529160197302,0,58762441775718,[(351, 53933407632),(319, 53933407632),(127, 23366973392)],[383,511]⟩]) (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨26,0,0,0,[(383, 58762441775718),(255, 26287845066)],[511]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,47,63,95,127,255,259,263,267,271,279,287,303,319,351,383]⟩
def initial : Sparse.Cells := [(26, 152, 974146077790892),(25, 129, -6623548274877464),(24, 41, -2108982106916928),(23, 65, -3336189816418192),(22, 19, -972109031488042),(21, 32, -1645866961473960),(20, 9, -465318536836282),(19, 14, -716463156716084),(18, 4, -203834092246496),(17, 5, -256537118078204),(16, 2, -101967158726600),(15, 23, 16734743164216),(14, 23, -1184630733139352),(13, 9, -464809295772126),(12, 14, -720906847195820),(11, 5, -256299801702314),(10, 9, -465173346273642),(9, 4, -209008378090408),(8, 1, -47486932214572),(7, 5, -256468343601164),(6, 2, -101944233900920),(5, 3, -154658943219324),(4, 1, -47507157242434),(3, 2, -101984683956644),(2, 1, -47520640594342),(1, 1, -47520640594342),(0, 1, -47527382270296)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨255,0,[]⟩,⟨259,0,[]⟩,⟨263,0,[]⟩,⟨267,0,[]⟩,⟨271,0,[]⟩,⟨279,0,[]⟩,⟨287,0,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R09576

namespace NOTTKernel.R09576
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09576

namespace NOTTKernel.R09576
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09576

namespace NOTTKernel.R09576
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09576

namespace NOTTKernel.R09576
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09576

namespace NOTTKernel.R09576
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R09576

namespace NOTTKernel.R09576
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,31,127,3],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09576
