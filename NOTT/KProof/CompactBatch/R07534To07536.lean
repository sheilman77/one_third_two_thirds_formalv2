module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R07534
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,5,15,13],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10003034987914,[],[[305402049808900000,0,0,1],[644983810891700000,0,1,2],[3805238462670000000,1,4],[1166292093650000000,1,5],[5058313190000000,1,0],[5058313190000000,1,1],[5058313190000000,1,2],[5058313190000000,1,3]]⟩
def row : Evidence := ⟨key, packet, [⟨1,8,[]⟩,⟨2,5,[]⟩,⟨3,8,[]⟩,⟨5,0,[]⟩,⟨7,1,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨45,0,[]⟩,⟨47,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,5,15,13],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07534

namespace NOTTKernel.R07535
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,5,15,15],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10002083792728,[],[[301688282647600000,0,0,1],[653714221824700000,0,1,2],[3690861181080000000,1,4],[775834347450000000,1,5],[3472987880000000,1,0],[3472987880000000,1,1],[3472987880000000,1,2],[3472987880000000,1,3]]⟩
def row : Evidence := ⟨key, packet, [⟨1,8,[]⟩,⟨2,14,[]⟩,⟨3,8,[]⟩,⟨5,0,[]⟩,⟨7,1,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,5,15,15],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07535

namespace NOTTKernel.R07536
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,5,15,31],1)
def packet : Insertion.Rows.Replay.Packet := ⟨12000000000,120022899923424,[1,1,1,2,1,3,1,4,4,4],[[2938953857140800000,0,0,1],[5802244889329200000,0,1,2],[33866553253920000000,1,5],[730129346595300000000,11,1],[38166539040000000,1,0],[38166539040000000,1,1],[38166539040000000,1,2],[38166539040000000,1,3],[38166539040000000,1,4],[1,33,1,1,730129346595300000000],[1,34,1,1,28475044517216700000000],[1,33,3,1,730129346595300000000],[1,34,3,0,365064673297650000000],[1,33,5,1,730129346595300000000],[1,34,5,0,730129346595300000000],[1,33,7,1,1460258693190600000000],[1,34,7,0,486752897730200000000],[1,33,13,1,730129346595300000000],[1,34,13,0,730129346595300000000],[1,33,15,1,2190388039785900000000],[1,34,15,0,547597009946475000000],[1,33,31,1,2190388039785900000000],[1,34,31,0,547597009946475000000],[1,33,63,1,2190388039785900000000],[1,34,63,0,547597009946475000000]]⟩
def row : Evidence := ⟨key, packet, [⟨1,16,[]⟩,⟨2,7,[]⟩,⟨3,6,[]⟩,⟨5,0,[]⟩,⟨7,1,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,5,15,31],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07536
