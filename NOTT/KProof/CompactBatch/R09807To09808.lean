module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R09807
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,5,3,7,19],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10005072014046,[],[[365060461707600000,0,1,2],[590967387321400000,0,3,4],[4404460831460000000,1,6],[7245734350000000,1,0],[7245734350000000,1,1],[7245734350000000,1,2],[7245734350000000,1,3],[7245734350000000,1,4],[7245734350000000,1,5]]⟩
def row : Evidence := ⟨key, packet, [⟨3,27,[21]⟩,⟨5,16,[]⟩,⟨7,13,[]⟩,⟨13,11,[1,6]⟩,⟨15,6,[1]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨39,4,[]⟩,⟨47,1,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨83,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨119,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,5,3,7,19],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09807

namespace NOTTKernel.R09808
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,5,3,7,23],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10005376019474,[],[[135396852844500000,0,1,2],[750475531730900000,0,3,4],[28531903856150000,2,1,2],[5714060799050000000,1,6],[7680027820000000,1,0],[7680027820000000,1,1],[7680027820000000,1,2],[7680027820000000,1,3],[7680027820000000,1,4],[7680027820000000,1,5]]⟩
def row : Evidence := ⟨key, packet, [⟨3,27,[21]⟩,⟨5,18,[]⟩,⟨7,13,[]⟩,⟨13,11,[1,6]⟩,⟨15,9,[1,2]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨39,4,[]⟩,⟨47,1,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨119,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,5,3,7,23],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09808
