import NOTT.ReplayBase
set_option backward.isDefEq.respectTransparency false
namespace Insertion.Rows.Replay
open Rank Rank.One Finite Ideals Tree Certificate
set_option autoImplicit false
set_option maxRecDepth 32000
set_option maxHeartbeats 16000000
variable {d : List Nat} {r i j k n z : Nat} {D h : Int}

def basic (d : List Nat) (r : Nat) : List Nat → Option (Voucher d r)
  | [0,i,j] =>
      if a : i<j ∧ j<d.length then
        some (tag0 (Ordinary.reversal a.1 a.2))
      else none
  | [1,i] =>
      if a : i<d.length then
        some (tag0 (Ordinary.ub a))
      else none
  | [2,i,j] =>
      if a : i<j ∧ j<d.length then
        some (tag0 (Ordinary.gap a.1 a.2))
      else none
  | [3,i,j,k] =>
      if a : i<j ∧ j<d.length ∧ (k=i ∨ k=j) then
        some (tag0 (Ordinary.wg a.1 a.2.1 a.2.2))
      else none
  | [4,i,j] =>
      if a : i<j ∧ j<d.length then
        some (tag0 (Ordinary.vg a.1 a.2))
      else none
  | [5,i,j] =>
      if a : i<j ∧ j<d.length ∧ (d.getD j 0).testBit i=true then
        some (tag0 (Ordinary.succ a.1 a.2.1 a.2.2))
      else none
  | [6,i] =>
      if a : i<d.length then
        some (tag0 (Ordinary.terminal a))
      else none
  | [7,i,j] =>
      if a : i<j ∧ j<d.length ∧ containsAll d i j then
        some (tag0 (Ordinary.earlier a.1 a.2.1 a.2.2))
      else none
  | [8,i,j] =>
      if a : i<j ∧ j<d.length ∧ containsAll d i j then
        some (tag0 (Ordinary.early2 a.1 a.2.1 a.2.2))
      else none
  | [9,z,i] =>
      if a : i<d.length ∧ z ∈ ideals d ∧ ready d z i then
        some (tag2 (BalanceRule.fkm a.1 a.2.1 a.2.2))
      else none
  | [10,z] =>
      if a : r=0 ∧ z ∈ ideals d then
        some (tag2 (BalanceRule.exterior a.1 a.2))
      else none
  | [11,z] =>
      if a : Children r ∧ z ∈ ideals d ∧ z.testBit 0=true then
        some (tag6 (ChildFlow.ext a.1 a.2.1 a.2.2))
      else none
  | [12,i,j] =>
      if a : i≤j ∧ j<d.length ∧ Promised r i then
        some (tag1 (SpanRule.span a.1 a.2.1 (Or.inr a.2.2)))
      else none
  | [13,i,j,z] =>
      if a : i≤j ∧ j<d.length ∧ j<z ∧ z<d.length ∧ 
          (∀ k, k<j+1 → i≤k → (d.getD z 0).testBit k≠true) then
        some (tag1 (SpanRule.span a.1 a.2.1 (Or.inl
          ⟨z,a.2.2.1,a.2.2.2.1,fun k l u => a.2.2.2.2 k (by omega) l⟩)))
      else none
  | [14] =>
      if a : r≠0 ∧ 1<d.length ∧ d.getD 0 0=0 ∧ d.getD 1 0=0 ∧ 
          (∀ i, i<d.length → 2≤i → d.getD i 0≠0) then
        some (tag3 (MinRule.first 
          ⟨a.1,a.2.1,a.2.2.1,a.2.2.2.1,fun i l u => a.2.2.2.2 i u l⟩))
      else none
  | [15] =>
      if a : r=7 then
        some (tag4 (TriadRule.w5 a))
      else none
  | [16] =>
      if a : r=7 then
        some (tag4 (TriadRule.h2 a))
      else none
  | [17] =>
      if a : r=7 then
        some (tag4 (TriadRule.h3 a))
      else none
  | [18] =>
      if a : r=7 then
        some (tag4 (TriadRule.h23 a))
      else none
  | [19] =>
      if a : r=7 then
        some (tag4 (TriadRule.m2 a))
      else none
  | [20] =>
      if a : r=7 then
        some (tag4 (TriadRule.m3 a))
      else none
  | [21] =>
      if a : TwoChildren r then
        some (tag9 (DuoRule.mean12 a))
      else none
  | [22] =>
      if a : r=5 then
        some (tag11 (Nominal.nom1 a))
      else none
  | [23] =>
      if a : r=5 then
        some (tag11 (Nominal.nom2 a))
      else none
  | _ => none

#eval ((basic [0,0,1] 7 [13,0,1,2]).isSome)
#eval ((basic [0,0,1] 7 [14]).isSome)
#print axioms Insertion.Rows.Replay.basic
end Insertion.Rows.Replay
