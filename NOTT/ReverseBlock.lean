import NOTT.SlideCounts
import NOTT.ShiftTail
set_option backward.isDefEq.respectTransparency false
/- Count predecessors whose own predecessors include those of y.
   In an adjacent reversed list these all occupy available positions
   strictly before y. -/
namespace Insertion.Cuts
open Rank Finite Ideals Classical
noncomputable section
set_option autoImplicit false
set_option maxHeartbeats 12000000
set_option maxRecDepth 30000
variable {α : Type} {R : α → α → Prop} {A : List α} {U V H J : α → Prop}
variable {x y a b : α} {K : Nat} {L : List (α → Int)}

open Ranked (rev)
variable {D : α → Prop} {E F G T : Weight α}

open Ranked (dual)

open Rank.One (Rest shift unshift remove)
variable {f g : α → Int} {t s j : Int}

def eligible (R : α → α → Prop) (x y : α) :=
  fun z => R z x ∧ Ideals.Sub (preds R y) (preds R z)

theorem band (w : World R A K L) (l : Listing R (↑K) f)
    (j : Int) (d : 0≤j) (v : j≤f y) :
    (↑(card A (fun a => j≤f a ∧ f a<f y)):Int)=f y-j := by
  have s : Listing R (↑A.length) f := by rw [w.size];exact l
  have p := s.bound y
  have a := Ordinal.all_below w.roster s p.1 (Int.le_of_lt p.2)
  have b := Ordinal.all_below w.roster s d (Int.le_of_lt (Int.lt_of_le_of_lt v p.2))
  rw [←show (↑(card A (fun a => f a<f y)):Int) - ↑(card A (fun a => f a<j)) = f y-j by rw [a,b]]
  rw [card_eq,card_eq,card_eq,←minus]
  apply equal;intro i _
  split <;> split <;> split <;> omega

theorem width (w : World R A K L) (l : Listing R (↑K) f)
    (e : f x=f y+1) (yx : ¬R y x) :
    (↑(card A (eligible R x y)):Int) ≤ f y-bottom R f y := by
  have t := (lower_full l y).floor
  have q := ready_floor l (at_pivot l y)
  rw [←band w l _ t q]
  apply card_mono
  rintro z ⟨a,b⟩
  have u : Ideals.Sub (preds R y) (past z f) := fun i v => l.respects (b i v)
  have p : f z ≠ f y := by
    intro r
    have s := l.unique r
    exact yx (s ▸ a)
  exact ⟨ready_floor l u,by have := l.respects a;omega⟩

theorem atom_neg (L : List (α → Int)) (x y : α) (j : Int) :
    (Law.ofPair L x y).freq (-j)=countIf L (fun f => f x-f y=j) := by
  simp only [Law.freq,Law.ofPair,mapped,countIf,One.V,One.atom]
  apply equal;intro f _
  split <;> split <;> omega

theorem plateau (w : World R A K L) (ne : x≠y) (xy : ¬R x y) (yx : ¬R y x)
    (l : j≤↑(card A (eligible R x y))) : (Law.ofPair L x y).Plateau j := by
  intro i h k
  rw [←show (Law.ofPair L x y).freq (-1)=(Law.ofPair L x y).b from by
    have r := symmetry w.lists ne xy yx
    simp only [Law.b,Law.freq,Law.ofPair,mapped]
    exact r.symm,atom_neg,atom_neg]
  apply once_slide w ne _ _ 0 (fun f => f x-i)
  intro f d v
  have a : f x=f y+1 := by omega
  have t := width w d a yx
  rw [unmoved ne,moved]
  simp only [shift,erased,unshift,flag,if_pos (by omega : f y < f x)]
  split <;> omega

theorem concave_back (ks : KahnSaks) (w : World R A K L)
    (ne : x≠y) (yx : ¬R y x) : (Law.ofPair L x y).Backward := by
  unfold Law.Backward
  have z : (fun j => (Law.ofPair L x y).freq (-j)) = (Law.ofPair L y x).freq :=
    funext (opposite L x y)
  rw [z]
  exact no_holes w.strict w.lists yx (ks w.strict w.lists y x (Ne.symm ne))

theorem reverse_cost (ks : KahnSaks) (w : World R A K L)
    (ne : x≠y) (xy : ¬R x y) (yx : ¬R y x)
    (s : 0≤j) (l : j≤↑(card A (eligible R x y))) :
    let u := Law.ofPair L x y
    (j+1)*u.b≤u.P ∧
    2*u.b*u.neg 0 ≤ 2*u.P*u.P-2*j*u.b*u.P+j*(j+1)*u.b*u.b :=
  Law.reversed (plateau w ne xy yx l) s (concave_back ks w ne yx)

#print axioms Insertion.Cuts.reverse_cost
end
end Insertion.Cuts
