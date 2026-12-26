module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R10810
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,1,0,1,15],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10059591690650,[],[[50000000000000000,7,1,2],[38474969671620000000,1,4],[1164421370968000000000,5,2,4],[119183381300000000,1,0],[119183381300000000,1,1],[119183381300000000,1,2],[119183381300000000,1,3]]⟩
def row : Evidence := ⟨key, packet, [⟨1,6,[]⟩,⟨3,4,[]⟩,⟨4,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨9,2,[]⟩,⟨11,1,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,1,0,1,15],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10810
