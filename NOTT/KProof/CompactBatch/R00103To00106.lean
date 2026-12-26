module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R00103
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,0,3,19],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10016263326809,[],[[30655860417410000,7,2,3],[307454904914500000,4,3,4],[505647607541000000000,5,1,4],[25716119960730000000,1,5],[785315859969000000000,5,4,5],[27105544680000000,1,0],[27105544680000000,1,1],[27105544680000000,1,2],[27105544680000000,1,3],[27105544680000000,1,4]]⟩
def row : Evidence := ⟨key, packet, [⟨1,22,[]⟩,⟨2,5,[]⟩,⟨3,4,[]⟩,⟨5,23,[]⟩,⟨7,4,[]⟩,⟨8,5,[]⟩,⟨9,4,[]⟩,⟨10,0,[]⟩,⟨11,0,[]⟩,⟨13,4,[]⟩,⟨15,1,[]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨51,0,[]⟩,⟨55,0,[]⟩,⟨59,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,0,3,19],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00103

namespace NOTTKernel.R00104
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,0,3,23],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10012146444982,[],[[230127503271400000,0,3,4],[82672844992000000,4,1,2],[24590294204640000,7,2,3],[229066550578900000,4,3,4],[14051969222960000000,1,5],[719129076314000000000,5,4,5],[20244074970000000,1,0],[20244074970000000,1,1],[20244074970000000,1,2],[20244074970000000,1,3],[20244074970000000,1,4]]⟩
def row : Evidence := ⟨key, packet, [⟨1,22,[]⟩,⟨2,5,[]⟩,⟨3,4,[]⟩,⟨5,20,[]⟩,⟨7,4,[]⟩,⟨8,5,[]⟩,⟨9,4,[]⟩,⟨10,0,[]⟩,⟨11,0,[]⟩,⟨13,4,[]⟩,⟨15,1,[]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨55,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,0,3,23],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00104

namespace NOTTKernel.R00105
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,0,3,27],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10070671553542,[],[[50000000000000000,7,2,3],[26727425632260000000,1,5],[2339036029031000000000,5,3,5],[117785922570000000,1,0],[117785922570000000,1,1],[117785922570000000,1,2],[117785922570000000,1,3],[117785922570000000,1,4]]⟩
def row : Evidence := ⟨key, packet, [⟨1,9,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,17,[]⟩,⟨7,0,[]⟩,⟨8,0,[]⟩,⟨9,0,[]⟩,⟨10,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨59,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,0,3,27],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00105

namespace NOTTKernel.R00106
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,0,3,31],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10063525883344,[],[[50000000000000000,7,2,3],[44899230082920000000,1,5],[520664638932000000000,5,3,5],[105876472240000000,1,0],[105876472240000000,1,1],[105876472240000000,1,2],[105876472240000000,1,3],[105876472240000000,1,4]]⟩
def row : Evidence := ⟨key, packet, [⟨1,30,[]⟩,⟨2,7,[]⟩,⟨3,6,[]⟩,⟨5,13,[]⟩,⟨7,4,[]⟩,⟨8,0,[]⟩,⟨9,0,[]⟩,⟨10,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨19,2,[]⟩,⟨23,1,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,0,3,31],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00106
