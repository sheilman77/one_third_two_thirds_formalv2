module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R00046
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,0,1,5],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10007766481345,[],[[437290671678700000,0,1,2],[21627210043730000,7,0,1],[17321861394200000,7,1,2],[12213508433860000000,1,4],[512388592303000000000,5,2,4],[15532962690000000,1,0],[15532962690000000,1,1],[15532962690000000,1,2],[15532962690000000,1,3]]⟩
def row : Evidence := ⟨key, packet, [⟨1,25,[14]⟩,⟨2,8,[]⟩,⟨3,5,[]⟩,⟨4,0,[]⟩,⟨5,0,[]⟩,⟨6,0,[]⟩,⟨7,0,[]⟩,⟨9,6,[]⟩,⟨11,3,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨29,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,0,1,5],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00046

namespace NOTTKernel.R00047
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,0,1,6],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10009999974650,[],[[33058660873220000,7,0,1],[33470669563390000,7,1,2],[19051283455620000000,1,4],[1443938605707000000000,5,2,4],[19999949300000000,1,0],[19999949300000000,1,1],[19999949300000000,1,2],[19999949300000000,1,3]]⟩
def row : Evidence := ⟨key, packet, [⟨1,15,[]⟩,⟨2,5,[]⟩,⟨3,5,[]⟩,⟨4,0,[]⟩,⟨5,0,[]⟩,⟨6,0,[]⟩,⟨7,0,[]⟩,⟨9,4,[]⟩,⟨11,1,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨22,0,[]⟩,⟨23,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,0,1,6],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00047

namespace NOTTKernel.R00048
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,0,1,7],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10006809898411,[],[[631336296445200000,0,1,2],[4392187581600000,0,2,3],[14906795058030000,7,0,1],[8816906387500000,7,1,2],[8308616754870000000,1,4],[440845319375000000000,5,2,4],[13619796820000000,1,0],[13619796820000000,1,1],[13619796820000000,1,2],[13619796820000000,1,3]]⟩
def row : Evidence := ⟨key, packet, [⟨1,22,[12,21]⟩,⟨2,3,[]⟩,⟨3,4,[1]⟩,⟨4,0,[]⟩,⟨5,0,[]⟩,⟨6,0,[]⟩,⟨7,0,[]⟩,⟨9,5,[4]⟩,⟨11,3,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,0,1,7],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00048

namespace NOTTKernel.R00049
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,0,1,9],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10006467173500,[],[[274604612835900000,0,0,1],[360712380533700000,0,1,2],[352016476178800000,0,2,3],[1262004530500000,4,2,3],[1153386939110000000,1,4],[12934347000000000,1,0],[12934347000000000,1,1],[12934347000000000,1,2],[12934347000000000,1,3]]⟩
def row : Evidence := ⟨key, packet, [⟨1,31,[14,15,19,23,28]⟩,⟨2,10,[]⟩,⟨3,8,[1,5,7]⟩,⟨4,0,[]⟩,⟨5,2,[]⟩,⟨6,0,[]⟩,⟨7,1,[]⟩,⟨9,2,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨25,3,[]⟩,⟨27,0,[]⟩,⟨29,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,0,1,9],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00049

namespace NOTTKernel.R00050
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,0,1,11],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10005879143844,[],[[253783021664600000,0,0,1],[373962490188000000,0,1,2],[348927295851100000,0,2,3],[1166359614810000,7,0,1],[1178117902500000000,1,4],[11758287690000000,1,0],[11758287690000000,1,1],[11758287690000000,1,2],[11758287690000000,1,3]]⟩
def row : Evidence := ⟨key, packet, [⟨1,39,[1,14,20,23,26,27,31,33]⟩,⟨2,6,[]⟩,⟨3,10,[1]⟩,⟨4,0,[]⟩,⟨5,0,[]⟩,⟨6,0,[]⟩,⟨7,1,[]⟩,⟨9,1,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨27,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,0,1,11],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00050

namespace NOTTKernel.R00051
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,0,1,13],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10005743190083,[],[[278943747785000000,0,0,1],[438375640120000000,0,1,2],[76124665923100000,0,2,3],[7940351466510000,7,0,1],[6357621575330000,7,1,2],[6369107955500000000,1,4],[11486380170000000,1,0],[11486380170000000,1,1],[11486380170000000,1,2],[11486380170000000,1,3]]⟩
def row : Evidence := ⟨key, packet, [⟨1,21,[]⟩,⟨2,8,[]⟩,⟨3,4,[]⟩,⟨4,0,[]⟩,⟨5,0,[]⟩,⟨6,0,[]⟩,⟨7,0,[]⟩,⟨9,4,[]⟩,⟨11,1,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨29,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,0,1,13],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00051
