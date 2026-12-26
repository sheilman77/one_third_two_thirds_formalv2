import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07858
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,63,127,23],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10064563862725,[],[[50000000000000000,7,7,8],[250000000000000000000,26,8,20,177],[71737625250000000,1,0],[71737625250000000,1,1],[71737625250000000,1,2],[71737625250000000,1,3],[71737625250000000,1,4],[71737625250000000,1,5],[71737625250000000,1,6],[71737625250000000,1,7],[71737625250000000,1,8]]⟩
def wire : List Int := (([9,1,-41953376176996,18,0,0,0,5064563862725,0,0,1,1,1,5057390100200,0,1,0,7173762525,2,1,1,5057390100200,0,1,0,7173762525,3,2,1,5050216337675,0,2,2,14347525050,1,14347525050,5,2,1,5050216337675,0,1,1,14347525050,7,3,1,5043042575150] ++ [0,2,5,21521287575,3,21521287575,15,4,1,5035868812625,0,1,7,28695050100,23,4,1,6278618812625,0,1,7,-4942304949900,31,5,1,6271445050100,0,2,23,35868812625,15,-6177881187375,47,5,1,5028695050100,0,1,15,35868812625,63,6,1,6264271287575,0,2,47,-7413457424850]) ++ ([31,43042575150,127,7,1,6257097525050,0,1,63,50216337675,255,8,1,7173762525,0,1,127,49999390100200,279,5,1,6271445050100,0,1,23,35868812625,287,6,1,6264271287575,0,2,279,43042575150,31,43042575150,319,7,1,6257097525050,0,2,287,50216337675,63,50216337675,383,8] ++ [1,6249923762525,0,2,319,57390100200,127,57390100200,511,9,1,0,0,2,383,56249313862725,255,64563862725]))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,127,255,279,287,319,383,511],18,511,-41953376176996,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,5064563862725,0,42808319313625,[],[0,1,2,3,5,7,15,23,31,47,63,127,255,279,287,319,383,511]⟩] [⟨1,5057390100200,0,42801145551100,[(0, 7173762525)],[1,3,5,7,15,23,31,47,63,127,255,279,287,319,383,511]⟩]) (HAppend.hAppend [⟨2,5057390100200,0,42801145551100,[(0, 7173762525)],[2,3,7,15,23,31,47,63,127,255,279,287,319,383,511]⟩] [⟨3,5050216337675,0,42786798026050,[(2, 14347525050),(1, 14347525050)],[3,7,15,23,31,47,63,127,255,279,287,319,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,5050216337675,0,42786798026050,[(1, 14347525050)],[5,7,15,23,31,47,63,127,255,279,287,319,383,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,5043042575150,0,42765276738475,[(5, 21521287575),(3, 21521287575)],[7,15,23,31,47,63,127,255,279,287,319,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,5035868812625,0,42736581688375,[(7, 28695050100)],[15,31,47,63,127,255,287,319,383,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨7,6278618812625,0,50193081688375,[(7, -4942304949900)],[23,31,63,127,255,279,287,319,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨8,6271445050100,0,50157212875750,[(23, 35868812625),(15, -6177881187375)],[31,63,127,255,287,319,383,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨9,5028695050100,0,42700712875750,[(15, 35868812625)],[47,63,127,255,319,383,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨10,6264271287575,0,50114170300600,[(47, -7413457424850),(31, 43042575150)],[63,127,255,319,383,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨11,6257097525050,0,50063953962925,[(63, 50216337675)],[127,255,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨12,7173762525,0,64563862725,[(127, 49999390100200)],[255,511]⟩]) (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨13,6271445050100,0,56399962875750,[(23, 35868812625)],[279,287,319,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,6264271287575,0,56356920300600,[(279, 43042575150),(31, 43042575150)],[287,319,383,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨15,6257097525050,0,56306703962925,[(287, 50216337675),(63, 50216337675)],[319,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨16,6249923762525,0,56249313862725,[(319, 57390100200),(127, 57390100200)],[383,511]⟩]) (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨17,0,0,0,[(383, 56249313862725),(255, 64563862725)],[511]⟩])))))).toArray,[1,2,3,5,7,15,23,31,47,63,127,255,279,287,319,383]⟩
def initial : Sparse.Cells := [(17, 36, 251527702918644),(16, 27, -1286083009604592),(15, 18, -855936194873328),(14, 9, -424691794475739),(13, 3, -140450309217363),(12, 9, 18298163465136),(11, 9, -431696347436664),(10, 9, -432148294475739),(9, 3, -125537309217363),(8, 6, -284628868434726),(7, 3, -140557915655238),(6, 3, -125644915655238),(5, 3, -125731000805538),(4, 1, -41931854889421),(3, 2, -83863709778842),(2, 1, -41946202414471),(1, 1, -41946202414471),(0, 1, -41953376176996)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨127,0,[]⟩,⟨255,0,[]⟩,⟨279,0,[]⟩,⟨287,0,[]⟩,⟨319,0,[]⟩,⟨383,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R07858

namespace NOTTKernel.R07858
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07858

namespace NOTTKernel.R07858
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07858

namespace NOTTKernel.R07858
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07858

namespace NOTTKernel.R07858
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07858

namespace NOTTKernel.R07858
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R07858

namespace NOTTKernel.R07858
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,63,127,23],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07858
