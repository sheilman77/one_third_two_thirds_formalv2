module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R00097
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,0,3,8],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10072727485251,[],[[48492762381310000,7,2,3],[3135687712790000000,1,4],[25522307317750000000,1,5],[2309166753898000000000,5,3,5],[121212475420000000,1,0],[121212475420000000,1,1],[121212475420000000,1,2],[121212475420000000,1,3]]⟩
def row : Evidence := ⟨key, packet, [⟨1,2,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,14,[]⟩,⟨7,1,[]⟩,⟨8,0,[]⟩,⟨9,0,[]⟩,⟨10,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨40,0,[]⟩,⟨41,0,[]⟩,⟨42,0,[]⟩,⟨43,0,[]⟩,⟨45,0,[]⟩,⟨47,0,[]⟩,⟨59,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,0,3,8],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00097

namespace NOTTKernel.R00098
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,0,3,9],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10066857278368,[],[[48608488819490000,7,2,3],[2894451158300000000,1,4],[25482948752610000000,1,5],[2323696886416000000000,5,3,5],[111428797280000000,1,0],[111428797280000000,1,1],[111428797280000000,1,2],[111428797280000000,1,3]]⟩
def row : Evidence := ⟨key, packet, [⟨1,2,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,14,[]⟩,⟨7,1,[]⟩,⟨8,0,[]⟩,⟨9,0,[]⟩,⟨10,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨41,0,[]⟩,⟨43,0,[]⟩,⟨45,0,[]⟩,⟨47,0,[]⟩,⟨59,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,0,3,9],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00098

namespace NOTTKernel.R00099
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,0,3,10],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10071862991656,[],[[49444501934810000,7,2,3],[1230767783140000000,1,4],[27680468468490000000,1,5],[2188380511908000000000,5,3,5],[119771652760000000,1,0],[119771652760000000,1,1],[119771652760000000,1,2],[119771652760000000,1,3]]⟩
def row : Evidence := ⟨key, packet, [⟨1,9,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,14,[]⟩,⟨7,3,[]⟩,⟨8,0,[]⟩,⟨9,0,[]⟩,⟨10,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨42,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨59,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,0,3,10],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00099

namespace NOTTKernel.R00100
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,0,3,11],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10068588996658,[],[[49344168444900000,7,2,3],[1425978104620000000,1,4],[27477309608710000000,1,5],[2198117383063000000000,5,3,5],[114314994430000000,1,0],[114314994430000000,1,1],[114314994430000000,1,2],[114314994430000000,1,3]]⟩
def row : Evidence := ⟨key, packet, [⟨1,9,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,14,[]⟩,⟨7,3,[]⟩,⟨8,0,[]⟩,⟨9,0,[]⟩,⟨10,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨59,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,0,3,11],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00100

namespace NOTTKernel.R00101
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,0,3,13],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10053201715966,[],[[98317744095100000,4,1,2],[45084112795250000,7,2,3],[22630725924230000000,1,5],[2254205639762000000000,5,3,5],[88669526610000000,1,0],[88669526610000000,1,1],[88669526610000000,1,2],[88669526610000000,1,3],[88669526610000000,1,4]]⟩
def row : Evidence := ⟨key, packet, [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,1,[]⟩,⟨7,0,[]⟩,⟨8,0,[]⟩,⟨9,0,[]⟩,⟨10,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨45,0,[]⟩,⟨47,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,0,3,13],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00101

namespace NOTTKernel.R00102
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,0,3,15],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10053800066704,[],[[50000000000000000,7,2,3],[26765032966100000000,1,5],[2332463381174000000000,5,3,5],[89666777840000000,1,0],[89666777840000000,1,1],[89666777840000000,1,2],[89666777840000000,1,3],[89666777840000000,1,4]]⟩
def row : Evidence := ⟨key, packet, [⟨1,9,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,44,[1,2,3,4,5]⟩,⟨7,0,[]⟩,⟨8,0,[]⟩,⟨9,0,[]⟩,⟨10,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,0,3,15],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00102
