module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R07456
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,5,3,13,45],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10003993257631,[],[[382834691204700000,0,1,2],[293339100135800000,0,3,4],[279875398188800000,0,4,5],[21975405235300000000,25,6,20,157],[5704653760000000,1,0],[5704653760000000,1,1],[5704653760000000,1,2],[5704653760000000,1,3],[5704653760000000,1,4],[5704653760000000,1,5],[5704653760000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨1,20,[]⟩,⟨2,33,[]⟩,⟨3,11,[]⟩,⟨5,6,[]⟩,⟨7,6,[]⟩,⟨13,3,[]⟩,⟨15,2,[]⟩,⟨19,1,[]⟩,⟨23,0,[]⟩,⟨31,1,[]⟩,⟨45,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨109,0,[]⟩,⟨111,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,5,3,13,45],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07456

namespace NOTTKernel.R07457
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,5,3,13,47],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10003673061771,[],[[390359995623200000,0,1,2],[290395948290700000,0,3,4],[277390461601000000,0,4,5],[20926797242600000000,25,6,20,157],[5247231100000000,1,0],[5247231100000000,1,1],[5247231100000000,1,2],[5247231100000000,1,3],[5247231100000000,1,4],[5247231100000000,1,5],[5247231100000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨1,20,[]⟩,⟨2,35,[]⟩,⟨3,11,[]⟩,⟨5,6,[]⟩,⟨7,6,[]⟩,⟨13,3,[]⟩,⟨15,2,[]⟩,⟨19,1,[]⟩,⟨23,0,[]⟩,⟨31,1,[]⟩,⟨45,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨111,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,5,3,13,47],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07457
