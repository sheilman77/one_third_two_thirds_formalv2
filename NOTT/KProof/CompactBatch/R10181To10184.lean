module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R10181
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,7,7,7,39],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10040428391906,[],[[30611045348790000,7,3,4],[34694477325610000,7,4,5],[17404993508380000000,1,6],[1734723866280000000000,5,5,6],[57754845580000000,1,0],[57754845580000000,1,1],[57754845580000000,1,2],[57754845580000000,1,3],[57754845580000000,1,4],[57754845580000000,1,5]]⟩
def row : Evidence := ⟨key, packet, [⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,7,7,7,39],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10181

namespace NOTTKernel.R10182
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,7,7,7,47],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10029485196090,[],[[31920682609810000,7,3,4],[34039658695090000,7,4,5],[17061951056250000000,1,6],[1701982934755000000000,5,5,6],[42121708700000000,1,0],[42121708700000000,1,1],[42121708700000000,1,2],[42121708700000000,1,3],[42121708700000000,1,4],[42121708700000000,1,5]]⟩
def row : Evidence := ⟨key, packet, [⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨111,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,7,7,7,47],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10182

namespace NOTTKernel.R10183
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,7,7,7,55],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10031969791421,[],[[32197044504170000,7,3,4],[33901477747920000,7,4,5],[16996410004560000000,1,6],[1695073887396000000000,5,5,6],[45671130600000000,1,0],[45671130600000000,1,1],[45671130600000000,1,2],[45671130600000000,1,3],[45671130600000000,1,4],[45671130600000000,1,5]]⟩
def row : Evidence := ⟨key, packet, [⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨119,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,7,7,7,55],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10183

namespace NOTTKernel.R10184
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,7,7,7,63],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10027169986416,[],[[30040763687060000,7,3,4],[34979618156470000,7,4,5],[17528623344540000000,1,6],[1748980907823000000000,5,5,6],[38814266310000000,1,0],[38814266310000000,1,1],[38814266310000000,1,2],[38814266310000000,1,3],[38814266310000000,1,4],[38814266310000000,1,5]]⟩
def row : Evidence := ⟨key, packet, [⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,7,7,7,63],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10184
