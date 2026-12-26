import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07799
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,31,47,175],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10050105193894,[],[[250000000000000000,2,6,7],[250000000000000000000,26,8,20,177],[55672437660000000,1,0],[55672437660000000,1,1],[55672437660000000,1,2],[55672437660000000,1,3],[55672437660000000,1,4],[55672437660000000,1,5],[55672437660000000,1,6],[55672437660000000,1,7],[55672437660000000,1,8]]⟩
def wire : List Int := (([9,1,-41245419043216,19,0,0,0,5050105193894,0,0,1,1,1,5044537950128,0,1,0,5567243766,2,1,1,5044537950128,0,1,0,5567243766,3,2,1,5038970706362,0,2,2,11134487532,1,11134487532,5,2,1,5038970706362,0,1,1,11134487532,7,3,1,5033403462596] ++ [0,2,5,16701731298,3,16701731298,15,4,1,5027836218830,0,1,7,22268975064,23,4,1,5027836218830,0,1,7,22268975064,31,5,1,5022268975064,0,2,23,27836218830,15,27836218830,47,5,1,5022268975064,0,1,15,27836218830,63,6,1,5016701731298,0,2,47,33403462596]) ++ ([31,33403462596,95,6,1,16701731298,0,1,31,30033403462596,127,7,1,11134487532,0,2,95,38970706362,63,35038970706362,175,6,1,10016701731298,0,1,47,-29966596537404,191,7,1,10011134487532,0,2,175,38970706362,63,-34961029293638,255,8,1,5005567243766,0,2,191,40044537950128,127,-39955462049872] ++ [431,7,1,5011134487532,0,1,175,35038970706362,447,8,1,5005567243766,0,2,431,44537950128,191,40044537950128,511,9,1,0,0,2,447,45050105193894,255,45050105193894]))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,95,127,175,191,255,431,447,511],19,511,-41245419043216,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,5050105193894,0,35250525969470,[],[0,1,2,3,5,7,15,23,31,47,63,95,127,175,191,255,431,447,511]⟩] [⟨1,5044537950128,0,35244958725704,[(0, 5567243766)],[1,3,5,7,15,23,31,47,63,95,127,175,191,255,431,447,511]⟩]) (HAppend.hAppend [⟨2,5044537950128,0,35244958725704,[(0, 5567243766)],[2,3,7,15,23,31,47,63,95,127,175,191,255,431,447,511]⟩] [⟨3,5038970706362,0,35233824238172,[(2, 11134487532),(1, 11134487532)],[3,7,15,23,31,47,63,95,127,175,191,255,431,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,5038970706362,0,35233824238172,[(1, 11134487532)],[5,7,15,23,31,47,63,95,127,175,191,255,431,447,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,5033403462596,0,35217122506874,[(5, 16701731298),(3, 16701731298)],[7,15,23,31,47,63,95,127,175,191,255,431,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,5027836218830,0,35194853531810,[(7, 22268975064)],[15,31,47,63,95,127,175,191,255,431,447,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨7,5027836218830,0,35194853531810,[(7, 22268975064)],[23,31,63,95,127,191,255,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨8,5022268975064,0,35167017312980,[(23, 27836218830),(15, 27836218830)],[31,63,95,127,191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨9,5022268975064,0,40167017312980,[(15, 27836218830)],[47,63,127,175,191,255,431,447,511]⟩] (List.replicate 15 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨10,5016701731298,0,40133613850384,[(47, 33403462596),(31, 33403462596)],[63,127,191,255,447,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨11,16701731298,0,5133613850384,[(31, 30033403462596)],[95,127,255,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,11134487532,0,5094643144022,[(95, 38970706362),(63, 35038970706362)],[127,255,511]⟩] (List.replicate 47 (default : Site))) (HAppend.hAppend [⟨13,10016701731298,0,80133613850384,[(47, -29966596537404)],[175,191,255,431,447,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,10011134487532,0,85094643144022,[(175, 38970706362),(63, -34961029293638)],[191,255,447,511]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨15,5005567243766,0,45050105193894,[(191, 40044537950128),(127, -39955462049872)],[255,511]⟩] (List.replicate 175 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨16,5011134487532,0,45094643144022,[(175, 35038970706362)],[431,447,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨17,5005567243766,0,45050105193894,[(431, 44537950128),(191, 40044537950128)],[447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨18,0,0,0,[(447, 45050105193894),(255, 45050105193894)],[511]⟩]))))))).toArray,[1,2,3,5,7,15,23,31,47,63,95,127,175,191,255,431,447]⟩
def initial : Sparse.Cells := [(18, 42, 228214490902668),(17, 15, -525674974014600),(16, 3, -108268608653304),(15, 27, -1138214953226280),(14, 12, -898074434613216),(13, 3, -213385520772390),(12, 15, -121343043266520),(11, 6, -66771041544780),(10, 9, -370156562317170),(9, 3, -123485731160178),(8, 6, -246971462320356),(7, 3, -123569239816668),(6, 3, -123569239816668),(5, 3, -123636046741860),(4, 1, -41228717311918),(3, 2, -82457434623836),(2, 1, -41239851799450),(1, 1, -41239851799450),(0, 1, -41245419043216)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,10,[]⟩,⟨2,9,[]⟩,⟨3,8,[]⟩,⟨5,8,[]⟩,⟨7,7,[]⟩,⟨15,5,[]⟩,⟨23,7,[]⟩,⟨31,6,[]⟩,⟨47,0,[]⟩,⟨63,2,[]⟩,⟨95,4,[]⟩,⟨127,1,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩,⟨431,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R07799

namespace NOTTKernel.R07799
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07799

namespace NOTTKernel.R07799
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07799

namespace NOTTKernel.R07799
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07799

namespace NOTTKernel.R07799
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07799

namespace NOTTKernel.R07799
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R07799

namespace NOTTKernel.R07799
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,31,47,175],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07799
