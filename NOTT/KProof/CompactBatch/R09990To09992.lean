module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R09990
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,5,15,13],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10008278811928,[],[[519076044640500000,4,1,2],[1980745642323000000000,5,2,3],[20554830995270000000,1,4],[7757704157210000000,1,5],[13798019880000000,1,0],[13798019880000000,1,1],[13798019880000000,1,2],[13798019880000000,1,3]]⟩
def row : Evidence := ⟨key, packet, [⟨3,14,[1,9,13]⟩,⟨5,2,[]⟩,⟨7,1,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨45,0,[]⟩,⟨47,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,5,15,13],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09990

namespace NOTTKernel.R09991
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,5,15,15],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10004012150422,[],[[907366865796700000,0,1,2],[8335770090290000000,1,4],[940917164780000000,1,5],[6686917370000000,1,0],[6686917370000000,1,1],[6686917370000000,1,2],[6686917370000000,1,3]]⟩
def row : Evidence := ⟨key, packet, [⟨3,9,[8]⟩,⟨5,0,[]⟩,⟨7,1,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,5,15,15],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09991

namespace NOTTKernel.R09992
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,5,15,31],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10003670332588,[],[[924127465857400000,0,1,2],[7593370635240000000,1,5],[6117220980000000,1,0],[6117220980000000,1,1],[6117220980000000,1,2],[6117220980000000,1,3],[6117220980000000,1,4]]⟩
def row : Evidence := ⟨key, packet, [⟨3,6,[]⟩,⟨5,0,[]⟩,⟨7,1,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,5,15,31],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09992
