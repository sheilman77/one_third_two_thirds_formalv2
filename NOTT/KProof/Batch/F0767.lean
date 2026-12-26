module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R10787
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,1,0,0],0)
def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1217182806067623844402601,[],[[4338371433313768845267140000,7,1,2],[3855448042386413922568170000,7,2,3],[325451544665800000,24,3,1214711769170000,5941344852818647],[6177592243755933064210000000,1,0],[6177592243755933064210000000,1,1],[6177592243755933064210000000,1,2],[6177592243755933064210000000,1,3]]⟩
def row : Evidence := ⟨key, packet, [⟨0,0,[]⟩,⟨1,0,[]⟩,⟨3,30,[1,2,3,5,6,7,8,9,10,12,13,14,15,16,17,19,20,21,22,23,24,26,27,28,29]⟩,⟨4,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨8,0,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨12,0,[]⟩,⟨13,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,1,0,0],0) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10787

namespace NOTTKernel.R10788
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,1,0,0],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10011000744044,[],[[469798657718100000,0,1,2],[503355704698000000,0,2,3],[2712065618500000000,1,3],[27501860110000000,1,0],[27501860110000000,1,1],[27501860110000000,1,2]]⟩
def row : Evidence := ⟨key, packet, [⟨1,38,[1,5,6,7,9,11,13,17,18,19,20,22,23,25,26,27,29,30,31,33,34,37]⟩,⟨3,29,[1,2,3,4,6,7,8,9,11,12,13,14,16,17,18,19,21,22,23,24,26,27,28]⟩,⟨4,0,[]⟩,⟨5,0,[]⟩,⟨7,1,[]⟩,⟨8,0,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨12,0,[]⟩,⟨13,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,1,0,0],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10788

namespace NOTTKernel.R10789
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,1,0,1],0)
def packet : Insertion.Rows.Replay.Packet := ⟨20407157722056000000000,204157436885090522142336384,[1,1,1,1,2,3,1,2,3,8],[[7829017388212389825698121600000,0,1,2],[7650290275608303724645003200000,0,2,3],[27718799066263607487040800000,4,2,3],[1460124606263816356230594000000000,10,0],[6682921679313600000,24,3,1214711769170000,5941344852818647],[214649161326305355840960000000,1,0],[214649161326305355840960000000,1,1],[214649161326305355840960000000,1,2],[214649161326305355840960000000,1,3],[1,33,0,1,1460124606263816356230594000000000],[1,34,0,1,39423364369123041618226038000000000],[1,33,1,1,1460124606263816356230594000000000],[1,34,1,0,1460124606263816356230594000000000],[1,33,3,1,1460124606263816356230594000000000],[1,34,3,0,1460124606263816356230594000000000],[1,33,4,1,1460124606263816356230594000000000],[1,34,4,0,1460124606263816356230594000000000],[1,33,5,1,2920249212527632712461188000000000],[1,34,5,0,1460124606263816356230594000000000],[1,33,7,1,4380373818791449068691782000000000],[1,34,7,0,1460124606263816356230594000000000],[1,33,9,1,1460124606263816356230594000000000],[1,34,9,0,1460124606263816356230594000000000],[1,33,11,1,2920249212527632712461188000000000],[1,34,11,0,1460124606263816356230594000000000],[1,33,13,1,4380373818791449068691782000000000],[1,34,13,0,1460124606263816356230594000000000],[1,33,15,1,11680996850110530849844752000000000],[1,34,15,0,1460124606263816356230594000000000]]⟩
def row : Evidence := ⟨key, packet, [⟨0,77,[1,14,20,21,22,23,24,25,26,28,29,30,32,33,34,36,37,38,40,41,42,44,45,47,55,56,58,60,65,66,67,68,69,73,75]⟩,⟨1,8,[4]⟩,⟨3,6,[1,3,5]⟩,⟨4,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,1,0,1],0) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10789

