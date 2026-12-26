import NOTT.Tensor

/- A plan is only a proposed partition. The checker covers a finite
   strip and the entire remaining infinite ray at every split. -/
namespace Insertion.Mesh
set_option autoImplicit false
set_option maxHeartbeats 6000000
set_option maxRecDepth 20000

inductive Plan
 | leaf
 | x (len : Nat) (strip tail : Plan)
 | y (len : Nat) (strip tail : Plan)
 | z (len : Nat) (strip tail : Plan)

def leaf (r : Rates) (p : Primitive) (q : Order) (a b c u v w : Nat) : Bool :=
  if u+v+w = 0 then (surface r p q a b c).ge
  else ready r p (signs q) (frame q a b c) (frame q u v w) && test r p q a b c u v w

def audit (r : Rates) (p : Primitive) (q : Order) : Plan → Nat → Nat → Nat → Nat → Nat → Nat → Bool
 | .leaf, a,b,c,u,v,w => leaf r p q a b c u v w
 | .x l f g, a,b,c,u,v,w =>
    ((List.range l).all fun i => audit r p q f (step a u i) b c 0 v w) &&
    audit r p q g (step a u l) b c u v w
 | .y l f g, a,b,c,u,v,w =>
    ((List.range l).all fun i => audit r p q f a (step b v i) c u 0 w) &&
    audit r p q g a (step b v l) c u v w
 | .z l f g, a,b,c,u,v,w =>
    ((List.range l).all fun i => audit r p q f a b (step c w i) u v 0) &&
    audit r p q g a b (step c w l) u v w

variable {r : Rates} {p : Primitive} {q : Order} {a b c u v w : Nat}

theorem base_case (h : leaf r p q a b c u v w = true) : Claim r p q a b c u v w := by
  unfold leaf at h
  split at h
  · rename_i t
    have x : u = 0 := by omega
    have y : v = 0 := by omega
    have z : w = 0 := by omega
    intro i j k
    simpa only [step,x,y,z,Nat.zero_mul,Nat.add_zero] using Z.nonneg h
  · exact finish (Bool.and_eq_true_iff.mp h).1 (Bool.and_eq_true_iff.mp h).2

theorem advance (a u l t : Nat) (e : l ≤ t) : step (step a u l) u (t-l) = step a u t := by
  unfold step
  rw [Nat.add_assoc,← Nat.mul_add,Nat.add_sub_of_le e]

theorem splitX (l : Nat) (f : ∀ i, i < l → Claim r p q (step a u i) b c 0 v w)
    (g : Claim r p q (step a u l) b c u v w) : Claim r p q a b c u v w := by
  intro i j k
  by_cases h : i < l
  · simpa only [step,Nat.zero_mul,Nat.add_zero] using f i h 0 j k
  · have t := g (i-l) j k
    rwa [advance a u l i (by omega)] at t

theorem splitY (l : Nat) (f : ∀ j, j < l → Claim r p q a (step b v j) c u 0 w)
    (g : Claim r p q a (step b v l) c u v w) : Claim r p q a b c u v w := by
  intro i j k
  by_cases h : j < l
  · simpa only [step,Nat.zero_mul,Nat.add_zero] using f j h i 0 k
  · have t := g i (j-l) k
    rwa [advance b v l j (by omega)] at t

theorem splitZ (l : Nat) (f : ∀ k, k < l → Claim r p q a b (step c w k) u v 0)
    (g : Claim r p q a b (step c w l) u v w) : Claim r p q a b c u v w := by
  intro i j k
  by_cases h : k < l
  · simpa only [step,Nat.zero_mul,Nat.add_zero] using f k h i j 0
  · have t := g i j (k-l)
    rwa [advance c w l k (by omega)] at t

theorem sound {s : Plan} (h : audit r p q s a b c u v w = true) :
    Claim r p q a b c u v w := by
  induction s generalizing a b c u v w with
  | leaf =>
    rw [audit] at h
    exact base_case h
  | x l f g ih jh =>
    rw [audit] at h
    obtain ⟨x,y⟩ := Bool.and_eq_true_iff.mp h
    exact splitX l (fun i hi => ih (List.all_eq_true.mp x i (List.mem_range.mpr hi))) (jh y)
  | y l f g ih jh =>
    rw [audit] at h
    obtain ⟨x,y⟩ := Bool.and_eq_true_iff.mp h
    exact splitY l (fun i hi => ih (List.all_eq_true.mp x i (List.mem_range.mpr hi))) (jh y)
  | z l f g ih jh =>
    rw [audit] at h
    obtain ⟨x,y⟩ := Bool.and_eq_true_iff.mp h
    exact splitZ l (fun i hi => ih (List.all_eq_true.mp x i (List.mem_range.mpr hi))) (jh y)

theorem done (r : Rates) (p : Primitive) (q : Order) (s : Plan) (a b c u v w : Nat)
    (h : audit r p q s a b c u v w = true) : Claim r p q a b c u v w := sound h

theorem from_origin (v : Claim r p q 0 0 0 1 1 1) :
    ∀ a b c, 0 ≤ (surface r p q a b c).val := by
  intro a b c
  simpa only [step,Nat.zero_add,Nat.one_mul] using v a b c

theorem six {i : Input}
    (h : matchPrice i p = true) (e : i.fees = r.fees)
    (x1 : Claim r p .left 0 0 0 1 1 1)
    (x2 : Claim r p .cross 0 0 0 1 1 1)
    (x3 : Claim r p .inner 0 0 0 1 1 1)
    (x4 : Claim r p .outer 0 0 0 1 1 1)
    (x5 : Claim r p .reverse 0 0 0 1 1 1)
    (x6 : Claim r p .right 0 0 0 1 1 1) : Valid i := by
  apply complete h e
  intro d _
  cases d
  · exact from_origin x1
  · exact from_origin x2
  · exact from_origin x3
  · exact from_origin x4
  · exact from_origin x5
  · exact from_origin x6

#print axioms Insertion.Mesh.done
#print axioms Insertion.Mesh.six
end Insertion.Mesh
