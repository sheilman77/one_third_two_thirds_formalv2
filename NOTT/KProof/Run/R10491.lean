import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10491
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,63,63,255],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10024301927125,[],[[50000000000000000,7,6,7],[1458416666667000000000,5,7,8],[17707916666665000000,32,8,200,1849,9245,3],[27002141250000000,1,0],[27002141250000000,1,1],[27002141250000000,1,2],[27002141250000000,1,3],[27002141250000000,1,4],[27002141250000000,1,5],[27002141250000000,1,6],[27002141250000000,1,7],[27002141250000000,1,8]]⟩
def wire : List Int := ([9,7,-31230748183203,15,0,0,0,3565885260458,0,0,1,1,0,3563185046333,0,1,0,2700214125,2,1,0,3563185046333,0,1,0,2700214125,3,2,1,3560484832208,0,2,2,5400428250,1,5400428250,5,2,1,3560484832208,0,1,1,5400428250,7,3,1,3557784618083] ++ ([0,2,5,8100642375,3,8100642375,15,4,1,3555084403958,0,1,7,10800856500,23,4,1,3555084403958,0,1,7,10800856500,31,5,1,3552384189833,0,2,23,13501070625,15,13501070625,47,5,1,3552384189833,0,1,15,13501070625,63,6,1,6250850642375,0,2,47,-16190798715252] ++ [31,-16190798715252,127,7,1,5400428250,0,1,63,43718151498875,191,7,1,8331317094916,0,1,63,-14563265167787,255,8,1,2085866880791,0,2,191,49963601713000,127,-16643731620328,511,9,1,0,0,1,255,18772801927119]))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,127,191,255,511],15,511,-31230748183203,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3565885260458,0,29696926302289,[],[0,1,2,3,5,7,15,23,31,47,63,127,191,255,511]⟩] (HAppend.hAppend [⟨1,3563185046333,0,29694226088164,[(0, 2700214125)],[1,3,5,7,15,23,31,47,63,127,191,255,511]⟩] [⟨2,3563185046333,0,29694226088164,[(0, 2700214125)],[2,3,7,15,23,31,47,63,127,191,255,511]⟩])) (HAppend.hAppend [⟨3,3560484832208,0,29688825659914,[(2, 5400428250),(1, 5400428250)],[3,7,15,23,31,47,63,127,191,255,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,3560484832208,0,29688825659914,[(1, 5400428250)],[5,7,15,23,31,47,63,127,191,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,3557784618083,0,29680725017539,[(5, 8100642375),(3, 8100642375)],[7,15,23,31,47,63,127,191,255,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,3555084403958,0,29669924161039,[(7, 10800856500)],[15,31,47,63,127,191,255,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨7,3555084403958,0,29669924161039,[(7, 10800856500)],[23,31,63,127,191,255,511]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,3552384189833,0,29656423090414,[(23, 13501070625),(15, 13501070625)],[31,63,127,191,255,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨9,3552384189833,0,29656423090414,[(15, 13501070625)],[47,63,127,191,255,511]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨10,6250850642375,0,45847221805666,[(47, -16190798715252),(31, -16190798715252)],[63,127,191,255,511]⟩] (List.replicate 63 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨11,5400428250,0,2129070306791,[(63, 43718151498875)],[127,255,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨12,8331317094916,0,68736403640119,[(63, -14563265167787)],[191,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨13,2085866880791,0,18772801927119,[(191, 49963601713000),(127, -16643731620328)],[255,511]⟩]) (HAppend.hAppend (List.replicate 255 (default : Site)) [⟨14,0,0,0,[(255, 18772801927119)],[511]⟩])))))).toArray,[3,5,7,15,23,31,47,63,127,191,255]⟩
def initial : Sparse.Cells := [(14, 18, 47324456143542),(13, 18, -290585978544600),(12, 9, -557498779689303),(11, 9, -32966029689345),(10, 9, -426429393179220),(9, 3, -93570734913984),(8, 6, -187141469827968),(7, 3, -93611238125859),(6, 3, -93611238125859),(5, 3, -93643640695359),(4, 1, -31222647540828),(3, 2, -62445295081656),(2, 1, -31228047969078),(1, 1, -31228047969078),(0, 1, -31230748183203)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨127,1,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10491

namespace NOTTKernel.R10491
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10491

namespace NOTTKernel.R10491
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10491

namespace NOTTKernel.R10491
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10491

namespace NOTTKernel.R10491
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10491

namespace NOTTKernel.R10491
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10491

namespace NOTTKernel.R10491
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,63,63,255],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10491
