import NOTT.WidthThree
set_option backward.isDefEq.respectTransparency false
/- Restate the only mathematical input on finite orders, using counts
   of positive distances in the extension list. -/
namespace Insertion.Thirds
open Rank Finite Ideals Classical Ordinal
noncomputable section
set_option autoImplicit false
set_option maxRecDepth 30000
set_option maxHeartbeats 10000000
variable {α : Type} {R : α → α → Prop} {A : List α} {D : α → Prop}
variable {L : List (α → Int)} {a b c x y : α}

open Rows.Graph

def distance (L : List (α → Int)) (x y : α) (k : Int) :=
  (L.filter (fun f => decide (f y - f x = k))).length

def LogConcavity : Prop :=
  ∀ {β : Type} {S : β → β → Prop} {B : List β} {E : List (β → Int)},
    Strict S → Roster B → Enumerates S (↑B.length) E → E≠[] →
      ∀ i j, i≠j → ∀ k : Int, 1≤k →
        distance E i j k * distance E i j (k+2) ≤
          distance E i j (k+1) * distance E i j (k+1)

theorem frequency (L : List (α → Int)) (x y : α) (k : Int) :
    (Law.ofPair L x y).freq k = ↑(distance L x y k) := by
  simp only [Law.ofPair,Law.freq,mapped,One.V,One.atom,distance]
  induction L with
  | nil => rfl
  | cons f L ih =>
    rw [cons,List.filter_cons,ih]
    by_cases e : f y-f x=k <;> simp [e] <;> omega

theorem roster_length {N : Int} {f : α → Int} (ls : Listing R N f) (x : α) :
    ∃ A : List α, Roster A ∧ ↑A.length=N := by
  let atN := fun k : Nat => if h : ∃ i, f i=k then choose h else x
  have inv : ∀ k∈List.range N.toNat, f (atN k)=↑k := by
    intro k m
    have := List.mem_range.mp m
    have z := ls.full (↑k) (by omega) (by omega)
    unfold atN
    rw [dif_pos z]
    exact choose_spec z
  refine ⟨(List.range N.toNat).map atN,⟨?_,?_⟩,?_⟩
  · apply List.pairwise_map.mpr
    apply List.Pairwise.imp_of_mem _ List.nodup_range
    intro i j p q h e
    have z := congrArg f e
    rw [inv i p,inv j q] at z
    omega
  · intro i
    have h := ls.bound i
    have m := List.mem_range.mpr (show (f i).toNat<N.toNat by omega)
    exact List.mem_map.mpr ⟨_,m,ls.unique ((inv _ m).trans (by omega))⟩
  simp only [List.length_map,List.length_range]
  have := ls.size
  omega

theorem input (ks : LogConcavity) : KahnSaks := by
  intro β S N E o l i j d k a
  rw [frequency,frequency,frequency]
  by_cases n : E=[]
  · subst E
    simp [distance]
  obtain ⟨f,t⟩ := List.exists_mem_of_ne_nil E n
  obtain ⟨B,w,b⟩ := roster_length ((l.exactList f).mp t) i
  rw [←b] at l
  exact_mod_cast ks o w l n i j d k a

theorem classification (ks : LogConcavity) {xs : List Evidence} (ok : check xs=true)
    (o : Strict R) (w : Roster A) (l : Enumerates R (↑A.length) L) :
    ¬Tight R ↔ ∃ x y, Apart R x y ∧
      3337*L.length < 10000*number L x y ∧ 3337*L.length < 10000*number L y x :=
  nott_gap (input ks) ok o w l

theorem conjecture (ks : LogConcavity) {xs : List Evidence} (ok : check xs=true)
    (o : Strict R) (w : Roster A) (l : Enumerates R (↑A.length) L)
    (nonchain : ∃ x y, Apart R x y) :
    ∃ x y, Apart R x y ∧ L.length ≤ 3 * number L x y ∧ 3 * number L x y ≤ 2 * L.length :=
  one_third_two_thirds (input ks) ok o w l nonchain

#print Insertion.Thirds.LogConcavity
#print Insertion.Thirds.distance
#print Insertion.Thirds.number
#print Insertion.Thirds.Apart
#print Insertion.Rank.Strict
#print Insertion.Rank.Roster
#print Insertion.Rank.Enumerates
#print Insertion.Rank.Listing
#print Insertion.Ordinal.Tight
#print Insertion.Ordinal.IsBlock
#print Insertion.Ordinal.Front
#print Insertion.Rows.Graph.check
#check Insertion.Thirds.classification
#check Insertion.Thirds.conjecture
#print axioms Insertion.Thirds.input
#print axioms Insertion.Thirds.classification
#print axioms Insertion.Thirds.conjecture
end
end Insertion.Thirds
