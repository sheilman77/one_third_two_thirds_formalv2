import NOTT.Middle

namespace Insertion.Rank
open One
set_option autoImplicit false
set_option maxHeartbeats 8000000
set_option maxRecDepth 24000

/-- Form used by the short-block inequalities. d is the difference
    of mean ranks times the common extension count s. -/
structure Edge (s d a b v w : Int) : Prop where
  ratio : 11375*s ≤ 10000*d+6000*(a+b)
  waits : 22973*s ≤ 10000*d+5000*(v+w)
  asymA : s ≤ 28*a → s ≤ 28*b → 12998*s ≤ 10000*d+12000*a+6000*b
  asymB : s ≤ 28*a → s ≤ 28*b → 12998*s ≤ 10000*d+6000*a+12000*b
  smallA : 9956*s ≤ 10000*d+10000*a
  smallB : 9956*s ≤ 10000*d+10000*b
  mediumA : 14006*s ≤ 10000*d+30000*a
  mediumB : 14006*s ≤ 10000*d+30000*b
  largeA : 17921*s ≤ 10000*d+60000*a
  largeB : 17921*s ≤ 10000*d+60000*b

namespace Hyp
variable {α : Type} {R : α → α → Prop} {N : Int} {L : List (α → Int)}
variable {x y z t : α} (h : Hyp R N L)
include h

theorem edge (a : mean L x < mean L y) (p : ¬ R x y) :
    Edge ↑L.length (mean L y-mean L x) (M R L x) (M R L y) (W R L x) (W R L y) := by
  have r := h.prices a p
  have e := r.spans
  have u := r.smallX
  have v := r.smallY
  simpa only [Pair.data,Pair.S_eq,Pair.D_eq,mean] using
    (show Edge (Pair.data R N L x y).law.S (Pair.data R N L x y).law.D
      (M R L x) (M R L y) (W R L x) (W R L y) from
      ⟨e.mass,e.wait,e.left,e.right,u.m2,v.m2,u.m3,v.m3,u.m4,v.m4⟩)

theorem cmp (c : R x y) :
    W R L x ≤ mean L y-mean L x ∧ W R L y ≤ mean L y-mean L x ∧
    2666666*↑L.length ≤ 1000000*(mean L y-mean L x)+1000000*(M R L x+M R L y) ∧
    3166666*↑L.length ≤ 1000000*(mean L y-mean L x)+1500000*(M R L x+M R L y) ∧
    4000000*↑L.length ≤ 1000000*(mean L y-mean L x)+2500000*(M R L x+M R L y) ∧
    4666666*↑L.length ≤ 1000000*(mean L y-mean L x)+3500000*(M R L x+M R L y) := by
  have f := Pair.comparable h.strict h.lists c
  have v := Pair.wait_gap h.strict h.lists c
  rw [Pair.D_eq] at v
  obtain ⟨g,k⟩ := Int.max_le.mp v
  refine ⟨g,k,?_⟩
  simpa only [Pair.data,Pair.S_eq,Pair.D_eq,mean] using
    And.intro f.first (And.intro f.second (And.intro f.third f.fourth))

theorem tangent_wait (x : α) :
    5*(L.length:Int) ≤ 2*W R L x + 4*M R L x := by
  have w : Enumerates R (N-1+1) L := by rw [Int.sub_add_cancel];exact h.lists
  exact reciprocal_tangent (mass_pos h.strict w x h.nonempty) (reciprocal h.strict w x)

theorem antichain {A : List α} (a : Flow.Antichain R A) :
    Finite.tally A (M R L) ≤ ↑L.length := by
  have w : Enumerates R (N-1+1) L := by rw [Int.sub_add_cancel];exact h.lists
  exact Flow.mass_bound h.strict w h.nonempty a

theorem three_mass (a : mean L x < mean L y) (b : mean L y < mean L z)
    (xy : ¬R x y) (yz : ¬R y z) (xz : ¬R x z) :
    M R L x+M R L y+M R L z ≤ ↑L.length := by
  obtain ⟨p,q,_⟩ := h.orientation a
  obtain ⟨u,v,_⟩ := h.orientation b
  obtain ⟨m,n,_⟩ := h.orientation (Int.lt_trans a b)
  have e : Flow.Antichain R [x,y,z] := by
    refine ⟨by simp [p,u,m],?_⟩
    intro i hi j hj
    simp only [List.mem_cons,List.not_mem_nil,or_false] at hi hj
    rcases hi with rfl|rfl|rfl <;> rcases hj with rfl|rfl|rfl <;>
      first | exact h.strict.irrefl _ | assumption
  have t := h.antichain e
  simp only [Finite.cons,Finite.nil] at t
  omega

/-- The three-gap bound, including both mixed orientations. -/
theorem triple (a : mean L x < mean L y) (b : mean L y < mean L z)
    (c : mean L z < mean L t) :
    22125*↑L.length ≤ 10000*(mean L t-mean L x) := by
  have i := h.floor a
  have j := h.floor b
  have k := h.floor c
  by_cases f : R x y
  · have := h.compar f;omega
  by_cases g : R y z
  · have := h.compar g;omega
  by_cases r : R z t
  · have := h.compar r;omega
  have A := h.edge a f
  have B := h.edge b g
  have C := h.edge c r
  by_cases u : R x z
  · have v := h.cmp u
    by_cases w : R y t
    · have m := h.cmp w
      have q := A.waits;have e := C.waits
      omega
    · have m := h.three_mass b c g r w
      have e := h.tangent_wait z
      have j1 := A.smallB;have j2 := B.smallA;have j3 := C.smallB
      omega
  · have v := h.three_mass a b f g u
    by_cases w : R y t
    · have m := h.cmp w
      have e := h.tangent_wait y
      have j1 := A.smallA;have j2 := B.smallB;have j3 := C.smallA
      omega
    · have m := h.three_mass b c g r w
      have t1 := A.ratio;have t2 := B.ratio;have t3 := C.ratio
      omega

#print axioms Insertion.Rank.Hyp.triple
end Hyp
end Insertion.Rank
