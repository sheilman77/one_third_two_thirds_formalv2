module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R07395
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,3,15,1],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10003460914005,[],[[778289641590800000,0,0,1],[13392517178200000,0,2,3],[35713379142000000,0,4,5],[6696258589120000,7,0,1],[5363228216020000,7,4,5],[52009594037500000,6,5],[5768190010000000,1,0],[5768190010000000,1,1],[5768190010000000,1,2],[5768190010000000,1,3],[5768190010000000,1,4],[5768190010000000,1,5]]⟩
def row : Evidence := ⟨key, packet, [⟨1,34,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,10,[]⟩,⟨7,0,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨33,10,[]⟩,⟨35,0,[]⟩,⟨37,4,[]⟩,⟨39,1,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,3,15,1],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07395

namespace NOTTKernel.R07396
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,3,15,2],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10009893882064,[],[[806520565039400000,0,0,1],[7053317041630000,7,0,1],[7069806845070000000,1,5],[5241309412800000,7,4,5],[16489803440000000,1,0],[16489803440000000,1,1],[16489803440000000,1,2],[16489803440000000,1,3],[16489803440000000,1,4]]⟩
def row : Evidence := ⟨key, packet, [⟨1,13,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,6,[]⟩,⟨7,0,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨34,0,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,3,15,2],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07396

namespace NOTTKernel.R07397
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,3,15,3],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10006729532362,[],[[884754184148500000,0,0,1],[3937007109820000,7,0,1],[3948222997090000000,1,5],[3650567365510000,7,4,5],[11215887270000000,1,0],[11215887270000000,1,1],[11215887270000000,1,2],[11215887270000000,1,3],[11215887270000000,1,4]]⟩
def row : Evidence := ⟨key, packet, [⟨1,74,[1,2,3,16,17,20,26,27,32,33,34,37,45,46,47,52,53,56,57,65,66,70]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,16,[1,2,10]⟩,⟨7,0,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,3,15,3],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07397

namespace NOTTKernel.R07398
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,3,15,5,1],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10013866274148,[],[[34171597415120000,7,4,5],[33273379333730000,7,5,6],[325550232511400000,6,6],[19808963070000000,1,0],[19808963070000000,1,1],[19808963070000000,1,2],[19808963070000000,1,3],[19808963070000000,1,4],[19808963070000000,1,5],[19808963070000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨1,0,[]⟩,⟨2,2,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨31,8,[4,5,6,7]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨63,3,[1,2]⟩,⟨65,0,[]⟩,⟨67,0,[]⟩,⟨69,0,[]⟩,⟨71,0,[]⟩,⟨75,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨101,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,3,15,5,1],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07398
