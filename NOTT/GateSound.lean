module

public import NOTT.GateMerge

@[expose] public section

set_option backward.isDefEq.respectTransparency false

/- A successful fold visited each required child. The cursor is free
   to suggest either branch. Exhausted fuel can never prove a sign. -/
namespace Insertion.Rows.Graph
open Finite Ideals Tree Transfer Score.Check Replay
open Insertion.Gate (Image Table Cursor Choice)
set_option autoImplicit false
set_option maxRecDepth 32000
set_option maxHeartbeats 16000000
variable {d : List Nat} {r i j k x y z : Nat} {h : Charges} {v : Image}

variable {s : State (Vertex d)} {t : Table} {a b : Cursor}

theorem hit {f : Cursor → Nat → Option Cursor} {xs : List Nat}
    (ok : xs.foldlM f a = some b) (u : y ∈ xs) :
    ∃ i j, f i y = some j := by
  induction xs generalizing a with
  | nil => contradiction
  | cons x xs ih =>
    rw [List.foldlM_cons] at ok
    cases e : f a x with
    | none => simp [e] at ok
    | some c =>
      rcases List.mem_cons.mp u with rfl|m
      · exact ⟨a,c,e⟩
      exact ih (a:=c) (by simpa [e] using ok) m

/-- The intersection is the greatest lower bound of the selected entries
and the terminal mask. This property also covers an empty list. -/
theorem intersection_spec (l x : Nat) (ys : List Nat) (a : Nat) :
    sub a (Gate.intersection l x ys) ↔
    sub a l ∧ ∀ y ∈ ys, sub x y → sub a y := by
  have both (u w : Nat) : sub a (u &&& w) ↔ sub a u ∧ sub a w := by
    simp only [sub,contained,Nat.testBit_and,Bool.and_eq_true]
    exact ⟨fun k => ⟨fun i m => (k i m).1,fun i m => (k i m).2⟩,
      fun k i m => ⟨k.1 i m,k.2 i m⟩⟩
  induction ys with
  | nil => simp [Gate.intersection]
  | cons y ys ih =>
    change sub a (bif Nat.beq (Nat.land y x) x then
      y &&& Gate.intersection l x ys else Gate.intersection l x ys) ↔ _
    have e : Nat.beq (Nat.land y x) x = true ↔ sub x y := by rw [Nat.beq_eq]; rfl
    simp only [Bool.cond_eq_ite,e,List.forall_mem_cons]
    split
    · simp only [both, ih]
      exact ⟨fun k => ⟨k.2.1,fun _ => k.1,k.2.2⟩,
        fun k => ⟨k.2.1 (by assumption),k.1,k.2.2⟩⟩
    · simp only [ih]
      exact ⟨fun k => ⟨k.1,fun hx => False.elim (by contradiction),k.2⟩,
        fun k => ⟨k.1,k.2.2⟩⟩

theorem intersection_vertex {l : Nat} (hl : l ∈ ideals d)
    (x : Nat) (ys : List Nat) (hy : ∀ y ∈ ys, y ∈ ideals d) :
    Gate.intersection l x ys ∈ ideals d := by
  induction ys with
  | nil => exact hl
  | cons y ys ih =>
    change (bif Nat.beq (Nat.land y x) x then
      y &&& Gate.intersection l x ys else Gate.intersection l x ys) ∈ _
    have q := ih (fun i m => hy i (List.mem_cons_of_mem _ m))
    rw [Bool.cond_eq_ite]
    split
    · exact ideals_and (hy _ (List.mem_cons_self ..)) q
    · exact q

theorem intersection_up {l x : Nat} (h : sub x l) (ys : List Nat) :
    sub x (Gate.intersection l x ys) :=
  (intersection_spec _ _ _ _).mpr ⟨h,fun _ _ a => a⟩

theorem intersection_fixed {l x : Nat} (h : sub x l) (ys : List Nat) :
    Gate.intersection l (Gate.intersection l x ys) ys = Gate.intersection l x ys := by
  let j := Gate.intersection l x ys
  have hj := (intersection_spec l x ys j).mp (refl _)
  have hx := intersection_up h ys
  have hz := (intersection_spec l j ys _).mp (refl _)
  exact antisymm ((intersection_spec l x ys _).mpr
    ⟨hz.1, fun y m a => hz.2 y m (hj.2 y m a)⟩) (intersection_up hj.1 ys)

namespace Link
variable (p : Link d r h v) (g : OrderData d)
include p

theorem sign (w : Represents v t s) (q : 0 ≤ (v.get t v.last).2) :
    0 ≤ s.cost (g.net h).last := by
  have e := w (g.net h).last
  rw [p.endKey] at q
  change v.get t (top d) = _ at e
  rwa [e] at q

