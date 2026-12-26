module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R01223
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,1,7,7,39],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10032156831196,[],[[32153915946760000,7,4,5],[1706950182619000000000,5,5,6],[1784608405324000,12,3,5],[164652490869050000000,25,6,20,157],[45938330280000000,1,0],[45938330280000000,1,1],[45938330280000000,1,2],[45938330280000000,1,3],[45938330280000000,1,4],[45938330280000000,1,5],[45938330280000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨1,10,[]⟩,⟨2,7,[]⟩,⟨3,6,[]⟩,⟨5,6,[]⟩,⟨7,4,[]⟩,⟨9,10,[]⟩,⟨11,3,[]⟩,⟨13,3,[]⟩,⟨15,2,[]⟩,⟨23,2,[]⟩,⟨31,1,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,1,7,7,39],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01223

namespace NOTTKernel.R01224
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,1,7,7,47],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10016156110398,[],[[59866023826100000,4,3,4],[47006698808700000,7,4,5],[1035851418298000000000,5,5,6],[183240923128600000000,25,6,20,157],[23080157710000000,1,0],[23080157710000000,1,1],[23080157710000000,1,2],[23080157710000000,1,3],[23080157710000000,1,4],[23080157710000000,1,5],[23080157710000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨1,12,[]⟩,⟨2,9,[]⟩,⟨3,8,[]⟩,⟨5,8,[]⟩,⟨7,6,[]⟩,⟨9,5,[]⟩,⟨11,3,[]⟩,⟨13,3,[]⟩,⟨15,2,[]⟩,⟨23,4,[]⟩,⟨31,1,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨111,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,1,7,7,47],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01224

namespace NOTTKernel.R01225
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,1,7,7,55],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10008935425163,[],[[86679267246400000,4,3,4],[45666036637680000,7,4,5],[1823337719944000000000,5,5,6],[137163297191200000000,25,6,20,157],[12764893090000000,1,0],[12764893090000000,1,1],[12764893090000000,1,2],[12764893090000000,1,3],[12764893090000000,1,4],[12764893090000000,1,5],[12764893090000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨1,10,[]⟩,⟨2,5,[]⟩,⟨3,4,[]⟩,⟨5,4,[]⟩,⟨7,2,[]⟩,⟨9,5,[]⟩,⟨11,3,[]⟩,⟨13,3,[]⟩,⟨15,2,[]⟩,⟨23,4,[]⟩,⟨31,1,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨119,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,1,7,7,55],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01225

namespace NOTTKernel.R01226
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,1,7,7,63],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10008083901748,[],[[87698214014300000,4,3,4],[45615089299280000,7,4,5],[1721446636373000000000,5,5,6],[142003114677750000000,25,6,20,157],[11548431070000000,1,0],[11548431070000000,1,1],[11548431070000000,1,2],[11548431070000000,1,3],[11548431070000000,1,4],[11548431070000000,1,5],[11548431070000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨1,10,[]⟩,⟨2,7,[]⟩,⟨3,6,[]⟩,⟨5,6,[]⟩,⟨7,4,[]⟩,⟨9,5,[]⟩,⟨11,3,[]⟩,⟨13,3,[]⟩,⟨15,2,[]⟩,⟨23,4,[]⟩,⟨31,1,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,1,7,7,63],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01226
