module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R00191
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,1,2,23],0)
def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1220031583162955034287378,[],[[7464488907663235283337800000,4,3,4],[2743199673529858349140000000000,5,1,4],[532710995508367647166622000,12,2,4],[497741686758000000,24,5,1214711769170000,7714446721778647],[8866356654925057145630000000,1,0],[8866356654925057145630000000,1,1],[8866356654925057145630000000,1,2],[8866356654925057145630000000,1,3],[8866356654925057145630000000,1,4],[8866356654925057145630000000,1,5]]⟩
def row : Evidence := ⟨key, packet, [⟨0,26,[]⟩,⟨1,30,[]⟩,⟨2,7,[]⟩,⟨3,6,[]⟩,⟨5,20,[]⟩,⟨7,4,[]⟩,⟨9,6,[]⟩,⟨11,2,[]⟩,⟨13,4,[]⟩,⟨15,1,[]⟩,⟨18,0,[]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨55,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,1,2,23],0) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00191

namespace NOTTKernel.R00192
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,1,2,27],0)
def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1221738752106514371912782,[],[[577455287190027465972782000,12,2,4],[524615384615400000,24,5,1214711769170000,7714446721778647],[11711638227523953187970000000,1,0],[11711638227523953187970000000,1,1],[11711638227523953187970000000,1,2],[11711638227523953187970000000,1,3],[11711638227523953187970000000,1,4],[11711638227523953187970000000,1,5]]⟩
def row : Evidence := ⟨key, packet, [⟨0,22,[]⟩,⟨1,20,[]⟩,⟨2,7,[]⟩,⟨3,6,[]⟩,⟨5,20,[]⟩,⟨7,4,[]⟩,⟨9,6,[]⟩,⟨11,2,[]⟩,⟨13,4,[]⟩,⟨15,1,[]⟩,⟨18,0,[]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨59,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,1,2,27],0) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00192

namespace NOTTKernel.R00193
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,1,2,31],0)
def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1220628863641420753798268,[],[[564982218218644199918066000,12,2,4],[534883720930200000,24,5,1214711769170000,7714446721778647],[9861824119034589663780000000,1,0],[9861824119034589663780000000,1,1],[9861824119034589663780000000,1,2],[9861824119034589663780000000,1,3],[9861824119034589663780000000,1,4],[9861824119034589663780000000,1,5]]⟩
def row : Evidence := ⟨key, packet, [⟨0,14,[]⟩,⟨1,14,[]⟩,⟨2,5,[]⟩,⟨3,4,[]⟩,⟨5,16,[]⟩,⟨7,4,[]⟩,⟨9,4,[]⟩,⟨11,2,[]⟩,⟨13,4,[]⟩,⟨15,1,[]⟩,⟨18,0,[]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,1,2,31],0) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00193
