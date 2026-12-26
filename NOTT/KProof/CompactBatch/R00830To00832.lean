module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R00830
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,1,5,31,3],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10011999645672,[],[[493899071607700000,0,1,2],[24440549686200000,0,5,6],[160553459568700000,4,1,2],[16055345956870000,7,5,6],[80276729784350000000,25,6,20,157],[17142350960000000,1,0],[17142350960000000,1,1],[17142350960000000,1,2],[17142350960000000,1,3],[17142350960000000,1,4],[17142350960000000,1,5],[17142350960000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨1,23,[]⟩,⟨2,43,[]⟩,⟨3,16,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨9,8,[]⟩,⟨11,5,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨29,0,[]⟩,⟨31,0,[]⟩,⟨63,0,[]⟩,⟨67,6,[]⟩,⟨71,0,[]⟩,⟨75,1,[]⟩,⟨79,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,1,5,31,3],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00830

namespace NOTTKernel.R00831
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,1,5,31,5],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10059912575016,[],[[246314085910000000,4,1,2],[37684295704500000,7,5,6],[188421478522500000000,25,6,20,157],[85589392880000000,1,0],[85589392880000000,1,1],[85589392880000000,1,2],[85589392880000000,1,3],[85589392880000000,1,4],[85589392880000000,1,5],[85589392880000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨1,4,[]⟩,⟨2,10,[]⟩,⟨3,6,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨9,2,[]⟩,⟨11,1,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨29,0,[]⟩,⟨31,0,[]⟩,⟨63,0,[]⟩,⟨69,0,[]⟩,⟨71,0,[]⟩,⟨77,0,[]⟩,⟨79,0,[]⟩,⟨85,0,[]⟩,⟨87,0,[]⟩,⟨93,0,[]⟩,⟨95,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,1,5,31,5],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00831

namespace NOTTKernel.R00832
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,1,5,31,7],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10015137634567,[],[[498472959457500000,0,1,2],[171374351799900000,4,1,2],[15877833694260000,7,5,6],[1259601485730000,14],[79389168471300000000,25,6,20,157],[21625192240000000,1,0],[21625192240000000,1,1],[21625192240000000,1,2],[21625192240000000,1,3],[21625192240000000,1,4],[21625192240000000,1,5],[21625192240000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨1,12,[]⟩,⟨2,20,[]⟩,⟨3,8,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨9,2,[]⟩,⟨11,2,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨29,0,[]⟩,⟨31,0,[]⟩,⟨63,0,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,1,5,31,7],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00832
