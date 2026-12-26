module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R10914
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,1,1,3,3,19],0)
def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1221480484850608869890012,[],[[4613314606567235435549060000,7,3,4],[132704777365074847455002000000000,5,4,5],[146024423928276456445094000,12,2,4],[390752044449400000,24,5,1214711769170000,7714446721778647],[11281192801014783150020000000,1,0],[11281192801014783150020000000,1,1],[11281192801014783150020000000,1,2],[11281192801014783150020000000,1,3],[11281192801014783150020000000,1,4],[11281192801014783150020000000,1,5]]⟩
def row : Evidence := ⟨key, packet, [⟨0,5,[]⟩,⟨1,4,[]⟩,⟨3,2,[]⟩,⟨5,3,[]⟩,⟨7,2,[]⟩,⟨11,4,[]⟩,⟨15,1,[]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨51,0,[]⟩,⟨55,0,[]⟩,⟨59,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,1,1,3,3,19],0) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10914

namespace NOTTKernel.R10915
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,1,1,3,3,23],0)
def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1221227563772966490594878,[],[[4779413228816973756678040000,7,3,4],[129414561703302624332196000,12,2,4],[500000000000000000,24,5,1214711769170000,7714446721778647],[10859657671610817658130000000,1,0],[10859657671610817658130000000,1,1],[10859657671610817658130000000,1,2],[10859657671610817658130000000,1,3],[10859657671610817658130000000,1,4],[10859657671610817658130000000,1,5]]⟩
def row : Evidence := ⟨key, packet, [⟨0,9,[]⟩,⟨1,8,[]⟩,⟨3,6,[]⟩,⟨5,3,[]⟩,⟨7,2,[]⟩,⟨11,4,[]⟩,⟨15,1,[]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨55,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,1,1,3,3,23],0) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10915

namespace NOTTKernel.R10916
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,1,1,3,3,27],0)
def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1220473670580684985611026,[],[[2329682082769510724881740000,7,3,4],[83205889853964952906860000000000,5,4,5],[374387676308048927511826000,12,2,4],[431501536442000000,24,5,1214711769170000,7714446721778647],[9603169017808309351710000000,1,0],[9603169017808309351710000000,1,1],[9603169017808309351710000000,1,2],[9603169017808309351710000000,1,3],[9603169017808309351710000000,1,4],[9603169017808309351710000000,1,5]]⟩
def row : Evidence := ⟨key, packet, [⟨0,7,[]⟩,⟨1,6,[]⟩,⟨3,4,[]⟩,⟨5,8,[]⟩,⟨7,2,[]⟩,⟨11,2,[]⟩,⟨15,1,[]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨59,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,1,1,3,3,27],0) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10916

namespace NOTTKernel.R10917
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,1,1,3,3,31],0)
def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1219426683243603473005712,[],[[4706282129716595301974200000,7,3,4],[201928758632070168376317000000000,5,4,5],[136727671613340469802580000,12,2,4],[333764055179900000,24,5,1214711769170000,7714446721778647],[7858190122672455009520000000,1,0],[7858190122672455009520000000,1,1],[7858190122672455009520000000,1,2],[7858190122672455009520000000,1,3],[7858190122672455009520000000,1,4],[7858190122672455009520000000,1,5]]⟩
def row : Evidence := ⟨key, packet, [⟨0,3,[]⟩,⟨1,2,[]⟩,⟨3,0,[]⟩,⟨5,1,[]⟩,⟨7,0,[]⟩,⟨11,4,[]⟩,⟨15,1,[]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,1,1,3,3,31],0) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10917
