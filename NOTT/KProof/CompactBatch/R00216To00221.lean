module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R00216
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,1,5,9],0)
def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1217104176299416555468719,[],[[29446261451282372376792000000,4,1,2],[4413943278896746600510170000,7,2,3],[100469170649003779709745000000000,5,3,5],[15419501081900000,24,4,2429423538340000,13814177088799613],[280663418181500000,24,5,1214711769170000,7714446721778647],[3987345215896711076060000000,1,0],[3987345215896711076060000000,1,1],[3987345215896711076060000000,1,2],[3987345215896711076060000000,1,3],[3987345215896711076060000000,1,4],[3987345215896711076060000000,1,5]]⟩
def row : Evidence := ⟨key, packet, [⟨0,24,[]⟩,⟨1,11,[]⟩,⟨2,24,[]⟩,⟨3,8,[]⟩,⟨5,10,[]⟩,⟨7,5,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨21,2,[]⟩,⟨23,1,[]⟩,⟨29,0,[]⟩,⟨31,0,[]⟩,⟨41,0,[]⟩,⟨43,0,[]⟩,⟨45,0,[]⟩,⟨47,0,[]⟩,⟨61,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,1,5,9],0) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00216

namespace NOTTKernel.R00217
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,1,5,11],0)
def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1216008899932109999790777,[],[[30854634970349722287235000000,4,1,2],[4398713545074452342768880000,7,2,3],[157747715255438848801495000000000,5,3,5],[10876123506100000,24,4,2429423538340000,13814177088799613],[232255623442800000,24,5,1214711769170000,7714446721778647],[2161884603719118279490000000,1,0],[2161884603719118279490000000,1,1],[2161884603719118279490000000,1,2],[2161884603719118279490000000,1,3],[2161884603719118279490000000,1,4],[2161884603719118279490000000,1,5]]⟩
def row : Evidence := ⟨key, packet, [⟨0,28,[]⟩,⟨1,11,[]⟩,⟨2,24,[]⟩,⟨3,8,[]⟩,⟨5,6,[]⟩,⟨7,4,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨21,2,[]⟩,⟨23,1,[]⟩,⟨29,0,[]⟩,⟨31,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,1,5,11],0) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00217

namespace NOTTKernel.R00218
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,1,5,13],0)
def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1216393611932911326358940,[],[[27734084856705446478783200000,4,1,2],[4527243367814358208906570000,7,2,3],[140231224640668321563962000000000,5,3,5],[13139844303100000,24,4,2429423538340000,13814177088799613],[257257005383500000,24,5,1214711769170000,7714446721778647],[2803071271518877264900000000,1,0],[2803071271518877264900000000,1,1],[2803071271518877264900000000,1,2],[2803071271518877264900000000,1,3],[2803071271518877264900000000,1,4],[2803071271518877264900000000,1,5]]⟩
def row : Evidence := ⟨key, packet, [⟨0,21,[]⟩,⟨1,11,[]⟩,⟨2,24,[]⟩,⟨3,8,[]⟩,⟨5,6,[]⟩,⟨7,4,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨21,2,[]⟩,⟨23,1,[]⟩,⟨29,0,[]⟩,⟨31,0,[]⟩,⟨45,0,[]⟩,⟨47,0,[]⟩,⟨61,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,1,5,13],0) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00218

namespace NOTTKernel.R00219
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,1,5,15],0)
def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1215679256328167157816074,[],[[28334519767045177896869100000,4,1,2],[4529703886560064461592690000,7,2,3],[173797310471632338074135000000000,5,3,5],[10465772553150000,24,4,2429423538340000,13814177088799613],[229826601890200000,24,5,1214711769170000,7714446721778647],[1612478596945263026790000000,1,0],[1612478596945263026790000000,1,1],[1612478596945263026790000000,1,2],[1612478596945263026790000000,1,3],[1612478596945263026790000000,1,4],[1612478596945263026790000000,1,5]]⟩
def row : Evidence := ⟨key, packet, [⟨0,21,[]⟩,⟨1,8,[]⟩,⟨2,24,[]⟩,⟨3,8,[]⟩,⟨5,6,[]⟩,⟨7,4,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨21,2,[]⟩,⟨23,1,[]⟩,⟨29,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,1,5,15],0) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00219

namespace NOTTKernel.R00220
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,1,5,21],0)
def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1219224553338930422852924,[],[[40375834940187849826919500000,4,1,2],[21843565452366346422684100000,4,3,4],[487784658289200000,24,5,1214711769170000,7714446721778647],[7521306948217371421540000000,1,0],[7521306948217371421540000000,1,1],[7521306948217371421540000000,1,2],[7521306948217371421540000000,1,3],[7521306948217371421540000000,1,4],[7521306948217371421540000000,1,5]]⟩
def row : Evidence := ⟨key, packet, [⟨0,21,[]⟩,⟨1,10,[]⟩,⟨2,14,[]⟩,⟨3,6,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨9,4,[]⟩,⟨11,2,[]⟩,⟨13,0,[]⟩,⟨15,1,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨29,0,[]⟩,⟨31,0,[]⟩,⟨53,0,[]⟩,⟨55,0,[]⟩,⟨61,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,1,5,21],0) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00220

namespace NOTTKernel.R00221
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,1,5,23],0)
def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1217989551753681153382592,[],[[42115878159816928409581900000,4,1,2],[20167468821055040931097800000,4,3,4],[128976088009963685953013000000000,5,2,4],[381079876807000000,24,5,1214711769170000,7714446721778647],[5462970972801922304320000000,1,0],[5462970972801922304320000000,1,1],[5462970972801922304320000000,1,2],[5462970972801922304320000000,1,3],[5462970972801922304320000000,1,4],[5462970972801922304320000000,1,5]]⟩
def row : Evidence := ⟨key, packet, [⟨0,30,[]⟩,⟨1,6,[]⟩,⟨2,23,[]⟩,⟨3,10,[]⟩,⟨5,0,[]⟩,⟨7,2,[]⟩,⟨9,6,[]⟩,⟨11,4,[]⟩,⟨13,2,[]⟩,⟨15,1,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨29,0,[]⟩,⟨31,0,[]⟩,⟨55,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,1,5,23],0) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00221
