module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R00151
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,0,8],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10109896183895,[],[[89847175697600000,4,1,2],[45507641215120000,7,2,3],[22973612975350000000,1,4],[2275382060756000000000,5,3,4],[219792367790000000,1,0],[219792367790000000,1,1],[219792367790000000,1,2],[219792367790000000,1,3]]⟩
def row : Evidence := ⟨key, packet, [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨8,0,[]⟩,⟨9,0,[]⟩,⟨10,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨24,0,[]⟩,⟨25,0,[]⟩,⟨26,0,[]⟩,⟨27,0,[]⟩,⟨29,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,0,8],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00151

namespace NOTTKernel.R00152
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,0,9],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10103462430651,[],[[126190352384100000,4,1,2],[43690482380800000,7,2,3],[22052166051700000000,1,4],[2184524119040000000000,5,3,4],[206924861300000000,1,0],[206924861300000000,1,1],[206924861300000000,1,2],[206924861300000000,1,3]]⟩
def row : Evidence := ⟨key, packet, [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨8,0,[]⟩,⟨9,0,[]⟩,⟨10,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨25,0,[]⟩,⟨27,0,[]⟩,⟨29,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,0,9],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00152

namespace NOTTKernel.R00153
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,0,10],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10098200712855,[],[[50000000000000000,7,2,3],[25196401425710000000,1,4],[2500000000000000000000,5,3,4],[196401425710000000,1,0],[196401425710000000,1,1],[196401425710000000,1,2],[196401425710000000,1,3]]⟩
def row : Evidence := ⟨key, packet, [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,11,[1,2,3]⟩,⟨7,0,[]⟩,⟨8,0,[]⟩,⟨9,0,[]⟩,⟨10,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨26,0,[]⟩,⟨27,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,0,10],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00153

namespace NOTTKernel.R00154
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,0,11],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10093474200250,[],[[50000000000000000,7,2,3],[25186948400500000000,1,4],[2500000000000000000000,5,3,4],[186948400500000000,1,0],[186948400500000000,1,1],[186948400500000000,1,2],[186948400500000000,1,3]]⟩
def row : Evidence := ⟨key, packet, [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,8,[1,2,3,4]⟩,⟨7,0,[]⟩,⟨8,0,[]⟩,⟨9,0,[]⟩,⟨10,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨27,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,0,11],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00154

namespace NOTTKernel.R00155
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,0,13],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10085900981125,[],[[110550377415200000,3,1,2,1],[44472481129240000,7,2,3],[22408042526870000000,1,4],[2223624056462000000000,5,3,4],[171801962250000000,1,0],[171801962250000000,1,1],[171801962250000000,1,2],[171801962250000000,1,3]]⟩
def row : Evidence := ⟨key, packet, [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨8,0,[]⟩,⟨9,0,[]⟩,⟨10,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨29,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,0,13],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00155

namespace NOTTKernel.R00156
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,0,15],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10082744719135,[],[[99837120475200000,3,1,2,1],[45008143976240000,7,2,3],[22669561426390000000,1,4],[2250407198812000000000,5,3,4],[165489438270000000,1,0],[165489438270000000,1,1],[165489438270000000,1,2],[165489438270000000,1,3]]⟩
def row : Evidence := ⟨key, packet, [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨8,0,[]⟩,⟨9,0,[]⟩,⟨10,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,0,15],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00156
