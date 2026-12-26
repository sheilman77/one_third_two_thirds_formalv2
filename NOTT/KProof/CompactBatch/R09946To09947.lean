module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R09946
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,5,7,3,63],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10036340151106,[],[[25000000000000000,7,4,5],[25051914501580000000,1,6],[2500000000000000000000,5,5,6],[2500000000000000,28,3,5,3],[51914501580000000,1,0],[51914501580000000,1,1],[51914501580000000,1,2],[51914501580000000,1,3],[51914501580000000,1,4],[51914501580000000,1,5]]⟩
def row : Evidence := ⟨key, packet, [⟨3,0,[]⟩,⟨5,4,[]⟩,⟨7,0,[]⟩,⟨13,1,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,5,7,3,63],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09946

namespace NOTTKernel.R09947
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,5,7,5],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10002645672406,[],[[456405141655500000,0,1,2],[129991897069700000,0,3,4],[374191377364500000,0,4,5],[3945567845040000000,1,5],[4409454010000000,1,0],[4409454010000000,1,1],[4409454010000000,1,2],[4409454010000000,1,3],[4409454010000000,1,4]]⟩
def row : Evidence := ⟨key, packet, [⟨3,78,[1,2,15,16,18,20,21,23,30,31,34,35,40,41,44,46,47,49,56,57,60,62,63,68,69,70,73,75,76,77]⟩,⟨5,9,[5,8]⟩,⟨7,14,[7,8,10,12,13]⟩,⟨13,4,[3]⟩,⟨15,4,[2,3]⟩,⟨23,6,[1,2,5]⟩,⟨31,3,[1,2]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨45,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,5,7,5],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09947
