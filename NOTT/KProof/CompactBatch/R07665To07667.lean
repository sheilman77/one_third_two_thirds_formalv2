module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R07665
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,7,7,7,1],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10005697917988,[],[[25551075877820000,7,3,4],[26174429959940000,7,4,5],[24023230101850000,7,5,6],[242512640603900000,6,6],[8139882840000000,1,0],[8139882840000000,1,1],[8139882840000000,1,2],[8139882840000000,1,3],[8139882840000000,1,4],[8139882840000000,1,5],[8139882840000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨1,5,[]⟩,⟨2,4,[]⟩,⟨3,3,[]⟩,⟨5,3,[]⟩,⟨7,2,[]⟩,⟨15,16,[6,8,9,12,13]⟩,⟨23,0,[]⟩,⟨31,3,[2]⟩,⟨39,0,[]⟩,⟨47,2,[]⟩,⟨55,0,[]⟩,⟨63,1,[]⟩,⟨65,0,[]⟩,⟨67,0,[]⟩,⟨69,0,[]⟩,⟨71,0,[]⟩,⟨79,1,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,7,7,7,1],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07665

namespace NOTTKernel.R07666
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,7,7,7,2],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10012790456371,[],[[29268024446700000,0,5,6],[18695106256600000,7,0,1],[21204883406430000,7,3,4],[20499411180660000,7,4,5],[17978690455040000,7,5,6],[93475531283000000000,25,6,20,157],[18272080530000000,1,0],[18272080530000000,1,1],[18272080530000000,1,2],[18272080530000000,1,3],[18272080530000000,1,4],[18272080530000000,1,5],[18272080530000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨1,9,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,3,[]⟩,⟨7,2,[]⟩,⟨15,45,[1,7,9,10,11,12,13,16,17,18,19,20,21,23,24,26,27,28,29,30,32,33,34,35,36,37,40,41,42,43,44]⟩,⟨23,0,[]⟩,⟨31,9,[1,5,6,8]⟩,⟨39,0,[]⟩,⟨47,1,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨66,0,[]⟩,⟨67,0,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,7,7,7,2],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07666

namespace NOTTKernel.R07667
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,7,7,7,3],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10005172202392,[],[[180173744161000000,0,5,6],[17530375593360000,7,0,1],[15711884772170000,7,3,4],[16749294302800000,7,4,5],[14460695322210000,7,5,6],[87651877966800000000,25,6,20,157],[7388860560000000,1,0],[7388860560000000,1,1],[7388860560000000,1,2],[7388860560000000,1,3],[7388860560000000,1,4],[7388860560000000,1,5],[7388860560000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨1,11,[]⟩,⟨2,0,[]⟩,⟨3,3,[]⟩,⟨5,5,[]⟩,⟨7,4,[]⟩,⟨15,10,[8,9]⟩,⟨23,2,[]⟩,⟨31,4,[2,3]⟩,⟨39,0,[]⟩,⟨47,3,[2]⟩,⟨55,0,[]⟩,⟨63,2,[1]⟩,⟨67,0,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,7,7,7,3],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07667
