module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R07522
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,5,7,15,23],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10002568688311,[],[[499428559441500000,0,1,2],[454111692648300000,0,3,4],[6138719031100000,0,5,6],[20160514439550000000,25,6,20,157],[3669554730000000,1,0],[3669554730000000,1,1],[3669554730000000,1,2],[3669554730000000,1,3],[3669554730000000,1,4],[3669554730000000,1,5],[3669554730000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨1,20,[]⟩,⟨2,48,[41]⟩,⟨3,23,[]⟩,⟨5,5,[]⟩,⟨7,6,[]⟩,⟨13,3,[]⟩,⟨15,2,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,1,[]⟩,⟨63,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,5,7,15,23],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07522

namespace NOTTKernel.R07523
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,5,7,15,31],1)
def packet : Insertion.Rows.Replay.Packet := ⟨2772000000000,27724233797238132,[1,1,1,2,1,3,1,4,3,7,4,11,7,18],[[624774573701863200000,0,0,1],[1275677810917448400000,0,1,2],[26948155104208800000,0,3,4],[222979872841110000000,0,5,6],[140815273192971300000000,11,1],[29179247331742200000000,25,6,20,157],[6048281768760000000,1,0],[6048281768760000000,1,1],[6048281768760000000,1,2],[6048281768760000000,1,3],[6048281768760000000,1,4],[6048281768760000000,1,5],[6048281768760000000,1,6],[1,33,1,1,140815273192971300000000],[1,34,1,1,5491795654525880700000000],[1,33,3,1,140815273192971300000000],[1,34,3,0,70407636596485650000000],[1,33,5,1,140815273192971300000000],[1,34,5,0,140815273192971300000000],[1,33,7,1,281630546385942600000000],[1,34,7,0,93876848795314200000000],[1,33,13,1,140815273192971300000000],[1,34,13,0,140815273192971300000000],[1,33,15,1,422445819578913900000000],[1,34,15,0,105611454894728475000000],[1,33,23,1,281630546385942600000000],[1,34,23,0,93876848795314200000000],[1,33,31,1,704076365964856500000000],[1,34,31,0,100582337994979500000000],[1,33,47,1,422445819578913900000000],[1,34,47,0,105611454894728475000000],[1,33,63,1,1126522185543770400000000],[1,34,63,0,102411107776706400000000],[1,33,95,1,704076365964856500000000],[1,34,95,0,100582337994979500000000],[1,33,127,1,1830598551508626900000000],[1,34,127,0,101699919528257050000000]]⟩
def row : Evidence := ⟨key, packet, [⟨1,61,[]⟩,⟨2,27,[]⟩,⟨3,18,[]⟩,⟨5,0,[]⟩,⟨7,2,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨23,1,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,5,7,15,31],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07523

namespace NOTTKernel.R07524
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,5,7,15,47],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10006918157239,[],[[616915695092100000,0,1,2],[74561907718600000,2,1,2],[84836674033500000,4,4,5],[74561907718600000000,25,6,20,157],[9883081770000000,1,0],[9883081770000000,1,1],[9883081770000000,1,2],[9883081770000000,1,3],[9883081770000000,1,4],[9883081770000000,1,5],[9883081770000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨1,10,[]⟩,⟨2,38,[]⟩,⟨3,12,[]⟩,⟨5,3,[]⟩,⟨7,4,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨23,2,[]⟩,⟨31,1,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨111,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,5,7,15,47],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07524

namespace NOTTKernel.R07525
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,5,7,15,63],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10003663199218,[],[[928280773143400000,0,1,2],[35859613428300000000,25,6,20,157],[5233141740000000,1,0],[5233141740000000,1,1],[5233141740000000,1,2],[5233141740000000,1,3],[5233141740000000,1,4],[5233141740000000,1,5],[5233141740000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨1,6,[]⟩,⟨2,17,[]⟩,⟨3,7,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,5,7,15,63],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07525

namespace NOTTKernel.R07526
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,5,7,23],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10006273813864,[],[[364298949969100000,0,1,2],[519332921556500000,0,3,4],[29092032118600000,2,1,2],[5828862780160000000,1,5],[10456356440000000,1,0],[10456356440000000,1,1],[10456356440000000,1,2],[10456356440000000,1,3],[10456356440000000,1,4]]⟩
def row : Evidence := ⟨key, packet, [⟨1,15,[]⟩,⟨2,29,[]⟩,⟨3,13,[]⟩,⟨5,4,[]⟩,⟨7,4,[]⟩,⟨13,2,[]⟩,⟨15,1,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨55,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,5,7,23],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07526
