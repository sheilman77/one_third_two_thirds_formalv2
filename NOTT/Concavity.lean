import NOTT.Tails

namespace Insertion
set_option autoImplicit false
set_option maxHeartbeats 6000000
set_option maxRecDepth 18000

/-- Local form of log-concavity, with a one-sided no-holes property.
    The sequence starts at 1. -/
structure Concave (u : Int → Int) : Prop where
  nn : ∀ i, 1 ≤ i → 0 ≤ u i
  prev : ∀ i, 1 ≤ i → 0 < u (i+1) → 0 < u i
  cross : ∀ i, 1 ≤ i → u i*u (i+2) ≤ u (i+1)*u (i+1)

namespace Concave
variable {u : Int → Int}

theorem induction_one (p : Int → Prop) (init : p 1)
    (step : ∀ i, 1 ≤ i → p i → p (i+1)) (k : Int) (hk : 1 ≤ k) : p k := by
  have h : ∀ i : Nat, p (1+↑i) := by
    intro i
    induction i with
    | zero => exact init
    | succ i ih =>
      rw [Int.natCast_succ,←Int.add_assoc]
      exact step _ (by omega) ih
  rw [show k=1+↑(k-1).toNat by omega]
  exact h _

theorem decreasing (s : Concave u) {j k : Int} (hj : 1 ≤ j) (hk : j ≤ k) :
    u j*u (k+1) ≤ u (j+1)*u k := by
  suffices ∀ n : Nat, ∀ i : Int, i=j+↑n →
      u j*u (i+1) ≤ u (j+1)*u i from this (k-j).toNat k (by omega)
  intro n
  induction n with
  | zero =>
    intro i e
    rw [show i=j by omega,Int.mul_comm];exact Int.le_refl _
  | succ n ih =>
    intro i e
    have qi : 1 ≤ i := by omega
    by_cases p : 0 < u (i+1)
    · have a := ih (i-1) (by omega)
      rw [show i-1+1=i by omega] at a
      have f := s.cross (i-1) (by omega)
      rw [show i-1+1=i by omega,show i-1+2=i+1 by omega] at f
      have b := Int.mul_le_mul_of_nonneg_left f (s.nn j hj)
      have c := Int.mul_le_mul_of_nonneg_right a (s.nn i qi)
      rw [←Int.mul_assoc (u j) (u i)] at b
      rw [Int.mul_assoc (u (j+1))] at c
      have v : 0 < u (i-1) := s.prev (i-1) (by omega) (by
        rw [show i-1+1=i by omega];exact s.prev _ qi p)
      apply Int.le_of_mul_le_mul_left _ v
      rw [Int.mul_left_comm (u (i-1)) (u j),Int.mul_left_comm (u (i-1)) (u (j+1))]
      exact Int.le_trans b c
    · have g := s.nn (i+1) (by omega)
      rw [show u (i+1)=0 by omega,Int.mul_zero]
      exact Int.mul_nonneg (s.nn _ (by omega)) (s.nn _ qi)

theorem products (s : Concave u) {j k : Int} (hj : 1 ≤ j) (hk : 1 ≤ k) :
    u 1*u (j+k-1) ≤ u j*u k := by
  apply induction_one (fun t => u 1*u (j+t-1) ≤ u j*u t) _ _ k hk
  · rw [show j+1-1=j by omega,Int.mul_comm];exact Int.le_refl _
  intro i hi ih
  rw [show j+(i+1)-1=j+i-1+1 by omega]
  by_cases q : 0 < u (j+i-1+1)
  · have v := s.decreasing (k:=j+i-1) hi (by omega)
    have a := Int.mul_le_mul_of_nonneg_left v (s.nn j hj)
    have b := Int.mul_le_mul_of_nonneg_right ih (Int.le_of_lt q)
    rw [Int.mul_assoc (u j)] at b
    apply Int.le_of_mul_le_mul_right _ (s.prev (j+i-1) (by omega) q)
    rw [Int.mul_assoc (u 1),Int.mul_comm (u (j+i-1+1)),←Int.mul_assoc (u 1),
      Int.mul_assoc (u j)]
    exact Int.le_trans b a
  · have g := s.nn (j+i-1+1) (by omega)
    rw [show u (j+i-1+1)=0 by omega,Int.mul_zero]
    exact Int.mul_nonneg (s.nn _ hj) (s.nn _ (by omega))

