import NOTT.BlockInputs

namespace Insertion.Tree
open Rank Rank.One Finite
set_option autoImplicit false
set_option maxHeartbeats 8000000
set_option maxRecDepth 22000
variable {α : Type} {R : α → α → Prop} {N : Int} {L : List (α → Int)}
variable {n b i k : Nat} {f : Nat → α}

theorem actual (h : Hyp R N L) (u : Range R L f n b)
    (no : ∀ j, j < n → ¬ R (f (j+1)) (f j)) :
    (vec R L f).Rules n ↑L.length (↑b*↑L.length) := by
  constructor
  · intro i a
    rw [delta]
    exact h.floor (u.order i (i+1) (by omega) a)
  · exact u.low
  · exact fun i k _ => h.lower_wait (f i) k
  · intro i l
    have v := h.edge (u.order i (i+1) (by omega) l) (no i l)
    rw [delta]
    simp only [vec]
    exact ⟨by rw [Int.add_comm (M _ _ _)];exact v.ratio,
      by rw [Int.add_comm (W _ _ _)];exact v.waits,
      fun p q => by have := v.asymB q p;omega,
      fun p q => by have := v.asymA q p;omega,
      v.smallB,v.smallA,v.mediumB,v.mediumA,v.largeB,v.largeA⟩
  · intro i g c
    rw [delta]
    have q := Middle.bound h (u.order (i+1) (i+2) (by omega) g)
      (u.order i (i+1) (by omega) (by omega)) (no (i+1) (by omega)) (no i (by omega)) c
    exact q
  · intro i k _ c
    have p := h.cmp (show R (f (i+k)) (f i) from c)
    rw [delta]
    simp only [vec, Int.add_comm (M R L (f i)) (M R L (f (i+k)))]
    exact ⟨p.2.1,p.1,p.2.2⟩
  · intro i k _ ub lim e d
    apply capacity h u (by omega)
    intro j t lo lt hi
    by_cases adj : t=j+1
    · rw [adj];exact no j (by omega)
    by_cases a : j=i
    · by_cases q : t=i+2
      · rw [a,q];exact e (by omega)
      · rw [a,show t=i+3 by omega];exact (d (by omega)).1
    rw [show j=i+1 by omega,show t=i+1+2 by omega]
    exact (d (by omega)).2

/-- Two consecutive gaps including a comparable pair. -/
theorem combined (h : Hyp R N L) (u : Range R L f n b)
    (v : i+2 ≤ n) (c : R (f (i+1)) (f i) ∨ R (f (i+2)) (f (i+1))) :
    2*(L.length:Int) ≤ mean L (f i)-mean L (f (i+2)) := by
  have a := u.order i (i+1) (by omega) (by omega)
  have d := u.order (i+1) (i+2) (by omega) v
  have k := h.lower_wait (f (i+1)) 1
  change 4*↑L.length ≤ 2*W R L (f (i+1))+2*M R L (f (i+1)) at k
  by_cases t : R (f (i+1)) (f i)
  · by_cases j : R (f (i+2)) (f (i+1))
    · have := h.compar j;have := h.compar t;omega
    · have l := (h.cmp t).1
      have r := (h.edge d j).smallA
      have q := small_capacity (i:=i+1) h u v j
      change 1000000*(M R L (f (i+1))+M R L (f (i+2))) ≤ 964286*↑L.length at q
      omega
  · have j := (h.cmp (c.resolve_left t)).2.1
    have l := (h.edge a t).smallB
    have m := small_capacity (i:=i) h u (by omega) t
    omega

theorem restrict_range (u : Range R L f n b) (d : i+k ≤ n) :
    Range R L (fun j => f (i+j)) k b := by
  constructor
  · exact fun a c p q => u.order _ _ (by omega) (by omega)
  · exact fun j v => u.low _ (by omega)
  · intro A v w
    apply u.capacity A v
    intro x hx
    obtain ⟨j,p,t⟩ := w x hx
    exact ⟨i+j,by omega,t⟩

variable {p : Int} {T : Nat → Int}

def Tracks (L : List (α → Int)) (f : Nat → α) (T : Nat → Int) (p : Int)
    (r n : Nat) :=
  ∀ i j, i ≤ j → j ≤ n →
    T (r+j)-T (r+i) = 1000000*p*(mean L (f i)-mean L (f j))

theorem shorten {r : Nat} (s : Tracks L f T p r n) (d : i+k ≤ n) :
    Tracks L (fun j => f (i+j)) T p (r+i) k := by
  intro a c m e
  simp only [Nat.add_assoc]
  exact s (i+a) (i+c) (by omega) (by omega)

theorem scale_basic (k : 0 < p) {x y : Int} (g : 13293*x ≤ 20000*y) :
    664650*(p*x) ≤ 1000000*p*y := by
  have v := Int.mul_le_mul_of_nonneg_left g (Int.le_of_lt k)
  rw [Int.mul_left_comm,Int.mul_left_comm p 20000] at v
  rw [Int.mul_assoc 1000000];omega

theorem wide {x y : Int} (m : 0 < p) (a : Int) (h : a*x ≤ y) :
    1000000*a*(p*x) ≤ 1000000*p*y := by
  have z := Int.mul_le_mul_of_nonneg_left h (Int.le_of_lt (Int.mul_pos (by decide : (0:Int)<1000000) m))
  rw [show 1000000*p*(a*x)=1000000*a*(p*x) by ipoly] at z
  exact z

#print axioms Insertion.Tree.actual
#print axioms Insertion.Tree.combined
end Insertion.Tree
