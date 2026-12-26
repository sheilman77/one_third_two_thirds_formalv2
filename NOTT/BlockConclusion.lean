import NOTT.BlockEvidence

namespace Insertion.Tree
open Rank Rank.One Finite
set_option autoImplicit false
set_option maxHeartbeats 9000000
set_option maxRecDepth 26000

variable {α : Type} {R : α → α → Prop} {N : Int} {L : List (α → Int)}
variable {n b r : Nat} {f : Nat → α} {p : Int} {T : Nat → Int}

theorem decide_range (h : Hyp R N L) (u : Range R L f n b)
    (s : Tracks L f T p r n) (k : 0 < p) :
    (∃ i j, n=i+1+j ∧ BlockProof.Split T (p*↑L.length) r i j) ∨
    (∃ x cmp, BlockProof.Gaps T x r n ∧
      BlockProof.Basic n x (p*↑L.length) (↑b*(p*↑L.length)) cmp) := by
  by_cases e : ∃ i, i<n ∧ R (f (i+1)) (f i)
  · obtain ⟨i,w,c⟩ := e
    refine Or.inl ⟨i,n-(i+1),by omega,?_,?_,?_⟩
    · rw [Nat.add_assoc,s i (i+1) (by omega) w]
      exact wide k 1 (by rw [Int.one_mul];exact h.compar c)
    · intro t
      rw [show r+i-1=r+(i-1) by omega,Nat.add_assoc,
        s (i-1) (i+1) (by omega) w]
      have g := combined (i:=i-1) h u (by omega) (Or.inr (by
        rw [show i-1+2=i+1 by omega,show i-1+1=i by omega];exact c))
      rw [show i-1+2=i+1 by omega] at g
      exact wide k 2 g
    · intro t
      rw [Nat.add_assoc,s i (i+2) (by omega) (by omega)]
      exact wide k 2 (combined h u (by omega) (Or.inl c))
  · let z := vec R L f
    have v := actual h u (fun i a c => e ⟨i,a,c⟩)
    refine Or.inr ⟨fun j => 1000000*p*z.raw n j,z.code,?_,
      Vector.transfer k (Vector.sound v)⟩
    intro j a
    have g := z.ga n j a
    rw [Nat.zero_add] at g
    dsimp -failIfUnchanged only
    rw [g,Nat.add_assoc r j 1,s j (j+1) (by omega) a]
    change 1000000*p*((vec R L f).gap j 1) = _
    rw [delta]

theorem window (h : Hyp R N L) (u : Range R L f n b)
    (s : Tracks L f T p r n) (k : 0 < p) :
    BlockProof.Window (p*↑L.length) T b r n := by
  constructor
  · intro i a d
    have v := s (i-r) (i-r+1) (by omega) (by omega)
    rw [show r+(i-r+1)=i+1 by omega,show r+(i-r)=i by omega] at v
    rw [v]
    exact scale_basic k (h.floor (u.order _ _ (by omega) (by omega)))
  · intro i m a d _ _
    have e : i-r+m ≤ n := by omega
    have v := decide_range h (restrict_range u e) (shorten s e) k
    rwa [Nat.add_sub_of_le a] at v

theorem prices (h : Hyp R N L) (u : Range R L f n b)
    (s : Tracks L f T p r n) (k : 0 < p) (hb : b ≤ 2) (hn : n ≤ 9) :
    BlockProof.price n b*(p*↑L.length) ≤ T (r+n)-T r :=
  BlockProof.short (Int.le_of_lt (Int.mul_pos k h.size)) hb (window h u s k)
    n r hn (by omega) (by omega)

def Apart (R : α → α → Prop) (x y : α) := x ≠ y ∧ ¬R x y ∧ ¬R y x

/-- A supply of outside labels. Their actual total mass determines
    the bonus, in units of 1/28. -/
structure Outside (R : α → α → Prop) (L : List (α → Int))
    (f : Nat → α) (n b : Nat) (E : List α) : Prop where
  anti : Flow.Antichain R E
  separate : ∀ x ∈ E, ∀ i, i ≤ n → Apart R x (f i)
  weight : (↑b+1)*(↑L.length:Int) ≤ 28*tally E (M R L)

theorem supply {E : List α} (h : Hyp R N L) (v : Outside R L f n b E)
    (ord : ∀ i j, i < j → j ≤ n → mean L (f j) < mean L (f i))
    (low : ∀ i, i ≤ n → ↑L.length ≤ 28*M R L (f i)) :
    Range R L f n b := by
  refine ⟨ord,low,?_⟩
  intro A a c
  have z : ∀ x ∈ E, ∀ y ∈ A, Apart R x y := by
    intro x hx y hy
    obtain ⟨i,g,rfl⟩ := c y hy
    exact v.separate x hx _ g
  have q : Flow.Antichain R (E++A) := by
    constructor
    · exact List.pairwise_append.mpr ⟨v.anti.1,a.1,fun x u y t => (z x u y t).1⟩
    · intro x hx y hy
      rcases List.mem_append.mp hx with i|i <;> rcases List.mem_append.mp hy with j|j
      · exact v.anti.2 x i y j
      · exact (z x i y j).2.1
      · exact (z y j x i).2.2
      · exact a.2 x i y j
  have g := h.antichain q
  rw [append] at g
  have t := v.weight
  rw [Int.add_mul,Int.one_mul] at t
  have d := Int.mul_nonneg (Int.ofNat_nonneg b) (Int.ofNat_nonneg L.length)
  omega

#print axioms Insertion.Tree.window
#print axioms Insertion.Tree.prices
#print axioms Insertion.Tree.supply
end Insertion.Tree
