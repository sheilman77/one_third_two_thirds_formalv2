import NOTT.Applications

namespace Insertion
open Tables Rank Rank.One Finite
set_option autoImplicit false
set_option maxHeartbeats 7000000
set_option maxRecDepth 24000

/-- A tangent to the reciprocal mass estimate at mass 1/2. -/
theorem reciprocal_tangent {s m w : Int} (p : 0 < m) (h : s*s ≤ m*(2*w-s)) :
    5*s ≤ 2*w+4*m := by
  have v := Finite.single (s-2*m)
  apply Int.le_of_mul_le_mul_left _ p
  rw [show m*(2*w+4*m) = m*(5*s)+(s-2*m)*(s-2*m)+(m*(2*w-s)-s*s) by ipoly]
  omega

namespace Pair
variable {α : Type} {R : α → α → Prop} {N : Int} {L : List (α → Int)}
variable {x y : α} {q : Pair}

theorem sum_wait (ord : Strict R) (ls : Enumerates R N L) (n : L ≠ [])
    (ne : x ≠ y) (xy : ¬R x y) (yx : ¬R y x) :
    3*(L.length:Int) ≤ W R L x+W R L y := by
  have w : Enumerates R (N-1+1) L := by rwa [Int.sub_add_cancel]
  have a := antichain_pair ord ls n ne xy yx
  have p := reciprocal_tangent (mass_pos ord w x n) (reciprocal ord w x)
  have r := reciprocal_tangent (mass_pos ord w y n) (reciprocal ord w y)
  omega

structure Spans (q : Pair) : Prop where
  antichain : q.mx+q.my ≤ q.law.S
  waits : 3*q.law.S ≤ q.wx+q.wy
  mass : 11375*q.law.S ≤ 10000*q.law.D+6000*(q.mx+q.my)
  wait : 22973*q.law.S ≤ 10000*q.law.D+5000*(q.wx+q.wy)
  left : q.law.S ≤ 28*q.mx → q.law.S ≤ 28*q.my →
    12998*q.law.S ≤ 10000*q.law.D+12000*q.mx+6000*q.my
  right : q.law.S ≤ 28*q.mx → q.law.S ≤ 28*q.my →
    12998*q.law.S ≤ 10000*q.law.D+6000*q.mx+12000*q.my

theorem spans (s : q.law.Setup) (l : q.law.Local) (z : Paid q)
    (a : q.mx+q.my ≤ q.law.S) (t : 3*q.law.S ≤ q.wx+q.wy)
    (m : 0 ≤ q.mx) (n : 0 ≤ q.my) : Spans q := by
  have u := Span.bounds s z a
  have d := (Period.global s l).1
  have f : 0 ≤ q.law.S := by unfold Law.S;omega
  refine ⟨a,t,?_,?_,?_,?_⟩
  · by_cases v : 1000*q.law.P ≤ 7000*q.law.b
    · exact u.mass v
    · have := Spacing.scale_gap s d (k:=7000) (by omega);omega
  · by_cases v : 1000*q.law.P ≤ 4000*q.law.b
    · exact u.wait v
    · have := Spacing.scale_gap s d (k:=4000) (by omega);omega
  · intro i j
    by_cases v : 1000*q.law.P ≤ 8121*q.law.b
    · exact u.left v
    · have := Spacing.scale_gap s d (k:=8121) (by omega);omega
  · intro i j
    by_cases v : 1000*q.law.P ≤ 8121*q.law.b
    · exact u.right v
    · have := Spacing.scale_gap s d (k:=8121) (by omega);omega

theorem all_spans (ord : Strict R) (ls : Enumerates R N L) (n : L ≠ [])
    (ne : x ≠ y) (xy : ¬R x y) (yx : ¬R y x)
    (s : (Law.ofPair L x y).Setup) (p : Paid (data R N L x y)) :
    Spans (data R N L x y) := by
  have w : Enumerates R (N-1+1) L := by rwa [Int.sub_add_cancel]
  have a := antichain_pair ord ls n ne xy yx
  have b := sum_wait ord ls n ne xy yx
  rw [← S_eq L x y] at a b
  exact spans s (distance_two ord ls ne xy yx) p a b
    (Int.le_of_lt (mass_pos ord w x n)) (Int.le_of_lt (mass_pos ord w y n))

structure Results (q : Pair) : Prop where
  setup : q.law.Setup
  two : q.law.Local
  slope : Period.Slope q.law
  gaps : Spacing.Gaps q
  stop : Stop.Bounds q
  spans : Spans q
  smallX : Dist.Bounds q.law q.mx
  smallY : Dist.Bounds q.law q.my
  negative : 10000*q.law.b*q.C ≤ 3337*q.law.P*q.law.S

theorem obtain_results (ord : Strict R) (ls : Enumerates R N L) (n : L ≠ [])
    (ne : x ≠ y) (xy : ¬R x y) (yx : ¬R y x) (s : (Law.ofPair L x y).Setup)
    (p : Paid (data R N L x y)) : Results (data R N L x y) := by
  have u := distance_two ord ls ne xy yx
  obtain ⟨j,k⟩ := small ord ls ne xy yx s
  exact ⟨s,u,(Period.global s u).1,Spacing.gaps ord ls ne xy yx s p,Stop.bounds s p,
    all_spans ord ls n ne xy yx s p,j,k,neg_bound ord ls ne s⟩

#print axioms Insertion.Pair.obtain_results
end Pair
end Insertion
