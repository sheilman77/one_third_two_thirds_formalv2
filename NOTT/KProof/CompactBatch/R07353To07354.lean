module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R07353
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,3,7,11,2],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10011764636646,[],[[28398391878270000,7,0,1],[71318521510250000,2,4,5],[46624762293700000,4,4,5],[24277035712040000,7,5,6],[141991959391350000000,25,6,20,157],[16806623780000000,1,0],[16806623780000000,1,1],[16806623780000000,1,2],[16806623780000000,1,3],[16806623780000000,1,4],[16806623780000000,1,5],[16806623780000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨1,10,[]⟩,⟨2,0,[]⟩,⟨3,3,[]⟩,⟨5,5,[]⟩,⟨7,2,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨23,5,[3]⟩,⟨31,3,[2]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨63,2,[1]⟩,⟨66,0,[]⟩,⟨67,0,[]⟩,⟨71,0,[]⟩,⟨75,0,[]⟩,⟨79,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨107,0,[]⟩,⟨111,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,3,7,11,2],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07353

namespace NOTTKernel.R07354
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,3,7,11,3],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10006650708520,[],[[862875869821100000,0,0,1],[4166978775680000,7,0,1],[17144907842300000,4,4,5],[3663964682310000,7,5,6],[20834893878400000000,25,6,20,157],[9501012170000000,1,0],[9501012170000000,1,1],[9501012170000000,1,2],[9501012170000000,1,3],[9501012170000000,1,4],[9501012170000000,1,5],[9501012170000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨1,33,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,7,[]⟩,⟨7,2,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨23,1,[]⟩,⟨31,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨67,0,[]⟩,⟨71,0,[]⟩,⟨75,0,[]⟩,⟨79,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨107,0,[]⟩,⟨111,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,3,7,11,3],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07354
