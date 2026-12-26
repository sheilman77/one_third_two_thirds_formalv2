module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R11032
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,1,3,3,7,7,47],0)
def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1222667595611716438535614,[],[[4779413228816973756678040000,7,4,5],[129414561703302624332196000,12,3,5],[500000000000000000,24,6,1214711769170000,8602688867880647],[11365466345309197908020000000,1,0],[11365466345309197908020000000,1,1],[11365466345309197908020000000,1,2],[11365466345309197908020000000,1,3],[11365466345309197908020000000,1,4],[11365466345309197908020000000,1,5],[11365466345309197908020000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨0,7,[]⟩,⟨1,6,[]⟩,⟨3,8,[]⟩,⟨7,6,[]⟩,⟨11,3,[]⟩,⟨15,2,[]⟩,⟨23,4,[]⟩,⟨31,1,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨111,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,1,3,3,7,7,47],0) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R11032

namespace NOTTKernel.R11033
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,1,3,3,7,7,55],0)
def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1221932806882356724445658,[],[[1793577490579912403752650000,7,4,5],[427998135527008759624735000,12,3,5],[500000000000000000,24,6,1214711769170000,8602688867880647],[10315768160509606350940000000,1,0],[10315768160509606350940000000,1,1],[10315768160509606350940000000,1,2],[10315768160509606350940000000,1,3],[10315768160509606350940000000,1,4],[10315768160509606350940000000,1,5],[10315768160509606350940000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨0,8,[]⟩,⟨1,7,[]⟩,⟨3,9,[]⟩,⟨7,4,[]⟩,⟨11,8,[]⟩,⟨15,4,[]⟩,⟨23,2,[]⟩,⟨31,1,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨119,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,1,3,3,7,7,55],0) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R11033

namespace NOTTKernel.R11034
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,1,3,3,7,7,63],0)
def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1220561116449837155857231,[],[[6073558845850000000000000000,7,4,5],[500000000000000000,24,6,1214711769170000,8602688867880647],[8356210399767365510330000000,1,0],[8356210399767365510330000000,1,1],[8356210399767365510330000000,1,2],[8356210399767365510330000000,1,3],[8356210399767365510330000000,1,4],[8356210399767365510330000000,1,5],[8356210399767365510330000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨0,7,[]⟩,⟨1,6,[]⟩,⟨3,8,[]⟩,⟨7,6,[]⟩,⟨11,3,[]⟩,⟨15,2,[]⟩,⟨23,4,[]⟩,⟨31,1,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,1,3,3,7,7,63],0) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R11034
