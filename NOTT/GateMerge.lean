module

public import NOTT.GatePrune

@[expose] public section

set_option backward.isDefEq.respectTransparency false

namespace Insertion.Rows.Graph
open Tree
set_option autoImplicit false
set_option maxRecDepth 32000
set_option maxHeartbeats 16000000

/- A new bit may occur only with all its predecessors. Intersection and
union both preserve this requirement, even for a general list of masks. -/
private theorem back_bound {d : List Nat} {x : Nat} (a : x ∈ back d) : x < 2^d.length := by
  induction d generalizing x with
  | nil => simp [back] at a; simp [a]
  | cons z d ih =>
    rw [back,mem_grow] at a
    rw [List.length_cons,Nat.pow_succ]
    rcases a with a | ⟨y,b,_,rfl⟩
    · have := ih a; omega
    · have := ih b; omega

private theorem attach_bit {n x : Nat} (a : x < 2^n) : x + 2^n = x ||| 2^n := by
  rw [Nat.add_comm,Nat.or_comm]
  simpa only [Nat.mul_one] using Nat.two_pow_add_eq_or_of_lt a 1

private theorem new_bit {n x : Nat} (a : x < 2^n) : x &&& 2^n = 0 := by
  apply Tree.ext
  intro i
  by_cases e : n=i
  · subst i
    simp [Nat.testBit_lt_two_pow a]
  · simp [e]

private theorem back_closed {d : List Nat} {x y : Nat} (a : x ∈ back d) (b : y ∈ back d) :
    x &&& y ∈ back d ∧ x ||| y ∈ back d := by
  induction d generalizing x y with
  | nil => simp [back] at a b; simp [a,b,back]
  | cons z d ih =>
    have single {u v : Nat} (hu : u ∈ back d) (hv : v ∈ back d) (q : v &&& z = z) :
        u &&& (v+2^d.length) ∈ back (z::d) ∧ u ||| (v+2^d.length) ∈ back (z::d) := by
      obtain ⟨s,t⟩ := ih hu hv
      rw [attach_bit (back_bound hv),Nat.and_or_distrib_left,new_bit (back_bound hu),
        Nat.or_zero,←Nat.or_assoc,back,mem_grow,mem_grow]
      refine ⟨Or.inl s,Or.inr ⟨_,t,?_,attach_bit (back_bound t)⟩⟩
      exact contained.mpr fun i h => by simp [contained.mp q i h]
    rw [back,mem_grow] at a b
    rcases a with a | ⟨u,a,r,rfl⟩ <;> rcases b with b | ⟨v,b,q,rfl⟩
    · obtain ⟨s,t⟩ := ih a b
      rw [back,mem_grow,mem_grow]
      exact ⟨Or.inl s,Or.inl t⟩
    · exact single a b q
    · rw [Nat.and_comm,Nat.or_comm]
      exact single b a r
    · obtain ⟨s,t⟩ := ih a b
      rw [attach_bit (back_bound a),attach_bit (back_bound b),←Nat.or_and_distrib_right,
        back,mem_grow,mem_grow]
      refine ⟨Or.inr ⟨_,s,?_,attach_bit (back_bound s)⟩,Or.inr ⟨_,t,?_,?_⟩⟩
      · rw [Nat.and_assoc,q,r]
      · exact contained.mpr fun i h => by simp [contained.mp q i h]
      · rw [attach_bit (back_bound t)]
        apply Tree.ext
        intro i
        simp only [Nat.testBit_or,Bool.or_eq_true]
        grind

theorem ideals_and {d : List Nat} {x y : Nat} (a : x ∈ ideals d) (b : y ∈ ideals d) :
    x &&& y ∈ ideals d :=
  (back_closed (d := d.reverse) a b).1

theorem ideals_or {d : List Nat} {x y : Nat} (a : x ∈ ideals d) (b : y ∈ ideals d) :
    x ||| y ∈ ideals d :=
  (back_closed (d := d.reverse) a b).2

end Insertion.Rows.Graph

namespace Insertion.Transfer.Net
open Classical
noncomputable section
set_option autoImplicit false
variable {α : Type} (M : Net α)

/-- Once a state is supported above j, testing an arbitrary subsequent
gate k amounts to testing the least upper bound of j and k. The new
state is again supported above the gate just used. -/
theorem project_safe
    (joint : ∀ j k, ∃ l, ∀ x, M.le l x ↔ M.le j x ∧ M.le k x)
    (support : ∀ j s x, ¬M.le j x →
      (M.step j s).count x = 0 ∧ (M.step j s).cost x = 0)
    {j : α} {s : State α}
    (off : ∀ x, ¬M.le j x → s.count x = 0 ∧ s.cost x = 0)
    (safe : M.Safe j s) (w : List α) : 0 ≤ M.read w s := by
  induction w generalizing j s with
  | nil => exact safe [] trivial
  | cons k w ih =>
    obtain ⟨l,hl⟩ := joint j k
    have jl := ((hl _).mp (M.refl l)).1
    have keepEq : M.keep k s = M.keep l s := by
      apply Transfer.ext <;> intro x <;> by_cases e : M.le j x
      · simp [keep,hl,e]
      · simp [keep,hl,e,(off x e).1]
      · simp [keep,hl,e]
      · simp [keep,hl,e,(off x e).2]
    have stepEq : M.step k s = M.step l s := by simp only [step,diff,keepEq]
    rw [read,stepEq]
    apply ih (support _ _)
    intro t h
    exact safe (l::t) ⟨jl,h⟩

