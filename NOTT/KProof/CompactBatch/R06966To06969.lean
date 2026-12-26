module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R06966
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,3,5,7,39],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10032116404139,[],[[261292285143800000,4,4,5],[2291052233772000000000,5,5,6],[2483102063353000,12,3,5],[130646142571900000000,25,6,20,157],[45880577340000000,1,0],[45880577340000000,1,1],[45880577340000000,1,2],[45880577340000000,1,3],[45880577340000000,1,4],[45880577340000000,1,5],[45880577340000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨1,5,[]⟩,⟨2,3,[]⟩,⟨3,2,[]⟩,⟨5,2,[]⟩,⟨7,0,[]⟩,⟨11,5,[]⟩,⟨15,2,[]⟩,⟨21,5,[]⟩,⟨23,2,[]⟩,⟨31,4,[1]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,3,5,7,39],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06966

namespace NOTTKernel.R06967
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,3,5,7,47],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10016145879939,[],[[192878578557800000,4,4,5],[1787020030338000000000,5,5,6],[3142097092042000,12,3,5],[157104854602100000000,25,6,20,157],[23065542770000000,1,0],[23065542770000000,1,1],[23065542770000000,1,2],[23065542770000000,1,3],[23065542770000000,1,4],[23065542770000000,1,5],[23065542770000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨1,17,[]⟩,⟨2,15,[]⟩,⟨3,11,[]⟩,⟨5,2,[]⟩,⟨7,0,[]⟩,⟨11,8,[]⟩,⟨15,2,[]⟩,⟨21,3,[]⟩,⟨23,2,[]⟩,⟨31,1,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨111,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,3,5,7,47],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06967

namespace NOTTKernel.R06968
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,3,5,7,55],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10018325986987,[],[[203591219700900000,4,4,5],[1611737585881000000000,5,5,6],[3038907576231000,12,3,5],[165672132043950000000,25,6,20,157],[26179981410000000,1,0],[26179981410000000,1,1],[26179981410000000,1,2],[26179981410000000,1,3],[26179981410000000,1,4],[26179981410000000,1,5],[26179981410000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨1,12,[]⟩,⟨2,10,[]⟩,⟨3,9,[]⟩,⟨5,6,[]⟩,⟨7,4,[]⟩,⟨11,8,[]⟩,⟨15,2,[]⟩,⟨21,3,[]⟩,⟨23,2,[]⟩,⟨31,1,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨119,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,3,5,7,55],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06968

namespace NOTTKernel.R06969
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,3,5,7,63],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10013704689173,[],[[190787337932400000,4,4,5],[1767644685944000000000,5,5,6],[3162240967366000,12,3,5],[158112048368300000000,25,6,20,157],[19578127390000000,1,0],[19578127390000000,1,1],[19578127390000000,1,2],[19578127390000000,1,3],[19578127390000000,1,4],[19578127390000000,1,5],[19578127390000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨1,17,[]⟩,⟨2,15,[]⟩,⟨3,11,[]⟩,⟨5,6,[]⟩,⟨7,4,[]⟩,⟨11,8,[]⟩,⟨15,2,[]⟩,⟨21,3,[]⟩,⟨23,2,[]⟩,⟨31,1,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,3,5,7,63],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06969
