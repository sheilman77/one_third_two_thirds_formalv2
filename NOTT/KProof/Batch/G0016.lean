module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R00253
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,1,9],0)
def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1220273067511735800174165,[],[[4613314606567235435549060000,7,2,3],[132704777365074847455002000000000,5,3,4],[146024423928276456445094000,12,1,3],[390752044449400000,24,4,1214711769170000,6827272709332647],[11122596683471600348330000000,1,0],[11122596683471600348330000000,1,1],[11122596683471600348330000000,1,2],[11122596683471600348330000000,1,3],[11122596683471600348330000000,1,4]]⟩
def row : Evidence := ⟨key, packet, [⟨0,8,[]⟩,⟨1,6,[]⟩,⟨2,3,[]⟩,⟨3,2,[]⟩,⟨5,4,[]⟩,⟨7,1,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨25,0,[]⟩,⟨27,0,[]⟩,⟨29,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,1,9],0) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00253

namespace NOTTKernel.R00254
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,1,11],0)
def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1219708976670962971646795,[],[[4443559713761244110980150000,7,2,3],[160386372153708019161708000000000,5,3,4],[162999913208875588901985000,12,1,3],[367963432787600000,24,4,1214711769170000,6827272709332647],[9994415001925943293590000000,1,0],[9994415001925943293590000000,1,1],[9994415001925943293590000000,1,2],[9994415001925943293590000000,1,3],[9994415001925943293590000000,1,4]]⟩
def row : Evidence := ⟨key, packet, [⟨0,6,[]⟩,⟨1,4,[]⟩,⟨2,3,[]⟩,⟨3,2,[]⟩,⟨5,4,[]⟩,⟨7,1,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨27,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,1,11],0) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00254

namespace NOTTKernel.R00255
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,1,13],0)
def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1219046146312589765291505,[],[[2533527641074702219241110000,7,2,3],[192344178909176420183479000000000,5,3,4],[354003120477529778075889000,12,1,3],[341654469981300000,24,4,1214711769170000,6827272709332647],[8668754285179530583010000000,1,0],[8668754285179530583010000000,1,1],[8668754285179530583010000000,1,2],[8668754285179530583010000000,1,3],[8668754285179530583010000000,1,4]]⟩
def row : Evidence := ⟨key, packet, [⟨0,6,[]⟩,⟨1,0,[]⟩,⟨2,6,[]⟩,⟨3,2,[]⟩,⟨5,2,[]⟩,⟨7,1,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨29,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,1,13],0) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00255

namespace NOTTKernel.R00256
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,1,15],0)
def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1218242980732924959237810,[],[[4706282129716595301974200000,7,2,3],[201928758632070168376317000000000,5,3,4],[136727671613340469802580000,12,1,3],[333764055179900000,24,4,1214711769170000,6827272709332647],[7062423125849918475620000000,1,0],[7062423125849918475620000000,1,1],[7062423125849918475620000000,1,2],[7062423125849918475620000000,1,3],[7062423125849918475620000000,1,4]]⟩
def row : Evidence := ⟨key, packet, [⟨0,4,[]⟩,⟨1,2,[]⟩,⟨2,3,[]⟩,⟨3,2,[]⟩,⟨5,4,[]⟩,⟨7,1,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,1,15],0) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00256
