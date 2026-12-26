import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09686
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,63,127,127],7)
def packet : Insertion.Rows.Replay.Packet := ⟨3780000000000,37806662993526000,[1,1,1,2,1,3,2,5,1,4,9,5,14,14,14,14,28],[[1154666241837234000000,15],[14309599671901800000,7,7,8],[17290527776890200000000,32,8,100,953,9530,5],[7403326144200000000,1,0],[7403326144200000000,1,1],[7403326144200000000,1,2],[7403326144200000000,1,3],[7403326144200000000,1,4],[7403326144200000000,1,5],[7403326144200000000,1,6],[7403326144200000000,1,7],[7403326144200000000,1,8],[1,33,5,0,34639987255117020000000000],[1,34,5,1,34639987255117020000000000],[1,33,7,0,34639987255117020000000000],[1,34,7,1,11546662418372340000000000],[1,33,15,0,34639987255117020000000000],[1,34,15,1,6927997451023404000000000],[1,33,21,0,34639987255117020000000000],[1,34,21,1,34639987255117020000000000],[1,33,23,0,69279974510234040000000000],[1,34,23,1,17319993627558510000000000],[1,33,31,0,103919961765351060000000000],[1,34,31,1,11546662418372340000000000],[1,33,47,0,34639987255117020000000000],[1,34,47,1,6927997451023404000000000],[1,33,63,0,138559949020468080000000000],[1,34,63,1,9897139215747720000000000],[1,33,127,0,138559949020468080000000000],[1,34,127,1,9897139215747720000000000],[1,33,255,0,138559949020468080000000000],[1,34,255,1,9897139215747720000000000],[1,33,383,0,138559949020468080000000000],[1,34,383,1,9897139215747720000000000],[1,33,511,0,277119898040936160000000000],[1,34,511,1,9897139215747720000000000]]⟩
def wire : List Int := (([9,7,-1196366553945,17,0,0,0,459184066459,0,0,1,1,0,458988211270,0,1,0,195855189,2,1,0,458988211270,0,1,0,195855189,3,2,1,458792356081,0,2,2,391710378,1,391710378,5,2,1,458792356081,-9164017792359,1,1,391710378,7,3,1,458596500892] ++ [-3054672597453,2,5,587565567,3,587565567,11,3,1,458596500892,0,1,3,587565567,15,4,1,458400645703,-1832803558472,2,11,783420756,7,783420756,21,3,1,458596500892,-9164017792359,1,5,587565567,23,4,1,458400645703,-4582008896180,2,21,783420756,7,783420756,31,5,1,458204790514,-3054672597453,2]) ++ ([23,979275945,15,979275945,47,5,1,458204790514,-1832803558472,1,15,979275945,63,6,1,458008935325,-2618290797817,2,47,1175131134,31,1175131134,127,7,1,551904376392,-2618290797817,1,63,-657268087469,255,8,1,79056387067,-2618290797817,1,127,3782783914600,383,8,1,472847989325,-2618290797817,1,127,632451096536,511,9] ++ [1,0,-2618290797817,2,383,4255631903925,255,711507483603]))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,127,255,383,511],17,511,-1196366553945,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,459184066459,0,3841136269703,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,127,255,383,511]⟩] (HAppend.hAppend [⟨1,458988211270,0,3840940414514,[(0, 195855189)],[1,3,5,7,11,15,21,23,31,47,63,127,255,383,511]⟩] [⟨2,458988211270,0,3840940414514,[(0, 195855189)],[2,3,7,11,15,23,31,47,63,127,255,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,458792356081,0,3840548704136,[(2, 391710378),(1, 391710378)],[3,7,11,15,23,31,47,63,127,255,383,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,458792356081,-9164017792359,3840548704136,[(1, 391710378)],[5,7,15,21,23,31,47,63,127,255,383,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨5,458596500892,-3054672597453,3839961138569,[(5, 587565567),(3, 587565567)],[7,15,23,31,47,63,127,255,383,511]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨6,458596500892,0,3839961138569,[(3, 587565567)],[11,15,31,47,63,127,255,383,511]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨7,458400645703,-1832803558472,3839177717813,[(11, 783420756),(7, 783420756)],[15,31,47,63,127,255,383,511]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨8,458596500892,-9164017792359,3839961138569,[(5, 587565567)],[21,23,31,63,127,255,383,511]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨9,458400645703,-4582008896180,3839177717813,[(21, 783420756),(7, 783420756)],[23,31,63,127,255,383,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,458204790514,-3054672597453,3838198441868,[(23, 979275945),(15, 979275945)],[31,63,127,255,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨11,458204790514,-1832803558472,3838198441868,[(15, 979275945)],[47,63,127,255,383,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,458008935325,-2618290797817,3837023310734,[(47, 1175131134),(31, 1175131134)],[63,127,255,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨13,551904376392,-2618290797817,4494291398203,[(63, -657268087469)],[127,255,383,511]⟩]) (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨14,79056387067,-2618290797817,711507483603,[(127, 3782783914600)],[255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨15,472847989325,-2618290797817,4255631903925,[(127, 632451096536)],[383,511]⟩]) (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨16,0,-2618290797817,0,[(383, 4255631903925),(255, 711507483603)],[511]⟩])))))).toArray,[3,5,7,11,15,21,23,31,47,63,127,255,383]⟩
def initial : Sparse.Cells := [(16, 28, 6254492133960),(15, 14, -53695059372164),(14, 14, -9590399919268),(13, 14, -62549374723668),(12, 14, -53347621499102),(11, 5, -15131161422910),(10, 9, -38232911912067),(9, 4, -23105667592940),(8, 1, -10359209215170),(7, 5, -15136057802635),(6, 2, -2390382845622),(5, 3, -12749592060792),(4, 1, -10359796780737),(3, 2, -2391557976756),(2, 1, -1196170698756),(1, 1, -1196170698756),(0, 1, -1196366553945)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,0,[]⟩,⟨5,51,[]⟩,⟨7,2,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨21,13,[]⟩,⟨23,2,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨127,0,[]⟩,⟨255,0,[]⟩,⟨383,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R09686

namespace NOTTKernel.R09686
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09686

namespace NOTTKernel.R09686
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09686

namespace NOTTKernel.R09686
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09686

namespace NOTTKernel.R09686
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09686

namespace NOTTKernel.R09686
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R09686

namespace NOTTKernel.R09686
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,63,127,127],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09686
