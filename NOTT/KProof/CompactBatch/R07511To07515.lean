module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R07511
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,5,7,13,31],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10002127853763,[],[[278903373367000000,0,0,1],[569615450161900000,0,1,2],[122618547028700000,0,5,6],[14431314721200000000,25,6,20,157],[3039791090000000,1,0],[3039791090000000,1,1],[3039791090000000,1,2],[3039791090000000,1,3],[3039791090000000,1,4],[3039791090000000,1,5],[3039791090000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨1,11,[]⟩,⟨2,27,[]⟩,⟨3,18,[]⟩,⟨5,0,[]⟩,⟨7,4,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨23,2,[]⟩,⟨31,0,[]⟩,⟨45,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,5,7,13,31],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07511

namespace NOTTKernel.R07512
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,5,7,13,45],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10018794667982,[],[[420518538089400000,4,1,2],[154540562748000000000,5,0,2],[79481461910550000,2,4,5],[202532240907300000000,25,6,20,157],[26849525690000000,1,0],[26849525690000000,1,1],[26849525690000000,1,2],[26849525690000000,1,3],[26849525690000000,1,4],[26849525690000000,1,5],[26849525690000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨1,5,[]⟩,⟨2,17,[]⟩,⟨3,8,[]⟩,⟨5,3,[]⟩,⟨7,4,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨23,2,[]⟩,⟨31,1,[]⟩,⟨45,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨109,0,[]⟩,⟨111,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,5,7,13,45],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07512

namespace NOTTKernel.R07513
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,5,7,13,47],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10015719455192,[],[[412466611468200000,0,1,2],[236480609599500000,4,1,2],[86906624028000000000,5,0,2],[57286084666400000,2,4,5],[113894973598350000000,25,6,20,157],[22456364560000000,1,0],[22456364560000000,1,1],[22456364560000000,1,2],[22456364560000000,1,3],[22456364560000000,1,4],[22456364560000000,1,5],[22456364560000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨1,7,[]⟩,⟨2,26,[]⟩,⟨3,10,[]⟩,⟨5,3,[]⟩,⟨7,4,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨23,2,[]⟩,⟨31,1,[]⟩,⟨45,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨111,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,5,7,13,47],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07513

namespace NOTTKernel.R07514
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,5,7,13,63],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10009967955158,[],[[347590361445800000,0,1,2],[121084337349400000,2,1,2],[84036144578300000,2,4,5],[121084337349400000000,25,6,20,157],[14239935940000000,1,0],[14239935940000000,1,1],[14239935940000000,1,2],[14239935940000000,1,3],[14239935940000000,1,4],[14239935940000000,1,5],[14239935940000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨1,10,[]⟩,⟨2,38,[]⟩,⟨3,14,[]⟩,⟨5,3,[]⟩,⟨7,4,[]⟩,⟨13,0,[]⟩,⟨15,2,[]⟩,⟨23,4,[]⟩,⟨31,1,[]⟩,⟨45,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,5,7,13,63],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07514

namespace NOTTKernel.R07515
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,5,7,15,1],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10011677168593,[],[[516715680905700000,0,1,2],[157486815094400000,4,1,2],[225017271414000000000,5,0,2],[33569300533200000,4,4,5],[13474138837220000,7,5,6],[134985087953000000,6,6],[16681669420000000,1,0],[16681669420000000,1,1],[16681669420000000,1,2],[16681669420000000,1,3],[16681669420000000,1,4],[16681669420000000,1,5],[16681669420000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨1,12,[]⟩,⟨2,29,[]⟩,⟨3,10,[]⟩,⟨5,0,[]⟩,⟨7,1,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨65,2,[]⟩,⟨67,2,[]⟩,⟨69,0,[]⟩,⟨71,0,[]⟩,⟨77,0,[]⟩,⟨79,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,5,7,15,1],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07515
