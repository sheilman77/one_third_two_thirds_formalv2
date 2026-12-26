module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R00748
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,1,5,2,55],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10029476943908,[],[[190818698066100000,4,1,2],[284247354911600000,4,4,5],[1839516917880000000000,5,5,6],[1307893863483000,12,3,5],[105096434442950000000,25,6,20,157],[42109919870000000,1,0],[42109919870000000,1,1],[42109919870000000,1,2],[42109919870000000,1,3],[42109919870000000,1,4],[42109919870000000,1,5],[42109919870000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨1,10,[]⟩,⟨2,3,[]⟩,⟨3,2,[]⟩,⟨5,6,[]⟩,⟨7,0,[]⟩,⟨9,6,[]⟩,⟨11,1,[]⟩,⟨13,4,[]⟩,⟨15,0,[]⟩,⟨21,11,[]⟩,⟨23,0,[]⟩,⟨29,11,[1,2,3]⟩,⟨31,1,[]⟩,⟨34,0,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨119,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,1,5,2,55],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00748

namespace NOTTKernel.R00749
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,1,5,2,63],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10024269811916,[],[[190651520001100000,4,1,2],[253894521562100000,4,4,5],[1860031593863000000000,5,5,6],[1601103421048000,12,3,5],[104670228472850000000,25,6,20,157],[34671159880000000,1,0],[34671159880000000,1,1],[34671159880000000,1,2],[34671159880000000,1,3],[34671159880000000,1,4],[34671159880000000,1,5],[34671159880000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨1,10,[]⟩,⟨2,3,[]⟩,⟨3,2,[]⟩,⟨5,4,[]⟩,⟨7,0,[]⟩,⟨9,6,[]⟩,⟨11,1,[]⟩,⟨13,4,[]⟩,⟨15,0,[]⟩,⟨21,9,[]⟩,⟨23,0,[]⟩,⟨29,15,[1,2,3,4,5]⟩,⟨31,1,[]⟩,⟨34,0,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,1,5,2,63],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00749
