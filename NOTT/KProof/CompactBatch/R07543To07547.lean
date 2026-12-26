module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R07543
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,7,1,17],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10124999999998,[],[[50000000000000000,7,3,4],[31327308401140000000,1,5],[1888102493219000000000,5,4,5],[208333333330000000,1,0],[208333333330000000,1,1],[208333333330000000,1,2],[208333333330000000,1,3],[208333333330000000,1,4]]⟩
def row : Evidence := ⟨key, packet, [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨17,0,[]⟩,⟨19,0,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨49,0,[]⟩,⟨51,0,[]⟩,⟨53,0,[]⟩,⟨55,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,7,1,17],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07543

namespace NOTTKernel.R07544
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,7,1,19],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10124838312430,[],[[50000000000000000,7,3,4],[25208063854050000000,1,5],[2500000000000000000000,5,4,5],[208063854050000000,1,0],[208063854050000000,1,1],[208063854050000000,1,2],[208063854050000000,1,3],[208063854050000000,1,4]]⟩
def row : Evidence := ⟨key, packet, [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨17,0,[]⟩,⟨19,0,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨51,0,[]⟩,⟨55,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,7,1,19],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07544

namespace NOTTKernel.R07545
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,7,1,21],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10123783844902,[],[[50000000000000000,7,3,4],[25206306408170000000,1,5],[2500000000000000000000,5,4,5],[206306408170000000,1,0],[206306408170000000,1,1],[206306408170000000,1,2],[206306408170000000,1,3],[206306408170000000,1,4]]⟩
def row : Evidence := ⟨key, packet, [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨17,0,[]⟩,⟨19,0,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨53,0,[]⟩,⟨55,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,7,1,21],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07545

namespace NOTTKernel.R07546
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,7,1,23],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10119673623748,[],[[50000000000000000,7,3,4],[25199456039580000000,1,5],[2500000000000000000000,5,4,5],[199456039580000000,1,0],[199456039580000000,1,1],[199456039580000000,1,2],[199456039580000000,1,3],[199456039580000000,1,4]]⟩
def row : Evidence := ⟨key, packet, [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨17,0,[]⟩,⟨19,0,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨55,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,7,1,23],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07546

namespace NOTTKernel.R07547
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,7,1,31],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10101550088038,[],[[50000000000000000,7,3,4],[25169250146730000000,1,5],[2500000000000000000000,5,4,5],[169250146730000000,1,0],[169250146730000000,1,1],[169250146730000000,1,2],[169250146730000000,1,3],[169250146730000000,1,4]]⟩
def row : Evidence := ⟨key, packet, [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨17,0,[]⟩,⟨19,0,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,7,1,31],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07547