namespace NOTTKernel.R10790
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,1,0,3,0],0)
def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1218813450517277437125947,[],[[3219219513393764426744770000,7,1,2],[34336379374949174428374200000,3,2,3,2],[2747130120406266421093490000,7,3,4],[226154894529700000,24,4,1214711769170000,6827272709332647],[8203362694311931898060000000,1,0],[8203362694311931898060000000,1,1],[8203362694311931898060000000,1,2],[8203362694311931898060000000,1,3],[8203362694311931898060000000,1,4]]⟩
def row : Evidence := ⟨key, packet, [⟨0,0,[]⟩,⟨1,0,[]⟩,⟨3,1,[]⟩,⟨4,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨16,0,[]⟩,⟨17,0,[]⟩,⟨19,0,[]⟩,⟨20,0,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨27,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,1,0,3,0],0) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10790

namespace NOTTKernel.R10791
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,1,0,3,0],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10004593578810,[],[[428146141616200000,0,1,2],[342516913292900000,0,2,3],[169746240693700000,0,3,4],[2300500668710000,7,3,4],[36585697710100000,6,4],[9187157620000000,1,0],[9187157620000000,1,1],[9187157620000000,1,2],[9187157620000000,1,3],[9187157620000000,1,4]]⟩
def row : Evidence := ⟨key, packet, [⟨1,19,[14]⟩,⟨3,20,[1,5,6,12,14,16,17,18]⟩,⟨4,0,[]⟩,⟨5,0,[]⟩,⟨7,3,[2]⟩,⟨11,7,[1,2,5,6]⟩,⟨15,3,[1,2]⟩,⟨16,10,[]⟩,⟨17,6,[]⟩,⟨19,3,[]⟩,⟨20,0,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨27,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,1,0,3,0],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10791

namespace NOTTKernel.R10792
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,1,0,3,1],0)
def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1215841785993020712454533,[],[[21204186260726010518791400000,0,2,3],[7003233129491858063208700000,0,3,4],[2701906564974710822825300000,7,1,2],[25169134280150348470366000000,4,2,3],[1996033391613271942386240000,7,3,4],[173829086180400000,24,4,1214711769170000,6827272709332647],[2260033646284367262900000000,1,0],[2260033646284367262900000000,1,1],[2260033646284367262900000000,1,2],[2260033646284367262900000000,1,3],[2260033646284367262900000000,1,4]]⟩
def row : Evidence := ⟨key, packet, [⟨0,0,[]⟩,⟨1,2,[]⟩,⟨3,14,[8,11,12]⟩,⟨4,0,[]⟩,⟨5,0,[]⟩,⟨7,2,[]⟩,⟨11,6,[1,2,5]⟩,⟨15,2,[1]⟩,⟨17,0,[]⟩,⟨19,0,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨27,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,1,0,3,1],0) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10792

namespace NOTTKernel.R10794
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,1,0,3,4],0)
def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1224138524251671110011350,[],[[6073558845850000000000000000,7,1,2],[303677942292500000000000000000000,5,2,4],[250000000000000000,24,4,1214711769170000,6827272709332647],[18853510163342220022700000000,1,0],[18853510163342220022700000000,1,1],[18853510163342220022700000000,1,2],[18853510163342220022700000000,1,3],[18853510163342220022700000000,1,4]]⟩
def row : Evidence := ⟨key, packet, [⟨0,0,[]⟩,⟨1,0,[]⟩,⟨3,0,[]⟩,⟨4,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨20,0,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,1,0,3,4],0) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10794

namespace NOTTKernel.R10795
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,1,0,3,5],0)
def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1223415539374968659701845,[],[[6073558845850000000000000000,7,1,2],[303677942292500000000000000000000,5,2,4],[250000000000000000,24,4,1214711769170000,6827272709332647],[17407540409937319403690000000,1,0],[17407540409937319403690000000,1,1],[17407540409937319403690000000,1,2],[17407540409937319403690000000,1,3],[17407540409937319403690000000,1,4]]⟩
def row : Evidence := ⟨key, packet, [⟨0,0,[]⟩,⟨1,0,[]⟩,⟨3,0,[]⟩,⟨4,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,1,0,3,5],0) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10795

