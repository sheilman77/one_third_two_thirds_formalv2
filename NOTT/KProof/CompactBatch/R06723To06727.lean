module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R06723
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,3,1,11,19],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10028574752626,[],[[287960312036400000,4,2,3],[34698949017450000,7,3,4],[1846891836640000000,1,5],[18019609445910000000,1,6],[1672016064672000000000,5,4,6],[40821075180000000,1,0],[40821075180000000,1,1],[40821075180000000,1,2],[40821075180000000,1,3],[40821075180000000,1,4]]⟩
def row : Evidence := ⟨key, packet, [⟨1,2,[]⟩,⟨2,1,[]⟩,⟨3,0,[]⟩,⟨5,15,[]⟩,⟨7,8,[]⟩,⟨11,2,[]⟩,⟨15,6,[]⟩,⟨17,0,[]⟩,⟨19,0,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨43,0,[]⟩,⟨47,1,[]⟩,⟨59,0,[]⟩,⟨63,0,[]⟩,⟨83,0,[]⟩,⟨87,0,[]⟩,⟨91,0,[]⟩,⟨95,0,[]⟩,⟨123,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,3,1,11,19],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06723

namespace NOTTKernel.R06724
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,3,1,11,21],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10019225384193,[],[[305657445087500000,4,2,3],[34330100970760000,7,3,4],[801518384290000000,1,5],[17647897939870000000,1,6],[1670966786546000000000,5,4,6],[27464834560000000,1,0],[27464834560000000,1,1],[27464834560000000,1,2],[27464834560000000,1,3],[27464834560000000,1,4]]⟩
def row : Evidence := ⟨key, packet, [⟨1,2,[]⟩,⟨2,1,[]⟩,⟨3,0,[]⟩,⟨5,17,[10]⟩,⟨7,8,[]⟩,⟨11,0,[]⟩,⟨15,6,[1]⟩,⟨17,0,[]⟩,⟨19,0,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨59,0,[]⟩,⟨63,0,[]⟩,⟨85,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,3,1,11,21],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06724

namespace NOTTKernel.R06725
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,3,1,11,23],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10019358298855,[],[[304750079334500000,4,2,3],[34377740192380000,7,3,4],[797166394440000000,1,5],[17677862438080000000,1,6],[1672753246695000000000,5,4,6],[27654712650000000,1,0],[27654712650000000,1,1],[27654712650000000,1,2],[27654712650000000,1,3],[27654712650000000,1,4]]⟩
def row : Evidence := ⟨key, packet, [⟨1,2,[]⟩,⟨2,1,[]⟩,⟨3,0,[]⟩,⟨5,17,[10]⟩,⟨7,8,[]⟩,⟨11,0,[]⟩,⟨15,7,[]⟩,⟨17,0,[]⟩,⟨19,0,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨59,0,[]⟩,⟨63,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,3,1,11,23],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06725

namespace NOTTKernel.R06726
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,3,1,11,27],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10022447916918,[],[[275469461329700000,4,2,3],[35347247825950000,7,3,4],[1790626667870000000,1,5],[18217593979960000000,1,6],[1716172229873000000000,5,4,6],[32068452740000000,1,0],[32068452740000000,1,1],[32068452740000000,1,2],[32068452740000000,1,3],[32068452740000000,1,4]]⟩
def row : Evidence := ⟨key, packet, [⟨1,2,[]⟩,⟨2,1,[]⟩,⟨3,0,[]⟩,⟨5,14,[13]⟩,⟨7,7,[]⟩,⟨11,2,[]⟩,⟨15,12,[1,5,9]⟩,⟨17,0,[]⟩,⟨19,0,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨43,0,[]⟩,⟨47,1,[]⟩,⟨59,0,[]⟩,⟨63,0,[]⟩,⟨91,0,[]⟩,⟨95,0,[]⟩,⟨123,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,3,1,11,27],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06726

namespace NOTTKernel.R06727
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,3,1,11,31],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10017934399553,[],[[289740799284900000,4,2,3],[35247794628680000,7,3,4],[555951384940000000,1,5],[18104299920160000000,1,6],[1716911527931000000000,5,4,6],[25620570790000000,1,0],[25620570790000000,1,1],[25620570790000000,1,2],[25620570790000000,1,3],[25620570790000000,1,4]]⟩
def row : Evidence := ⟨key, packet, [⟨1,2,[]⟩,⟨2,1,[]⟩,⟨3,0,[]⟩,⟨5,13,[]⟩,⟨7,8,[]⟩,⟨11,0,[]⟩,⟨15,7,[1]⟩,⟨17,0,[]⟩,⟨19,0,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨59,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,3,1,11,31],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06727
