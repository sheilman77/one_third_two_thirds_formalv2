import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10455
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,63,15,255],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10090909090909,[],[[142651586967600000,0,4,5],[42867420651620000,7,6,7],[1257346711848000000000,5,7,8],[15146976766570000000,32,8,200,1849,9245,3],[101010101010000000,1,0],[101010101010000000,1,1],[101010101010000000,1,2],[101010101010000000,1,3],[101010101010000000,1,4],[101010101010000000,1,5],[101010101010000000,1,6],[101010101010000000,1,7],[101010101010000000,1,8]]⟩
def wire : List Int := (([9,7,-26739913724189,18,0,0,0,3120304444222,0,0,1,1,0,3110203434121,0,1,0,10101010101,2,1,0,3110203434121,0,1,0,10101010101,3,2,1,3100102424020,0,2,2,20202020202,1,20202020202,5,2,1,3100102424020,0,1,1,20202020202,7,3,1,3090001413919] ++ [0,2,5,30303030303,3,30303030303,15,4,1,5402716855963,0,1,7,-9250861768176,23,4,1,3079900403818,0,1,7,40404040404,31,5,1,5392615845862,0,2,23,-11563577210220,15,50505050505,47,5,1,5392615845862,0,1,15,1477020920181,63,6,1,5382514835761,0,2,47,60606060606]) ++ ([31,60606060606,127,7,1,20202020202,0,1,63,37536189708913,143,5,1,7164664487328,0,1,15,-8809738156825,159,6,1,7154563477227,0,2,143,60606060606,31,-10571685788190,175,6,1,7154563477227,0,2,143,1487121930282,47,-10571685788190,191,7,1,7144462467126,0,3,175,70707070707,159,70707070707] ++ [63,-12333633419555,255,8,1,1782149651567,0,2,191,42898502524472,127,-14095581050920,511,9,1,0,0,1,255,16039346864103]))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,127,143,159,175,191,255,511],18,511,-26739913724189,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3120304444222,0,28077994473492,[],[0,1,2,3,5,7,15,23,31,47,63,127,143,159,175,191,255,511]⟩] [⟨1,3110203434121,0,28067893463391,[(0, 10101010101)],[1,3,5,7,15,23,31,47,63,127,143,159,175,191,255,511]⟩]) (HAppend.hAppend [⟨2,3110203434121,0,28067893463391,[(0, 10101010101)],[2,3,7,15,23,31,47,63,127,143,159,175,191,255,511]⟩] [⟨3,3100102424020,0,28047691443189,[(2, 20202020202),(1, 20202020202)],[3,7,15,23,31,47,63,127,143,159,175,191,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,3100102424020,0,28047691443189,[(1, 20202020202)],[5,7,15,23,31,47,63,127,143,159,175,191,255,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,3090001413919,0,28017388412886,[(5, 30303030303),(3, 30303030303)],[7,15,23,31,47,63,127,143,159,175,191,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,5402716855963,0,39591066633207,[(7, -9250861768176)],[15,31,47,63,127,143,159,175,191,255,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨7,3079900403818,0,27976984372482,[(7, 40404040404)],[23,31,63,127,159,191,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨8,5392615845862,0,39540561582702,[(23, -11563577210220),(15, 50505050505)],[31,63,127,159,191,255,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨9,5392615845862,0,39540561582702,[(15, 1477020920181)],[47,63,127,175,191,255,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨10,5382514835761,0,39479955522096,[(47, 60606060606),(31, 60606060606)],[63,127,191,255,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨11,20202020202,0,1943765813183,[(63, 37536189708913)],[127,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,7164664487328,0,59069162519888,[(15, -8809738156825)],[143,159,175,191,255,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨13,7154563477227,0,59008556459282,[(143, 60606060606),(31, -10571685788190)],[159,191,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨14,7154563477227,0,59008556459282,[(143, 1487121930282),(47, -10571685788190)],[175,191,255,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨15,7144462467126,0,58937849388575,[(175, 70707070707),(159, 70707070707),(63, -12333633419555)],[191,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨16,1782149651567,0,16039346864103,[(191, 42898502524472),(127, -14095581050920)],[255,511]⟩]) (HAppend.hAppend (List.replicate 255 (default : Site)) [⟨17,0,0,0,[(255, 16039346864103)],[511]⟩])))))).toArray,[3,5,7,15,23,31,47,63,127,143,159,175,191,255]⟩
def initial : Sparse.Cells := [(17, 33, 325217722211553),(16, 33, -204080724303846),(15, 24, -1119549836179872),(14, 6, -264832859874210),(13, 9, -419714454957033),(12, 3, -134219722765752),(11, 9, 12765280746978),(10, 9, -325060426633239),(9, 3, -103359445534734),(8, 6, -222246435643959),(7, 3, -79916710869537),(6, 3, -107790508295277),(5, 3, -80037922990749),(4, 1, -26709610693886),(3, 2, -53419221387772),(2, 1, -26729812714088),(1, 1, -26729812714088),(0, 1, -26739913724189)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨127,0,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10455

namespace NOTTKernel.R10455
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10455

namespace NOTTKernel.R10455
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10455

namespace NOTTKernel.R10455
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10455

namespace NOTTKernel.R10455
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10455

namespace NOTTKernel.R10455
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10455

namespace NOTTKernel.R10455
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,63,15,255],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10455
