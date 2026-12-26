module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R07471
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,5,3,19],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10009294855456,[],[[70107417625700000,0,1,2],[633458247049000000,0,3,4],[101293126712900000,4,1,2],[93848081899500000,4,3,4],[10144804097050000000,1,5],[15491425760000000,1,0],[15491425760000000,1,1],[15491425760000000,1,2],[15491425760000000,1,3],[15491425760000000,1,4]]⟩
def row : Evidence := ⟨key, packet, [⟨1,17,[]⟩,⟨2,27,[]⟩,⟨3,10,[]⟩,⟨5,6,[]⟩,⟨7,4,[]⟩,⟨13,2,[]⟩,⟨15,1,[]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨51,0,[]⟩,⟨55,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,5,3,19],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07471

namespace NOTTKernel.R07472
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,5,3,23],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10009705338017,[],[[110254930898700000,0,1,2],[793285380810800000,0,3,4],[48229844145300000,4,1,2],[4839159977890000000,1,5],[16175563360000000,1,0],[16175563360000000,1,1],[16175563360000000,1,2],[16175563360000000,1,3],[16175563360000000,1,4]]⟩
def row : Evidence := ⟨key, packet, [⟨1,31,[]⟩,⟨2,28,[27]⟩,⟨3,14,[13]⟩,⟨5,8,[]⟩,⟨7,6,[]⟩,⟨13,4,[]⟩,⟨15,3,[]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨55,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,5,3,23],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07472
