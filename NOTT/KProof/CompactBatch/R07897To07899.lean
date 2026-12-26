module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R07897
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,7,15,7,39],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10089797221108,[],[[50000000000000000,7,4,5],[2500000000000000000000,5,5,6],[125000000000000000000,25,6,20,157],[128281744440000000,1,0],[128281744440000000,1,1],[128281744440000000,1,2],[128281744440000000,1,3],[128281744440000000,1,4],[128281744440000000,1,5],[128281744440000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,7,15,7,39],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07897

namespace NOTTKernel.R07898
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,7,15,7,47],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10083981714166,[],[[50000000000000000,7,4,5],[781387500000000000000,5,5,6],[210930625000000000000,25,6,20,157],[119973877380000000,1,0],[119973877380000000,1,1],[119973877380000000,1,2],[119973877380000000,1,3],[119973877380000000,1,4],[119973877380000000,1,5],[119973877380000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,1,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨111,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,7,15,7,47],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07898

namespace NOTTKernel.R07899
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,7,15,7,63],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10071604232224,[],[[50000000000000000,7,4,5],[1750060000000000000000,5,5,6],[162497000000000000000,25,6,20,157],[102291760320000000,1,0],[102291760320000000,1,1],[102291760320000000,1,2],[102291760320000000,1,3],[102291760320000000,1,4],[102291760320000000,1,5],[102291760320000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,7,15,7,63],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07899