namespace NOTTKernel.R10796
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,1,0,3,7],0)
def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1222008871419213100750615,[],[[6073558845850000000000000000,8,1,2],[248463770966646123262235000000000,5,2,4],[295454545454500000,24,4,1214711769170000,6827272709332647],[14594204498426201501230000000,1,0],[14594204498426201501230000000,1,1],[14594204498426201501230000000,1,2],[14594204498426201501230000000,1,3],[14594204498426201501230000000,1,4]]⟩
def row : Evidence := ⟨key, packet, [⟨0,0,[]⟩,⟨1,0,[]⟩,⟨3,0,[]⟩,⟨4,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,1,0,3,7],0) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10796

namespace NOTTKernel.R10797
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,1,0,3,11],0)
def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1216533846860918348651710,[],[[4178920883151336614256840000,8,1,2],[41361000822988849534829200000,4,2,3],[191604836312488921613012000000000,5,3,4],[157736873203600000,24,4,1214711769170000,6827272709332647],[3644155381836697303420000000,1,0],[3644155381836697303420000000,1,1],[3644155381836697303420000000,1,2],[3644155381836697303420000000,1,3],[3644155381836697303420000000,1,4]]⟩
def row : Evidence := ⟨key, packet, [⟨0,0,[]⟩,⟨1,0,[]⟩,⟨3,0,[]⟩,⟨4,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨27,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,1,0,3,11],0) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10797

namespace NOTTKernel.R10798
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,1,0,3,15],0)
def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1221831939692748904391035,[],[[6073558845850000000000000000,8,1,2],[242942353834000000000000000000000,5,2,4],[300000000000000000,24,4,1214711769170000,6827272709332647],[14240341045497808782070000000,1,0],[14240341045497808782070000000,1,1],[14240341045497808782070000000,1,2],[14240341045497808782070000000,1,3],[14240341045497808782070000000,1,4]]⟩
def row : Evidence := ⟨key, packet, [⟨0,0,[]⟩,⟨1,0,[]⟩,⟨3,4,[]⟩,⟨4,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨11,1,[]⟩,⟨15,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,1,0,3,15],0) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10798

namespace NOTTKernel.R10799
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,1,0,4],0)
def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1230834907085090425362416,[],[[6073558845850000000000000000,7,1,2],[303677942292500000000000000000000,5,2,3],[250000000000000000,24,3,1214711769170000,5941344852818647],[40307844787726063406040000000,1,0],[40307844787726063406040000000,1,1],[40307844787726063406040000000,1,2],[40307844787726063406040000000,1,3]]⟩
def row : Evidence := ⟨key, packet, [⟨0,0,[]⟩,⟨1,0,[]⟩,⟨3,0,[]⟩,⟨4,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨12,0,[]⟩,⟨13,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,1,0,4],0) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10799

namespace NOTTKernel.R10800
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,1,0,5],0)
def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1229750429770947783725036,[],[[6073558845850000000000000000,7,1,2],[303677942292500000000000000000000,5,2,3],[250000000000000000,24,3,1214711769170000,5941344852818647],[37596651502369459312590000000,1,0],[37596651502369459312590000000,1,1],[37596651502369459312590000000,1,2],[37596651502369459312590000000,1,3]]⟩
def row : Evidence := ⟨key, packet, [⟨0,0,[]⟩,⟨1,0,[]⟩,⟨3,0,[]⟩,⟨4,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨13,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,1,0,5],0) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10800

namespace NOTTKernel.R10801
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,1,0,7],0)
def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1227448470167201402659640,[],[[6073558845850000000000000000,7,1,2],[212581847875365020000000000000000,5,2,3],[324994000000000000,24,3,1214711769170000,5941344852818647],[31841752493003506649100000000,1,0],[31841752493003506649100000000,1,1],[31841752493003506649100000000,1,2],[31841752493003506649100000000,1,3]]⟩
def row : Evidence := ⟨key, packet, [⟨0,0,[]⟩,⟨1,0,[]⟩,⟨3,0,[]⟩,⟨4,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,1,0,7],0) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10801
