import NOTT.Adjacent
import NOTT.Offer

/- The list is the signed-distance multiset, with one entry per
   extension. All probabilities have the common denominator S. -/
namespace Insertion

structure Law where
  vals : List Int

namespace Law
open Finite Rank Rank.One
set_option autoImplicit false
set_option maxHeartbeats 6000000
set_option maxRecDepth 16000

def S (a : Law) := (a.vals.length:Int)
def D (a : Law) := tally a.vals id
def freq (a : Law) (j : Int) := tally a.vals (atom j)
def b (a : Law) := a.freq 1
def tail (a : Law) (j : Int) := tally a.vals (fun v => if v ≤ -j then 1 else 0)
def P (a : Law) := a.tail 1
def neg (a : Law) (k : Int) := tally a.vals (fun v => pos (-v-k))

/-- Input from the two sides of Kahn--Saks and the right derivative
    bound. None of the summed tail or moment estimates are assumed. -/
structure Ratios (a : Law) : Prop where
  right : ∀ j, 1 ≤ j → a.b*a.freq (j+1) ≤ a.freq 2*a.freq j
  left : ∀ j k, 1 ≤ j → 1 ≤ k → a.freq (-1)*a.freq (-(j+k-1)) ≤ a.freq (-j)*a.freq (-k)
  derivative : a.P*a.freq 2 ≤ (a.P+a.b)*a.b

structure Setup (a : Law) : Prop extends Ratios a where
  nz : ∀ v ∈ a.vals, v ≠ 0
  symm : a.freq (-1) = a.b
  pos : 0 < a.b
  rare : 10000*a.P ≤ 3337*a.S

variable {a : Law} {j : Int}

def ofPair {α : Type} (L : List (α → Int)) (x y : α) : Law := ⟨L.map (V x y)⟩

theorem ofPair_setup {α : Type} {R : α → α → Prop} {N : Int} {L : List (α → Int)}
    {x y : α} (ord : Strict R) (ls : Enumerates R N L) (neL : L ≠ [])
    (ne : x ≠ y) (xy : ¬R x y) (yx : ¬R y x)
    (h : (ofPair L x y).Ratios) (rare : 10000*(ofPair L x y).P ≤ 3337*↑L.length) :
    (ofPair L x y).Setup := by
  have e : ∀ j, (ofPair L x y).freq j = atoms L x y j := by
    intro j
    simp only [ofPair,freq,mapped,atoms]
  obtain ⟨s,p⟩ := adjacent ord ls neL ne xy yx
  refine ⟨h,?_,by rw [b,e,e,s],by rw [b,e];exact p,?_⟩
  · intro v hv
    obtain ⟨f,hf,rfl⟩ := List.mem_map.mp hv
    have t := (ls.exactList f).mp hf
    have q : f x ≠ f y := fun k => ne (t.unique k)
    unfold V
    omega
  · simpa only [S,ofPair,List.length_map] using rare

theorem frequency (a : Law) (j : Int) : 0 ≤ a.freq j := by
  apply Finite.positive
  intro v _
  unfold atom
  split <;> omega

theorem tail_nonneg (a : Law) (j : Int) : 0 ≤ a.tail j := by
  apply Finite.positive
  intro v _
  split <;> omega

theorem peel (a : Law) (j : Int) : a.tail j = a.freq (-j) + a.tail (j+1) := by
  unfold tail freq
  rw [← plus]
  apply equal
  intro v _
  unfold atom
  split <;> split <;> split <;> omega

theorem drop (a : Law) (j : Int) : a.neg j = a.tail (j+1) + a.neg (j+1) := by
  unfold neg tail
  rw [← plus]
  apply equal
  intro v _
  unfold pos
  split <;> omega

theorem b_le (t : a.Setup) : a.b ≤ a.P := by
  have s := t.symm
  have f := a.peel 1
  have u := a.tail_nonneg (1+1)
  unfold P
  omega

theorem pp (t : a.Setup) : 0 < a.P := Int.lt_of_lt_of_le t.pos (b_le t)

