import NOTT.CutTimes
import NOTT.ProductCount
set_option backward.isDefEq.respectTransparency false

/- A cut fixes the rank of the pivot. Choosing a page of the lower ideal
   and a reversed page of the upper ideal is bijective with its fibre. -/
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

open Ranked (turn dual)
variable {p q u v f : α → Int}

def past (x : α) (f : α → Int) := fun i => f i < f x

def glue (A : List α) (K : Nat) (x : α) (U : α → Prop) (p q : α → Int) :=
  fun i => if U i then p i else if i=x then ↑(card A U) else ↑K-1-q i

theorem size_after (w : Roster A) (s : A.length=K) (h : ¬U x) :
    (↑(card A U):Int)+1+↑(card A (after x U))=↑K := by
  have c := rest_card (H:=U) s
  have d := card_drop w (a:=x) (U:=rest U) h
  unfold after
  omega

theorem past_size (w : Roster A) (s : A.length=K) (l : Listing R (↑K) f)
    (e : past x f=U) : (↑(card A U):Int)=f x := by
  subst U K
  have v := l.bound x
  exact Ordinal.all_below w l v.1 (Int.le_of_lt v.2)

theorem after_iff (l : Listing R (↑K) f) (e : past x f=U) (a : α) :
    after x U a ↔ f x < f a := by
  subst U;unfold after drop rest past
  constructor
  · intro t
    have n : f a≠f x := fun z => t.2 (l.unique z)
    omega
  exact fun q => ⟨by omega,fun h => by subst a;omega⟩

theorem cut_pages (w : Roster A) (s : A.length=K) (l : Listing R (↑K) f)
    (e : past x f=U) :
    Word R A U (snip U f) ∧
    Word (rev R) A (after x U) (snip (after x U) (turn K f)) ∧
    glue A K x U (snip U f) (snip (after x U) (turn K f))=f := by
  have z := past_size w s l e
  have k : ¬ U x := by rw [←e];exact Int.lt_irrefl _
  have r := size_after w s k
  refine ⟨restriction s l (by intro i;rw [z,←e];rfl),
    restriction s (Ranked.listing l) (by intro i;rw [after_iff l e,Ranked.turn];omega),?_⟩
  funext i
  rw [glue]
  by_cases t : U i
  · rw [if_pos t,snip,if_pos t]
  rw [if_neg t]
  by_cases a : i=x
  · subst i;rw [if_pos rfl,z]
  rw [if_neg a,snip,if_pos (show after x U i from ⟨t,a⟩),Ranked.turn]
  omega

theorem recover (_k : ¬U x) (a : Word R A U p) (b : Word (rev R) A (after x U) q) :
    snip U (glue A K x U p q)=p ∧ snip (after x U) (turn K (glue A K x U p q))=q := by
  constructor
  · funext i
    by_cases h : U i
    · rw [snip,if_pos h,glue,if_pos h]
    rw [snip,if_neg h,a.off _ h]
  funext i
  by_cases h : after x U i
  · rw [snip,if_pos h,Ranked.turn,glue,if_neg h.1,if_neg h.2];omega
  rw [snip,if_neg h,b.off _ h]

theorem combine_pages (w : Roster A) (s : A.length=K) (c : Cut R x y D U)
    (a : Word R A U p) (b : Word (rev R) A (after x U) q) :
    Listing R (↑K) (glue A K x U p q) ∧ past x (glue A K x U p q)=U := by
  have d : Below R (put x U) := by
    rintro i j (t|rfl) r
    · exact Or.inl (c.ideal i j t r)
    exact Or.inl (c.ready i r)
  have t : Peak R (put x U) x := by
    refine ⟨Or.inr rfl,?_⟩
    intro i e r
    rcases e with e|rfl
    · exact c.pivot (c.ideal _ _ e r)
    exact c.pivot (c.ready _ r)
  have m := put_drop c.pivot
  have z := card_drop w t.1
  rw [m] at z
  have a' : Word R A (drop (put x U) x) p := by rwa [m]
  have b' : Word (rev R) A (rest (put x U)) q := by
    have e : rest (put x U)=after x U := by funext i;apply propext;exact not_or
    rwa [e]
  have l := (joined s d (extend_one w t a') b').1
  have id : Ideals.join K (put x U) (Ideals.put A (put x U) x p) q=glue A K x U p q := by
    funext i
    by_cases f : i=x
    · subst i;simp [Ideals.join,put,Ideals.put,glue,c.pivot];omega
    simp [Ideals.join,put,Ideals.put,glue,f]
  rw [id] at l
  refine ⟨l,?_⟩
  funext i;apply propext
  have eq : glue A K x U p q x=↑(card A U) := by rw [glue,if_neg c.pivot,if_pos rfl]
  rw [past,eq]
  by_cases h : U i
  · rw [glue,if_pos h]
    exact iff_of_true (a.inRange _ h).2 h
  by_cases e : i=x
  · subst i;rw [eq];simp [h]
  rw [glue,if_neg h,if_neg e]
  have r := size_after w s c.pivot
  have := b.inRange i ⟨h,e⟩
  exact iff_of_false (by omega) h

#print axioms Insertion.Cuts.combine_pages
#print axioms Insertion.Cuts.cut_pages
end
end Insertion.Cuts
