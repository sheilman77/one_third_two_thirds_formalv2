module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R03353
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,1,5,3,47],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10010045569338,[],[[241444120744100000,0,1,2],[172831942371500000,0,4,5],[108484468145800000,4,1,2],[96909378935600000,4,3,4],[197420238672700000,4,4,5],[10862797627920000000,1,6],[744253829845000000000,5,5,6],[14350813340000000,1,0],[14350813340000000,1,1],[14350813340000000,1,2],[14350813340000000,1,3],[14350813340000000,1,4],[14350813340000000,1,5]]⟩
def row : Evidence := ⟨key, packet, [⟨2,35,[]⟩,⟨3,16,[]⟩,⟨5,0,[]⟩,⟨7,4,[]⟩,⟨9,20,[]⟩,⟨11,10,[]⟩,⟨13,4,[]⟩,⟨15,2,[]⟩,⟨21,4,[]⟩,⟨23,2,[]⟩,⟨29,2,[]⟩,⟨31,1,[]⟩,⟨35,2,[]⟩,⟨39,0,[]⟩,⟨43,1,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨111,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,1,5,3,47],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R03353
