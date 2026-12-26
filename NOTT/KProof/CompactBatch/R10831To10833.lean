module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R10831
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,1,0,3,3,19],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10006869482441,[],[[69132639118000000,0,2,3],[51849479338500000,0,3,4],[26475232850610000,8,1,2],[247165199647100000,4,2,3],[18355017669520000,7,3,4],[9484272025270000000,1,5],[888219478165000000000,5,4,5],[11449137400000000,1,0],[11449137400000000,1,1],[11449137400000000,1,2],[11449137400000000,1,3],[11449137400000000,1,4]]⟩
def row : Evidence := ⟨key, packet, [⟨1,0,[]⟩,⟨3,9,[]⟩,⟨4,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨51,0,[]⟩,⟨55,0,[]⟩,⟨59,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,1,0,3,3,19],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10831

namespace NOTTKernel.R10832
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,1,0,3,3,23],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10007435388419,[],[[74148507493300000,0,2,3],[33301658786800000,0,3,4],[26727904039070000,8,1,2],[249650234165400000,4,2,3],[18781027958190000,7,3,4],[9402906293130000000,1,5],[939051397910000000000,5,4,5],[12392314030000000,1,0],[12392314030000000,1,1],[12392314030000000,1,2],[12392314030000000,1,3],[12392314030000000,1,4]]⟩
def row : Evidence := ⟨key, packet, [⟨1,0,[]⟩,⟨3,3,[]⟩,⟨4,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨55,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,1,0,3,3,23],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10832

namespace NOTTKernel.R10833
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,1,0,3,3,27],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10006822669048,[],[[27132773766400000,0,2,3],[7571203513600000,0,3,4],[28335205336220000,8,1,2],[272771258035000000,4,2,3],[20458635566140000,7,3,4],[10243025164640000000,1,5],[1022698151658000000000,5,4,5],[11371115080000000,1,0],[11371115080000000,1,1],[11371115080000000,1,2],[11371115080000000,1,3],[11371115080000000,1,4]]⟩
def row : Evidence := ⟨key, packet, [⟨1,0,[]⟩,⟨3,0,[]⟩,⟨4,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨59,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,1,0,3,3,27],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10833
