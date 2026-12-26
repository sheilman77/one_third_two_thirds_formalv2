import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10778
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,31,63,127,31],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10041881817277,[],[[50000000000000000,8,7,8],[25000000000000000000,32,8,200,1849,9245,3],[46535352530000000,1,0],[46535352530000000,1,1],[46535352530000000,1,2],[46535352530000000,1,3],[46535352530000000,1,4],[46535352530000000,1,5],[46535352530000000,1,6],[46535352530000000,1,7],[46535352530000000,1,8]]⟩
def wire : List Int := ([9,7,-38184618367924,15,0,0,0,5041881817277,0,0,1,1,0,5037228282024,0,1,0,4653535253,2,1,0,5037228282024,0,1,0,4653535253,3,2,1,5032574746771,0,2,2,9307070506,1,9307070506,5,2,1,5032574746771,0,1,1,9307070506,7,3,1,5027921211518] ++ ([0,2,5,13960605759,3,13960605759,15,4,1,5023267676265,0,1,7,18614141012,31,5,1,5018614141012,0,1,15,23267676265,63,6,1,5013960605759,0,1,31,27921211518,127,7,1,5009307070506,0,1,63,32574746771,255,8,1,4653535253,0,1,127,40037228282024,287,6] ++ [1,5013960605759,0,1,31,27921211518,319,7,1,5009307070506,0,2,287,32574746771,63,32574746771,383,8,1,5004653535253,0,2,319,37228282024,127,37228282024,511,9,1,0,0,2,383,45041881817277,255,41881817277]))
def view : Image := ⟨[0,1,2,3,5,7,15,31,63,127,255,287,319,383,511],15,511,-38184618367924,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,5041881817277,0,40209409086385,[],[0,1,2,3,5,7,15,31,63,127,255,287,319,383,511]⟩] (HAppend.hAppend [⟨1,5037228282024,0,40204755551132,[(0, 4653535253)],[1,3,5,7,15,31,63,127,255,287,319,383,511]⟩] [⟨2,5037228282024,0,40204755551132,[(0, 4653535253)],[2,3,7,15,31,63,127,255,287,319,383,511]⟩])) (HAppend.hAppend [⟨3,5032574746771,0,40195448480626,[(2, 9307070506),(1, 9307070506)],[3,7,15,31,63,127,255,287,319,383,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,5032574746771,0,40195448480626,[(1, 9307070506)],[5,7,15,31,63,127,255,287,319,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,5027921211518,0,40181487874867,[(5, 13960605759),(3, 13960605759)],[7,15,31,63,127,255,287,319,383,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,5023267676265,0,40162873733855,[(7, 18614141012)],[15,31,63,127,255,287,319,383,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨7,5018614141012,0,40139606057590,[(15, 23267676265)],[31,63,127,255,287,319,383,511]⟩] (List.replicate 31 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,5013960605759,0,40111684846072,[(31, 27921211518)],[63,127,255,319,383,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨9,5009307070506,0,40079110099301,[(63, 32574746771)],[127,255,383,511]⟩])) (HAppend.hAppend (List.replicate 127 (default : Site)) (HAppend.hAppend [⟨10,4653535253,0,41881817277,[(127, 40037228282024)],[255,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨11,5013960605759,0,45111684846072,[(31, 27921211518)],[287,319,383,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨12,5009307070506,0,45079110099301,[(287, 32574746771),(63, 32574746771)],[319,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨13,5004653535253,0,45041881817277,[(319, 37228282024),(127, 37228282024)],[383,511]⟩]) (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨14,0,0,0,[(383, 45041881817277),(255, 41881817277)],[511]⟩])))))).toArray,[3,5,7,15,31,63,127,255,287,319,383]⟩
def initial : Sparse.Cells := [(14, 12, 69297488621532),(13, 9, -342153819889344),(12, 6, -228325916285040),(11, 3, -114260682382833),(10, 3, 5948726703552),(9, 3, -114162958142520),(8, 3, -114260682382833),(7, 3, -114344446017387),(6, 3, -114414249046182),(5, 3, -114470091469218),(4, 1, -38170657762165),(3, 2, -76341315524330),(2, 1, -38179964832671),(1, 1, -38179964832671),(0, 1, -38184618367924)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨63,0,[]⟩,⟨127,0,[]⟩,⟨255,0,[]⟩,⟨287,0,[]⟩,⟨319,0,[]⟩,⟨383,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10778

namespace NOTTKernel.R10778
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10778

namespace NOTTKernel.R10778
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10778

namespace NOTTKernel.R10778
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10778

namespace NOTTKernel.R10778
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10778

namespace NOTTKernel.R10778
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10778

namespace NOTTKernel.R10778
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,31,63,127,31],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10778
