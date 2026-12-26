module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R09810
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,5,3,7,39],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10015385797392,[],[[57594841173450000,2,1,2],[271940165823400000,4,3,4],[318142728316900000,4,4,5],[17956513571470000000,1,6],[1153820849037000000000,5,5,6],[21979710560000000,1,0],[21979710560000000,1,1],[21979710560000000,1,2],[21979710560000000,1,3],[21979710560000000,1,4],[21979710560000000,1,5]]⟩
def row : Evidence := ⟨key, packet, [⟨3,8,[]⟩,⟨5,2,[]⟩,⟨7,0,[]⟩,⟨13,8,[]⟩,⟨15,4,[]⟩,⟨19,3,[]⟩,⟨23,2,[]⟩,⟨31,1,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,5,3,7,39],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09810

namespace NOTTKernel.R09811
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,5,3,7,47],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10009640460761,[],[[107120594111700000,0,4,5],[70178381445600000,2,1,2],[257149618301400000,4,3,4],[257149618301400000,4,4,5],[14049448375920000000,1,6],[978666435032000000000,5,5,6],[13772086800000000,1,0],[13772086800000000,1,1],[13772086800000000,1,2],[13772086800000000,1,3],[13772086800000000,1,4],[13772086800000000,1,5]]⟩
def row : Evidence := ⟨key, packet, [⟨3,10,[]⟩,⟨5,2,[]⟩,⟨7,2,[]⟩,⟨13,8,[]⟩,⟨15,4,[]⟩,⟨19,3,[]⟩,⟨23,2,[]⟩,⟨31,1,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨111,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,5,3,7,47],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09811

namespace NOTTKernel.R09812
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,5,3,7,55],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10011604792374,[],[[88619414346200000,2,1,2],[281151302387800000,4,3,4],[281151302387800000,4,4,5],[17740461144060000000,1,6],[832197378396000000000,5,5,6],[16578274820000000,1,0],[16578274820000000,1,1],[16578274820000000,1,2],[16578274820000000,1,3],[16578274820000000,1,4],[16578274820000000,1,5]]⟩
def row : Evidence := ⟨key, packet, [⟨3,10,[]⟩,⟨5,0,[]⟩,⟨7,6,[]⟩,⟨13,8,[]⟩,⟨15,4,[]⟩,⟨19,3,[]⟩,⟨23,2,[]⟩,⟨31,1,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨119,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,5,3,7,55],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09812

namespace NOTTKernel.R09813
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,5,3,7,63],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10008490663699,[],[[84190263225800000,2,1,2],[286055283519400000,4,3,4],[283204002299100000,4,4,5],[16850182164730000000,1,6],[939796612783000000000,5,5,6],[12129519570000000,1,0],[12129519570000000,1,1],[12129519570000000,1,2],[12129519570000000,1,3],[12129519570000000,1,4],[12129519570000000,1,5]]⟩
def row : Evidence := ⟨key, packet, [⟨3,10,[]⟩,⟨5,2,[]⟩,⟨7,2,[]⟩,⟨13,8,[]⟩,⟨15,4,[]⟩,⟨19,3,[]⟩,⟨23,2,[]⟩,⟨31,1,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,5,3,7,63],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09813
