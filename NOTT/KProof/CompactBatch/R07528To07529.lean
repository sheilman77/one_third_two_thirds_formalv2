module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R07528
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,5,13],1)
def packet : Insertion.Rows.Replay.Packet := ⟨60000000000,600038750428200,[1,1,1,2,1,3,1,4,1,5],[[12934877183586000000,0,0,1],[28271200053546000000,0,1,2],[257088410434200000000,1,4],[4055953416772500000000,11,1],[77500856400000000,1,0],[77500856400000000,1,1],[77500856400000000,1,2],[77500856400000000,1,3],[1,33,1,1,4055953416772500000000],[1,34,1,1,158182183254127500000000],[1,33,3,1,4055953416772500000000],[1,34,3,0,2027976708386250000000],[1,33,5,1,4055953416772500000000],[1,34,5,0,4055953416772500000000],[1,33,7,1,8111906833545000000000],[1,34,7,0,2703968944515000000000],[1,33,13,1,4055953416772500000000],[1,34,13,0,4055953416772500000000],[1,33,15,1,12167860250317500000000],[1,34,15,0,3041965062579375000000],[1,33,29,1,4055953416772500000000],[1,34,29,0,4055953416772500000000],[1,33,31,1,16223813667090000000000],[1,34,31,0,3244762733418000000000]]⟩
def row : Evidence := ⟨key, packet, [⟨1,14,[6,7]⟩,⟨2,4,[]⟩,⟨3,3,[]⟩,⟨5,0,[]⟩,⟨7,1,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨29,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,5,13],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07528

namespace NOTTKernel.R07529
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,5,15,1],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10036182008409,[],[[346149112280400000,3,1,2,1],[384473368411000000000,5,0,2],[30830480891270000000,1,5],[30770177543920000,7,4,5],[60303347350000000,1,0],[60303347350000000,1,1],[60303347350000000,1,2],[60303347350000000,1,3],[60303347350000000,1,4]]⟩
def row : Evidence := ⟨key, packet, [⟨1,6,[]⟩,⟨2,15,[]⟩,⟨3,5,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨33,2,[]⟩,⟨35,1,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨45,0,[]⟩,⟨47,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,5,15,1],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07529
