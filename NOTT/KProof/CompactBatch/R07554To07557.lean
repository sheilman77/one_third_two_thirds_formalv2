module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R07554
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,7,2,18],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10086154998748,[],[[50000000000000000,7,3,4],[25143591664580000000,1,5],[2500000000000000000000,5,4,5],[143591664580000000,1,0],[143591664580000000,1,1],[143591664580000000,1,2],[143591664580000000,1,3],[143591664580000000,1,4]]⟩
def row : Evidence := ⟨key, packet, [⟨1,2,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,1,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨18,0,[]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨50,0,[]⟩,⟨51,0,[]⟩,⟨55,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,7,2,18],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07554

namespace NOTTKernel.R07555
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,7,2,19],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10083324651526,[],[[50000000000000000,7,3,4],[25138874419210000000,1,5],[2500000000000000000000,5,4,5],[138874419210000000,1,0],[138874419210000000,1,1],[138874419210000000,1,2],[138874419210000000,1,3],[138874419210000000,1,4]]⟩
def row : Evidence := ⟨key, packet, [⟨1,2,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,1,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨18,0,[]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨51,0,[]⟩,⟨55,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,7,2,19],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07555

namespace NOTTKernel.R07556
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,7,2,23],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10075140861844,[],[[50000000000000000,7,3,4],[25125234769740000000,1,5],[2500000000000000000000,5,4,5],[125234769740000000,1,0],[125234769740000000,1,1],[125234769740000000,1,2],[125234769740000000,1,3],[125234769740000000,1,4]]⟩
def row : Evidence := ⟨key, packet, [⟨1,2,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,1,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨18,0,[]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨55,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,7,2,23],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07556

namespace NOTTKernel.R07557
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,7,2,31],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10057285207084,[],[[50000000000000000,7,3,4],[25095475345140000000,1,5],[2500000000000000000000,5,4,5],[95475345140000000,1,0],[95475345140000000,1,1],[95475345140000000,1,2],[95475345140000000,1,3],[95475345140000000,1,4]]⟩
def row : Evidence := ⟨key, packet, [⟨1,2,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,1,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨18,0,[]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,7,2,31],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07557