/-- To check the child u, reuse the checked move at j above it. The
coordinates lost in restricting from u to j form a separate state
certified by the potential. Both permitted moves are additive. -/
theorem reuse_move {C : α → Int} {s : State α} {u j : α}
    (le : M.le u j) (pot : M.Potential C u)
    (good : ∀ x, M.le u x → ¬M.le j x → 0 ≤ s.count x ∧ 0 ≤ s.cost x + C x * s.count x)
    (proof : M.Safe u (M.diff j s) ∨ M.Safe u (M.step j s)) :
    M.Safe u (M.diff u s) ∨ M.Safe u (M.step u s) := by
  let r : State α := ⟨fun x => if M.le j x then 0 else s.count x,
                      fun x => if M.le j x then 0 else s.cost x⟩
  have pos : M.Good C u r := by
    intro x b
    by_cases e : M.le j x
    · simp [r,e]
    simpa only [r,ite_eq_right e] using good x b e
  have k : M.keep u s = join (M.keep j s) (M.keep u r) := by
    apply Transfer.ext <;> intro x <;> by_cases e : M.le j x
    · simp [keep,join,r,e,M.trans le e]
    · simp [keep,join,r,e]
    · simp [keep,join,r,e,M.trans le e]
    · simp [keep,join,r,e]
  have d : M.diff u s = join (M.diff j s) (M.diff u r) := by
    unfold diff
    rw [k,M.strict_join]
  rcases proof with q | q
  · left
    rw [d]
    intro w p
    rw [M.linear]
    exact Int.add_nonneg (q w p) (M.shortcut pot (M.safe_diff pot pos (M.refl u)) w p)
  right
  have t : M.step u s = join (M.step j s) (M.step u r) := by
    unfold step
    rw [k,d]
    apply Transfer.ext <;> intro x <;> simp only [join] <;> omega
  rw [t]
  intro w p
  rw [M.linear]
  exact Int.add_nonneg (q w p) (M.shortcut pot (M.safe_step pot pos (M.refl u)) w p)

end
end Insertion.Transfer.Net

namespace Insertion.Rows.Graph.OrderData
open Tree Transfer Score.Check
set_option autoImplicit false
variable {d : List Nat}

/-- The union of gates is the common gate for their two restrictions. -/
private theorem joint_gate (g : OrderData d) (h : Charges) (j k : Vertex d) :
    ∃ l, ∀ x, (g.net h).le l x ↔ (g.net h).le j x ∧ (g.net h).le k x := by
  refine ⟨⟨j.val ||| k.val,ideals_or j.property k.property⟩,?_⟩
  intro x
  change sub (j.val ||| k.val) x.val ↔ sub j.val x.val ∧ sub k.val x.val
  simp only [sub,contained,Nat.testBit_or,Bool.or_eq_true]
  exact ⟨fun q => ⟨fun i b => q i (.inl b),fun i b => q i (.inr b)⟩,
    fun ⟨a,b⟩ i q => q.elim (a i) (b i)⟩

/-- A single retained child certifies every smaller gate for which the
discarded coordinates have nonnegative residuals and the potential holds. -/
theorem merge_child (g : OrderData d) {h : Charges} {C : Vertex d → Int}
    {s : State (Vertex d)} {u j : Vertex d}
    (last : h.price (top d) = 0)
    (le : (g.net h).le u j) (pot : (g.net h).Potential C u)
    (good : ∀ x, (g.net h).le u x → ¬(g.net h).le j x →
      0 ≤ s.count x ∧ 0 ≤ s.cost x + C x * s.count x)
    (proof : Witness (g.net h) j ((g.net h).diff j s) ∨
      Witness (g.net h) j ((g.net h).step j s)) :
    Witness (g.net h) u ((g.net h).diff u s) ∨
      Witness (g.net h) u ((g.net h).step u s) := by
  apply Or.imp Witness.safe Witness.safe
  apply (g.net h).reuse_move le pot good
  have lift : ∀ b, Witness (g.net h) j (move g h j s b) →
      (g.net h).Safe u (move g h j s b) := by
    intro b w t _
    exact (g.net h).project_safe (g.joint_gate h) (fun x y => concentrated g h x y true)
      (concentrated g h j s b) (Score.Check.sound (g.graded last) w) t
  exact proof.imp (lift false) (lift true)

#print axioms Insertion.Rows.Graph.OrderData.merge_child
end Insertion.Rows.Graph.OrderData

