module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R11031
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,1,3,3,7,7,39],0)
def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1222609447648670614051908,[],[[4588380508885909808385400000,7,4,5],[10529693453849783884536000000000,5,5,6],[148517833696409019161460000,12,3,5],[491331529239200000,24,6,1214711769170000,8602688867880647],[11282397826672305788440000000,1,0],[11282397826672305788440000000,1,1],[11282397826672305788440000000,1,2],[11282397826672305788440000000,1,3],[11282397826672305788440000000,1,4],[11282397826672305788440000000,1,5],[11282397826672305788440000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨0,5,[]⟩,⟨1,4,[]⟩,⟨3,6,[]⟩,⟨7,6,[]⟩,⟨11,3,[]⟩,⟨15,2,[]⟩,⟨23,4,[]⟩,⟨31,1,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,1,3,3,7,7,39],0) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R11031
