import NOTT.IdealGlue
import NOTT.IdealEnum
set_option backward.isDefEq.respectTransparency false

/- Finiteness of arbitrary subsets, and the size of a cut before
   any given rank. All cardinals use the same ambient roster. -/
namespace Insertion.Ordinal
open Rank Finite Ideals Classical
noncomputable section
set_option autoImplicit false
set_option maxRecDepth 30000
set_option maxHeartbeats 10000000
variable {α : Type} {R : α → α → Prop} {A : List α} {D H U : α → Prop} {a b : α}
variable {K : Nat} {L : List (α → Int)}

def complement (D : α → Prop) := fun x => ¬D x

theorem card_compl (A : List α) (D : α → Prop) :
    card A D + card A (complement D) = A.length := by
  have e : (↑(card A D) : Int) + ↑(card A (complement D)) = ↑A.length := by
    rw [card_eq,card_eq,←plus]
    apply Eq.trans _ (show tally A (fun _ => 1)=↑A.length by rw [const,Int.mul_one])
    apply equal
    intro i _
    by_cases z : D i <;> simp [complement,z]
  omega

theorem size_le (A : List α) (D : α → Prop) : card A D ≤ A.length := by
  have := card_compl A D; omega

theorem positive_size (w : Roster A) (h : D a) : 0 < card A D := by
  have := card_drop w h
  omega

theorem subset_roster (w : Roster A) (D : α → Prop) :
    ∃ B : List (Subtype D), Roster B ∧ B.length=card A D := by
  let J := A.filter (fun i => decide (D i))
  have mem : ∀ i, i ∈ J ↔ D i := by intro i;simp [J,w.covers i]
  let lift : {x // x ∈ J} → Subtype D := fun x => ⟨x.val,(mem _).mp x.property⟩
  let B := J.attach.map lift
  have map : B.map Subtype.val=J := by
    simp only [B,List.map_map,Function.comp_def,lift]
    simp
  have nd : J.Nodup := List.Pairwise.filter _ w.unique
  have u : B.Nodup := by
    rw [←map] at nd
    exact List.Pairwise.imp (fun p e => p (congrArg Subtype.val e)) (List.pairwise_map.mp nd)
  have h : ∀ x : Subtype D, x ∈ B := by
    intro x
    have m := (mem _).mpr x.property
    rw [←map] at m
    obtain ⟨y,k,e⟩ := List.mem_map.mp m
    rwa [←Subtype.ext e]
  refine ⟨B,⟨u,h⟩,?_⟩
  have z : (↑(card A D):Int) = ↑J.length := by
    rw [card_eq]
    have d : ∀ i, tally J (fun j => if j=i then 1 else 0) = if D i then 1 else 0 := by
      intro i;simp only [pick nd,mem]
    simp only [←d]
    rw [swap A J (fun i j => if j=i then 1 else 0)]
    have v : ∀ j, tally A (fun i => if j=i then 1 else 0)=1 := by
      intro j;simp only [eq_comm (a:=j),pick w.unique,if_pos (w.covers _)]
    simp only [v,const,Int.mul_one]
  have eq := congrArg List.length map
  rw [List.length_map] at eq
  omega

theorem all_below (w : Roster A) {f : α → Int} (d : Listing R (↑A.length) f)
    {j : Int} (l : 0 ≤ j) (q : j ≤ ↑A.length) :
    (↑(card A (fun i => f i < j)):Int)=j := by
  by_cases h : j=0
  · have u : ∀ i, ¬ f i<j := fun i => by have := d.bound i;omega
    rw [card_eq]
    simp only [u,if_false,zero];omega
  let t := (j-1).toNat
  have e : (↑t:Int) = j-1 := by unfold t;omega
  have k : (fun i => f i < j)=Prefix.cut f t := by
    funext i;apply propext;unfold Prefix.cut;omega
  rw [k,cut_card w d (show t<A.length by omega)]
  omega

def Front (R : α → α → Prop) (D : α → Prop) :=
  ∀ x y, D x → ¬D y → R x y

theorem front_below (o : Strict R) (d : Front R D) : Below R D := by
  intro x y h v
  exact Classical.byContradiction (fun n => o.irrefl x (o.trans v (d y x h n)))

theorem front_rank (w : Roster A) {f : α → Int} (d : Listing R (↑A.length) f)
    (h : Front R D) (i : α) : D i ↔ f i < ↑(card A D) := by
  have b := d.bound i
  constructor
  · intro v
    have e : (↑(card A (fun x => f x < f i+1)):Int) ≤ ↑(card A D) := by
      rw [card_eq,card_eq]
      apply Finite.mono
      intro j _
      by_cases n : D j
      · rw [if_pos n];split <;> omega
      have a := d.respects (h i j v n)
      rw [if_neg n,if_neg (by omega : ¬ f j < f i + 1)];omega
    rw [all_below w d (by omega) (by omega)] at e
    omega
  intro t
  apply Classical.byContradiction
  intro n
  have e : (↑(card A D):Int) ≤ ↑(card A (fun x => f x < f i)) := by
    rw [card_eq,card_eq]
    apply Finite.mono
    intro j _
    by_cases v : D j
    · rw [if_pos v,if_pos (d.respects (h j i v n))];omega
    rw [if_neg v];split <;> omega
  rw [all_below w d b.1 (by omega)] at e
  omega

#print axioms Insertion.Ordinal.subset_roster
#print axioms Insertion.Ordinal.front_rank
end
end Insertion.Ordinal
