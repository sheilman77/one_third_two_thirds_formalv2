module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R00835
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,1,5,31,13],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10025025340942,[],[[342251482877900000,4,1,2],[31549703424420000,7,5,6],[171125741438950000000,25,6,20,157],[35750487060000000,1,0],[35750487060000000,1,1],[35750487060000000,1,2],[35750487060000000,1,3],[35750487060000000,1,4],[35750487060000000,1,5],[35750487060000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨1,12,[]⟩,⟨2,24,[23]⟩,⟨3,7,[]⟩,⟨5,0,[]⟩,⟨7,1,[]⟩,⟨9,2,[]⟩,⟨11,2,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨29,0,[]⟩,⟨31,0,[]⟩,⟨63,1,[]⟩,⟨77,0,[]⟩,⟨79,0,[]⟩,⟨93,0,[]⟩,⟨95,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,1,5,31,13],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00835

namespace NOTTKernel.R00836
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,1,5,31,15],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10010313164665,[],[[386287863863600000,0,1,2],[208374770316000000,4,1,2],[19696259550430000,7,5,6],[104187385158000000000,25,6,20,157],[14733092380000000,1,0],[14733092380000000,1,1],[14733092380000000,1,2],[14733092380000000,1,3],[14733092380000000,1,4],[14733092380000000,1,5],[14733092380000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨1,12,[]⟩,⟨2,39,[1,24,37,38]⟩,⟨3,9,[]⟩,⟨5,0,[]⟩,⟨7,1,[]⟩,⟨9,2,[]⟩,⟨11,2,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨29,0,[]⟩,⟨31,0,[]⟩,⟨63,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,1,5,31,15],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00836

namespace NOTTKernel.R00837
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,1,5,31,21],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10020423647021,[],[[340532096266700000,4,1,2],[25029109075600000,4,3,4],[29390669839110000,7,5,6],[170266048133350000000,25,6,20,157],[29176638600000000,1,0],[29176638600000000,1,1],[29176638600000000,1,2],[29176638600000000,1,3],[29176638600000000,1,4],[29176638600000000,1,5],[29176638600000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨1,14,[]⟩,⟨2,23,[22]⟩,⟨3,11,[]⟩,⟨5,0,[]⟩,⟨7,2,[]⟩,⟨9,4,[]⟩,⟨11,2,[]⟩,⟨13,0,[]⟩,⟨15,1,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨29,0,[]⟩,⟨31,0,[]⟩,⟨63,1,[]⟩,⟨85,0,[]⟩,⟨87,0,[]⟩,⟨93,0,[]⟩,⟨95,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,1,5,31,21],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00837

namespace NOTTKernel.R00838
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,1,5,31,23],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10010175273739,[],[[332327503497400000,0,1,2],[224604627173800000,4,1,2],[16508440097300000,4,3,4],[20195480205780000,7,5,6],[112302313586900000000,25,6,20,157],[14536105340000000,1,0],[14536105340000000,1,1],[14536105340000000,1,2],[14536105340000000,1,3],[14536105340000000,1,4],[14536105340000000,1,5],[14536105340000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨1,16,[]⟩,⟨2,42,[1,23,40,41]⟩,⟨3,11,[]⟩,⟨5,0,[]⟩,⟨7,2,[]⟩,⟨9,4,[]⟩,⟨11,2,[]⟩,⟨13,0,[]⟩,⟨15,1,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨29,0,[]⟩,⟨31,0,[]⟩,⟨63,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,1,5,31,23],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00838

namespace NOTTKernel.R00839
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,1,5,31,29],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10010899024668,[],[[354904159371200000,4,1,2],[29019168125760000,7,5,6],[177452079685600000000,25,6,20,157],[15570035240000000,1,0],[15570035240000000,1,1],[15570035240000000,1,2],[15570035240000000,1,3],[15570035240000000,1,4],[15570035240000000,1,5],[15570035240000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨1,14,[]⟩,⟨2,26,[25]⟩,⟨3,11,[]⟩,⟨5,0,[]⟩,⟨7,2,[]⟩,⟨9,4,[]⟩,⟨11,2,[]⟩,⟨13,0,[]⟩,⟨15,1,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨29,0,[]⟩,⟨31,0,[]⟩,⟨63,1,[]⟩,⟨93,0,[]⟩,⟨95,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,1,5,31,29],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00839

namespace NOTTKernel.R00840
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,1,5,31,31],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10006370879480,[],[[510918132769300000,0,1,2],[178382687818100000,4,1,2],[13231649159450000,7,5,6],[89191343909050000000,25,6,20,157],[9101256400000000,1,0],[9101256400000000,1,1],[9101256400000000,1,2],[9101256400000000,1,3],[9101256400000000,1,4],[9101256400000000,1,5],[9101256400000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨1,12,[]⟩,⟨2,34,[]⟩,⟨3,10,[]⟩,⟨5,0,[]⟩,⟨7,2,[]⟩,⟨9,2,[]⟩,⟨11,2,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨29,0,[]⟩,⟨31,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,1,5,31,31],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00840
