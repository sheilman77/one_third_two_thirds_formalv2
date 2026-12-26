module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R11056
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,1,3,7,7,1],0)
def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1220853277429976563470463,[],[[3718359705177180061880430000,7,3,4],[4214378993262017324944370000,7,4,5],[346944773256100000,24,5,1214711769170000,7714446721778647],[10235847099758487155910000000,1,0],[10235847099758487155910000000,1,1],[10235847099758487155910000000,1,2],[10235847099758487155910000000,1,3],[10235847099758487155910000000,1,4],[10235847099758487155910000000,1,5]]⟩
def row : Evidence := ⟨key, packet, [⟨0,0,[]⟩,⟨1,0,[]⟩,⟨3,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨33,0,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,1,3,7,7,1],0) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R11056

namespace NOTTKernel.R11057
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,1,3,7,7,3],0)
def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1217932271446497573453601,[],[[3718359705177180061880430000,7,3,4],[4214378993262017324944370000,7,4,5],[346944773256100000,24,5,1214711769170000,7714446721778647],[5367503793960170461140000000,1,0],[5367503793960170461140000000,1,1],[5367503793960170461140000000,1,2],[5367503793960170461140000000,1,3],[5367503793960170461140000000,1,4],[5367503793960170461140000000,1,5]]⟩
def row : Evidence := ⟨key, packet, [⟨0,0,[]⟩,⟨1,0,[]⟩,⟨3,0,[]⟩,⟨7,0,[]⟩,⟨15,60,(steps [(4,58,0,27692249912185747352162647089173846)])⟩,⟨23,0,[]⟩,⟨31,59,(steps [(2,58,0,288230376151711743)])⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,1,3,7,7,3],0) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R11057