end Concave

def KS (a : Law) := ∀ i : Int, 1 ≤ i →
  a.freq i*a.freq (i+2) ≤ a.freq (i+1)*a.freq (i+1)

namespace Rank
open One Finite
variable {α : Type} {R : α → α → Prop} {N : Int} {L : List (α → Int)}
variable {x y : α} {f : α → Int}

theorem one_less (ord : Strict R) (g : Listing R N f) (xy : ¬ R x y)
    (b : f x+1 < f y) :
    ∃ q, Listing R N q ∧ q y-q x = f y-f x-1 := by
  let P := fun k => ∃ t, f x < f t ∧ f t ≤ k ∧ (t=y ∨ R t y)
  obtain ⟨k,d,u,v,w⟩ := least P (by omega : f x+1 ≤ f y)
    (show P (f y) from ⟨y,by omega,by omega,Or.inl rfl⟩)
  obtain ⟨t,a,c,p⟩ := d
  have m : ∀ s, R s t → f s < f x := by
    intro s st
    have sy : R s y := by
      rcases p with e|e
      · rwa [←e]
      · exact ord.trans st e
    have e := g.respects st
    have ne : f s ≠ f x := fun q => xy (g.unique q ▸ sy)
    by_cases z : f s < f x
    · exact z
    have f1 : P (k-1) := ⟨s,by omega,by omega,Or.inr sy⟩
    exact False.elim ((w.resolve_left (by omega)) f1)
  rcases p with rfl|r
  · have xx := g.bound x
    refine ⟨_,move g t (i:=f t-1) (by omega) (by omega)
      (fun i h => by have := m i h;omega),?_⟩
    rw [rotate_eq,rotate,if_neg (by omega),if_neg (by omega)];omega
  · have q := g.respects r
    refine ⟨_,move g t (g.bound x).1 a m,?_⟩
    simp only [rotate]
    split <;> split <;> try omega
    all_goals split <;> try omega
    all_goals split <;> omega

theorem no_holes (ord : Strict R) (ls : Enumerates R N L) (xy : ¬ R x y)
    (ks : KS (Law.ofPair L x y)) : Concave (Law.ofPair L x y).freq := by
  refine ⟨fun i _ => Law.frequency _ i,?_,ks⟩
  intro i hi p
  have eq : ∀ n, (Law.ofPair L x y).freq n = atoms L x y n := by
    intro n;simp only [Law.freq,Law.ofPair,mapped,atoms]
  have z : ∃ f ∈ L, f y-f x=i+1 := by
    apply Classical.byContradiction
    intro h
    have c : atoms L x y (i+1)=0 := by
      unfold atoms
      refine Eq.trans ?_ (Finite.zero L)
      apply equal
      intro f hf
      rw [atom,V,if_neg (fun k => h ⟨f,hf,k⟩)]
    rw [eq,c] at p;omega
  obtain ⟨f,h,d⟩ := z
  obtain ⟨q,g,k⟩ := one_less ord ((ls.exactList _).mp h) xy (by omega)
  rw [eq]
  exact atom_positive ls ((ls.exactList _).mpr g) (by omega : q y-q x=i)

theorem opposite (L : List (α → Int)) (x y : α) (j : Int) :
    (Law.ofPair L x y).freq (-j) = (Law.ofPair L y x).freq j := by
  simp only [Law.ofPair,Law.freq,mapped]
  apply equal
  intro f _
  unfold V atom
  split <;> split <;> omega

def Derivative (a : Law) : Prop := a.P*a.freq 2 ≤ (a.P+a.b)*a.b

theorem ratios (ord : Strict R) (ls : Enumerates R N L)
    (xy : ¬R x y) (yx : ¬R y x) (k1 : KS (Law.ofPair L x y))
    (k2 : KS (Law.ofPair L y x)) (d : Derivative (Law.ofPair L x y)) :
    (Law.ofPair L x y).Ratios := by
  refine ⟨?_,?_,d⟩
  · intro i hi
    exact (no_holes ord ls xy k1).decreasing (Int.le_refl _) hi
  · intro j k hj hk
    rw [opposite,opposite,opposite,opposite]
    exact (no_holes ord ls yx k2).products hj hk

#print axioms Insertion.Rank.no_holes
#print axioms Insertion.Rank.ratios
end Rank
end Insertion
