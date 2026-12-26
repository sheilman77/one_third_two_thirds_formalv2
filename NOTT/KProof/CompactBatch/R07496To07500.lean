module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R07496
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,5,7,3,35],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10082359737152,[],[[25000000000000000,7,4,5],[2500000000000000000000,5,5,6],[2500000000000000,12,3,5],[125000000000000000000,25,6,20,157],[117656767360000000,1,0],[117656767360000000,1,1],[117656767360000000,1,2],[117656767360000000,1,3],[117656767360000000,1,4],[117656767360000000,1,5],[117656767360000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨1,3,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,2,[]⟩,⟨7,0,[]⟩,⟨13,1,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨99,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,5,7,3,35],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07496

namespace NOTTKernel.R07497
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,5,7,3,39],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10067482174704,[],[[25000000000000000,7,4,5],[2500000000000000000000,5,5,6],[2500000000000000,12,3,5],[125000000000000000000,25,6,20,157],[96403106720000000,1,0],[96403106720000000,1,1],[96403106720000000,1,2],[96403106720000000,1,3],[96403106720000000,1,4],[96403106720000000,1,5],[96403106720000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨1,3,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,2,[]⟩,⟨7,0,[]⟩,⟨13,1,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,5,7,3,39],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07497

namespace NOTTKernel.R07498
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,5,7,3,47],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10057915838015,[],[[35282160348670000,7,4,5],[1256917695145000000000,5,5,6],[1471783965133000,12,3,5],[187154115242750000000,25,6,20,157],[82736911450000000,1,0],[82736911450000000,1,1],[82736911450000000,1,2],[82736911450000000,1,3],[82736911450000000,1,4],[82736911450000000,1,5],[82736911450000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨1,3,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,6,[]⟩,⟨7,2,[]⟩,⟨13,3,[]⟩,⟨15,2,[]⟩,⟨23,4,[]⟩,⟨31,1,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨111,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,5,7,3,47],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07498

namespace NOTTKernel.R07499
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,5,7,3,55],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10058783607190,[],[[18518449928110000,7,4,5],[1500096124411000000000,5,5,6],[3148155007189000,12,3,5],[174995193779450000000,25,6,20,157],[83976581700000000,1,0],[83976581700000000,1,1],[83976581700000000,1,2],[83976581700000000,1,3],[83976581700000000,1,4],[83976581700000000,1,5],[83976581700000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨1,6,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,2,[]⟩,⟨7,0,[]⟩,⟨13,6,[]⟩,⟨15,2,[]⟩,⟨23,2,[]⟩,⟨31,1,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨119,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,5,7,3,55],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07499

namespace NOTTKernel.R07500
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,5,7,3,63],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10053454710281,[],[[18742575363870000,7,4,5],[1874257536387000000000,5,5,6],[3125742463613000,12,3,5],[156287123180650000000,25,6,20,157],[76363871830000000,1,0],[76363871830000000,1,1],[76363871830000000,1,2],[76363871830000000,1,3],[76363871830000000,1,4],[76363871830000000,1,5],[76363871830000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨1,8,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,4,[]⟩,⟨7,0,[]⟩,⟨13,3,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,1,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,5,7,3,63],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07500
