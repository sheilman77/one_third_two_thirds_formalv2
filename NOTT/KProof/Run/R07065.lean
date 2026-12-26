import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07065
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,11,31,63,21],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10011856205890,[],[[128857361729100000,2,6,7],[36776355568180000,7,7,8],[187260860430000000000,26,8,20,177],[13173562100000000,1,0],[13173562100000000,1,1],[13173562100000000,1,2],[13173562100000000,1,3],[13173562100000000,1,4],[13173562100000000,1,5],[13173562100000000,1,6],[13173562100000000,1,7],[13173562100000000,1,8]]⟩
def wire : List Int := (([9,1,-30282472580364,26,0,0,0,3757073414489,0,0,1,1,1,3755756058279,0,1,0,1317356210,2,1,1,3755756058279,0,1,0,1317356210,3,2,1,3754438702069,0,2,2,2634712420,1,2634712420,5,2,1,3754438702069,0,1,1,2634712420,7,3,1,3753121345859] ++ ([0,2,5,3952068630,3,3952068630,11,3,1,3753121345859,0,1,3,3952068630,15,4,1,3751803989649,0,2,11,5269424840,7,5269424840,21,3,1,4667197663507,0,1,5,-2738276884314,23,4,1,4665880307297,0,2,21,5269424840,7,-3651035845752,31,5,1,4664562951087,0,2] ++ [23,6586781050,15,-4563794807190,43,4,1,3751803989649,0,1,11,5269424840,47,5,1,3750486633439,0,2,43,6586781050,15,6586781050,63,6,1,4663245594877,0,2,47,-5476553768628,31,7904137260,95,6,1,2086098360295,0,1,31,15470787544752,127,7,1,2084781004085,0,2,95,9221493470])) ++ ([63,18049252135544,191,7,1,2647363598784,0,1,63,14111173972651,255,8,1,68899007992,0,2,191,20627716726336,127,16127055968744,277,4,1,4598298655515,0,1,21,275596031968,279,5,1,4596981299305,0,2,277,6586781050,23,344495039960,287,6,1,4595663943095,0,2,279,7904137260,31,413394047952] ++ ([319,7,1,4594346586885,0,2,287,9221493470,63,482293055944,351,7,1,2017199352303,0,2,287,18049252135544,95,482293055944,383,8,1,2015881996093,0,3,351,10538849680,319,20627716726336,127,551192063936,447,8,1,2578464590792,0,2,319,16127055968744,191,551192063936,511,9,1,0,0,3] ++ [447,23206181317128,383,18142937964837,255,620091071928])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,43,47,63,95,127,191,255,277,279,287,319,351,383,447,511],26,511,-30282472580364,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3757073414489,0,27676534833804,[],[0,1,2,3,5,7,11,15,21,23,31,43,47,63,95,127,191,255,277,279,287,319,351,383,447,511]⟩] (HAppend.hAppend [⟨1,3755756058279,0,27675217477594,[(0, 1317356210)],[1,3,5,7,11,15,21,23,31,43,47,63,95,127,191,255,277,279,287,319,351,383,447,511]⟩] [⟨2,3755756058279,0,27675217477594,[(0, 1317356210)],[2,3,7,11,15,23,31,43,47,63,95,127,191,255,279,287,319,351,383,447,511]⟩])) (HAppend.hAppend [⟨3,3754438702069,0,27672582765174,[(2, 2634712420),(1, 2634712420)],[3,7,11,15,23,31,43,47,63,95,127,191,255,279,287,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,3754438702069,0,27672582765174,[(1, 2634712420)],[5,7,15,21,23,31,47,63,95,127,191,255,277,279,287,319,351,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,3753121345859,0,27668630696544,[(5, 3952068630),(3, 3952068630)],[7,15,23,31,47,63,95,127,191,255,279,287,319,351,383,447,511]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨6,3753121345859,0,27668630696544,[(3, 3952068630)],[11,15,31,43,47,63,95,127,191,255,287,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,3751803989649,0,27663361271704,[(11, 5269424840),(7, 5269424840)],[15,31,47,63,95,127,191,255,287,319,351,383,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨8,4667197663507,0,32239012284784,[(5, -2738276884314)],[21,23,31,63,95,127,191,255,277,279,287,319,351,383,447,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,4665880307297,0,32233742859944,[(21, 5269424840),(7, -3651035845752)],[23,31,63,95,127,191,255,279,287,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,4664562951087,0,32227156078894,[(23, 6586781050),(15, -4563794807190)],[31,63,95,127,191,255,287,319,351,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 11 (default : Site)) (HAppend.hAppend [⟨11,3751803989649,0,29326432188638,[(11, 5269424840)],[43,47,63,127,191,255,319,383,447,511]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨12,3750486633439,0,29319845407588,[(43, 6586781050),(15, 6586781050)],[47,63,127,191,255,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨13,4663245594877,0,34796399176216,[(47, -5476553768628),(31, 7904137260)],[63,127,191,255,319,383,447,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨14,2086098360295,0,16756368534142,[(31, 15470787544752)],[95,127,255,351,383,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨15,2084781004085,0,16747147040672,[(95, 9221493470),(63, 18049252135544)],[127,255,383,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨16,2647363598784,0,21247807798264,[(63, 14111173972651)],[191,255,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) (HAppend.hAppend [⟨17,68899007992,0,620091071928,[(191, 20627716726336),(127, 16127055968744)],[255,511]⟩] (List.replicate 21 (default : Site)))) (HAppend.hAppend [⟨18,4598298655515,0,36217219868371,[(21, 275596031968)],[277,279,287,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨19,4596981299305,0,36210633087321,[(277, 6586781050),(23, 344495039960)],[279,287,319,351,383,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨20,4595663943095,0,36202728950061,[(279, 7904137260),(31, 413394047952)],[287,319,351,383,447,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨21,4594346586885,0,38770654691173,[(287, 9221493470),(63, 482293055944)],[319,383,447,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨22,2017199352303,0,18153476814517,[(287, 18049252135544),(95, 482293055944)],[351,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨23,2015881996093,0,18142937964837,[(351, 10538849680),(319, 20627716726336),(127, 551192063936)],[383,511]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend [⟨24,2578464590792,0,23206181317128,[(319, 16127055968744),(191, 551192063936)],[447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨25,0,0,0,[(447, 23206181317128),(383, 18142937964837),(255, 620091071928)],[511]⟩]))))))).toArray,[1,2,3,5,7,11,15,21,23,31,43,47,63,95,127,191,255,277,279,287,319,351,383,447]⟩
def initial : Sparse.Cells := [(25, 165, 391587557359328),(24, 46, -863119420825348),(23, 78, -1213467185390994),(22, 23, -383972578520910),(21, 30, -1022497768826660),(20, 14, -471312370983944),(19, 5, -166144975260966),(18, 1, -32741201364080),(17, 41, -39883072218552),(16, 16, -333252404083984),(15, 25, -439850534974544),(14, 9, -169690374938078),(13, 16, -559031187646400),(12, 7, -211838985660498),(11, 2, -60538598036528),(10, 9, -308927462840846),(9, 4, -134788340837776),(8, 1, -33016797396048),(7, 5, -151346495091320),(6, 2, -60549136886208),(5, 3, -90823705329312),(4, 1, -30278520511734),(3, 2, -60557041023468),(2, 1, -30281155224154),(1, 1, -30281155224154),(0, 1, -30282472580364)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨95,1,[]⟩,⟨127,0,[]⟩,⟨191,0,[]⟩,⟨255,5,[1,2,3,4]⟩,⟨277,0,[]⟩,⟨279,0,[]⟩,⟨287,0,[]⟩,⟨319,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R07065

namespace NOTTKernel.R07065
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07065

namespace NOTTKernel.R07065
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07065

namespace NOTTKernel.R07065
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07065

namespace NOTTKernel.R07065
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07065

namespace NOTTKernel.R07065
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R07065

namespace NOTTKernel.R07065
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,11,31,63,21],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07065
