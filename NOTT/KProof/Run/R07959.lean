import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07959
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,15,31,127,15],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10090909090910,[],[[98312136154900000,0,7,8],[45084393192260000,8,7,8],[225421965961300000000,26,8,20,177],[101010101010000000,1,0],[101010101010000000,1,1],[101010101010000000,1,2],[101010101010000000,1,3],[101010101010000000,1,4],[101010101010000000,1,5],[101010101010000000,1,6],[101010101010000000,1,7],[101010101010000000,1,8]]⟩
def wire : List Int := (([9,1,-31069061004039,20,0,0,0,4599348410135,0,0,1,1,1,4589247400034,0,1,0,10101010101,2,1,1,4589247400034,0,1,0,10101010101,3,2,1,4579146389933,0,2,2,20202020202,1,20202020202,5,2,1,4579146389933,0,1,1,20202020202,7,3,1,4569045379832] ++ [0,2,5,30303030303,3,30303030303,15,4,1,4558944369731,0,1,7,40404040404,31,5,1,4548843359630,0,1,15,50505050505,47,5,1,4548843359630,0,1,15,50505050505,63,6,1,4538742349529,0,2,47,60606060606,31,60606060606,95,6,1,4538742349529,0,1,31,60606060606]) ++ ([127,7,1,4528641339428,0,2,95,70707070707,63,70707070707,255,8,1,10101010101,0,1,127,36148322634616,271,5,1,4548843359630,0,1,15,1033626412054,287,6,1,4538742349529,0,2,271,60606060606,31,1043727422155,303,6,1,4538742349529,0,2,271,60606060606,47,1043727422155,319,7] ++ [1,4528641339428,0,3,303,70707070707,287,70707070707,63,1053828432256,351,7,1,4528641339428,0,2,287,70707070707,95,1053828432256,383,8,1,4518540329327,0,3,351,80808080808,319,80808080808,127,1063929442357,511,9,1,0,0,2,383,40666862963943,255,90909090909]))
def view : Image := ⟨[0,1,2,3,5,7,15,31,47,63,95,127,255,271,287,303,319,351,383,511],20,511,-31069061004039,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,4599348410135,0,36522060008353,[],[0,1,2,3,5,7,15,31,47,63,95,127,255,271,287,303,319,351,383,511]⟩] [⟨1,4589247400034,0,36511958998252,[(0, 10101010101)],[1,3,5,7,15,31,47,63,95,127,255,271,287,303,319,351,383,511]⟩]) (HAppend.hAppend [⟨2,4589247400034,0,36511958998252,[(0, 10101010101)],[2,3,7,15,31,47,63,95,127,255,271,287,303,319,351,383,511]⟩] [⟨3,4579146389933,0,36491756978050,[(2, 20202020202),(1, 20202020202)],[3,7,15,31,47,63,95,127,255,271,287,303,319,351,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,4579146389933,0,36491756978050,[(1, 20202020202)],[5,7,15,31,47,63,95,127,255,271,287,303,319,351,383,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,4569045379832,0,36461453947747,[(5, 30303030303),(3, 30303030303)],[7,15,31,47,63,95,127,255,271,287,303,319,351,383,511]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,4558944369731,0,36421049907343,[(7, 40404040404)],[15,31,47,63,95,127,255,271,287,303,319,351,383,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨7,4548843359630,0,36370544856838,[(15, 50505050505)],[31,63,95,127,255,287,319,351,383,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨8,4548843359630,0,36370544856838,[(15, 50505050505)],[47,63,127,255,303,319,383,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨9,4538742349529,0,36309938796232,[(47, 60606060606),(31, 60606060606)],[63,127,255,319,383,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨10,4538742349529,0,36309938796232,[(31, 60606060606)],[95,127,255,351,383,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨11,4528641339428,0,36239231725525,[(95, 70707070707),(63, 70707070707)],[127,255,383,511]⟩]) (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨12,10101010101,0,90909090909,[(127, 36148322634616)],[255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨13,4548843359630,0,40878984176064,[(15, 1033626412054)],[271,287,303,319,351,383,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨14,4538742349529,0,40818378115458,[(271, 60606060606),(31, 1043727422155)],[287,319,351,383,511]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,4538742349529,0,40818378115458,[(271, 60606060606),(47, 1043727422155)],[303,319,383,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨16,4528641339428,0,40747671044751,[(303, 70707070707),(287, 70707070707),(63, 1053828432256)],[319,383,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,4528641339428,0,40747671044751,[(287, 70707070707),(95, 1053828432256)],[351,383,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨18,4518540329327,0,40666862963943,[(351, 80808080808),(319, 80808080808),(127, 1063929442357)],[383,511]⟩] (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨19,0,0,0,[(383, 40666862963943),(255, 90909090909)],[511]⟩]))))))).toArray,[1,2,3,5,7,15,31,47,63,95,127,255,271,287,303,319,351,383]⟩
def initial : Sparse.Cells := [(19, 45, 443081139702030),(18, 36, -1070002918038744),(17, 9, -268228002236958),(16, 18, -536456004473916),(15, 6, -179242910582214),(14, 6, -179242910582214),(13, 3, -89803273472925),(12, 9, 48258809220645),(11, 9, -277076094490899),(10, 3, -92570819375754),(9, 6, -185141638751508),(8, 3, -92752637557572),(7, 3, -92752637557572),(6, 3, -92904152709087),(5, 3, -93025364830299),(4, 1, -31038757973736),(3, 2, -62077515947472),(2, 1, -31058959993938),(1, 1, -31058959993938),(0, 1, -31069061004039)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨255,0,[]⟩,⟨271,0,[]⟩,⟨287,0,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R07959

namespace NOTTKernel.R07959
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07959

namespace NOTTKernel.R07959
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07959

namespace NOTTKernel.R07959
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07959

namespace NOTTKernel.R07959
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07959

namespace NOTTKernel.R07959
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R07959

namespace NOTTKernel.R07959
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,15,31,127,15],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07959
