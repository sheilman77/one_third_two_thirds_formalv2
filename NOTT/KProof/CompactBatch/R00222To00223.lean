module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R00222
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,1,5,29],0)
def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1220097179967906991230380,[],[[48192011155030795400820800000,4,1,2],[603263816337600000,24,5,1214711769170000,7714446721778647],[8975684663178318717300000000,1,0],[8975684663178318717300000000,1,1],[8975684663178318717300000000,1,2],[8975684663178318717300000000,1,3],[8975684663178318717300000000,1,4],[8975684663178318717300000000,1,5]]⟩
def row : Evidence := ⟨key, packet, [⟨0,6,[]⟩,⟨1,4,[]⟩,⟨2,10,[]⟩,⟨3,2,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨9,2,[]⟩,⟨11,1,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨29,0,[]⟩,⟨31,0,[]⟩,⟨61,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,1,5,29],0) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00222

namespace NOTTKernel.R00223
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,1,5,31],0)
def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1219118577165761635888976,[],[[56165582249473639763886100000,4,1,2],[537622144816700000,24,5,1214711769170000,7714446721778647],[7344679992936059814960000000,1,0],[7344679992936059814960000000,1,1],[7344679992936059814960000000,1,2],[7344679992936059814960000000,1,3],[7344679992936059814960000000,1,4],[7344679992936059814960000000,1,5]]⟩
def row : Evidence := ⟨key, packet, [⟨0,17,[]⟩,⟨1,6,[]⟩,⟨2,15,[]⟩,⟨3,6,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨9,2,[]⟩,⟨11,1,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨29,0,[]⟩,⟨31,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,1,5,31],0) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00223
