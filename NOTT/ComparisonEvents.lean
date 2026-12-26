import NOTT.ReverseBlock
import NOTT.PackedMean
set_option backward.isDefEq.respectTransparency false

/- The three mutually disjoint cases of the local comparison. -/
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

def unfinished (R : α → α → Prop) (L : List (α → Int)) (x y : α) :=
  countIf L (fun f => ¬Ideals.Sub (preds R y) (past x f))

def success (R : α → α → Prop) (L : List (α → Int)) (x y : α) :=
  collect L x y (preds R y) (fun _ => 1)

def ahead (L : List (α → Int)) (x y : α) :=
  collect L x y empty (fun _ => 1)

def offset (R : α → α → Prop) (L : List (α → Int)) (x y : α) :=
  tally L (gap R x y)

theorem b_count (L : List (α → Int)) (x y : α) :
    (Law.ofPair L x y).b=atoms L x y 1 := by
  simp only [Law.b,Law.freq,Law.ofPair,mapped,atoms]

theorem positive_part (L : List (α → Int)) (x y : α) :
    collect L x y empty (dist x y)=mean L y-mean L x+(Law.ofPair L x y).neg 0 := by
  simp only [collect,mean,Law.neg,Law.ofPair,mapped]
  rw [←minus,←plus]
  apply equal
  intro f _
  have d : Ideals.Sub empty (past x f) := fun _ c => False.elim c
  simp only [selected,d,and_true,dist,One.V,pos]
  split <;> omega

theorem offset_eq (R : α → α → Prop) (L : List (α → Int)) (x y : α) :
    offset R L x y = mean L x - mean L y + One.W R L y := by
  unfold offset mean One.W
  rw [←minus,←plus]
  apply equal
  intro f _;unfold gap Rank.wait;omega

theorem no_missing (L : List (α → Int)) (s : Ideals.Sub (preds R y) (preds R x))
    (v : ∀ f ∈ L, Listing R (↑K) f) : unfinished R L x y=0 := by
  apply Eq.trans _ (Finite.zero L)
  apply equal
  intro f h
  exact if_neg (Classical.not_not.mpr (show Ideals.Sub (preds R y) (past x f) from
    fun _ e => (v f h).respects (s _ e)))

theorem complete (l : Listing R (↑K) f) (e : f y<f x) :
    Ideals.Sub (preds R y) (past x f) := fun _ t => Int.lt_trans (l.respects t) e

theorem with_adj (l : Listing R (↑K) f) (n : ¬R x y) (e : f y=f x+1) :
    selected x y (preds R y) f := by
  refine ⟨by omega,?_⟩
  intro i r
  have t := l.respects r
  have a : f i≠f x := fun b => n ((l.unique b) ▸ (show R i y from r))
  change f i<f x;omega

theorem missing_gap (l : Listing R (↑K) f) (n : ¬R x y)
    (t : ¬Ideals.Sub (preds R y) (past x f)) : gap R x y f ≤ -1 := by
  apply Int.le_of_not_gt
  intro u
  apply t
  intro i r
  have z := (lower_full l y).bounds i r
  have a : f i≠f x := fun b => n ((l.unique b) ▸ (show R i y from r))
  change f i<f x
  unfold gap at u;omega

variable (w : World R A K L)
include w

theorem initial_count (x y : α) :
    collect L y x (preds R y) (fun _ => 1)=(Law.ofPair L x y).P := by
  rw [←order_count]
  apply equal
  intro f h
  have u := at_pivot ((w.lists.exactList _).mp h) y
  by_cases a : f y<f x <;> simp [selected,u,a]

theorem adj (n : ¬ R x y) :
    collect L x y (preds R y) (next x y)=(Law.ofPair L x y).b := by
  rw [b_count,←next_count]
  apply equal
  intro f h
  by_cases e : f y=f x+1
  · simp [next,e,with_adj ((w.lists.exactList _).mp h) n e]
  simp [next,e]

theorem adj_back (ne : x≠y) (xy : ¬R x y) (yx : ¬R y x) :
    collect L y x (preds R y) (next y x)=(Law.ofPair L x y).b := by
  rw [b_count,symmetry w.lists ne xy yx]
  unfold collect atoms
  apply equal; intro f h
  have u := at_pivot ((w.lists.exactList _).mp h) y
  simp only [selected,u,and_true,next,One.atom,One.V]
  (repeat' first | split) <;> omega

theorem forward_count (ne : x≠y) : ahead L x y=↑L.length-(Law.ofPair L x y).P := by
  rw [←order_count]
  have q : (↑L.length:Int)=tally L (fun _ => 1) := by rw [const,Int.mul_one]
  rw [q,countIf,←minus]
  apply equal;intro f h
  have n : f x≠f y := fun a => ne (((w.lists.exactList _).mp h).unique a)
  have u : Ideals.Sub empty (past x f) := fun _ c => False.elim c
  simp only [selected,u,and_true]
  split <;> split <;> omega

theorem account (ne : x≠y) :
    success R L x y=↑L.length-(Law.ofPair L x y).P-unfinished R L x y := by
  rw [←forward_count w ne,unfinished,countIf,ahead,collect,←minus]
  apply equal;intro f h
  have l := (w.lists.exactList _).mp h
  have n : f x≠f y := fun a => ne (l.unique a)
  have u : Ideals.Sub empty (past x f) := fun _ c => False.elim c
  by_cases z : Ideals.Sub (preds R y) (past x f)
  · simp [selected,u,z]
  have t : ¬ f y<f x := fun a => z (complete l a)
  simp [selected,u,z,show f x<f y by omega]

#print axioms Insertion.Cuts.account
end
end Insertion.Cuts
