import NOTT.DualSide

/- Displacement on arbitrary finite strict orders under the usual
   counterexample bias. Kahn--Saks is the only external theorem.
   Positions and indices start at zero. -/
namespace Insertion.Ranked
open Rank Rank.One Ideals ToLedger
set_option autoImplicit false
set_option maxHeartbeats 10000000
set_option maxRecDepth 32000

variable {α : Type} {R : α → α → Prop} {K : Nat} {L : List (α → Int)}
variable {g : Nat → α} {r t i : Nat}

open Cumulative

theorem Profile.bounds (u : Profile R K L g) (v : i<K) : Bounds R L g i := by
  have n := u.many
  obtain ⟨r,q,b⟩ := maximum (fun j => max (error L g j) (-error L g j))
    (by omega : 0 < K)
  by_cases a : error L g r ≤ 0
  · apply u.negative (r:=r) _ v
    exact ⟨q,fun j h => by have := b j h;omega⟩
  have d : Side K (dual K L) (mirror K g) (K-1-r) := by
    constructor
    · omega
    intro j h
    have t : K-1-j<K := by omega
    have p := b _ t
    have e := reversed_error (L:=L) (g:=g) t
    rw [reflect h] at e
    rw [reversed_error q,e]
    omega
  exact reversed_bound u.hyp v (u.opposite.negative d (by omega))

theorem sorted {A : List α} (w : Roster A) (s : A.length=K)
    (h : Hyp R (↑K) L) (d : 2 ≤ K) : ∃ g, Profile R K L g := by
  let cmp := fun x y => decide (mean L x ≤ mean L y)
  let B := A.mergeSort cmp
  have len : B.length=K := (List.length_mergeSort _).trans s
  have hd : B.Nodup := (List.mergeSort_perm A cmp).nodup_iff.mpr w.unique
  have q : B.Pairwise (fun x y => cmp x y=true) := by
    apply List.pairwise_mergeSort
    · intro x y z u v
      simp only [cmp,decide_eq_true_eq] at u v ⊢
      omega
    · intro x y
      simp only [cmp,Bool.or_eq_true,decide_eq_true_eq]
      omega
  obtain ⟨a,_⟩ := List.exists_mem_of_ne_nil B (List.length_pos_iff.mp (by omega))
  let f := fun i => B.getD i a
  have at_i : ∀ i (v : i<B.length), f i=B[i] := by
    intro i v
    rw [show f i=B.getD i a from rfl,List.getD_eq_getElem?_getD,List.getElem?_eq_getElem v]
    rfl
  refine ⟨f,h,d,?_,?_⟩
  · intro x
    have b : x ∈ B := List.mem_mergeSort.mpr (w.covers x)
    obtain ⟨i,r,t⟩ := List.mem_iff_getElem.mp b
    exact ⟨i,by omega,(at_i i r).trans t⟩
  · intro i j a1 a2
    have p : i<B.length := by omega
    have b : j<B.length := by omega
    have m : mean L B[i] ≤ mean L B[j] :=
      of_decide_eq_true (List.pairwise_iff_getElem.mp q i j p b a1)
    have o := h.separate (List.pairwise_iff_getElem.mp hd i j p b a1)
    rw [at_i _ p,at_i _ b];omega

/-- A form for a fixed labeling. No geometric, analytic, certificate,
    initial-ideal, or extension-count bound remains as an input. -/
theorem displacement (ks : KahnSaks) (o : Strict R) (e : Enumerates R (↑K) L)
    (ne : L ≠ []) (bias : Bias R L) (n : 2 ≤ K)
    (c : Covers g K) (s : ∀ i j, i < j → j<K → mean L (g i) < mean L (g j))
    (i : Nat) (v : i < K) :
    -1356*↑L.length ≤ 1000*(mean L (g i)-↑i*↑L.length) ∧
    1000*(mean L (g i)-↑i*↑L.length) ≤ 1356*↑L.length ∧
    4*W R L (g i) < 81*↑L.length ∧ ↑L.length < 28*M R L (g i) := by
  have t : Profile R K L g := ⟨inputs ks o e ne bias,n,c,s⟩
  have b := t.bounds v
  exact ⟨b.1.1,b.1.2,b.2⟩

/-- Produce a sorted labeling and prove the estimates for every point. -/
theorem theoremE (ks : KahnSaks) (o : Strict R) {A : List α} (w : Roster A)
    (n : 2 ≤ A.length) (e : Enumerates R (↑A.length) L) (ne : L ≠ [])
    (bias : Bias R L) :
    ∃ g, Covers g A.length ∧
      (∀ i j, i < j → j<A.length → mean L (g i) < mean L (g j)) ∧
      ∀ i, i<A.length →
        -1356*↑L.length ≤ 1000*(mean L (g i)-↑i*↑L.length) ∧
        1000*(mean L (g i)-↑i*↑L.length) ≤ 1356*↑L.length ∧
        4*W R L (g i) < 81*↑L.length ∧ ↑L.length < 28*M R L (g i) := by
  obtain ⟨g,t⟩ := sorted w rfl (inputs ks o e ne bias) n
  exact ⟨g,t.cover,t.sorted,displacement ks o e ne bias n t.cover t.sorted⟩

/-- Starting just from the finite strict order. The bias hypothesis
    is needed only for the uniform distribution on its extensions. -/
theorem finite (ks : KahnSaks) (o : Strict R) {A : List α} (w : Roster A)
    (n : 2 ≤ A.length) :
    ∃ B, Enumerates R (↑A.length) B ∧ B ≠ [] ∧
      (Bias R B → ∃ g, Profile R A.length B g ∧ ∀ i, i<A.length → Bounds R B g i) := by
  obtain ⟨B,e,u⟩ := enumerate A w o
  refine ⟨B,e,u,?_⟩
  intro b
  obtain ⟨g,t⟩ := sorted w rfl (inputs ks o e u b) n
  exact ⟨g,t,fun i v => t.bounds v⟩

#check Insertion.Ranked.theoremE
#print axioms Insertion.Ranked.displacement
#print axioms Insertion.Ranked.theoremE
#print axioms Insertion.Ranked.finite
end Insertion.Ranked
