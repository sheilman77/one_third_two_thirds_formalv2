import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R08982
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,11,63,63],7)
def packet : Insertion.Rows.Replay.Packet := ⟨30240000000000,302428790567043840,[1,1,1,2,1,3,2,5,1,4,9,2,7,16,16,16,32],[[1539893983881456000000,0,4,5],[8976108662712576000000,15],[147249597817123200000000,1,6],[30000381398568000000000,1,7],[35988208804800000000,1,0],[35988208804800000000,1,1],[35988208804800000000,1,2],[35988208804800000000,1,3],[35988208804800000000,1,4],[35988208804800000000,1,5],[1,33,5,0,269283259881377280000000000],[1,34,5,1,269283259881377280000000000],[1,33,7,0,269283259881377280000000000],[1,34,7,1,89761086627125760000000000],[1,33,15,0,269283259881377280000000000],[1,34,15,1,53856651976275456000000000],[1,33,21,0,269283259881377280000000000],[1,34,21,1,269283259881377280000000000],[1,33,23,0,538566519762754560000000000],[1,34,23,1,134641629940688640000000000],[1,33,31,0,807849779644131840000000000],[1,34,31,1,89761086627125760000000000],[1,33,47,0,269283259881377280000000000],[1,34,47,1,38469037125911040000000000],[1,33,63,0,1077133039525509120000000000],[1,34,63,1,67320814970344320000000000],[1,33,127,0,1077133039525509120000000000],[1,34,127,1,67320814970344320000000000],[1,33,191,0,1077133039525509120000000000],[1,34,191,1,67320814970344320000000000],[1,33,255,0,2154266079051018240000000000],[1,34,255,1,67320814970344320000000000]]⟩
def wire : List Int := (([8,7,-2211011133306,17,0,0,0,586858162925,0,0,1,1,0,586739154298,0,1,0,119008627,2,1,0,586739154298,0,1,0,119008627,3,2,1,586620145671,0,2,2,238017254,1,238017254,5,2,1,586620145671,-8904869705072,1,1,238017254,7,3,1,586501137044] ++ [-2968289901691,2,5,357025881,3,357025881,11,3,1,586501137044,0,1,3,357025881,15,4,1,586382128417,-1780973941015,2,11,476034508,7,476034508,21,3,1,586501137044,-8904869705072,1,5,357025881,23,4,1,586382128417,-4452434852536,2,21,476034508,7,476034508,31,5,1,586263119790,-2968289901691,2]) ++ ([23,595043135,15,595043135,43,4,1,586382128417,0,1,11,509700235527,47,5,1,586263119790,-1272124243582,2,43,595043135,15,509819244154,63,6,1,586144111163,-2226217426268,2,47,714051762,31,714051762,127,7,1,99207610445,-2226217426268,1,63,3408555505026,191,7,1,486936500718,-2226217426268,1,63,694453273115] ++ [255,8,1,0,-2226217426268,2,191,3895492005744,127,793660883560]))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,43,47,63,127,191,255],17,255,-2211011133306,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,586858162925,0,4204715569753,[],[0,1,2,3,5,7,11,15,21,23,31,43,47,63,127,191,255]⟩] (HAppend.hAppend [⟨1,586739154298,0,4204596561126,[(0, 119008627)],[1,3,5,7,11,15,21,23,31,43,47,63,127,191,255]⟩] [⟨2,586739154298,0,4204596561126,[(0, 119008627)],[2,3,7,11,15,23,31,43,47,63,127,191,255]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,586620145671,0,4204358543872,[(2, 238017254),(1, 238017254)],[3,7,11,15,23,31,43,47,63,127,191,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,586620145671,-8904869705072,4204358543872,[(1, 238017254)],[5,7,15,21,23,31,47,63,127,191,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨5,586501137044,-2968289901691,4204001517991,[(5, 357025881),(3, 357025881)],[7,15,23,31,47,63,127,191,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨6,586501137044,0,4204001517991,[(3, 357025881)],[11,15,31,43,47,63,127,191,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨7,586382128417,-1780973941015,4203525483483,[(11, 476034508),(7, 476034508)],[15,31,47,63,127,191,255]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨8,586501137044,-8904869705072,4204001517991,[(5, 357025881)],[21,23,31,63,127,191,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨9,586382128417,-4452434852536,4203525483483,[(21, 476034508),(7, 476034508)],[23,31,63,127,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,586263119790,-2968289901691,4202930440348,[(23, 595043135),(15, 595043135)],[31,63,127,191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 11 (default : Site)) [⟨11,586382128417,0,4203525483483,[(11, 509700235527)],[43,47,63,127,191,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,586263119790,-1272124243582,4202930440348,[(43, 595043135),(15, 509819244154)],[47,63,127,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨13,586144111163,-2226217426268,4202216388586,[(47, 714051762),(31, 714051762)],[63,127,191,255]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨14,99207610445,-2226217426268,793660883560,[(63, 3408555505026)],[127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨15,486936500718,-2226217426268,3895492005744,[(63, 694453273115)],[191,255]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨16,0,-2226217426268,0,[(191, 3895492005744),(127, 793660883560)],[255]⟩])))))).toArray,[3,5,7,11,15,21,23,31,43,47,63,127,191]⟩
def initial : Sparse.Cells := [(16, 32, 5892385384362),(15, 16, -56279848277539),(14, 16, -12854212566963),(13, 16, -67391100647379),(12, 7, -20804882325248),(11, 2, -3401193692034),(10, 9, -46597643150328),(9, 4, -26649023598288),(8, 1, -11115166786616),(7, 5, -19953974940255),(6, 2, -4420594163088),(5, 3, -15535760949705),(4, 1, -11115523812497),(3, 2, -4421308214850),(2, 1, -2210892124679),(1, 1, -2210892124679),(0, 1, -2211011133306)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,3,[]⟩,⟨5,69,[1,32,40,41,49,58,68]⟩,⟨7,4,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩]
def batchB005 : List Choice := [⟨21,30,[1,2,10,19,21,25,29]⟩,⟨23,4,[]⟩,⟨31,1,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨127,0,[]⟩,⟨191,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB005)⟩
end NOTTKernel.R08982

namespace NOTTKernel.R08982
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R08982

namespace NOTTKernel.R08982
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R08982

namespace NOTTKernel.R08982
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R08982

namespace NOTTKernel.R08982
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08982

namespace NOTTKernel.R08982
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08982

namespace NOTTKernel.R08982
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB005)
end NOTTKernel.R08982

namespace NOTTKernel.R08982
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,11,63,63],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R08982
