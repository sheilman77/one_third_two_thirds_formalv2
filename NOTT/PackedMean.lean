import NOTT.SlideCounts
set_option backward.isDefEq.respectTransparency false

/- If each positive integer occurs at most a times in a finite sample of
   size s, its sum is at least s(s+a)/(2a). Count ordered pairs, assigning
   each strict pair to its larger entry and counting ties once. -/
namespace Insertion.Cuts
open Rank Finite Ideals Classical
noncomputable section
set_option autoImplicit false
set_option maxHeartbeats 12000000
set_option maxRecDepth 30000
variable {α : Type} {R : α → α → Prop} {A : List α} {U V H J : α → Prop}
variable {x y a b : α} {K : Nat} {L : List (α → Int)}

open Ranked (rev)
variable {D : α → Prop} {E F G T : Weight α}

open Ranked (dual)

open Rank.One (Rest shift unshift remove)
variable {f g : α → Int} {t s j : Int}

variable {β : Type} {B : List β} {a0 : Int}

theorem on_count (B : List β) (P : β → Prop) (h : β → Int) :
    tally B (fun i => if P i then h i else 0)=
    tally (B.filter (fun i => decide (P i))) h := by
  induction B with
  | nil => rfl
  | cons i B ih =>
    by_cases p : P i <;> simp [Finite.cons,p,ih]

theorem below_cap (d : β → Int) (l : ∀ u ∈ B, 1≤d u)
    (c : ∀ j, countIf B (fun u => d u=j) ≤ a0) (t : Nat) :
    countIf B (fun u => d u≤↑t) ≤ ↑t*a0 := by
  induction t with
  | zero =>
    have q : countIf B (fun u => d u≤↑(0:Nat))=0 := by
      apply Eq.trans _ (Finite.zero B)
      apply equal;intro u hu
      exact if_neg (by have := l u hu;omega)
    rw [q];simp
  | succ t ih =>
    have q : countIf B (fun u => d u≤↑(t+1)) =
        countIf B (fun u => d u≤↑t) + countIf B (fun u => d u=↑(t+1)) := by
      unfold countIf
      rw [←plus]
      apply equal
      intro u _
      split <;> split <;> split <;> omega
    rw [q,Int.natCast_succ,Int.add_mul,Int.one_mul]
    exact Int.add_le_add ih (c _)

theorem packed (d : β → Int) (l : ∀ u ∈ B, 1≤d u)
    (c : ∀ j, countIf B (fun u => d u=j) ≤ a0) :
    ↑B.length*(↑B.length+a0) ≤ 2*a0*tally B d := by
  let r := fun i j => if d j < d i then (2:Int) else if d j=d i then 1 else 0
  let s := tally B (fun i => tally B (r i))
  have h : s=↑B.length*↑B.length := by
    have q : s+s=tally B (fun i => tally B (fun _ => 2)) := by
      have e : s=tally B (fun i => tally B (fun j => r j i)) := swap B B r
      exact (congrArg (fun a => s+a) e).trans (by
        unfold s
        rw [←plus]
        apply equal;intro i _
        rw [←plus]
        apply equal;intro j _
        unfold r;(repeat' first | split) <;> omega)
    simp only [const] at q
    rw [←Int.mul_assoc] at q
    omega
  have a : s ≤ tally B (fun i => 2*a0*d i-a0) := by
    apply Finite.mono
    intro i p
    have e : tally B (r i) = 2*countIf B (fun u => d u≤↑(d i-1).toNat) +
        countIf B (fun u => d u=d i) := by
      unfold countIf
      rw [←scale,←plus]
      apply equal;intro j _
      have := l i p
      unfold r
      dsimp -failIfUnchanged only
      (repeat' first | split) <;> omega
    rw [e]
    have z := l i p
    have t := below_cap d l c (d i-1).toNat
    rw [Int.toNat_of_nonneg (by omega),Int.sub_mul,Int.one_mul,Int.mul_comm (d i)] at t
    rw [Int.mul_assoc,Int.toNat_of_nonneg (by omega : 0 ≤ d i-1)]
    have := c (d i)
    omega
  rw [minus,scale,const,h] at a
  rw [Int.mul_add];omega

theorem spread (w : World R A K L) (ne : x≠y) :
    let s := collect L x y (preds R y) (fun _ => 1)
    s*(s+atoms L x y 1) ≤ 2*atoms L x y 1*collect L x y (preds R y) (dist x y) := by
  let P := selected x y (preds R y)
  let B := L.filter (fun f => decide (P f))
  have p : ∀ f ∈ B, 1 ≤ dist x y f := by
    intro f h
    have l := (of_decide_eq_true (List.mem_filter.mp h).2).1
    unfold dist;omega
  have v : ∀ j, countIf B (fun f => dist x y f=j) ≤ atoms L x y 1 := by
    intro j
    apply Int.le_trans _ (bucket w ne j)
    unfold countIf B
    rw [←on_count]
    apply Finite.mono
    intro f _
    by_cases t : P f
    · have q : selected x y (preds R y) f := t
      by_cases s : f y-f x=j <;> simp [P,q,dist,s]
    have u : ¬selected x y (preds R y) f := t
    simp [P,u]
  have z := packed _ p v
  unfold collect
  simp only [on_count,const,Int.mul_one]
  exact z

#print axioms Insertion.Cuts.packed
#print axioms Insertion.Cuts.spread
end
end Insertion.Cuts
