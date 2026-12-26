module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R00803
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,1,5,7,39],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10013884644389,[],[[444908085237100000,0,3,4],[137599688180500000,4,1,2],[10113577081300000,4,3,4],[211460498054000000,4,4,5],[583184632666000000000,5,5,6],[68799844090250000000,25,6,20,157],[19835206270000000,1,0],[19835206270000000,1,1],[19835206270000000,1,2],[19835206270000000,1,3],[19835206270000000,1,4],[19835206270000000,1,5],[19835206270000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨1,18,[]⟩,⟨2,33,[]⟩,⟨3,15,[]⟩,⟨5,0,[]⟩,⟨7,4,[]⟩,⟨9,8,[]⟩,⟨11,6,[]⟩,⟨13,4,[]⟩,⟨15,2,[]⟩,⟨21,4,[]⟩,⟨23,2,[]⟩,⟨29,2,[]⟩,⟨31,1,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,1,5,7,39],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00803
