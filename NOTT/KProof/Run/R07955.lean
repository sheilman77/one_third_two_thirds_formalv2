import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07955
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,15,31,127,2],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10090909090910,[],[[257954617989500000,0,7,8],[37102269100530000,7,7,8],[37102269100530000000,25,8,100,943],[101010101010000000,1,0],[101010101010000000,1,1],[101010101010000000,1,2],[101010101010000000,1,3],[101010101010000000,1,4],[101010101010000000,1,5],[101010101010000000,1,6],[101010101010000000,1,7],[101010101010000000,1,8]]⟩
def wire : List Int := (([9,1,-32098992993763,23,0,0,0,3801136000961,0,0,1,1,1,3791034990860,0,1,0,10101010101,2,1,1,4713211889354,0,1,0,-912075888393,3,2,1,4703110879253,0,2,2,20202020202,1,-1824151776786,5,2,1,3780933980759,0,1,1,20202020202,7,3,1,4693009869152] ++ [0,2,5,-2736227665179,3,30303030303,15,4,1,4682908859051,0,1,7,40404040404,31,5,1,4672807848950,0,1,15,50505050505,47,5,1,4672807848950,0,1,15,50505050505,63,6,1,4662706838849,0,2,47,60606060606,31,60606060606,95,6,1,4662706838849,0,1,31,60606060606]) ++ ([127,7,1,4652605828748,0,2,95,70707070707,63,70707070707,255,8,1,10101010101,0,1,127,37140038549176,258,2,1,4703110879253,0,1,2,2599748200097,259,3,1,4693009869152,0,2,258,30303030303,3,2609849210198,263,4,1,4682908859051,0,2,259,40404040404,7,2619950220299,271,5] ++ ([1,4672807848950,0,2,263,50505050505,15,2630051230400,287,6,1,4662706838849,0,2,271,60606060606,31,2640152240501,303,6,1,4662706838849,0,2,271,60606060606,47,2640152240501,319,7,1,4652605828748,0,3,303,70707070707,287,70707070707,63,2650253250602,351,7,1,4652605828748,0,2,287,70707070707] ++ [95,2650253250602,383,8,1,4642504818647,0,3,351,80808080808,319,80808080808,127,2660354260703,511,9,1,0,0,2,383,41782543367823,255,90909090909])))
def view : Image := ⟨[0,1,2,3,5,7,15,31,47,63,95,127,255,258,259,263,271,287,303,319,351,383,511],23,511,-32098992993763,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3801136000961,0,34747245227431,[],[0,1,2,3,5,7,15,31,47,63,95,127,255,258,259,263,271,287,303,319,351,383,511]⟩] [⟨1,3791034990860,0,34737144217330,[(0, 10101010101)],[1,3,5,7,15,31,47,63,95,127,255,259,263,271,287,303,319,351,383,511]⟩]) (HAppend.hAppend [⟨2,4713211889354,0,37503674912812,[(0, -912075888393)],[2,3,7,15,31,47,63,95,127,255,258,259,263,271,287,303,319,351,383,511]⟩] (HAppend.hAppend [⟨3,4703110879253,0,37483472892610,[(2, 20202020202),(1, -1824151776786)],[3,7,15,31,47,63,95,127,255,259,263,271,287,303,319,351,383,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,3780933980759,0,34716942197128,[(1, 20202020202)],[5,7,15,31,47,63,95,127,255,263,271,287,303,319,351,383,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,4693009869152,0,37453169862307,[(5, -2736227665179),(3, 30303030303)],[7,15,31,47,63,95,127,255,263,271,287,303,319,351,383,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,4682908859051,0,37412765821903,[(7, 40404040404)],[15,31,47,63,95,127,255,271,287,303,319,351,383,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨7,4672807848950,0,37362260771398,[(15, 50505050505)],[31,63,95,127,255,287,319,351,383,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨8,4672807848950,0,37362260771398,[(15, 50505050505)],[47,63,127,255,303,319,383,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,4662706838849,0,37301654710792,[(47, 60606060606),(31, 60606060606)],[63,127,255,319,383,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨10,4662706838849,0,37301654710792,[(31, 60606060606)],[95,127,255,351,383,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨11,4652605828748,0,37230947640085,[(95, 70707070707),(63, 70707070707)],[127,255,383,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨12,10101010101,0,90909090909,[(127, 37140038549176)],[255,511]⟩]) (HAppend.hAppend (List.replicate 2 (default : Site)) (HAppend.hAppend [⟨13,4703110879253,0,42115876701156,[(2, 2599748200097)],[258,259,263,271,287,303,319,351,383,511]⟩] [⟨14,4693009869152,0,42085573670853,[(258, 30303030303),(3, 2609849210198)],[259,263,271,287,303,319,351,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨15,4682908859051,0,42045169630449,[(259, 40404040404),(7, 2619950220299)],[263,271,287,303,319,351,383,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨16,4672807848950,0,41994664579944,[(263, 50505050505),(15, 2630051230400)],[271,287,303,319,351,383,511]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨17,4662706838849,0,41934058519338,[(271, 60606060606),(31, 2640152240501)],[287,319,351,383,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨18,4662706838849,0,41934058519338,[(271, 60606060606),(47, 2640152240501)],[303,319,383,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨19,4652605828748,0,41863351448631,[(303, 70707070707),(287, 70707070707),(63, 2650253250602)],[319,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨20,4652605828748,0,41863351448631,[(287, 70707070707),(95, 2650253250602)],[351,383,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨21,4642504818647,0,41782543367823,[(351, 80808080808),(319, 80808080808),(127, 2660354260703)],[383,511]⟩] (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨22,0,0,0,[(383, 41782543367823),(255, 90909090909)],[511]⟩]))))))).toArray,[1,2,3,5,7,15,31,47,63,95,127,255,258,259,263,271,287,303,319,351,383]⟩
def initial : Sparse.Cells := [(22, 63, 619915396092984),(21, 54, -1668475807958916),(20, 15, -464370231123432),(19, 30, -928740462246864),(18, 12, -371975798987832),(17, 12, -371975798987832),(16, 9, -279066215337081),(15, 6, -185732389262088),(14, 3, -92065229853762),(13, 1, -30411320682059),(12, 9, 31315680371277),(11, 9, -302944666571307),(10, 3, -101193676735890),(9, 6, -202387353471780),(8, 3, -101375494917708),(7, 3, -101375494917708),(6, 3, -101527010069223),(5, 3, -101648222190435),(4, 1, -32068689963460),(3, 2, -66903910622402),(2, 1, -33011068882156),(1, 1, -32088891983662),(0, 1, -32098992993763)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨255,0,[]⟩,⟨258,0,[]⟩,⟨259,0,[]⟩,⟨263,0,[]⟩,⟨271,0,[]⟩,⟨287,0,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R07955

namespace NOTTKernel.R07955
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07955

namespace NOTTKernel.R07955
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07955

namespace NOTTKernel.R07955
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07955

namespace NOTTKernel.R07955
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07955

namespace NOTTKernel.R07955
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R07955

namespace NOTTKernel.R07955
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,15,31,127,2],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07955