theorem vanish (a : Law) :
    ∃ n : Int, ∀ i, n ≤ i → a.tail i = 0 ∧ a.neg i = 0 := by
  have c : ∃ n : Int, ∀ v ∈ a.vals, -v < n := by
    generalize a.vals = xs
    induction xs with
    | nil => exact ⟨0,by simp⟩
    | cons z xs ih =>
      obtain ⟨n,h⟩ := ih
      refine ⟨max n (-z+1),?_⟩
      intro v hv
      rcases List.mem_cons.mp hv with rfl|p
      · omega
      · have := h v p;omega
  obtain ⟨n,h⟩ := c
  refine ⟨n,?_⟩
  intro i hi
  unfold tail neg
  constructor <;> refine Eq.trans ?_ (Finite.zero a.vals) <;> apply equal <;> intro v hv <;> have := h v hv
  · split <;> omega
  · unfold pos;omega

theorem backwards (f : Int → Prop) (l n : Int)
    (last : ∀ j, n ≤ j → f j)
    (step : ∀ j, l ≤ j → f (j+1) → f j) : f l := by
  suffices ∀ k : Nat, ∀ j : Int, l ≤ j → n-j ≤ ↑k → f j from
    this (n-l).toNat l (by omega) (by omega)
  intro k
  induction k with
  | zero => intro j _ h;exact last j (by omega)
  | succ k ih =>
    intro j hj d
    apply step j hj
    exact ih (j+1) (by omega) (by omega)

/-- Summation of the negative ratio inequality, starting at any j. -/
theorem first_tail (t : a.Setup) (hj : 1 ≤ j) :
    a.b*a.tail j ≤ a.P*a.freq (-j) := by
  obtain ⟨n,h⟩ := a.vanish
  have z : a.b * a.tail (j+1-1) ≤ a.tail 1 * a.freq (-j) := by
    apply backwards (fun k => a.b*a.tail (j+k-1) ≤ a.tail k*a.freq (-j)) 1 n
    · intro k hk
      rw [(h k hk).1,(h _ (by omega)).1,Int.mul_zero,Int.zero_mul]
      exact Int.le_refl _
    · intro k hk ih
      rw [peel a (j+k-1),peel a k,Int.mul_add,Int.add_mul]
      have g := t.left j k hj hk
      rw [t.symm,Int.mul_comm (a.freq (-j))] at g
      rw [show j+k-1+1=j+(k+1)-1 by omega]
      exact Int.add_le_add g ih
  rw [show j+1-1=j by omega] at z
  exact z

theorem moment_tail (t : a.Setup) (hj : 0 ≤ j) :
    a.b*a.neg j ≤ a.P*a.tail (j+1) := by
  obtain ⟨n,h⟩ := a.vanish
  apply backwards (fun i => a.b*a.neg i ≤ a.P*a.tail (i+1)) j n
  · intro i hi
    rw [(h i hi).2,(h _ (by omega)).1,Int.mul_zero,Int.mul_zero]
    exact Int.le_refl _
  · intro i hi ih
    rw [peel a (i+1),drop a i,Int.mul_add,Int.mul_add]
    exact Int.add_le_add (first_tail (j:=i+1) t (by omega)) ih

theorem initial (t : a.Setup) : a.b*a.neg 0 ≤ a.P*a.P :=
  moment_tail t (Int.le_refl 0)

theorem decrease (t : a.Setup) (hj : 0 ≤ j) :
    a.P*a.neg (j+1) ≤ (a.P-a.b)*a.neg j := by
  have u := moment_tail t hj
  have v := congrArg (a.P*·) (a.drop j)
  simp only [Int.mul_add] at v
  rw [Int.sub_mul]
  omega

theorem increase (t : a.Setup) (hj : 1 ≤ j) :
    a.P*a.freq (j+1) ≤ (a.P+a.b)*a.freq j := by
  apply Int.le_of_mul_le_mul_left _ t.pos
  have f := Int.mul_le_mul_of_nonneg_left (t.right j hj) (Int.le_of_lt (pp t))
  have g := Int.mul_le_mul_of_nonneg_right t.derivative (a.frequency j)
  rw [Int.mul_left_comm a.P a.b,←Int.mul_assoc a.P (a.freq 2)] at f
  rw [Int.mul_assoc (a.P+a.b),Int.mul_left_comm (a.P+a.b)] at g
  exact Int.le_trans f g

#print axioms Insertion.Law.ofPair_setup
#print axioms Insertion.Law.initial
#print axioms Insertion.Law.decrease
#print axioms Insertion.Law.increase
end Law
end Insertion
