import NOTT.Hybrid
import NOTT.TightCounts
set_option backward.isDefEq.respectTransparency false

/- The final statements use only cardinalities of filters of the actual
   (duplicate-free, exhaustive) list of linear extensions. -/
namespace Insertion.Thirds
open Rank Finite Ideals Classical Ordinal
noncomputable section
set_option autoImplicit false
set_option maxRecDepth 30000
set_option maxHeartbeats 10000000
variable {α : Type} {R : α → α → Prop} {A : List α} {D : α → Prop}
variable {L : List (α → Int)} {a b c x y : α}

open Rows.Graph

def number (L : List (α → Int)) (x y : α) :=
  (L.filter (fun f => decide (f x<f y))).length

theorem add (l : Enumerates R (↑A.length) L) (d : x≠y) :
    before L x y + before L y x = ↑L.length := by
  rw [before,before,←plus]
  suffices tally L (fun f => (if f x<f y then 1 else 0) +
      (if f y<f x then 1 else 0))=tally L (fun _ => 1) by
    rw [this,const,Int.mul_one]
  apply equal
  intro f m
  have n : f x ≠ f y := fun e => d (((l.exactList f).mp m).unique e)
  split <;> split <;> omega

theorem cannot (l : Enumerates R (↑A.length) L) (h : R x y) :
    before L y x=0 := by
  unfold before
  refine Eq.trans ?_ (zero L)
  apply equal
  intro f m
  have := ((l.exactList f).mp m).respects h
  exact if_neg (show ¬ f y < f x by omega)

theorem nott_gap (ks : KahnSaks) {xs : List Evidence} (ok : check xs=true)
    (o : Strict R) (w : Roster A) (l : Enumerates R (↑A.length) L) :
    ¬Tight R ↔ ∃ x y, Apart R x y ∧
      3337*L.length < 10000*number L x y ∧ 3337*L.length < 10000*number L y x := by
  constructor
  · intro n
    obtain ⟨i,j,d,u,v⟩ := gap ks ok o w l n
    rw [tail_eq] at u v
    have a : ¬R i j := by intro h;rw [cannot l h] at u;omega
    have b : ¬R j i := by intro h;rw [cannot l h] at v;omega
    refine ⟨i,j,⟨d,a,b⟩,?_⟩
    rw [count_eq] at u v
    unfold number
    omega
  rintro ⟨i,j,p,q,r⟩ t
  have h := tight_exact t o w l i j p
  rw [count_eq,count_eq] at h
  unfold Exact at h
  unfold number at q r
  omega

theorem one_third_two_thirds (ks : KahnSaks) {xs : List Evidence} (ok : check xs=true)
    (o : Strict R) (w : Roster A) (l : Enumerates R (↑A.length) L)
    (nonchain : ∃ x y, Apart R x y) :
    ∃ x y, Apart R x y ∧ L.length ≤ 3 * number L x y ∧ 3 * number L x y ≤ 2 * L.length := by
  by_cases t : Tight R
  · obtain ⟨x,y,d⟩ := nonchain
    have h := tight_exact t o w l x y d
    rw [count_eq,count_eq] at h
    unfold Exact at h
    refine ⟨x,y,d,?_⟩
    unfold number
    omega
  obtain ⟨x,y,d,u,v⟩ := (nott_gap ks ok o w l).mp t
  have h := add l d.1
  rw [count_eq,count_eq] at h
  refine ⟨x,y,d,?_⟩
  unfold number at *
  omega

#check Insertion.Thirds.nott_gap
#check Insertion.Thirds.one_third_two_thirds
#print axioms Insertion.Thirds.nott_gap
#print axioms Insertion.Thirds.one_third_two_thirds
end
end Insertion.Thirds
