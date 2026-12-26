module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R00971
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,1,7,3,35],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10108653287099,[],[[50000000000000000,7,4,5],[2139417186251000000000,5,5,6],[143029140687450000000,25,6,20,157],[155218981570000000,1,0],[155218981570000000,1,1],[155218981570000000,1,2],[155218981570000000,1,3],[155218981570000000,1,4],[155218981570000000,1,5],[155218981570000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨1,2,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,5,[]⟩,⟨7,0,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨23,5,[]⟩,⟨31,0,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨99,0,[]⟩,⟨103,0,[]⟩,⟨107,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,1,7,3,35],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00971

namespace NOTTKernel.R00972
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,1,7,3,39],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10098160923119,[],[[50000000000000000,7,4,5],[2092797984006000000000,5,5,6],[145360100799700000000,25,6,20,157],[140229890170000000,1,0],[140229890170000000,1,1],[140229890170000000,1,2],[140229890170000000,1,3],[140229890170000000,1,4],[140229890170000000,1,5],[140229890170000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨1,2,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,5,[]⟩,⟨7,2,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨23,5,[]⟩,⟨31,0,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,1,7,3,39],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00972

namespace NOTTKernel.R00973
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,1,7,3,43],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10110054259371,[],[[50000000000000000,7,4,5],[2270886159461000000000,5,5,6],[136455692026950000000,25,6,20,157],[157220370530000000,1,0],[157220370530000000,1,1],[157220370530000000,1,2],[157220370530000000,1,3],[157220370530000000,1,4],[157220370530000000,1,5],[157220370530000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨1,2,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,1,[]⟩,⟨7,0,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨23,4,[]⟩,⟨31,0,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨107,0,[]⟩,⟨111,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,1,7,3,43],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00973

namespace NOTTKernel.R00974
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,1,7,3,47],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10100540364050,[],[[50000000000000000,7,4,5],[2082672703436000000000,5,5,6],[145866364828200000000,25,6,20,157],[143629091500000000,1,0],[143629091500000000,1,1],[143629091500000000,1,2],[143629091500000000,1,3],[143629091500000000,1,4],[143629091500000000,1,5],[143629091500000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨1,2,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,5,[]⟩,⟨7,2,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨23,4,[]⟩,⟨31,0,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨111,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,1,7,3,47],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00974

namespace NOTTKernel.R00975
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,1,7,3,55],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10059197823594,[],[[48766016120570000,7,4,5],[2395837190906000000000,5,5,6],[123398387943000,12,3,5],[130208140454700000000,25,6,20,157],[84568319420000000,1,0],[84568319420000000,1,1],[84568319420000000,1,2],[84568319420000000,1,3],[84568319420000000,1,4],[84568319420000000,1,5],[84568319420000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨1,2,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,1,[]⟩,⟨7,0,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨23,4,[]⟩,⟨31,0,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨119,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,1,7,3,55],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00975

namespace NOTTKernel.R00976
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,1,7,3,63],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10050348086684,[],[[50000000000000000,7,4,5],[1105422675522000000000,5,5,6],[194728866223900000000,25,6,20,157],[71925838120000000,1,0],[71925838120000000,1,1],[71925838120000000,1,2],[71925838120000000,1,3],[71925838120000000,1,4],[71925838120000000,1,5],[71925838120000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨1,9,[]⟩,⟨2,6,[]⟩,⟨3,5,[]⟩,⟨5,8,[]⟩,⟨7,4,[]⟩,⟨9,2,[]⟩,⟨11,0,[]⟩,⟨13,1,[]⟩,⟨15,0,[]⟩,⟨23,4,[]⟩,⟨31,1,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,1,7,3,63],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00976
