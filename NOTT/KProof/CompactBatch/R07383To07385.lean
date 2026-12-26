module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R07383
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,3,7,31,23],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10003756043913,[],[[613052392999200000,0,0,1],[297997373569700000,0,3,4],[3350073539770000,7,0,1],[2194876263560000,7,5,6],[16750367698850000000,25,6,20,157],[5365777020000000,1,0],[5365777020000000,1,1],[5365777020000000,1,2],[5365777020000000,1,3],[5365777020000000,1,4],[5365777020000000,1,5],[5365777020000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨1,41,[]⟩,⟨2,0,[]⟩,⟨3,4,[]⟩,⟨5,13,[]⟩,⟨7,2,[]⟩,⟨11,2,[]⟩,⟨15,1,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨63,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,3,7,31,23],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07383

namespace NOTTKernel.R07384
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,3,7,31,31],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10001867974800,[],[[640297902159500000,0,0,1],[311505468841500000,0,3,4],[2350762092500000,7,5,6],[12344504036950000000,25,6,20,157],[2668535430000000,1,0],[2668535430000000,1,1],[2668535430000000,1,2],[2668535430000000,1,3],[2668535430000000,1,4],[2668535430000000,1,5],[2668535430000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨1,56,[46,50,51,53]⟩,⟨2,5,[]⟩,⟨3,4,[]⟩,⟨5,15,[]⟩,⟨7,4,[]⟩,⟨11,3,[]⟩,⟨15,2,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,3,7,31,31],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07384

namespace NOTTKernel.R07385
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,3,7,31,63],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10002037455588,[],[[568357902613500000,0,0,1],[370127885440100000,0,3,4],[3075710597320000,7,0,1],[15378552986600000000,25,6,20,157],[2910650840000000,1,0],[2910650840000000,1,1],[2910650840000000,1,2],[2910650840000000,1,3],[2910650840000000,1,4],[2910650840000000,1,5],[2910650840000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨1,51,[]⟩,⟨2,5,[]⟩,⟨3,4,[]⟩,⟨5,15,[]⟩,⟨7,4,[]⟩,⟨11,2,[]⟩,⟨15,1,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨63,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,3,7,31,63],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07385
