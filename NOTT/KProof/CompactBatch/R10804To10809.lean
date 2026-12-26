module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R10804
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,1,0,1,4],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10080344998570,[],[[50000000000000000,7,1,2],[25160689997140000000,1,4],[2500000000000000000000,5,2,4],[160689997140000000,1,0],[160689997140000000,1,1],[160689997140000000,1,2],[160689997140000000,1,3]]⟩
def row : Evidence := ⟨key, packet, [⟨1,0,[]⟩,⟨3,9,[1,2,3,4,5]⟩,⟨4,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨20,0,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨29,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,1,0,1,4],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10804

namespace NOTTKernel.R10805
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,1,0,1,5],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10074765087855,[],[[50000000000000000,7,1,2],[25149530175710000000,1,4],[2500000000000000000000,5,2,4],[149530175710000000,1,0],[149530175710000000,1,1],[149530175710000000,1,2],[149530175710000000,1,3]]⟩
def row : Evidence := ⟨key, packet, [⟨1,0,[]⟩,⟨3,10,[1,2,3,4,5,6]⟩,⟨4,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨29,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,1,0,1,5],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10805

namespace NOTTKernel.R10806
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,1,0,1,7],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10053173259440,[],[[50000000000000000,7,1,2],[25106346518880000000,1,4],[2500000000000000000000,5,2,4],[106346518880000000,1,0],[106346518880000000,1,1],[106346518880000000,1,2],[106346518880000000,1,3]]⟩
def row : Evidence := ⟨key, packet, [⟨1,0,[]⟩,⟨3,13,[1,2,3,4,5,6,7,8,9]⟩,⟨4,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,1,0,1,7],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10806

namespace NOTTKernel.R10807
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,1,0,1,9],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10062365013185,[],[[31944252805500000,7,1,2],[353261080687800000,4,2,3],[16489549589230000000,1,4],[1636481956286000000000,5,3,4],[124730026370000000,1,0],[124730026370000000,1,1],[124730026370000000,1,2],[124730026370000000,1,3]]⟩
def row : Evidence := ⟨key, packet, [⟨1,0,[]⟩,⟨3,0,[]⟩,⟨4,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨25,0,[]⟩,⟨27,0,[]⟩,⟨29,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,1,0,1,9],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10807

namespace NOTTKernel.R10808
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,1,0,1,11],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10050852736689,[],[[32579450808400000,7,1,2],[349963920018700000,4,2,3],[16313784068240000000,1,4],[1621207859486000000000,5,3,4],[101705473380000000,1,0],[101705473380000000,1,1],[101705473380000000,1,2],[101705473380000000,1,3]]⟩
def row : Evidence := ⟨key, packet, [⟨1,0,[]⟩,⟨3,0,[]⟩,⟨4,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨27,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,1,0,1,11],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10808

namespace NOTTKernel.R10809
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,1,0,1,13],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10071417141430,[],[[50000000000000000,7,1,2],[25142834282860000000,1,4],[2500000000000000000000,5,2,4],[142834282860000000,1,0],[142834282860000000,1,1],[142834282860000000,1,2],[142834282860000000,1,3]]⟩
def row : Evidence := ⟨key, packet, [⟨1,0,[]⟩,⟨3,10,[1,2,3,4,5,6]⟩,⟨4,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨29,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,1,0,1,13],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10809
