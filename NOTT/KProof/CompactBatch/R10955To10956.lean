module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R10955
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,1,1,3,15,15,11],0)
def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1216430430462493736028130,[],[[16441094877583040312861400000,2,2,3],[2611177786836453157607500000,7,4,5],[2959501953830330717247940000,7,5,6],[270699523868400000,24,6,1214711769170000,8602688867880647],[2455230417848194325900000000,1,0],[2455230417848194325900000000,1,1],[2455230417848194325900000000,1,2],[2455230417848194325900000000,1,3],[2455230417848194325900000000,1,4],[2455230417848194325900000000,1,5],[2455230417848194325900000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨0,7,[]⟩,⟨1,6,[]⟩,⟨3,2,[]⟩,⟨5,6,[]⟩,⟨7,3,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨31,2,[]⟩,⟨47,0,[]⟩,⟨63,1,[]⟩,⟨75,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,1,1,3,15,15,11],0) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10955

namespace NOTTKernel.R10956
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,1,1,3,15,15,15],0)
def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1215698515372150442684328,[],[[3625873944834606482587570000,7,4,5],[4109555878644230076903270000,7,5,6],[363188040174800000,24,6,1214711769170000,8602688867880647],[1409637431643489549040000000,1,0],[1409637431643489549040000000,1,1],[1409637431643489549040000000,1,2],[1409637431643489549040000000,1,3],[1409637431643489549040000000,1,4],[1409637431643489549040000000,1,5],[1409637431643489549040000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨0,0,[]⟩,⟨1,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨31,4,[2,3]⟩,⟨47,0,[]⟩,⟨63,3,[1,2]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,1,1,3,15,15,15],0) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10956
