import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09683
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,63,127,31],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10005836394205,[],[[44654062252760000,7,7,8],[55345937747240000000,32,8,100,953,9530,5],[6484882450000000,1,0],[6484882450000000,1,1],[6484882450000000,1,2],[6484882450000000,1,3],[6484882450000000,1,4],[6484882450000000,1,5],[6484882450000000,1,6],[6484882450000000,1,7],[6484882450000000,1,8]]⟩
def wire : List Int := (([9,7,-50364003949594,19,0,0,0,5540430168928,0,0,1,1,0,5539781680683,0,1,0,648488245,2,1,0,5539781680683,0,1,0,648488245,3,2,1,5539133192438,0,2,2,1296976490,1,1296976490,5,2,1,5539133192438,0,1,1,1296976490,7,3,1,5538484704193] ++ [0,2,5,1945464735,3,1945464735,11,3,1,5538484704193,0,1,3,1945464735,15,4,1,5537836215948,0,2,11,2593952980,7,2593952980,21,3,1,5538484704193,0,1,5,1945464735,23,4,1,5537836215948,0,2,21,2593952980,7,2593952980,31,5,1,6647064444996,0,2]) ++ ([23,-5546141145240,15,-5546141145240,47,5,1,5537187727703,0,1,15,3242441225,63,6,1,6646415956751,0,2,47,-6655369374288,31,3890929470,127,7,1,6645767468506,0,1,63,4539417715,255,8,1,1069836037693,0,1,127,44607451446504,287,6,1,5577228407303,0,1,31,6419016226158,319,7] ++ [1,5576579919058,0,2,287,4539417715,63,7488852263851,383,8,1,5575931430813,0,2,319,5187905960,127,8558688301544,511,9,1,0,0,2,383,50183382877317,255,9628524339237]))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,127,255,287,319,383,511],19,511,-50364003949594,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,5540430168928,0,47594873152843,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,127,255,287,319,383,511]⟩] [⟨1,5539781680683,0,47594224664598,[(0, 648488245)],[1,3,5,7,11,15,21,23,31,47,63,127,255,287,319,383,511]⟩]) (HAppend.hAppend [⟨2,5539781680683,0,47594224664598,[(0, 648488245)],[2,3,7,11,15,23,31,47,63,127,255,287,319,383,511]⟩] [⟨3,5539133192438,0,47592927688108,[(2, 1296976490),(1, 1296976490)],[3,7,11,15,23,31,47,63,127,255,287,319,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,5539133192438,0,47592927688108,[(1, 1296976490)],[5,7,15,21,23,31,47,63,127,255,287,319,383,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,5538484704193,0,47590982223373,[(5, 1945464735),(3, 1945464735)],[7,15,23,31,47,63,127,255,287,319,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,5538484704193,0,47590982223373,[(3, 1945464735)],[11,15,31,47,63,127,255,287,319,383,511]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,5537836215948,0,47588388270393,[(11, 2593952980),(7, 2593952980)],[15,31,47,63,127,255,287,319,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,5538484704193,0,48700858940666,[(5, 1945464735)],[21,23,31,63,127,255,287,319,383,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,5537836215948,0,48698264987686,[(21, 2593952980),(7, 2593952980)],[23,31,63,127,255,287,319,383,511]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨10,6647064444996,0,54244406132926,[(23, -5546141145240),(15, -5546141145240)],[31,63,127,255,287,319,383,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨11,5537187727703,0,47585145829168,[(15, 3242441225)],[47,63,127,255,319,383,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,6646415956751,0,54240515203456,[(47, -6655369374288),(31, 3890929470)],[63,127,255,319,383,511]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨13,6645767468506,0,54235975785741,[(63, 4539417715)],[127,255,383,511]⟩] (List.replicate 127 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,1069836037693,0,9628524339237,[(127, 44607451446504)],[255,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨15,5577228407303,0,50193110200992,[(31, 6419016226158)],[287,319,383,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨16,5576579919058,0,50188570783277,[(287, 4539417715),(63, 7488852263851)],[319,383,511]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨17,5575931430813,0,50183382877317,[(319, 5187905960),(127, 8558688301544)],[383,511]⟩] (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨18,0,0,0,[(383, 50183382877317),(255, 9628524339237)],[511]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,47,63,127,255,287,319,383]⟩
def initial : Sparse.Cells := [(18, 51, 31241419151351),(17, 37, -1796764806610501),(16, 23, -1128623162969946),(15, 9, -445361795876034),(14, 14, -163578281448195),(13, 14, -788082601699251),(12, 14, -788146153547261),(11, 5, -251771383129595),(10, 9, -503132941911456),(9, 4, -201430076268576),(8, 1, -50360113020124),(7, 5, -251787595335720),(6, 2, -100720226040248),(5, 3, -151080339060372),(4, 1, -50362058484859),(3, 2, -100724116969718),(2, 1, -50363355461349),(1, 1, -50363355461349),(0, 1, -50364003949594)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨127,0,[]⟩,⟨255,1,[]⟩,⟨287,0,[]⟩,⟨319,0,[]⟩,⟨383,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R09683

namespace NOTTKernel.R09683
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09683

namespace NOTTKernel.R09683
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09683

namespace NOTTKernel.R09683
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09683

namespace NOTTKernel.R09683
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09683

namespace NOTTKernel.R09683
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R09683

namespace NOTTKernel.R09683
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,63,127,31],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09683
