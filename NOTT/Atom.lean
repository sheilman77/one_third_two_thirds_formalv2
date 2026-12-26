import NOTT.Mass

/- Erasing either endpoint makes the collapsed signed distance range
   over a consecutive interval, in one direction or the other. -/
namespace Insertion.Rank.One
open Finite Placement
set_option autoImplicit false
set_option maxHeartbeats 6000000

variable {α : Type} {R : α → α → Prop} {N : Int} {x y : α}
variable {e : Rest x → Int} {L : List (α → Int)}

def collapse (v : Int) := if 0 < v then v-1 else v

theorem after (a t : Int) : collapse (a-shift a t) = a-t-1 := by
  unfold collapse shift flag
  split <;> split <;> omega

theorem before (a t : Int) : collapse (shift a t-a) = t-a := by
  unfold collapse shift flag
  split <;> split <;> omega

theorem first_sum (f : Int → Int) (n : Nat) :
    sum f (n+1) = f 0+sum (fun j => f (j+1)) n := by
  induction n with
  | zero => simp [sum]
  | succ n ih =>
    rw [sum,ih,sum,Int.natCast_succ]
    omega

theorem reverse_sum (f : Int → Int) (s : Int) (n : Nat) :
    sum (fun i => f (s-i)) n = sum (fun i => f (s-↑n+1+i)) n := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [sum,ih,first_sum (fun i => f (s-↑(n+1)+1+i)),Int.natCast_succ]
    simp only [show s-(↑n+1)+1+0=s-↑n by omega,
      show ∀ j : Int, s-(↑n+1)+1+(j+1)=s-↑n+1+j by intro;omega]
    omega

def V (x y : α) (f : α → Int) := f y - f x

theorem interval_x (ne : x ≠ y) (X : Slots R N e) (p : Int → Int) :
    tally (fiber X) (fun f => p (collapse (V x y f))) =
    sum (fun i => p (e ⟨y,Ne.symm ne⟩-X.hi+1+i)) (count X) := by
  let t : Rest x := ⟨y,Ne.symm ne⟩
  rw [evaluate X _ (fun i => p (e t-X.lo-i)),reverse_sum]
  · rw [count_val X]
    rw [show e t-X.lo-(X.hi-X.lo)+1 = e t-X.hi+1 by omega]
  · intro a _
    change p (collapse (insert x e a t.val-insert x e a x)) = _
    rw [at_x,at_old,before,show e t-X.lo-(a-X.lo)=e t-a by omega]

theorem interval_y {e : Rest y → Int} (ne : x ≠ y) (Y : Slots R N e) (p : Int → Int) :
    tally (fiber Y) (fun f => p (collapse (V x y f))) =
    sum (fun i => p (Y.lo-e ⟨x,ne⟩-1+i)) (count Y) := by
  let t : Rest y := ⟨x,ne⟩
  apply evaluate Y _ (fun i => p (Y.lo-e t-1+i))
  intro a _
  change p (collapse (insert y e a y-insert y e a t.val)) = _
  rw [at_x,at_old,after,show Y.lo-e t-1+(a-Y.lo)=a-e t-1 by omega]

def atom (j v : Int) : Int := if v=j then 1 else 0

theorem limit (s j : Int) (n : Nat) :
    sum (fun i => atom j (s+i)) n ≤ 1 := by
  unfold atom
  rw [delta_sum]
  split <;> omega

theorem erase_limit (ord : Strict R) (ls : Enumerates R (N+1) L)
    (x : α) (F : (α → Int) → Int)
    (u : ∀ (e : Rest x → Int) (X : Slots R N e), tally (fiber X) F ≤ 1) :
    tally L F ≤ M R L x := by
  obtain ⟨E,d⟩ := erased ord ls x
  rw [mass ord ls d,partition L d.unique (remove x)
    (fun f hf => (d.exactList _).mpr (remove_listing _ ((ls.exactList _).mp hf)))]
  have p : (↑E.length : Int) = tally E (fun _ => 1) := by rw [const,Int.mul_one]
  rw [p]
  apply mono
  intro i hi
  have g := (d.exactList _).mp hi
  let X : Slots R N i := window ord (ι:=Subtype.val) g x
  rw [identity ord ls g X]
  exact u i X

/-- Each nonzero distance has probability at most either mass.
    At zero the inequality is also true. -/
theorem atom_limit (ord : Strict R) (ls : Enumerates R (N+1) L) (ne : x ≠ y) (j : Int) :
    tally L (fun f => atom j (V x y f)) ≤ min (M R L x) (M R L y) := by
  let f := fun t => atom (collapse j) (collapse (V x y t))
  have a : tally L (fun t => atom j (V x y t)) ≤ tally L f := by
    apply mono
    intro t _
    simp only [f,atom]
    split
    · rename_i p;rw [p,if_pos rfl]; decide
    · split <;> omega
  have b : tally L f ≤ M R L x := by
    apply erase_limit ord ls
    intro e X
    unfold f
    rw [interval_x ne X (atom (collapse j))]
    exact limit _ _ _
  have c : tally L f ≤ M R L y := by
    apply erase_limit ord ls
    intro e Y
    unfold f
    rw [interval_y ne Y (atom (collapse j))]
    exact limit _ _ _
  omega

/-- A one-slot inequality on every interval lifts to a wait inequality
    at each endpoint, before choosing which mean wait is larger. -/
theorem one_interval (ord : Strict R) (ls : Enumerates R (N+1) L)
    (ne : x ≠ y) (p : Int → Int) (c : Int)
    (h : ∀ (s : Int) (n : Nat), c*↑n*(↑n+1) ≤ 2*sum (fun i => p (s+i)) n) :
    c*W R L x ≤ tally L (fun t => p (collapse (V x y t))) ∧
    c*W R L y ≤ tally L (fun t => p (collapse (V x y t))) := by
  have general : ∀ z : α, (∀ (e : Rest z → Int) (X : Slots R N e),
      ∃ s : Int, tally (fiber X) (fun t => p (collapse (V x y t))) =
        sum (fun i => p (s+i)) (count X)) →
      c*W R L z ≤ tally L (fun t => p (collapse (V x y t))) := by
    intro z b
    let cost := fun t => p (collapse (V x y t))-c*wait R t z
    have q : 0 ≤ tally L cost := by
      apply universal ord ls z
      intro e X
      obtain ⟨s,k⟩ := b e X
      unfold cost
      rw [minus _ (fun t => p (collapse (V x y t))) (fun t => c*wait R t z),
          scale _ c (fun t => wait R t z),k]
      have a := h s (count X)
      have t := congrArg (fun r => c*r) (wait_row ord X)
      change c*(2*tally (fiber X) (fun f => wait R f z)) =
          c*(↑(count X)*(↑(count X)+1)) at t
      rw [Int.mul_left_comm c 2,← Int.mul_assoc c (↑(count X))] at t
      omega
    unfold cost at q
    rw [minus _ (fun t => p (collapse (V x y t))) (fun t => c*wait R t z),
        scale _ c (fun t => wait R t z)] at q
    unfold W
    omega
  exact ⟨general x (fun _ X => ⟨_,interval_x ne X p⟩),
    general y (fun _ Y => ⟨_,interval_y ne Y p⟩)⟩

#print axioms Insertion.Rank.One.atom_limit
#print axioms Insertion.Rank.One.one_interval
end Insertion.Rank.One
