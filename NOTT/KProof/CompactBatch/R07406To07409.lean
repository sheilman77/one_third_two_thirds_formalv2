module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R07406
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,3,15,5,37],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10077051352567,[],[[50000000000000000,7,4,5],[2500000000000000000000,5,5,6],[125000000000000000000,25,6,20,157],[110073360810000000,1,0],[110073360810000000,1,1],[110073360810000000,1,2],[110073360810000000,1,3],[110073360810000000,1,4],[110073360810000000,1,5],[110073360810000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨101,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,3,15,5,37],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07406

namespace NOTTKernel.R07407
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,3,15,5,39],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10075249046509,[],[[50000000000000000,7,4,5],[2500000000000000000000,5,5,6],[125000000000000000000,25,6,20,157],[107498637870000000,1,0],[107498637870000000,1,1],[107498637870000000,1,2],[107498637870000000,1,3],[107498637870000000,1,4],[107498637870000000,1,5],[107498637870000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,3,15,5,39],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07407

namespace NOTTKernel.R07408
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,3,15,5,47],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10069359875326,[],[[50000000000000000,7,4,5],[612491554054000000000,5,5,6],[219375422297300000000,25,6,20,157],[99085536180000000,1,0],[99085536180000000,1,1],[99085536180000000,1,2],[99085536180000000,1,3],[99085536180000000,1,4],[99085536180000000,1,5],[99085536180000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨1,3,[]⟩,⟨2,3,[]⟩,⟨3,2,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨11,3,[]⟩,⟨15,2,[]⟩,⟨31,1,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨111,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,3,15,5,47],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07408

namespace NOTTKernel.R07409
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,3,15,5,63],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10056582686293,[],[[50000000000000000,7,4,5],[1612445478723000000000,5,5,6],[169377726063850000000,25,6,20,157],[80832408990000000,1,0],[80832408990000000,1,1],[80832408990000000,1,2],[80832408990000000,1,3],[80832408990000000,1,4],[80832408990000000,1,5],[80832408990000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨1,3,[]⟩,⟨2,3,[]⟩,⟨3,2,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨11,1,[]⟩,⟨15,0,[]⟩,⟨31,1,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,3,15,5,63],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07409
