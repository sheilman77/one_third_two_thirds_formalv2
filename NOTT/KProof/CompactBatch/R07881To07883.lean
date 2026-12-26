module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R07881
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,7,15,5,3],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10013871095609,[],[[378168567141200000,0,5,6],[21198537637870000,7,4,5],[200373115996000000,4,5,6],[104736470242050000000,25,6,20,157],[19815850870000000,1,0],[19815850870000000,1,1],[19815850870000000,1,2],[19815850870000000,1,3],[19815850870000000,1,4],[19815850870000000,1,5],[19815850870000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨1,6,[]⟩,⟨2,5,[]⟩,⟨3,4,[]⟩,⟨5,4,[]⟩,⟨7,3,[]⟩,⟨15,2,[]⟩,⟨31,26,[1,2,3,5,6,7,8,10,11,12,13,15,16,17,18,19,21,22,23,24,25]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨63,4,[1,2,3]⟩,⟨67,0,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,7,15,5,3],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07881

namespace NOTTKernel.R07882
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,7,15,5,5],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10029088652866,[],[[121863583339250000,2,1,2],[27983917311350000,7,4,5],[23270649352950000,7,5,6],[121863583339250000000,25,6,20,157],[41555218380000000,1,0],[41555218380000000,1,1],[41555218380000000,1,2],[41555218380000000,1,3],[41555218380000000,1,4],[41555218380000000,1,5],[41555218380000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨1,2,[]⟩,⟨2,7,[]⟩,⟨3,2,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,3,[1,2]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨69,0,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨101,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,7,15,5,5],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07882

namespace NOTTKernel.R07883
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,7,15,5,7],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10012009507035,[],[[301035647690100000,0,5,6],[87382208486000000,2,1,2],[17567328499270000,7,4,5],[173762233373300000,4,5,6],[87382208486000000000,25,6,20,157],[17156438620000000,1,0],[17156438620000000,1,1],[17156438620000000,1,2],[17156438620000000,1,3],[17156438620000000,1,4],[17156438620000000,1,5],[17156438620000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨1,6,[]⟩,⟨2,15,[10,11]⟩,⟨3,7,[4]⟩,⟨5,4,[]⟩,⟨7,3,[]⟩,⟨15,3,[2]⟩,⟨31,38,[1,2,3,4,6,7,8,9,10,12,13,14,15,16,17,19,20,21,22,23,24,26,27,28,29,30,31,33,34,35,36,37]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨63,3,[1,2]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,7,15,5,7],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07883
