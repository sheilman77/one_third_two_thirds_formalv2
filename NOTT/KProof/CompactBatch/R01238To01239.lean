module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R01238
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,1,7,11,31],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10002689372861,[],[[145173875406700000,0,1,2],[693458835586600000,0,2,3],[120950001902200000,0,5,6],[20208643552250000000,25,6,20,157],[3841961230000000,1,0],[3841961230000000,1,1],[3841961230000000,1,2],[3841961230000000,1,3],[3841961230000000,1,4],[3841961230000000,1,5],[3841961230000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨1,40,[]⟩,⟨2,31,[]⟩,⟨3,15,[]⟩,⟨5,18,[]⟩,⟨7,10,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨23,4,[]⟩,⟨31,1,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,1,7,11,31],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01238

namespace NOTTKernel.R01239
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,1,7,11,43],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10026251857646,[],[[43387608597810000,7,2,3],[66123914021900000,4,4,5],[1907975568114000000000,5,3,5],[154601221594300000000,25,6,20,157],[37502653780000000,1,0],[37502653780000000,1,1],[37502653780000000,1,2],[37502653780000000,1,3],[37502653780000000,1,4],[37502653780000000,1,5],[37502653780000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨1,16,[]⟩,⟨2,11,[]⟩,⟨3,10,[]⟩,⟨5,32,[]⟩,⟨7,10,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,3,[]⟩,⟨15,2,[]⟩,⟨23,4,[]⟩,⟨31,1,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨107,0,[]⟩,⟨111,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,1,7,11,43],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01239
