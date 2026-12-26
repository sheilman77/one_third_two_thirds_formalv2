module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R07376
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,3,7,31,1],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10031817142665,[],[[51493698885150000,7,5,6],[485063011148500000,6,6],[45453060950000000,1,0],[45453060950000000,1,1],[45453060950000000,1,2],[45453060950000000,1,3],[45453060950000000,1,4],[45453060950000000,1,5],[45453060950000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨63,7,[1,2,3,4,5,6]⟩,⟨65,0,[]⟩,⟨67,0,[]⟩,⟨69,0,[]⟩,⟨71,0,[]⟩,⟨75,0,[]⟩,⟨79,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,3,7,31,1],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07376

namespace NOTTKernel.R07377
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,3,7,31,2],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10039317815655,[],[[33333333333330000,7,0,1],[33333333333330000,7,5,6],[166666666666650000000,25,6,20,157],[56168308080000000,1,0],[56168308080000000,1,1],[56168308080000000,1,2],[56168308080000000,1,3],[56168308080000000,1,4],[56168308080000000,1,5],[56168308080000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨1,4,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,1,[]⟩,⟨7,0,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨63,0,[]⟩,⟨66,0,[]⟩,⟨67,0,[]⟩,⟨71,0,[]⟩,⟨75,0,[]⟩,⟨79,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,3,7,31,2],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07377

namespace NOTTKernel.R07378
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,3,7,31,3],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10024250157260,[],[[33991474936160000,7,0,1],[32017050127680000,7,5,6],[169957374680800000000,25,6,20,157],[34643081800000000,1,0],[34643081800000000,1,1],[34643081800000000,1,2],[34643081800000000,1,3],[34643081800000000,1,4],[34643081800000000,1,5],[34643081800000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨1,4,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,1,[]⟩,⟨7,0,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨63,0,[]⟩,⟨67,0,[]⟩,⟨71,0,[]⟩,⟨75,0,[]⟩,⟨79,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,3,7,31,3],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07378
