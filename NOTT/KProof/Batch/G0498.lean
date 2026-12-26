module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R06765
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,3,1,17],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10065497132597,[],[[141066617868500000,4,2,3],[42946669106580000,7,3,4],[21582496440950000000,1,5],[2147333455329000000000,5,4,5],[109161887660000000,1,0],[109161887660000000,1,1],[109161887660000000,1,2],[109161887660000000,1,3],[109161887660000000,1,4]]⟩
def row : Evidence := ⟨key, packet, [⟨1,0,[]⟩,⟨2,1,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨17,0,[]⟩,⟨19,0,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨49,0,[]⟩,⟨51,0,[]⟩,⟨53,0,[]⟩,⟨55,0,[]⟩,⟨59,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,3,1,17],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06765

namespace NOTTKernel.R06766
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,3,1,19],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10060842457731,[],[[137187877553400000,4,2,3],[43140606122330000,7,3,4],[21671707157380000000,1,5],[2157030306116000000000,5,4,5],[101404096220000000,1,0],[101404096220000000,1,1],[101404096220000000,1,2],[101404096220000000,1,3],[101404096220000000,1,4]]⟩
def row : Evidence := ⟨key, packet, [⟨1,0,[]⟩,⟨2,1,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨17,0,[]⟩,⟨19,0,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨51,0,[]⟩,⟨55,0,[]⟩,⟨59,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,3,1,19],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06766

namespace NOTTKernel.R06767
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,3,1,21],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10052728603949,[],[[170815744136600000,4,2,3],[41459212793170000,7,3,4],[20817487403170000000,1,5],[2072960639659000000000,5,4,5],[87881006580000000,1,0],[87881006580000000,1,1],[87881006580000000,1,2],[87881006580000000,1,3],[87881006580000000,1,4]]⟩
def row : Evidence := ⟨key, packet, [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨17,0,[]⟩,⟨19,0,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨53,0,[]⟩,⟨55,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,3,1,21],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06767

namespace NOTTKernel.R06768
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,3,1,23],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10051366138149,[],[[167547952736200000,4,2,3],[41622602363190000,7,3,4],[20896911411840000000,1,5],[2081130118159000000000,5,4,5],[85610230250000000,1,0],[85610230250000000,1,1],[85610230250000000,1,2],[85610230250000000,1,3],[85610230250000000,1,4]]⟩
def row : Evidence := ⟨key, packet, [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨17,0,[]⟩,⟨19,0,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨55,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,3,1,23],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06768

namespace NOTTKernel.R06769
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,3,1,27],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10045050738741,[],[[289761744949100000,4,2,3],[35511912752540000,7,3,4],[17831040940840000000,1,5],[1775595637627000000000,5,4,5],[75084564570000000,1,0],[75084564570000000,1,1],[75084564570000000,1,2],[75084564570000000,1,3],[75084564570000000,1,4]]⟩
def row : Evidence := ⟨key, packet, [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨17,0,[]⟩,⟨19,0,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨59,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,3,1,27],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06769

namespace NOTTKernel.R06770
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,3,1,31],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10043511135593,[],[[148708206554900000,4,2,3],[42564589672260000,7,3,4],[21354813395450000000,1,5],[2128229483613000000000,5,4,5],[72518559320000000,1,0],[72518559320000000,1,1],[72518559320000000,1,2],[72518559320000000,1,3],[72518559320000000,1,4]]⟩
def row : Evidence := ⟨key, packet, [⟨1,0,[]⟩,⟨2,1,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨17,0,[]⟩,⟨19,0,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,3,1,31],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06770