/-- If a child is omitted by intersection pruning, every unsafe coordinate
inside that child belongs to the retained subcone. On boards where this
rule is disabled, the original enumeration is used. -/
theorem covered (last : h.price (top d)=0) (suf : v.validRest=true)
    (w : Represents v t s) (z u : Vertex d)
    (base : 0 ≤ s.cost (g.net h).last)
    (b : (g.net h).le z u) (f : u ≠ (g.net h).last)
    (a : ¬Clean (g.net h) (fun y => rest v y.val) u s)
    (pass : ∀ j : Vertex d, j.val ∈ v.kids z.val t →
      Witness (g.net h) j ((g.net h).diff j s) ∨ Witness (g.net h) j ((g.net h).step j s)) :
    Witness (g.net h) u ((g.net h).diff u s) ∨ Witness (g.net h) u ((g.net h).step u s) := by
  let ys := (v.cone z.val).filter (v.bad t)
  have clean (x : Vertex d) (m : (g.net h).le u x) (no : x.val ∉ ys) :
      0 ≤ (g.net h).price x ∧ 0 ≤ s.count x ∧ 0 ≤ s.cost x + rest v x.val * s.count x := by
    have k : v.bad t x.val ≠ true := by
      intro j
      have o : x.val ∈ v.cone z.val :=
        (p.in_cone z.property).mpr ⟨x.property,(g.net h).trans b m⟩
      exact no (List.mem_filter.mpr ⟨o,j⟩)
    simp only [ne_eq,Image.bad,Bool.or_eq_true,decide_eq_true_eq,w x,
      p.gap _ (p.key x.property),not_or,Int.not_lt] at k
    exact ⟨k.1.1,k.1.2,k.2⟩
  have e : ∃ x ∈ ys, Gate.below u.val x = true := by
    apply Classical.byContradiction
    intro l
    apply a
    exact fun x m => clean x m (fun j => l ⟨x.val,j,(below ..).mpr m⟩)
  have ne : ys.isEmpty ≠ true := by
    intro h0
    obtain ⟨x,l,_⟩ := e
    rw [List.isEmpty_iff.mp h0] at l
    contradiction
  have enter (j : Vertex d) (up : sub u.val j.val) (proper : j ≠ (g.net h).last)
      (test : Gate.needed v.merge v.last j.val ys = true) :
      j.val ∈ v.kids z.val t := by
    have cone := (p.in_cone z.property).mpr ⟨j.property,trans b up⟩
    unfold Image.kids
    rw [ite_eq_right ne]
    exact List.mem_filter.mpr ⟨cone,test⟩
  have neq (j : Vertex d) (n : j ≠ (g.net h).last) : j.val ≠ v.last := by
    rw [p.endKey]
    exact fun q => n (Subtype.ext q)
  cases hm : v.merge with
  | false =>
    apply pass u (enter u (refl _) f ?_)
    simp only [Gate.needed,hm,Bool.cond_false,Bool.and_eq_true,Bool.not_eq_true',
      Bool.eq_false_iff]
    exact ⟨fun hx => neq u f (Nat.eq_of_beq_eq_true hx),List.any_eq_true.mpr e⟩
  | true =>
    have q : ∀ y ∈ v.keys, 0 ≤ (v.atKey y).price := by
      have h0 := (Bool.and_eq_true_iff.mp suf).2
      simpa only [hm,Bool.not_true,Bool.false_or,List.all_eq_true,decide_eq_true_eq] using h0
    have pot := p.potential g suf u (fun y _ => by
      have h0 := q _ (p.key y.property)
      rw [p.gap _ (p.key y.property)] at h0
      exact h0)
    have lim : sub u.val v.last := p.endKey.symm ▸ g.last _ u.property
    let j : Vertex d := ⟨Gate.intersection v.last u.val ys, intersection_vertex
      (p.endKey.symm ▸ g.final) _ _ (fun y m =>
        ((p.in_cone z.property).mp (List.mem_filter.mp m).1).1)⟩
    have up : sub u.val j.val := intersection_up lim ys
    apply g.merge_child last (j := j) up pot
    · intro x m n
      exact (clean x m (fun i => n (((intersection_spec v.last u.val ys j.val).mp
        (refl _)).2 x.val i m))).2
    · by_cases ht : j = (g.net h).last
      · rw [ht]
        exact Or.inr (Tree.full_witness _ (g.graded last) _ base)
      apply pass j (enter j up ht ?_)
      simp only [Gate.needed,hm,Bool.cond_true,Bool.and_eq_true,Bool.not_eq_true',
        Bool.eq_false_iff]
      exact ⟨fun hx => neq j ht (Nat.eq_of_beq_eq_true hx), by rw [Nat.beq_eq]; exact intersection_fixed lim ys⟩

theorem sound (last : h.price (top d)=0) (suf : v.validRest=true)
    (z : Vertex d) (w : Represents v t s) (c : Concentrated z s)
    (ok : v.test k z.val t a = some b) :
    Witness (g.net h) z s := by
  induction k generalizing z t s a b with
  | zero => simp [Image.test] at ok
  | succ k ih =>
    rw [Image.test] at ok
    split at ok
    · contradiction
    rename_i n
    have base := p.sign g w (Int.not_lt.mp n)
    split at ok
    · rename_i j
      exact empty_steps (g.graded last).1 base (p.still g w z c j)
    apply decide_child (C:=fun u => rest v u.val) base
    · intro j q
      exact p.potential g suf j q
    intro u l f dirty
    apply p.covered g last suf w z u base l f dirty
    intro child mem
    obtain ⟨i,j,step⟩ := hit ok mem
    unfold Image.visit at step
    have cert := ih child (p.advance g w child i.next.1)
      (concentrated g h child s i.next.1) step
    unfold move at cert
    split at cert
    · exact Or.inr cert
    exact Or.inl cert

end Link
#print axioms Insertion.Rows.Graph.Link.sound
end Insertion.Rows.Graph
