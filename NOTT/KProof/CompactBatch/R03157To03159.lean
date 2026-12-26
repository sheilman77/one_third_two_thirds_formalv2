module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R03157
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,1,5,2,47],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10016035665129,[],[[223135232349900000,4,1,2],[129366201734000000,4,3,4],[336100994506200000,4,4,5],[15592786663540000000,1,6],[1556987857050000000000,5,5,6],[22908093040000000,1,0],[22908093040000000,1,1],[22908093040000000,1,2],[22908093040000000,1,3],[22908093040000000,1,4],[22908093040000000,1,5]]⟩
def row : Evidence := ⟨key, packet, [⟨2,22,[]⟩,⟨3,12,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨9,13,[]⟩,⟨11,4,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨29,2,[]⟩,⟨31,14,[1,2,3,4,5,6,7,8,9,10,11]⟩,⟨34,3,[]⟩,⟨35,2,[]⟩,⟨39,0,[]⟩,⟨43,1,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨111,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,1,5,2,47],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R03157

namespace NOTTKernel.R03158
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,1,5,2,55],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10016282953743,[],[[210073384356600000,4,1,2],[114232011550900000,4,3,4],[350736882477300000,4,4,5],[17001819887390000000,1,6],[1551721363662000000000,5,5,6],[23261362490000000,1,0],[23261362490000000,1,1],[23261362490000000,1,2],[23261362490000000,1,3],[23261362490000000,1,4],[23261362490000000,1,5]]⟩
def row : Evidence := ⟨key, packet, [⟨2,6,[]⟩,⟨3,4,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨9,10,[]⟩,⟨11,2,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨21,4,[]⟩,⟨23,2,[]⟩,⟨29,7,[]⟩,⟨31,1,[]⟩,⟨34,3,[]⟩,⟨35,2,[]⟩,⟨39,0,[]⟩,⟨43,1,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨119,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,1,5,2,55],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R03158

namespace NOTTKernel.R03159
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,1,5,2,63],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10011223146115,[],[[3857391796000000,0,4,5],[279890360953500000,4,1,2],[74039061073400000,4,3,4],[333357480496800000,4,4,5],[15458818349890000000,1,6],[1544278528401000000000,5,5,6],[16033065880000000,1,0],[16033065880000000,1,1],[16033065880000000,1,2],[16033065880000000,1,3],[16033065880000000,1,4],[16033065880000000,1,5]]⟩
def row : Evidence := ⟨key, packet, [⟨2,42,[]⟩,⟨3,14,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨9,8,[]⟩,⟨11,4,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨29,0,[]⟩,⟨31,0,[]⟩,⟨34,8,[]⟩,⟨35,4,[]⟩,⟨39,0,[]⟩,⟨43,1,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,1,5,2,63],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R03159
