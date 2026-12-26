module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R09986
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,5,13,31],7)
def packet : Insertion.Rows.Replay.Packet := ⟨3000000000,30035014324716,[],[[952424697655800000,4,1,2],[95300826973440000000,1,5],[365050201562800000,16],[58357207860000000,1,0],[58357207860000000,1,1],[58357207860000000,1,2],[58357207860000000,1,3],[58357207860000000,1,4]]⟩
def row : Evidence := ⟨key, packet, [⟨3,6,[]⟩,⟨5,0,[]⟩,⟨7,2,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨29,0,[]⟩,⟨31,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,5,13,31],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09986

namespace NOTTKernel.R09987
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,5,15,3],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10003901411212,[],[[569669580231500000,0,1,2],[383812292429600000,0,4,5],[4140730108400000000,1,5],[517584977510000,7,4,5],[6502352020000000,1,0],[6502352020000000,1,1],[6502352020000000,1,2],[6502352020000000,1,3],[6502352020000000,1,4]]⟩
def row : Evidence := ⟨key, packet, [⟨3,77,[1,2,3,14,15,17,20,21,26,27,30,36,37,39,41,42,44,45,46,51,52,55,56,61,62,64,66,67,69,70,71]⟩,⟨5,5,[]⟩,⟨7,8,[6,7]⟩,⟨13,3,[]⟩,⟨15,3,[2]⟩,⟨31,2,[1]⟩,⟨35,7,[1]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,5,15,3],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09987

namespace NOTTKernel.R09988
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,5,15,5],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1260000000000,12628176145643520,[1,1,1,2,1,3,1,4,4,1,4,2,10,14],[[507379735480212000000,4,1,2],[31969247770517400000000,1,5],[28253293959744000000,7,4,5],[50288149881522000000,20],[46960242739200000000,1,0],[46960242739200000000,1,1],[46960242739200000000,1,2],[46960242739200000000,1,3],[46960242739200000000,1,4],[1,33,3,0,6034577985782640000000000],[1,34,3,1,3017288992891320000000000]]⟩
def row : Evidence := ⟨key, packet, [⟨3,8,[6,7]⟩,⟨5,0,[]⟩,⟨7,1,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨31,2,[1]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨45,0,[]⟩,⟨47,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,5,15,5],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09988
