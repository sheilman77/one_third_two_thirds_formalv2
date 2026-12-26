module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R06792
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,3,3,11],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10000831775422,[],[[884184308841800000,0,0,1],[78455790784600000,0,4,5],[3737376329730000000,1,5],[1386292370000000,1,0],[1386292370000000,1,1],[1386292370000000,1,2],[1386292370000000,1,3],[1386292370000000,1,4]]⟩
def row : Evidence := ⟨key, packet, [⟨1,50,[1,2,34]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,14,[1]⟩,⟨7,3,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨59,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,3,3,11],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06792

namespace NOTTKernel.R06793
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,3,3,15],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10000033626305,[],[[877382694388900000,0,0,1],[11316979433200000,0,2,3],[76676171177500000,0,4,5],[3462471543890000000,1,5],[56043840000000,1,0],[56043840000000,1,1],[56043840000000,1,2],[56043840000000,1,3],[56043840000000,1,4]]⟩
def row : Evidence := ⟨key, packet, [⟨1,56,[1,16,33,34]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,22,[1,2]⟩,⟨7,3,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,3,3,15],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06793

namespace NOTTKernel.R06794
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,3,3,19],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10020343073812,[],[[16153407119040000,7,0,1],[32713925987000000,7,3,4],[25396682695550000000,1,5],[1656051886795000000000,5,4,5],[920937045348000,12,2,4],[33905123020000000,1,0],[33905123020000000,1,1],[33905123020000000,1,2],[33905123020000000,1,3],[33905123020000000,1,4]]⟩
def row : Evidence := ⟨key, packet, [⟨1,10,[]⟩,⟨2,0,[]⟩,⟨3,4,[]⟩,⟨5,3,[]⟩,⟨7,2,[]⟩,⟨11,4,[]⟩,⟨15,1,[]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨51,0,[]⟩,⟨55,0,[]⟩,⟨59,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,3,3,19],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06794

namespace NOTTKernel.R06795
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,3,3,23],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10014831736757,[],[[14705147289270000,7,0,1],[31716332886980000,7,3,4],[25660960318920000000,1,5],[1701118559771000000000,5,4,5],[1093109346839000,12,2,4],[24719561260000000,1,0],[24719561260000000,1,1],[24719561260000000,1,2],[24719561260000000,1,3],[24719561260000000,1,4]]⟩
def row : Evidence := ⟨key, packet, [⟨1,8,[]⟩,⟨2,0,[]⟩,⟨3,4,[]⟩,⟨5,3,[]⟩,⟨7,2,[]⟩,⟨11,4,[]⟩,⟨15,1,[]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨55,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,3,3,23],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06795
