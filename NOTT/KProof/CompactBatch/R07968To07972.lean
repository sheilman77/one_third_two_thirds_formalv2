module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R07968
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,7,15,31,1],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10032698379497,[],[[51492288735620000,7,5,6],[485077112643800000,6,6],[46711970710000000,1,0],[46711970710000000,1,1],[46711970710000000,1,2],[46711970710000000,1,3],[46711970710000000,1,4],[46711970710000000,1,5],[46711970710000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨63,6,[1,2,3,4,5]⟩,⟨65,0,[]⟩,⟨67,0,[]⟩,⟨69,0,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,7,15,31,1],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07968

namespace NOTTKernel.R07969
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,7,15,31,2],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10031844471568,[],[[49274069305570000,7,5,6],[253629653472150000000,25,6,20,157],[45492102240000000,1,0],[45492102240000000,1,1],[45492102240000000,1,2],[45492102240000000,1,3],[45492102240000000,1,4],[45492102240000000,1,5],[45492102240000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨63,4,[1,2,3]⟩,⟨66,0,[]⟩,⟨67,0,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,7,15,31,2],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07969

namespace NOTTKernel.R07970
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,7,15,31,3],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10021692764849,[],[[48446637814500000,7,5,6],[257766810927500000000,25,6,20,157],[30989664070000000,1,0],[30989664070000000,1,1],[30989664070000000,1,2],[30989664070000000,1,3],[30989664070000000,1,4],[30989664070000000,1,5],[30989664070000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨63,3,[1,2]⟩,⟨67,0,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,7,15,31,3],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07970

namespace NOTTKernel.R07971
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,7,15,31,5],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10013654497563,[],[[47783142247440000,7,5,6],[261084288762800000000,25,6,20,157],[19506425090000000,1,0],[19506425090000000,1,1],[19506425090000000,1,2],[19506425090000000,1,3],[19506425090000000,1,4],[19506425090000000,1,5],[19506425090000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨63,3,[1,2]⟩,⟨69,0,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,7,15,31,5],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07971

namespace NOTTKernel.R07972
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,7,15,31,7],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10008757893627,[],[[47368421052630000,8,5,6],[263157894736850000000,25,6,20,157],[12511276610000000,1,0],[12511276610000000,1,1],[12511276610000000,1,2],[12511276610000000,1,3],[12511276610000000,1,4],[12511276610000000,1,5],[12511276610000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨63,2,[1]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,7,15,31,7],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07972
