module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R10970
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,1,1,3,15,15,47],0)
def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1221656618731910907663947,[],[[6073558845850000000000000000,7,4,5],[500000000000000000,24,6,1214711769170000,8602688867880647],[9921213659872725234210000000,1,0],[9921213659872725234210000000,1,1],[9921213659872725234210000000,1,2],[9921213659872725234210000000,1,3],[9921213659872725234210000000,1,4],[9921213659872725234210000000,1,5],[9921213659872725234210000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨0,0,[]⟩,⟨1,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨31,1,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨111,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,1,1,3,15,15,47],0) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10970

namespace NOTTKernel.R10971
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,1,1,3,15,15,63],0)
def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1219232478531150075919973,[],[[6073558845850000000000000000,7,4,5],[177155588935408573725639000000000,5,5,6],[354158333333300000,24,6,1214711769170000,8602688867880647],[6458156230214394171390000000,1,0],[6458156230214394171390000000,1,1],[6458156230214394171390000000,1,2],[6458156230214394171390000000,1,3],[6458156230214394171390000000,1,4],[6458156230214394171390000000,1,5],[6458156230214394171390000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨0,0,[]⟩,⟨1,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨31,1,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,1,1,3,15,15,63],0) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10971
