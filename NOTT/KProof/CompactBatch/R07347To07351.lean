module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R07347
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,3,7,7,31],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10000376261081,[],[[699851631256700000,0,0,1],[235813448677000000,0,3,4],[34454986819600000,0,5,6],[14939966623350000000,25,6,20,157],[537515830000000,1,0],[537515830000000,1,1],[537515830000000,1,2],[537515830000000,1,3],[537515830000000,1,4],[537515830000000,1,5],[537515830000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨1,65,[]⟩,⟨2,7,[]⟩,⟨3,6,[]⟩,⟨5,23,[]⟩,⟨7,8,[]⟩,⟨11,3,[]⟩,⟨15,2,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨39,2,[]⟩,⟨47,1,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,3,7,7,31],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07347

namespace NOTTKernel.R07348
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,3,7,7,39],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10029698108699,[],[[22304783910730000,7,4,5],[2230478391073000000000,5,5,6],[2769521608927000,12,3,5],[138476080446350000000,25,6,20,157],[42425869570000000,1,0],[42425869570000000,1,1],[42425869570000000,1,2],[42425869570000000,1,3],[42425869570000000,1,4],[42425869570000000,1,5],[42425869570000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨1,8,[]⟩,⟨2,8,[]⟩,⟨3,4,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨11,6,[]⟩,⟨15,2,[]⟩,⟨23,2,[]⟩,⟨31,1,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,3,7,7,39],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07348

namespace NOTTKernel.R07349
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,3,7,7,47],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10023776617725,[],[[35745082907930000,7,4,5],[1346273305800000000000,5,5,6],[1425491709207000,12,3,5],[182686334710000000000,25,6,20,157],[33966596750000000,1,0],[33966596750000000,1,1],[33966596750000000,1,2],[33966596750000000,1,3],[33966596750000000,1,4],[33966596750000000,1,5],[33966596750000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨1,8,[]⟩,⟨2,7,[]⟩,⟨3,6,[]⟩,⟨5,5,[]⟩,⟨7,4,[]⟩,⟨11,3,[]⟩,⟨15,2,[]⟩,⟨23,4,[]⟩,⟨31,1,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨111,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,3,7,7,47],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07349

namespace NOTTKernel.R07350
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,3,7,7,55],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10023560234159,[],[[19572646921730000,7,4,5],[1618237584387000000000,5,5,6],[3042735307827000,12,3,5],[169088120780650000000,25,6,20,157],[33657477370000000,1,0],[33657477370000000,1,1],[33657477370000000,1,2],[33657477370000000,1,3],[33657477370000000,1,4],[33657477370000000,1,5],[33657477370000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨1,8,[]⟩,⟨2,10,[]⟩,⟨3,6,[]⟩,⟨5,0,[]⟩,⟨7,4,[]⟩,⟨11,8,[]⟩,⟨15,2,[]⟩,⟨23,2,[]⟩,⟨31,1,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨119,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,3,7,7,55],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07350

namespace NOTTKernel.R07351
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,3,7,7,63],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10018762874942,[],[[19555903962390000,7,4,5],[1955590396239000000000,5,5,6],[3044409603761000,12,3,5],[152220480188050000000,25,6,20,157],[26804107060000000,1,0],[26804107060000000,1,1],[26804107060000000,1,2],[26804107060000000,1,3],[26804107060000000,1,4],[26804107060000000,1,5],[26804107060000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨1,11,[]⟩,⟨2,10,[]⟩,⟨3,6,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨11,6,[]⟩,⟨15,2,[]⟩,⟨23,2,[]⟩,⟨31,1,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,3,7,7,63],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07351
