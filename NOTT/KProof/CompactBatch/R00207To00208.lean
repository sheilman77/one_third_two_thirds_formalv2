module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R00207
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,1,3,27],0)
def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1220817541336489633564874,[],[[6073558845850000000000000000,7,2,3],[500000000000000000,24,5,1214711769170000,7714446721778647],[10176286944149389274790000000,1,0],[10176286944149389274790000000,1,1],[10176286944149389274790000000,1,2],[10176286944149389274790000000,1,3],[10176286944149389274790000000,1,4],[10176286944149389274790000000,1,5]]⟩
def row : Evidence := ⟨key, packet, [⟨0,48,[]⟩,⟨1,30,[]⟩,⟨2,7,[]⟩,⟨3,6,[]⟩,⟨5,13,[]⟩,⟨7,4,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨19,2,[]⟩,⟨23,1,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨59,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,1,3,27],0) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00207

namespace NOTTKernel.R00208
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,1,3,31],0)
def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1219470308974453630018616,[],[[5898145198991069165472360000,7,2,3],[514440762929200000,24,5,1214711769170000,7714446721778647],[7930899674089383364360000000,1,0],[7930899674089383364360000000,1,1],[7930899674089383364360000000,1,2],[7930899674089383364360000000,1,3],[7930899674089383364360000000,1,4],[7930899674089383364360000000,1,5]]⟩
def row : Evidence := ⟨key, packet, [⟨0,23,[]⟩,⟨1,18,[]⟩,⟨2,7,[]⟩,⟨3,6,[]⟩,⟨5,13,[]⟩,⟨7,4,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨19,2,[]⟩,⟨23,1,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,1,3,31],0) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00208
