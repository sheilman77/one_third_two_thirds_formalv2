module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R09920
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,5,3,15,31],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10002419742262,[],[[514202533637600000,0,1,2],[460775828153300000,0,3,4],[2505620595570000000,1,6],[3456774660000000,1,0],[3456774660000000,1,1],[3456774660000000,1,2],[3456774660000000,1,3],[3456774660000000,1,4],[3456774660000000,1,5]]⟩
def row : Evidence := ⟨key, packet, [⟨3,47,[1,25,41]⟩,⟨5,7,[]⟩,⟨7,8,[5]⟩,⟨13,3,[]⟩,⟨15,4,[]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,1,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,5,3,15,31],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09920

namespace NOTTKernel.R09921
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,5,3,15,47],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10001796147402,[],[[321457724127700000,0,1,2],[402828394866100000,0,3,4],[259270729798400000,0,4,5],[1646881045640000000,1,6],[2565924860000000,1,0],[2565924860000000,1,1],[2565924860000000,1,2],[2565924860000000,1,3],[2565924860000000,1,4],[2565924860000000,1,5]]⟩
def row : Evidence := ⟨key, packet, [⟨3,29,[22]⟩,⟨5,15,[]⟩,⟨7,10,[]⟩,⟨13,8,[]⟩,⟨15,4,[]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩,⟨31,1,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨111,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,5,3,15,47],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09921

namespace NOTTKernel.R09922
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,5,3,15,63],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10001658674577,[],[[492390331244400000,0,1,2],[486123545210400000,0,3,4],[2150981889630000000,1,6],[2369535110000000,1,0],[2369535110000000,1,1],[2369535110000000,1,2],[2369535110000000,1,3],[2369535110000000,1,4],[2369535110000000,1,5]]⟩
def row : Evidence := ⟨key, packet, [⟨3,40,[39]⟩,⟨5,8,[]⟩,⟨7,11,[]⟩,⟨13,3,[]⟩,⟨15,4,[]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,1,[]⟩,⟨63,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,5,3,15,63],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09922
