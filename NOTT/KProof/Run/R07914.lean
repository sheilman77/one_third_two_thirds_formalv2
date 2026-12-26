import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07914
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,15,15,79],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10059285942448,[],[[22223209920440000,7,5,6],[1805580248011000000000,5,6,7],[2777679007956000,12,4,6],[159720987599450000000,25,7,20,173],[74107428060000000,1,0],[74107428060000000,1,1],[74107428060000000,1,2],[74107428060000000,1,3],[74107428060000000,1,4],[74107428060000000,1,5],[74107428060000000,1,6],[74107428060000000,1,7]]⟩
def wire : List Int := (([8,1,-23448359474754,18,0,0,0,3253705694436,0,0,1,1,1,3246294951630,0,1,0,7410742806,2,1,1,3246294951630,0,1,0,7410742806,3,2,1,3238884208824,0,2,2,14821485612,1,14821485612,5,2,1,3238884208824,0,1,1,14821485612,7,3,1,3231473466018] ++ [0,2,5,22232228418,3,22232228418,15,4,1,5582000853796,0,1,7,-9402109551112,31,5,1,2796911103034,0,1,15,13925448753810,47,5,1,2799911236374,0,1,15,13910448087110,63,6,1,14821485612,0,2,47,16710538504572,31,16692537704532,79,5,1,6963429614968,0,1,15,-6907143805860]) ++ ([95,6,1,4178339864206,0,2,79,16710538504572,31,-8288572567032,111,6,1,4181339997546,0,2,79,16692537704532,47,-8288572567032,127,7,1,1396250246784,0,3,111,19495628255334,95,19474627321954,63,-9670001328204,207,6,1,5567179368184,0,1,79,8377501480704,223,7,1,2782089617422,0,2,207,19495628255334] ++ [95,9773751727488,239,7,1,2785089750762,0,2,207,19474627321954,111,9773751727488,255,8,1,0,0,3,239,22280718006096,223,22256716939376,127,11170001974272]))
def view : Image := ⟨[0,1,2,3,5,7,15,31,47,63,79,95,111,127,207,223,239,255],18,255,-23448359474754,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3253705694436,0,22760342010134,[],[0,1,2,3,5,7,15,31,47,63,79,95,111,127,207,223,239,255]⟩] [⟨1,3246294951630,0,22752931267328,[(0, 7410742806)],[1,3,5,7,15,31,47,63,79,95,111,127,207,223,239,255]⟩]) (HAppend.hAppend [⟨2,3246294951630,0,22752931267328,[(0, 7410742806)],[2,3,7,15,31,47,63,79,95,111,127,207,223,239,255]⟩] [⟨3,3238884208824,0,22738109781716,[(2, 14821485612),(1, 14821485612)],[3,7,15,31,47,63,79,95,111,127,207,223,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,3238884208824,0,22738109781716,[(1, 14821485612)],[5,7,15,31,47,63,79,95,111,127,207,223,239,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,3231473466018,0,22715877553298,[(5, 22232228418),(3, 22232228418)],[7,15,31,47,63,79,95,111,127,207,223,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,5582000853796,0,32117987104410,[(7, -9402109551112)],[15,31,47,63,79,95,111,127,207,223,239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨7,2796911103034,0,18192538350600,[(15, 13925448753810)],[31,63,95,127,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨8,2799911236374,0,18210539150640,[(15, 13910448087110)],[47,63,111,127,239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨9,14821485612,0,1500000646068,[(47, 16710538504572),(31, 16692537704532)],[63,127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨10,6963429614968,0,47355167800798,[(15, -6907143805860)],[79,95,111,127,207,223,239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨11,4178339864206,0,30644629296226,[(79, 16710538504572),(31, -8288572567032)],[95,127,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,4181339997546,0,30665630229606,[(79, 16692537704532),(47, -8288572567032)],[111,127,239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨13,1396250246784,0,11170001974272,[(111, 19495628255334),(95, 19474627321954),(63, -9670001328204)],[127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 79 (default : Site)) [⟨14,5567179368184,0,41752345194710,[(79, 8377501480704)],[207,223,239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨15,2782089617422,0,22256716939376,[(207, 19495628255334),(95, 9773751727488)],[223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨16,2785089750762,0,22280718006096,[(207, 19474627321954),(111, 9773751727488)],[239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨17,0,0,0,[(239, 22280718006096),(223, 22256716939376),(127, 11170001974272)],[255]⟩])))))).toArray,[1,2,3,5,7,15,31,47,63,79,95,111,127,207,223,239]⟩
def initial : Sparse.Cells := [(17, 36, 208502405541864),(16, 9, -127554767509698),(15, 9, -127392760309338),(14, 3, -94006940682558),(13, 18, -138447016685244),(12, 6, -150614219157930),(11, 6, -150515214757710),(10, 3, -119139445124670),(9, 6, -13119108264108),(8, 3, -56686669445760),(7, 3, -56641667445660),(6, 3, -98418013707090),(5, 3, -70211685053754),(4, 1, -23426127246336),(3, 2, -46852254492672),(2, 1, -23440948731948),(1, 1, -23440948731948),(0, 1, -23448359474754)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,1,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨207,0,[]⟩,⟨223,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R07914

namespace NOTTKernel.R07914
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07914

namespace NOTTKernel.R07914
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07914

namespace NOTTKernel.R07914
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07914

namespace NOTTKernel.R07914
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07914

namespace NOTTKernel.R07914
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R07914

namespace NOTTKernel.R07914
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,15,15,79],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07914
