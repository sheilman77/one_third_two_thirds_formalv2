import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06055
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,31,3,191],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10090909090908,[],[[242672184501300000,0,6,8],[1514655630997000000000,5,2,4],[30293112619950000,7,6,7],[15247566410980000000,1,8],[1514655630997000000000,5,7,8],[101010101010000000,1,0],[101010101010000000,1,1],[101010101010000000,1,2],[101010101010000000,1,3],[101010101010000000,1,4],[101010101010000000,1,5],[101010101010000000,1,6],[101010101010000000,1,7]]⟩
def wire : List Int := (([9,2,-15439590662275,32,0,0,0,1605564721905,0,0,1,1,0,3110119342801,0,1,0,-1504554620896,2,1,1,1595463711804,0,1,0,10101010101,3,2,1,5367609277866,0,2,2,-7544291132124,1,-4514979870130,5,2,1,70707070706,0,1,1,6078824544190,7,3,1,2328197005771] ++ ([0,2,5,-6772469805195,3,9118236816285,9,2,1,3100018332700,0,1,1,20202020202,11,3,1,5357508267765,0,2,9,-6772469805195,3,30303030303,13,3,1,60606060605,0,2,9,9118236816285,5,30303030303,15,4,1,2318095995670,0,3,13,-9029959740260,11,12157649088380,7,40404040404,23,4] ++ [1,3832751626667,0,1,7,-6018218483584,31,5,1,3822650616566,0,2,23,50505050505,15,-7522773104480,39,4,1,2318095995670,0,1,7,40404040404,47,5,1,2307994985569,0,2,39,50505050505,15,50505050505,55,5,1,3822650616566,0,2,39,-7522773104480,23,50505050505,63,6,1,3812549606465])) ++ (([0,3,55,60606060606,47,-9027327725376,31,60606060606,95,6,1,30303030302,0,1,31,22754085517584,127,7,1,20202020201,0,2,95,70707070707,63,26546433103848,131,3,1,5357508267766,0,1,3,30303030300,135,4,1,2318095995671,0,2,131,12157649088380,7,40404040400,139,4,1,5347407257665] ++ [0,2,131,40404040404,11,40404040400,143,5,1,2307994985570,0,3,139,15197061360475,135,50505050505,15,50505050500,151,5,1,3822650616567,0,2,135,-7522773104480,23,50505050500,159,6,1,3812549606466,0,3,151,60606060606,143,-9027327725376,31,60606060600,167,5,1,2307994985570,0,2,135,50505050505]) ++ ([39,50505050500,175,6,1,2297893975469,0,3,167,60606060606,143,60606060606,47,60606060600,183,6,1,3812549606466,0,3,167,-9027327725376,151,60606060606,55,60606060600,191,7,1,3802448596365,0,4,183,70707070707,175,-10531882346272,159,70707070707,63,70707070700,223,7,1,20202020202,0,2,159,26546433103848] ++ [95,70707070700,255,8,1,10101010101,0,3,223,80808080808,191,30338780690112,127,80808080800,447,8,1,3792347586264,0,1,191,2507529925821,511,9,1,0,0,2,447,34131128276376,255,90909090909])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,131,135,139,143,151,159,167,175,183,191,223,255,447,511],32,511,-15439590662275,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1605564721905,0,11048349868857,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,131,135,139,143,151,159,167,175,183,191,223,255,447,511]⟩] (HAppend.hAppend [⟨1,3110119342801,0,12552904489753,[(0, -1504554620896)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,131,135,139,143,151,159,167,175,183,191,223,255,447,511]⟩] [⟨2,1595463711804,0,17088086380085,[(0, 10101010101)],[2,3,7,11,15,23,31,39,47,55,63,95,127,131,135,139,143,151,159,167,175,183,191,223,255,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,5367609277866,0,24632377512209,[(2, -7544291132124),(1, -4514979870130)],[3,7,11,15,23,31,39,47,55,63,95,127,131,135,139,143,151,159,167,175,183,191,223,255,447,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,70707070706,0,6474079945563,[(1, 6078824544190)],[5,7,13,15,23,31,39,47,55,63,95,127,135,143,151,159,167,175,183,191,223,255,447,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨5,2328197005771,0,15514140695924,[(5, -6772469805195),(3, 9118236816285)],[7,15,23,31,39,47,55,63,95,127,135,143,151,159,167,175,183,191,223,255,447,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨6,3100018332700,0,15562013731545,[(1, 20202020202)],[9,11,13,15,31,47,63,95,127,139,143,159,175,191,223,255,447,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨7,5357508267765,0,27631385743900,[(9, -6772469805195),(3, 30303030303)],[11,15,31,47,63,95,127,139,143,159,175,191,223,255,447,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨8,60606060605,0,6443776915260,[(9, 9118236816285),(5, 30303030303)],[13,15,31,47,63,95,127,143,159,175,191,223,255,447,511]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨9,2318095995670,0,15473736655520,[(13, -9029959740260),(11, 12157649088380),(7, 40404040404)],[15,31,47,63,95,127,143,159,175,191,223,255,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,3832751626667,0,23047014810505,[(7, -6018218483584)],[23,31,55,63,95,127,151,159,183,191,223,255,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,3822650616566,0,22996509760000,[(23, 50505050505),(15, -7522773104480)],[31,63,95,127,159,191,223,255,447,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨12,2318095995670,0,17741327600686,[(7, 40404040404)],[39,47,55,63,127,167,175,183,191,255,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,2307994985569,0,17690822550181,[(39, 50505050505),(15, 50505050505)],[47,63,127,175,191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,3822650616566,0,26778756336163,[(39, -7522773104480),(23, 50505050505)],[55,63,127,183,191,255,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,3812549606465,0,26718150275557,[(55, 60606060606),(47, -9027327725376),(31, 60606060606)],[63,127,191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨16,30303030302,0,242424242416,[(31, 22754085517584)],[95,127,223,255,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨17,20202020201,0,171717171709,[(95, 70707070707),(63, 26546433103848)],[127,255,511]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨18,5357508267766,0,29898976689074,[(3, 30303030300)],[131,135,139,143,151,159,167,175,183,191,223,255,447,511]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨19,2318095995671,0,17741327600694,[(131, 12157649088380),(7, 40404040400)],[135,143,151,159,167,175,183,191,223,255,447,511]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,5347407257665,0,32887883910664,[(131, 40404040404),(11, 40404040400)],[139,143,159,175,191,223,255,447,511]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨21,2307994985570,0,17690822550189,[(139, 15197061360475),(135, 50505050505),(15, 50505050500)],[143,159,175,191,223,255,447,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨22,3822650616567,0,26778756336171,[(135, -7522773104480),(23, 50505050500)],[151,159,183,191,223,255,447,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨23,3812549606466,0,26718150275565,[(151, 60606060606),(143, -9027327725376),(31, 60606060600)],[159,191,223,255,447,511]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨24,2307994985570,0,19958413495355,[(135, 50505050505),(39, 50505050500)],[167,175,183,191,255,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨25,2297893975469,0,19897807434749,[(167, 60606060606),(143, 60606060606),(47, 60606060600)],[175,191,255,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨26,3812549606466,0,30500396851728,[(167, -9027327725376),(151, 60606060606),(55, 60606060600)],[183,191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨27,3802448596365,0,30429689781021,[(183, 70707070707),(175, -10531882346272),(159, 70707070707),(63, 70707070700)],[191,255,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨28,20202020202,0,171717171717,[(159, 26546433103848),(95, 70707070700)],[223,255,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨29,10101010101,0,90909090909,[(223, 80808080808),(191, 30338780690112),(127, 80808080800)],[255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 191 (default : Site)) [⟨30,3792347586264,0,34131128276376,[(191, 2507529925821)],[447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨31,0,0,0,[(447, 34131128276376),(255, 90909090909)],[511]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,131,135,139,143,151,159,167,175,183,191,223,255,447]⟩
def initial : Sparse.Cells := [(31, 335, 3286769900314482),(30, 124, -2398715445263457),(29, 211, 1434043621125516),(28, 48, 229594629619347),(27, 124, -2709649156065261),(26, 22, -469589053995748),(25, 37, -471379986359570),(24, 8, -107078982752212),(23, 37, -769767145665979),(22, 8, -163121241099101),(21, 18, -211376552633384),(20, 5, -112238992620148),(19, 5, -63770012428244),(18, 2, -44372299876999),(17, 39, 145059038967558),(16, 11, 16365972665250),(15, 28, -615384838383213),(14, 6, -128018693189875),(13, 11, -155166875216330),(12, 3, -43713010727993),(11, 11, -233928968028174),(10, 3, -61888878299957),(9, 8, -112009420043892),(8, 2, -18640724155362),(7, 3, -68068712945157),(6, 1, -16923943262969),(5, 3, -43834222849205),(4, 1, -10865320738981),(3, 2, -44432905937599),(2, 1, -15429489652174),(1, 1, -16944145283171),(0, 1, -15439590662275)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,4,[]⟩,⟨7,0,[]⟩,⟨9,2,[]⟩,⟨11,0,[]⟩,⟨13,1,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨131,0,[]⟩,⟨135,0,[]⟩,⟨139,0,[]⟩,⟨143,0,[]⟩,⟨151,0,[]⟩,⟨159,0,[]⟩,⟨167,0,[]⟩,⟨175,0,[]⟩,⟨183,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R06055

namespace NOTTKernel.R06055
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06055

namespace NOTTKernel.R06055
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06055

namespace NOTTKernel.R06055
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06055

namespace NOTTKernel.R06055
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06055

namespace NOTTKernel.R06055
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R06055

namespace NOTTKernel.R06055
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,31,3,191],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06055
