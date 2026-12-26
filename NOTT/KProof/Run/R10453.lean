import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10453
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,63,15,175],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10090909090909,[],[[516935490993800000,3,6,7,7],[730878353380000,7,6,7],[813071630698000000000,5,7,8],[19722428120130000000,32,8,200,1849,9245,3],[101010101010000000,1,0],[101010101010000000,1,1],[101010101010000000,1,2],[101010101010000000,1,3],[101010101010000000,1,4],[101010101010000000,1,5],[101010101010000000,1,6],[101010101010000000,1,7],[101010101010000000,1,8]]⟩
def wire : List Int := (([9,7,-34722590885721,20,0,0,0,4035394714934,0,0,1,1,0,4025293704833,0,1,0,10101010101,2,1,0,4025293704833,0,1,0,10101010101,3,2,1,4015192694732,0,2,2,20202020202,1,20202020202,5,2,1,4015192694732,0,1,1,20202020202,7,3,1,4005091684631] ++ [0,2,5,30303030303,3,30303030303,15,4,1,5306978293326,0,1,7,-5207546434780,23,4,1,3994990674530,0,1,7,40404040404,31,5,1,5296877283225,0,2,23,-6509433043475,15,50505050505,47,5,1,5296877283225,0,1,15,50505050505,63,6,1,5286776273124,0,2,47,60606060606]) ++ ([31,60606060606,127,7,1,16066536274,0,1,63,36894968157950,143,5,1,8432426760481,0,1,15,-15627242335775,159,6,1,8422325750380,0,2,143,60606060606,31,-18752690802930,175,6,1,8422325750380,0,2,143,60606060606,47,-18752690802930,191,7,1,8412224740279,0,3,175,70707070707,159,70707070707] ++ [63,-21878139270085,255,8,1,3141515003429,0,2,191,42165677894800,127,-25003587737240,431,7,1,5280810746951,0,1,175,21990605024003,447,8,1,5270709736850,0,2,431,80808080808,191,25132120027432,511,9,1,0,0,2,447,47436387631650,255,28273635030861]))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,127,143,159,175,191,255,431,447,511],20,511,-34722590885721,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,4035394714934,0,33817198569712,[],[0,1,2,3,5,7,15,23,31,47,63,127,143,159,175,191,255,431,447,511]⟩] [⟨1,4025293704833,0,33807097559611,[(0, 10101010101)],[1,3,5,7,15,23,31,47,63,127,143,159,175,191,255,431,447,511]⟩]) (HAppend.hAppend [⟨2,4025293704833,0,33807097559611,[(0, 10101010101)],[2,3,7,15,23,31,47,63,127,143,159,175,191,255,431,447,511]⟩] [⟨3,4015192694732,0,33786895539409,[(2, 20202020202),(1, 20202020202)],[3,7,15,23,31,47,63,127,143,159,175,191,255,431,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,4015192694732,0,33786895539409,[(1, 20202020202)],[5,7,15,23,31,47,63,127,143,159,175,191,255,431,447,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,4005091684631,0,33756592509106,[(5, 30303030303),(3, 30303030303)],[7,15,23,31,47,63,127,143,159,175,191,255,431,447,511]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,5306978293326,0,40276126562682,[(7, -5207546434780)],[15,31,47,63,127,143,159,175,191,255,431,447,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨7,3994990674530,0,33716188468702,[(7, 40404040404)],[23,31,63,127,159,191,255,447,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨8,5296877283225,0,40225621512177,[(23, -6509433043475),(15, 50505050505)],[31,63,127,159,191,255,447,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨9,5296877283225,0,40225621512177,[(15, 50505050505)],[47,63,127,175,191,255,431,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨10,5286776273124,0,40165015451571,[(47, 60606060606),(31, 60606060606)],[63,127,191,255,447,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨11,16066536274,0,3270047293621,[(63, 36894968157950)],[127,255,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,8432426760481,0,69568406797067,[(15, -15627242335775)],[143,159,175,191,255,431,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨13,8422325750380,0,70510019996368,[(143, 60606060606),(31, -18752690802930)],[159,191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨14,8422325750380,0,69507800736461,[(143, 60606060606),(47, -18752690802930)],[175,191,255,431,447,511]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,8412224740279,0,70439312925661,[(175, 70707070707),(159, 70707070707),(63, -21878139270085)],[191,255,447,511]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨16,3141515003429,0,28273635030861,[(191, 42165677894800),(127, -25003587737240)],[255,511]⟩] (List.replicate 175 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,5280810746951,0,47517195712458,[(175, 21990605024003)],[431,447,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨18,5270709736850,0,47436387631650,[(431, 80808080808),(191, 25132120027432)],[447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨19,0,0,0,[(447, 47436387631650),(255, 28273635030861)],[511]⟩]))))))).toArray,[3,5,7,15,23,31,47,63,127,143,159,175,191,255,431,447]⟩
def initial : Sparse.Cells := [(19, 63, 664328614192629),(18, 30, -1027727107098174),(17, 6, -210080023498134),(16, 33, -664065863677110),(15, 24, -1421302812743256),(14, 6, -342023653642152),(13, 9, -521674767535500),(12, 3, -166490320787010),(11, 9, -29707030773894),(10, 9, -361761744195444),(9, 3, -119457078628170),(8, 6, -242850120112728),(7, 3, -103864742354133),(6, 3, -119608593779685),(5, 3, -103985954475345),(4, 1, -34692287855418),(3, 2, -69384575710836),(2, 1, -34712489875620),(1, 1, -34712489875620),(0, 1, -34722590885721)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨127,1,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩,⟨431,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10453

namespace NOTTKernel.R10453
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10453

namespace NOTTKernel.R10453
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10453

namespace NOTTKernel.R10453
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10453

namespace NOTTKernel.R10453
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10453

namespace NOTTKernel.R10453
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10453

namespace NOTTKernel.R10453
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,63,15,175],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10453
