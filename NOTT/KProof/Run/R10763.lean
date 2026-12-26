import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10763
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,31,63,31,191],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10090909090909,[],[[38417050411660000,7,6,7],[11582949588340000,8,6,7],[860988425308000000000,5,7,8],[20695057873460000000,32,8,200,1849,9245,3],[101010101010000000,1,0],[101010101010000000,1,1],[101010101010000000,1,2],[101010101010000000,1,3],[101010101010000000,1,4],[101010101010000000,1,5],[101010101010000000,1,6],[101010101010000000,1,7],[101010101010000000,1,8]]⟩
def wire : List Int := ([9,7,-35416155604637,15,0,0,0,4229920665600,0,0,1,1,0,4219819655499,0,1,0,10101010101,2,1,0,4219819655499,0,1,0,10101010101,3,2,1,4209718645398,0,2,2,20202020202,1,20202020202,5,2,1,4209718645398,0,1,1,20202020202,7,3,1,4199617635297] ++ ([0,2,5,30303030303,3,30303030303,15,4,1,4189516625196,0,1,7,40404040404,31,5,1,5995259828385,0,1,15,-9028716015945,63,6,1,5985158818284,0,1,31,60606060606,127,7,1,20202020202,0,1,63,41754697586574,159,6,1,9263181967668,0,1,31,-19607532835698,191,7] ++ [1,9253080957567,0,2,159,70707070707,63,-22875454974981,255,8,1,3288124159485,0,2,191,47719654384656,127,-26143377114264,447,8,1,5964956798082,0,1,191,26304993275880,511,9,1,0,0,2,447,53684611182738,255,29593117435365]))
def view : Image := ⟨[0,1,2,3,5,7,15,31,63,127,159,191,255,447,511],15,511,-35416155604637,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,4229920665600,0,36337338053346,[],[0,1,2,3,5,7,15,31,63,127,159,191,255,447,511]⟩] (HAppend.hAppend [⟨1,4219819655499,0,36327237043245,[(0, 10101010101)],[1,3,5,7,15,31,63,127,159,191,255,447,511]⟩] [⟨2,4219819655499,0,36327237043245,[(0, 10101010101)],[2,3,7,15,31,63,127,159,191,255,447,511]⟩])) (HAppend.hAppend [⟨3,4209718645398,0,36307035023043,[(2, 20202020202),(1, 20202020202)],[3,7,15,31,63,127,159,191,255,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,4209718645398,0,36307035023043,[(1, 20202020202)],[5,7,15,31,63,127,159,191,255,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,4199617635297,0,36276731992740,[(5, 30303030303),(3, 30303030303)],[7,15,31,63,127,159,191,255,447,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,4189516625196,0,36236327952336,[(7, 40404040404)],[15,31,63,127,159,191,255,447,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨7,5995259828385,0,45265043968281,[(15, -9028716015945)],[31,63,127,159,191,255,447,511]⟩] (List.replicate 31 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,5985158818284,0,45204437907675,[(31, 60606060606)],[63,127,191,255,447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨9,20202020202,0,3449740321101,[(63, 41754697586574)],[127,255,511]⟩])) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨10,9263181967668,0,77383478890728,[(31, -19607532835698)],[159,191,255,447,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨11,9253080957567,0,77312771820021,[(159, 70707070707),(63, -22875454974981)],[191,255,447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨12,3288124159485,0,29593117435365,[(191, 47719654384656),(127, -26143377114264)],[255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 191 (default : Site)) [⟨13,5964956798082,0,53684611182738,[(191, 26304993275880)],[447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨14,0,0,0,[(447, 53684611182738),(255, 29593117435365)],[511]⟩])))))).toArray,[3,5,7,15,31,63,127,159,191,255,447]⟩
def initial : Sparse.Cells := [(14, 15, 160341418706901),(13, 6, -235288233500250),(12, 9, -192816071807562),(11, 6, -393118193155530),(10, 3, -191854183065810),(9, 3, -7585673617176),(8, 3, -132849766376898),(7, 3, -133031584558716),(6, 3, -105945436510881),(5, 3, -106066648632093),(4, 1, -35385852574334),(3, 2, -70771705148668),(2, 1, -35406054594536),(1, 1, -35406054594536),(0, 1, -35416155604637)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨63,0,[]⟩,⟨127,0,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10763

namespace NOTTKernel.R10763
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10763

namespace NOTTKernel.R10763
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10763

namespace NOTTKernel.R10763
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10763

namespace NOTTKernel.R10763
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10763

namespace NOTTKernel.R10763
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10763

namespace NOTTKernel.R10763
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,31,63,31,191],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10763
