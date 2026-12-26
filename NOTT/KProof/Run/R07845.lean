import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07845
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,63,63,23],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10037682298333,[],[[17186010617950000,7,7,8],[1225752313790400000,26,6,5000,37427],[107631868462650000000,26,8,20,177],[41869220370000000,1,0],[41869220370000000,1,1],[41869220370000000,1,2],[41869220370000000,1,3],[41869220370000000,1,4],[41869220370000000,1,5],[41869220370000000,1,6],[41869220370000000,1,7],[41869220370000000,1,8]]⟩
def wire : List Int := (([9,1,-64594180049821,20,0,0,0,8319081236537,0,0,1,1,1,8314894314500,0,1,0,4186922037,2,1,1,8314894314500,0,1,0,4186922037,3,2,1,8310707392463,0,2,2,8373844074,1,8373844074,5,2,1,8310707392463,0,1,1,8373844074,7,3,1,8306520470426] ++ [0,2,5,12560766111,3,12560766111,15,4,1,8302333548389,0,1,7,16747688148,23,4,1,8729491842299,0,1,7,-1691885487492,31,5,1,8725304920262,0,2,23,20934610185,15,-2114856859365,47,5,1,8298146626352,0,1,15,20934610185,63,6,1,8721117998225,0,2,47,-2537828231238]) ++ ([31,25121532222,127,7,1,2588169507236,0,1,63,42930639436923,191,7,1,6571171720484,0,1,63,15049623944187,255,8,1,438223229495,0,2,191,49063587927912,127,17199570221928,279,5,1,8291268612804,0,1,23,2191116147475,287,6,1,8287081690767,0,2,279,25121532222,31,2629339376970,319,7] ++ [1,8282894768730,0,2,287,29308454259,63,3067562606465,383,8,1,2149946277741,0,2,319,49063587927912,127,3505785835960,447,8,1,6132948490989,0,2,319,17199570221928,191,3505785835960,511,9,1,0,0,3,447,55196536418901,383,19349516499669,255,3944009065455]))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,127,191,255,279,287,319,383,447,511],20,511,-64594180049821,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,8319081236537,0,61599194323623,[],[0,1,2,3,5,7,15,23,31,47,63,127,191,255,279,287,319,383,447,511]⟩] [⟨1,8314894314500,0,61595007401586,[(0, 4186922037)],[1,3,5,7,15,23,31,47,63,127,191,255,279,287,319,383,447,511]⟩]) (HAppend.hAppend [⟨2,8314894314500,0,61595007401586,[(0, 4186922037)],[2,3,7,15,23,31,47,63,127,191,255,279,287,319,383,447,511]⟩] [⟨3,8310707392463,0,61586633557512,[(2, 8373844074),(1, 8373844074)],[3,7,15,23,31,47,63,127,191,255,279,287,319,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,8310707392463,0,61586633557512,[(1, 8373844074)],[5,7,15,23,31,47,63,127,191,255,279,287,319,383,447,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,8306520470426,0,61574072791401,[(5, 12560766111),(3, 12560766111)],[7,15,23,31,47,63,127,191,255,279,287,319,383,447,511]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,8302333548389,0,61557325103253,[(7, 16747688148)],[15,31,47,63,127,191,255,287,319,383,447,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨7,8729491842299,0,64120274866713,[(7, -1691885487492)],[23,31,63,127,191,255,279,287,319,383,447,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨8,8725304920262,0,64099340256528,[(23, 20934610185),(15, -2114856859365)],[31,63,127,191,255,287,319,383,447,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨9,8298146626352,0,61536390493068,[(15, 20934610185)],[47,63,127,191,255,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨10,8721117998225,0,64074218724306,[(47, -2537828231238),(31, 25121532222)],[63,127,191,255,319,383,447,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨11,2588169507236,0,21143579287383,[(63, 42930639436923)],[127,255,383,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨12,6571171720484,0,53007596993367,[(63, 15049623944187)],[191,255,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨13,438223229495,0,3944009065455,[(191, 49063587927912),(127, 17199570221928)],[255,511]⟩]) (HAppend.hAppend (List.replicate 23 (default : Site)) (HAppend.hAppend [⟨14,8291268612804,0,68467534414062,[(23, 2191116147475)],[279,287,319,383,447,511]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,8287081690767,0,68442412881840,[(279, 25121532222),(31, 2629339376970)],[287,319,383,447,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨16,8282894768730,0,68413104427581,[(287, 29308454259),(63, 3067562606465)],[319,383,447,511]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,2149946277741,0,19349516499669,[(319, 49063587927912),(127, 3505785835960)],[383,511]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨18,6132948490989,0,55196536418901,[(319, 17199570221928),(191, 3505785835960)],[447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨19,0,0,0,[(447, 55196536418901),(383, 19349516499669),(255, 3944009065455)],[511]⟩]))))))).toArray,[1,2,3,5,7,15,23,31,47,63,127,191,255,279,287,319,383,447]⟩
def initial : Sparse.Cells := [(19, 72, 286503706638420),(18, 27, -1270173653221677),(17, 27, -445692195079341),(16, 18, -1146986189828358),(15, 9, -575079613965528),(14, 3, -192209483572848),(13, 18, -81366037040142),(12, 9, -464331799911663),(11, 9, -213402660477039),(10, 9, -599778415409346),(9, 3, -193594128657798),(8, 6, -398721531251166),(7, 3, -198782832015273),(6, 3, -193656932488353),(5, 3, -193707175552797),(4, 1, -64581619283710),(3, 2, -129163238567420),(2, 1, -64589993127784),(1, 1, -64589993127784),(0, 1, -64594180049821)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨127,2,[]⟩,⟨191,0,[]⟩,⟨255,1,[]⟩,⟨279,0,[]⟩,⟨287,0,[]⟩,⟨319,0,[]⟩,⟨383,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R07845

namespace NOTTKernel.R07845
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07845

namespace NOTTKernel.R07845
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07845

namespace NOTTKernel.R07845
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07845

namespace NOTTKernel.R07845
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07845

namespace NOTTKernel.R07845
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R07845

namespace NOTTKernel.R07845
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,63,63,23],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07845
