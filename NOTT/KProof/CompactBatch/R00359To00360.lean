module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R00359
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,7,15,15,7],0)
def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1218519087682925786427946,[],[[3718359705177180061880430000,7,4,5],[4214378993262017324944370000,7,5,6],[346944773256100000,24,6,1214711769170000,8602688867880647],[5439026446863307501470000000,1,0],[5439026446863307501470000000,1,1],[5439026446863307501470000000,1,2],[5439026446863307501470000000,1,3],[5439026446863307501470000000,1,4],[5439026446863307501470000000,1,5],[5439026446863307501470000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨0,0,[]⟩,⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,7,15,15,7],0) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00359

namespace NOTTKernel.R00360
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,7,15,15,15],0)
def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1215698515372150442684328,[],[[3625873944834606482587570000,7,4,5],[4109555878644230076903270000,7,5,6],[363188040174800000,24,6,1214711769170000,8602688867880647],[1409637431643489549040000000,1,0],[1409637431643489549040000000,1,1],[1409637431643489549040000000,1,2],[1409637431643489549040000000,1,3],[1409637431643489549040000000,1,4],[1409637431643489549040000000,1,5],[1409637431643489549040000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨0,0,[]⟩,⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,4,[2,3]⟩,⟨47,0,[]⟩,⟨63,3,[1,2]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,7,15,15,15],0) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00360
