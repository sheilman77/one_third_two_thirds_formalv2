module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R00897
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,1,7,2,47],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10111111111112,[],[[274747342981000000000,5,2,4],[43554984641270000,7,4,5],[2431313164255000000000,5,5,6],[507127864383000,12,3,5],[121565658212750000000,25,6,20,157],[158730158730000000,1,0],[158730158730000000,1,1],[158730158730000000,1,2],[158730158730000000,1,3],[158730158730000000,1,4],[158730158730000000,1,5],[158730158730000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨1,4,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,2,[]⟩,⟨7,0,[]⟩,⟨9,2,[]⟩,⟨11,0,[]⟩,⟨13,1,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨34,0,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨111,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,1,7,2,47],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00897

namespace NOTTKernel.R00898
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,1,7,2,55],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10079923320883,[],[[50000000000000000,7,4,5],[2500000000000000000000,5,5,6],[125000000000000000000,25,6,20,157],[114176172690000000,1,0],[114176172690000000,1,1],[114176172690000000,1,2],[114176172690000000,1,3],[114176172690000000,1,4],[114176172690000000,1,5],[114176172690000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨1,2,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,1,[]⟩,⟨7,0,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨23,11,[1,2,3,4,5]⟩,⟨31,0,[]⟩,⟨34,0,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨119,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,1,7,2,55],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00898

namespace NOTTKernel.R00899
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,1,7,2,63],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10068824873705,[],[[50000000000000000,7,4,5],[1061759575063000000000,5,5,6],[196912021246850000000,25,6,20,157],[98321248150000000,1,0],[98321248150000000,1,1],[98321248150000000,1,2],[98321248150000000,1,3],[98321248150000000,1,4],[98321248150000000,1,5],[98321248150000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨1,9,[]⟩,⟨2,6,[]⟩,⟨3,5,[]⟩,⟨5,6,[]⟩,⟨7,4,[]⟩,⟨9,2,[]⟩,⟨11,0,[]⟩,⟨13,1,[]⟩,⟨15,0,[]⟩,⟨23,4,[]⟩,⟨31,1,[]⟩,⟨34,0,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,1,7,2,63],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00899
