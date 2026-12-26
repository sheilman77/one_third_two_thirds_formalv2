module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R00059
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,0,2,7],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10015793656280,[],[[40189229928120000,7,0,1],[26158565716260000,7,1,2],[7525225951930000000,1,3],[16643894296850000000,1,4],[954625873196000000000,5,2,4],[31587312560000000,1,0],[31587312560000000,1,1],[31587312560000000,1,2]]⟩
def row : Evidence := ⟨key, packet, [⟨1,17,[]⟩,⟨2,0,[]⟩,⟨3,4,[]⟩,⟨4,0,[]⟩,⟨5,1,[]⟩,⟨6,0,[]⟩,⟨7,0,[]⟩,⟨10,0,[]⟩,⟨11,1,[]⟩,⟨14,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,0,2,7],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00059

namespace NOTTKernel.R00060
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,0,2,10],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10047009284145,[],[[50000000000000000,7,0,1],[2500000000000000000000,5,1,3],[25094018568290000000,1,4],[94018568290000000,1,0],[94018568290000000,1,1],[94018568290000000,1,2],[94018568290000000,1,3]]⟩
def row : Evidence := ⟨key, packet, [⟨1,21,[]⟩,⟨2,0,[]⟩,⟨3,4,[]⟩,⟨4,0,[]⟩,⟨5,4,[]⟩,⟨6,0,[]⟩,⟨7,0,[]⟩,⟨10,0,[]⟩,⟨11,0,[]⟩,⟨14,0,[]⟩,⟨15,0,[]⟩,⟨26,0,[]⟩,⟨27,0,[]⟩,⟨30,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,0,2,10],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00060

namespace NOTTKernel.R00061
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,0,2,11],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10036777978260,[],[[42812148538400000,7,0,1],[71878514616000000,4,2,3],[2167058720299000000000,5,1,3],[28402968753530000000,1,4],[73555956520000000,1,0],[73555956520000000,1,1],[73555956520000000,1,2],[73555956520000000,1,3]]⟩
def row : Evidence := ⟨key, packet, [⟨1,20,[]⟩,⟨2,0,[]⟩,⟨3,4,[]⟩,⟨4,4,[]⟩,⟨5,4,[]⟩,⟨6,0,[]⟩,⟨7,1,[]⟩,⟨10,0,[]⟩,⟨11,0,[]⟩,⟨14,0,[]⟩,⟨15,0,[]⟩,⟨27,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,0,2,11],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00061

namespace NOTTKernel.R00062
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,0,2,14],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10053035921050,[],[[50000000000000000,7,0,1],[729375000000000000000,5,1,3],[42812321842100000000,1,4],[106071842100000000,1,0],[106071842100000000,1,1],[106071842100000000,1,2],[106071842100000000,1,3]]⟩
def row : Evidence := ⟨key, packet, [⟨1,8,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨4,2,[]⟩,⟨5,2,[]⟩,⟨6,0,[]⟩,⟨7,0,[]⟩,⟨10,0,[]⟩,⟨11,0,[]⟩,⟨14,0,[]⟩,⟨15,0,[]⟩,⟨30,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,0,2,14],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00062

namespace NOTTKernel.R00063
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,0,2,15],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10046588024220,[],[[50000000000000000,7,0,1],[1423763888889000000000,5,1,3],[35855537159550000000,1,4],[93176048440000000,1,0],[93176048440000000,1,1],[93176048440000000,1,2],[93176048440000000,1,3]]⟩
def row : Evidence := ⟨key, packet, [⟨1,8,[]⟩,⟨2,0,[]⟩,⟨3,1,[]⟩,⟨4,2,[]⟩,⟨5,2,[]⟩,⟨6,0,[]⟩,⟨7,0,[]⟩,⟨10,0,[]⟩,⟨11,0,[]⟩,⟨14,0,[]⟩,⟨15,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,0,2,15],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00063
