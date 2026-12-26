import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10452
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,63,15,159],7)
def packet : Insertion.Rows.Replay.Packet := ⟨113256000000000,1142855999999989704,[1,1,1,2,1,3,3,3,6,3,9,9,3,9,6,24,33,9,33,66],[[4456418551607777040000,7,6,7],[222820927580445480000000000,5,7,8],[421811695241838000000000,9,0,1],[1114104637902227400000000,32,8,200,1849,9245,3],[11439999999988560000000,1,0],[11439999999988560000000,1,1],[11439999999988560000000,1,2],[11439999999988560000000,1,3],[11439999999988560000000,1,4],[11439999999988560000000,1,5],[11439999999988560000000,1,6],[11439999999988560000000,1,7],[11439999999988560000000,1,8],[1,34,0,0,42181169524183800000000000],[1,34,2,1,241276289678331336000000000]]⟩
def wire : List Int := (([9,7,-16636374709925,20,0,0,0,2058318566613,372440926080,0,1,1,0,2048217556512,0,1,0,10101010101,2,1,0,2048217556512,-2130362097181,1,0,10101010101,3,2,1,2038116546411,0,2,2,20202020202,1,20202020202,5,2,1,2038116546411,0,1,1,20202020202,7,3,1,2028015536310] ++ [0,2,5,30303030303,3,30303030303,15,4,1,4963323252287,0,1,7,-11741230863908,23,4,1,2017914526209,0,1,7,40404040404,31,5,1,4953222242186,0,2,23,-14676538579885,15,50505050505,47,5,1,4953222242186,0,1,15,50505050505,63,6,1,4943121232085,0,2,47,60606060606]) ++ ([31,60606060606,127,7,1,20202020203,0,1,63,34460434483174,143,5,1,4953222242185,0,1,15,50505050510,159,6,1,4943121232084,0,2,143,60606060606,31,60606060612,175,6,1,4943121232084,0,2,143,60606060606,47,60606060612,191,7,1,4933020221983,0,3,175,70707070707,159,70707070707] ++ [63,70707070714,255,8,1,10101010101,0,2,191,39383353695056,127,80808080816,415,7,1,4933020221983,0,1,159,70707070707,447,8,1,4922919211882,0,2,415,80808080808,191,80808080808,511,9,1,0,0,2,447,44306272906938,255,90909090909]))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,127,143,159,175,191,255,415,447,511],20,511,-16636374709925,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2058318566613,372440926080,20117229236630,[],[0,1,2,3,5,7,15,23,31,47,63,127,143,159,175,191,255,415,447,511]⟩] [⟨1,2048217556512,0,20107128226529,[(0, 10101010101)],[1,3,5,7,15,23,31,47,63,127,143,159,175,191,255,415,447,511]⟩]) (HAppend.hAppend [⟨2,2048217556512,-2130362097181,20107128226529,[(0, 10101010101)],[2,3,7,15,23,31,47,63,127,143,159,175,191,255,415,447,511]⟩] [⟨3,2038116546411,0,20086926206327,[(2, 20202020202),(1, 20202020202)],[3,7,15,23,31,47,63,127,143,159,175,191,255,415,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2038116546411,0,20086926206327,[(1, 20202020202)],[5,7,15,23,31,47,63,127,143,159,175,191,255,415,447,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,2028015536310,0,20056623176024,[(5, 30303030303),(3, 30303030303)],[7,15,23,31,47,63,127,143,159,175,191,255,415,447,511]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,4963323252287,0,34743262766010,[(7, -11741230863908)],[15,31,47,63,127,143,159,175,191,255,415,447,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨7,2017914526209,0,20016219135620,[(7, 40404040404)],[23,31,63,127,159,191,255,415,447,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨8,4953222242186,0,34692757715505,[(23, -14676538579885),(15, 50505050505)],[31,63,127,159,191,255,415,447,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨9,4953222242186,0,34692757715505,[(15, 50505050505)],[47,63,127,175,191,255,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨10,4943121232085,0,34632151654899,[(47, 60606060606),(31, 60606060606)],[63,127,191,255,447,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨11,20202020203,0,171717171725,[(63, 34460434483174)],[127,255,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,4953222242185,0,39605575917278,[(15, 50505050510)],[143,159,175,191,255,415,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨13,4943121232084,0,39544969856672,[(143, 60606060606),(31, 60606060612)],[159,191,255,415,447,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨14,4943121232084,0,39544969856672,[(143, 60606060606),(47, 60606060612)],[175,191,255,447,511]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,4933020221983,0,39474262785965,[(175, 70707070707),(159, 70707070707),(63, 70707070714)],[191,255,447,511]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨16,10101010101,0,90909090909,[(191, 39383353695056),(127, 80808080816)],[255,511]⟩] (List.replicate 159 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,4933020221983,0,44387080987746,[(159, 70707070707)],[415,447,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨18,4922919211882,0,44306272906938,[(415, 80808080808),(191, 80808080808)],[447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨19,0,0,0,[(447, 44306272906938),(255, 90909090909)],[511]⟩]))))))).toArray,[3,5,7,15,23,31,47,63,127,143,159,175,191,255,415,447]⟩
def initial : Sparse.Cells := [(19, 66, 813269655774453),(18, 33, -952302995804337),(17, 9, -262052858160864),(16, 33, 300465645649839),(15, 24, -692916804310137),(14, 6, -169235330412663),(13, 9, -262689221797227),(12, 3, -84799483388151),(11, 9, 47454688551288),(10, 9, -262689221797278),(9, 3, -84799483388166),(8, 6, -178435192954566),(7, 3, -49606093826745),(6, 3, -84950998539681),(5, 3, -49727305947957),(4, 1, -16606071679622),(3, 2, -33212143359244),(2, 1, -18756635797005),(1, 1, -16626273699824),(0, 1, -16263933783845)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨127,0,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩,⟨415,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10452

namespace NOTTKernel.R10452
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10452

namespace NOTTKernel.R10452
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10452

namespace NOTTKernel.R10452
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10452

namespace NOTTKernel.R10452
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10452

namespace NOTTKernel.R10452
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10452

namespace NOTTKernel.R10452
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,63,15,159],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10452
