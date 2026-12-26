module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R07449
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,5,3,13,5],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10007322887846,[],[[458427551378000000,0,1,2],[187382369087500000,4,1,2],[7644891855200000,4,4,5],[15916281859190000,7,5,6],[93691184543750000000,25,6,20,157],[10461268350000000,1,0],[10461268350000000,1,1],[10461268350000000,1,2],[10461268350000000,1,3],[10461268350000000,1,4],[10461268350000000,1,5],[10461268350000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨1,13,[]⟩,⟨2,67,[1,27,29,31,32,35,46,49,57,59,60,62,63,64]⟩,⟨3,15,[14]⟩,⟨5,0,[]⟩,⟨7,2,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨19,6,[4,5]⟩,⟨23,3,[]⟩,⟨31,0,[]⟩,⟨45,0,[]⟩,⟨47,2,[]⟩,⟨63,2,[1]⟩,⟨69,0,[]⟩,⟨71,0,[]⟩,⟨77,0,[]⟩,⟨79,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨109,0,[]⟩,⟨111,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,5,3,13,5],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07449
