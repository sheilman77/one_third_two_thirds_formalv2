module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R00052
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,0,1,15],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10005664213429,[],[[400634991054800000,0,1,2],[46445682269000000,0,2,3],[21265080969030000,7,0,1],[17013425849290000,7,1,2],[12215937289810000000,1,4],[480881698634000000000,5,2,4],[11328426860000000,1,0],[11328426860000000,1,1],[11328426860000000,1,2],[11328426860000000,1,3]]⟩
def row : Evidence := ⟨key, packet, [⟨1,20,[]⟩,⟨2,8,[]⟩,⟨3,4,[]⟩,⟨4,0,[]⟩,⟨5,0,[]⟩,⟨6,0,[]⟩,⟨7,0,[]⟩,⟨9,4,[]⟩,⟨11,1,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,0,1,15],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00052
