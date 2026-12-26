module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R00142
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,0,7,7,63],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10006971830292,[],[[44891177731670000,7,2,3],[5108822268330000,7,4,5],[29435928234410000000,1,6],[2057403152315000000000,5,3,6],[9959757560000000,1,0],[9959757560000000,1,1],[9959757560000000,1,2],[9959757560000000,1,3],[9959757560000000,1,4],[9959757560000000,1,5]]⟩
def row : Evidence := ⟨key, packet, [⟨1,12,[]⟩,⟨2,6,[]⟩,⟨3,5,[]⟩,⟨5,45,[]⟩,⟨7,11,[]⟩,⟨8,0,[]⟩,⟨9,0,[]⟩,⟨10,0,[]⟩,⟨11,0,[]⟩,⟨13,1,[]⟩,⟨15,0,[]⟩,⟨23,5,[]⟩,⟨31,0,[]⟩,⟨39,2,[]⟩,⟨47,0,[]⟩,⟨55,1,[]⟩,⟨63,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,0,7,7,63],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00142

namespace NOTTKernel.R00143
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,0,7,8],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10060584652535,[],[[129962359889400000,4,1,2],[43501882005530000,7,2,3],[21851915423660000000,1,5],[2175094100277000000000,5,3,5],[100974420890000000,1,0],[100974420890000000,1,1],[100974420890000000,1,2],[100974420890000000,1,3],[100974420890000000,1,4]]⟩
def row : Evidence := ⟨key, packet, [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨8,0,[]⟩,⟨9,0,[]⟩,⟨10,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨40,0,[]⟩,⟨41,0,[]⟩,⟨42,0,[]⟩,⟨43,0,[]⟩,⟨45,0,[]⟩,⟨47,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,0,7,8],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00143

namespace NOTTKernel.R00144
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,0,7,9],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10055912921841,[],[[126719165276600000,4,1,2],[43664041736170000,7,2,3],[21925209071150000000,1,5],[2183202086808000000000,5,3,5],[93188203070000000,1,0],[93188203070000000,1,1],[93188203070000000,1,2],[93188203070000000,1,3],[93188203070000000,1,4]]⟩
def row : Evidence := ⟨key, packet, [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨8,0,[]⟩,⟨9,0,[]⟩,⟨10,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨41,0,[]⟩,⟨43,0,[]⟩,⟨45,0,[]⟩,⟨47,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,0,7,9],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00144

namespace NOTTKernel.R00145
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,0,7,10],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10051090484566,[],[[49894003861280000,7,2,3],[297143085050000000,1,4],[25912533934120000000,1,5],[2406662073477000000000,5,3,5],[85150807610000000,1,0],[85150807610000000,1,1],[85150807610000000,1,2],[85150807610000000,1,3]]⟩
def row : Evidence := ⟨key, packet, [⟨1,9,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,100,[1,2,3,4,5,6,7,8,9,10,11,12]⟩,⟨7,0,[]⟩,⟨8,0,[]⟩,⟨9,0,[]⟩,⟨10,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨42,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,0,7,10],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00145
