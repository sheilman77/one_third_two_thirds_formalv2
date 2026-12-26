import NOTT.RowsToTree
set_option backward.isDefEq.respectTransparency false

/- Common rows. Constants in these forms include the row-specific error
   allocation. The small strictly positive global slack is separate. -/
namespace Insertion.Rows
open Rank Rank.One Finite Ideals Classical Tree Certificate
noncomputable section
set_option autoImplicit false
set_option maxRecDepth 32000
set_option maxHeartbeats 12000000
variable {d : List Nat} {r n i j k z : Nat}

abbrev T := Var.total
abbrev H (i : Nat) := Var.field (.rank i)
abbrev M (i : Nat) := Var.field (.last i)
abbrev inv (i j : Nat) := Var.field (.inv i j)
abbrev run (z : Nat) := Var.field (.run z)
abbrev startVar (z : Nat) := Var.start z
abbrev lam (z : Nat) := Var.stop z

theorem Scene.total (s : Scene d r) : s.data T=s.N := rfl

inductive Ordinary (d : List Nat) : Form → Prop
  | reversal {i j : Nat} (a : i<j) (b : j<d.length) :
      Ordinary d [(T,-3337),(inv i j,10000)]
  | ub {i : Nat} (a : i<d.length) :
      Ordinary d [(T,-(100*↑i+236)),(H i,100)]
  | gap {i j : Nat} (a : i<j) (b : j<d.length) :
      Ordinary d [(T,13293),(H i,20000),(H j,-20000)]
  | wg {i j k : Nat} (a : i<j) (b : j<d.length) (e : k=i ∨ k=j) :
      Ordinary d [(T,4416),(H i,10000),(H j,-10000),(H k,930),(M k,-930)]
  | vg {i j : Nat} (a : i<j) (b : j<d.length) :
      Ordinary d [(T,3889),(H i,10728),(H j,-9272),(M i,-728),(M j,-728)]
  | succ {i j : Nat} (a : i<j) (b : j<d.length) (e : (d.getD j 0).testBit i=true) :
      Ordinary d [(H i,2),(H j,-1),(M i,-1)]
  | terminal {i : Nat} (a : i<d.length) :
      Ordinary d [(T,-(10000*↑i+29184)),(H i,10930),(M i,-930)]
  | earlier {i j : Nat} (a : i<j) (b : j<d.length) (e : containsAll d i j) :
      Ordinary d [(T,33315+20830*↑(howMany d i j)),(H i,124855),(H j,-100000),(M j,-24855)]
  | early2 {i j : Nat} (a : i<j) (b : j<d.length) (e : containsAll d i j) :
      Ordinary d [(T,66465+49835*↑(howMany d i j)),(H i,100000),(H j,-100000)]

theorem Scene.earlier (s : Scene d r) (a : i<j) (b : j<d.length) (e : containsAll d i j) :
    let m := (↑(howMany d i j):Int)
    let diff := mean s.L (s.g j)-mean s.L (s.g i)
    let offset := mean s.L (s.g i)-mean s.L (s.g j)+One.W s.R s.L (s.g j)
    33315*s.N+24855*offset+20830*(m*s.N)≤100000*diff ∧
    66465*s.N+49835*(m*s.N)≤100000*diff := by
  have t := earlier_masks s.prof s.room s.world a b
  rw [s.shape] at t
  exact t e

theorem ordinary (d : List Nat) (r : Nat) : Standard (Ordinary d) d r := by
  intro s f t
  cases t <;>
    simp only [value,Finite.cons,Finite.nil,s.total,H,M,inv,
      Scene.count_rank,Scene.count_last,Scene.count_inv,Scene.H,Scene.wait,Scene.N,
      Int.neg_mul,Int.add_mul,Int.mul_assoc]
  case reversal i j a b =>
    have h := (s.prof.hyp.orientation (s.prof.sorted _ _ a (s.valid b))).2.2
    unfold rare at h;omega
  case ub i a =>
    have h := (s.prof.bounds (s.valid a)).1.2
    unfold Ranked.error at h;omega
  case gap i j a b =>
    have := (s.prof.gaps a (s.valid b)).basic;omega
  case wg i j k a b e =>
    have h := (s.prof.gaps a (s.valid b)).lines 1000000 441600 (by decide)
      (by have := (s.prof.hyp.waits (s.g i)).1;change 1000000*(s.L.length:Int)≤_;omega)
    change 441600*(s.L.length:Int)+93000*max _ _ ≤ _ at h
    rcases e with rfl|rfl <;> omega
  case vg i j a b =>
    have := (s.prof.gaps a (s.valid b)).both;omega
  case succ i j a b e =>
    rw [s.letter b] at e
    have h := Pair.wait_gap s.world.strict s.world.lists (digit_bit.mp e).2
    rw [Pair.D_eq] at h
    unfold mean;omega
  case terminal i a =>
    have u : i+1<s.K := by have := s.many;have := s.small;unfold Scene.K;omega
    have h := s.prof.end_bound u
    rw [Int.mul_assoc 10000 (↑i)] at h
    omega
  case earlier i j a b e =>
    have h := (s.earlier a b e).1
    unfold Scene.N at h;omega
  case early2 i j a b e =>
    have h := (s.earlier a b e).2
    unfold Scene.N at h;omega

#print axioms Insertion.Rows.ordinary
end
end Insertion.Rows
