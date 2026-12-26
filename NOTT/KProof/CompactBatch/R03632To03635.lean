module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R03632
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,1,5,31,23],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10006581415218,[],[[537538293013400000,0,1,2],[138899658940400000,4,1,2],[34020412405900000,4,3,4],[12683068922610000,7,5,6],[1627109464142000000,27,7958],[9402021740000000,1,0],[9402021740000000,1,1],[9402021740000000,1,2],[9402021740000000,1,3],[9402021740000000,1,4],[9402021740000000,1,5],[9402021740000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨2,42,[1,25]⟩,⟨3,13,[]⟩,⟨5,6,[]⟩,⟨7,2,[]⟩,⟨9,16,[]⟩,⟨11,4,[]⟩,⟨13,3,[]⟩,⟨15,1,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨29,1,[]⟩,⟨31,0,[]⟩,⟨63,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,1,5,31,23],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R03632

namespace NOTTKernel.R03633
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,1,5,31,29],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10004528222495,[],[[880701376311600000,0,1,2],[10377036170210000000,1,5],[1565763977180000000,1,6],[6468889280000000,1,0],[6468889280000000,1,1],[6468889280000000,1,2],[6468889280000000,1,3],[6468889280000000,1,4]]⟩
def row : Evidence := ⟨key, packet, [⟨2,24,[23]⟩,⟨3,11,[]⟩,⟨5,0,[]⟩,⟨7,2,[]⟩,⟨9,2,[]⟩,⟨11,2,[]⟩,⟨13,0,[]⟩,⟨15,1,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨29,0,[]⟩,⟨31,0,[]⟩,⟨63,0,[]⟩,⟨93,0,[]⟩,⟨95,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,1,5,31,29],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R03633

namespace NOTTKernel.R03634
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,1,5,31,31],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10005038270979,[],[[826262694834200000,0,1,2],[8368132260860000,7,5,6],[900559825572000000,27,7958],[7197529970000000,1,0],[7197529970000000,1,1],[7197529970000000,1,2],[7197529970000000,1,3],[7197529970000000,1,4],[7197529970000000,1,5],[7197529970000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨2,25,[1,9,11,18]⟩,⟨3,10,[]⟩,⟨5,6,[]⟩,⟨7,2,[]⟩,⟨9,11,[]⟩,⟨11,2,[]⟩,⟨13,3,[]⟩,⟨15,0,[]⟩,⟨21,2,[]⟩,⟨23,0,[]⟩,⟨29,1,[]⟩,⟨31,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,1,5,31,31],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R03634

namespace NOTTKernel.R03635
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,1,5,31,63],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10006632009083,[],[[561013437751400000,0,1,2],[219493281124300000,4,1,2],[2194932811243000000,27,7958],[9474298690000000,1,0],[9474298690000000,1,1],[9474298690000000,1,2],[9474298690000000,1,3],[9474298690000000,1,4],[9474298690000000,1,5],[9474298690000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨2,29,[]⟩,⟨3,9,[]⟩,⟨5,5,[]⟩,⟨7,0,[]⟩,⟨9,10,[]⟩,⟨11,2,[]⟩,⟨13,1,[]⟩,⟨15,0,[]⟩,⟨21,1,[]⟩,⟨23,0,[]⟩,⟨29,0,[]⟩,⟨31,0,[]⟩,⟨63,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,1,5,31,63],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R03635
