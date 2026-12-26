module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R07620
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,7,5,21],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10034123421375,[],[[120582440352450000,2,1,2],[37941755964750000,7,3,4],[24173360439450000000,1,5],[1382526789426000000000,5,4,5],[56872368960000000,1,0],[56872368960000000,1,1],[56872368960000000,1,2],[56872368960000000,1,3],[56872368960000000,1,4]]⟩
def row : Evidence := ⟨key, packet, [⟨1,2,[]⟩,⟨2,11,[]⟩,⟨3,3,[]⟩,⟨5,0,[]⟩,⟨7,2,[]⟩,⟨15,1,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨53,0,[]⟩,⟨55,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,7,5,21],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07620

namespace NOTTKernel.R07621
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,7,5,23],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10029066301481,[],[[117835917622750000,2,1,2],[38216408237730000,7,3,4],[23615627360350000000,1,5],[1464922471318000000000,5,4,5],[48443835800000000,1,0],[48443835800000000,1,1],[48443835800000000,1,2],[48443835800000000,1,3],[48443835800000000,1,4]]⟩
def row : Evidence := ⟨key, packet, [⟨1,2,[]⟩,⟨2,8,[]⟩,⟨3,3,[]⟩,⟨5,0,[]⟩,⟨7,2,[]⟩,⟨15,1,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨55,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,7,5,23],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07621

namespace NOTTKernel.R07622
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,7,5,31],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10017472748308,[],[[112414015714800000,2,1,2],[38758598428520000,7,3,4],[22511924390140000000,1,5],[1627579528556000000000,5,4,5],[29121247180000000,1,0],[29121247180000000,1,1],[29121247180000000,1,2],[29121247180000000,1,3],[29121247180000000,1,4]]⟩
def row : Evidence := ⟨key, packet, [⟨1,2,[]⟩,⟨2,8,[]⟩,⟨3,3,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,3,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,7,5,31],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07622
