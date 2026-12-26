module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R07438
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,5,3,3,35],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10078599523135,[],[[35455581706150000,7,4,5],[2500000000000000000000,5,5,6],[1454441829385000,12,3,5],[125000000000000000000,25,6,20,157],[112285033050000000,1,0],[112285033050000000,1,1],[112285033050000000,1,2],[112285033050000000,1,3],[112285033050000000,1,4],[112285033050000000,1,5],[112285033050000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨1,3,[]⟩,⟨2,1,[]⟩,⟨3,0,[]⟩,⟨5,2,[]⟩,⟨7,0,[]⟩,⟨13,1,[]⟩,⟨15,0,[]⟩,⟨19,1,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨51,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨99,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨115,0,[]⟩,⟨119,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,5,3,3,35],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07438

namespace NOTTKernel.R07439
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,5,3,3,39],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10072147749807,[],[[24971514756900000,7,4,5],[2497151475690000000000,5,5,6],[2502848524310000,12,3,5],[125142426215500000000,25,6,20,157],[103068214010000000,1,0],[103068214010000000,1,1],[103068214010000000,1,2],[103068214010000000,1,3],[103068214010000000,1,4],[103068214010000000,1,5],[103068214010000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨1,3,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,2,[]⟩,⟨7,0,[]⟩,⟨13,1,[]⟩,⟨15,0,[]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨51,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,5,3,3,39],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07439

namespace NOTTKernel.R07440
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,5,3,3,47],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10055507339804,[],[[15389587405160000,7,4,5],[1538958740516000000000,5,5,6],[3461041259484000,12,3,5],[173052062974200000000,25,6,20,157],[79296199720000000,1,0],[79296199720000000,1,1],[79296199720000000,1,2],[79296199720000000,1,3],[79296199720000000,1,4],[79296199720000000,1,5],[79296199720000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨1,8,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,6,[]⟩,⟨7,0,[]⟩,⟨13,8,[]⟩,⟨15,2,[]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩,⟨31,1,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨51,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨111,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,5,3,3,47],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07440

namespace NOTTKernel.R07441
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,5,3,3,51],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10062740203281,[],[[3418639235070000,7,4,5],[4658136076493000,12,3,5],[250000000000000000000,25,6,20,157],[89628861830000000,1,0],[89628861830000000,1,1],[89628861830000000,1,2],[89628861830000000,1,3],[89628861830000000,1,4],[89628861830000000,1,5],[89628861830000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨1,24,[]⟩,⟨2,9,[]⟩,⟨3,8,[]⟩,⟨5,20,[]⟩,⟨7,6,[]⟩,⟨13,13,[]⟩,⟨15,4,[]⟩,⟨19,3,[]⟩,⟨23,2,[]⟩,⟨31,1,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨51,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨115,0,[]⟩,⟨119,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,5,3,3,51],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07441

namespace NOTTKernel.R07442
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,5,3,3,55],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10061895392265,[],[[2796230443600000,7,4,5],[4720376955640000,12,3,5],[250000000000000000000,25,6,20,157],[88421988950000000,1,0],[88421988950000000,1,1],[88421988950000000,1,2],[88421988950000000,1,3],[88421988950000000,1,4],[88421988950000000,1,5],[88421988950000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨1,24,[]⟩,⟨2,9,[]⟩,⟨3,8,[]⟩,⟨5,23,[]⟩,⟨7,6,[]⟩,⟨13,13,[]⟩,⟨15,4,[]⟩,⟨19,3,[]⟩,⟨23,2,[]⟩,⟨31,1,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨51,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨119,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,5,3,3,55],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07442

namespace NOTTKernel.R07443
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,5,3,3,63],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10053415443277,[],[[16996338988580000,7,4,5],[1699633898858000000000,5,5,6],[3300366101142000,12,3,5],[165018305057100000000,25,6,20,157],[76307776110000000,1,0],[76307776110000000,1,1],[76307776110000000,1,2],[76307776110000000,1,3],[76307776110000000,1,4],[76307776110000000,1,5],[76307776110000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨1,8,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,4,[]⟩,⟨7,0,[]⟩,⟨13,6,[]⟩,⟨15,2,[]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩,⟨31,1,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨51,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,5,3,3,63],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07443
