import NOTT.PrefixHit

/- Identify the actual random ideal before the first exterior entry.
   The event includes all named entries when no exterior exists. -/
namespace Insertion.Ideals
open Rank Finite Classical
set_option autoImplicit false
set_option maxHeartbeats 8000000
set_option maxRecDepth 30000
variable {α : Type} {R : α → α → Prop} {A : List α}
variable {U V H : α → Prop} {a b t : α}

variable {K : Nat} {L : List (α → Int)}

open Ranked
variable {g : Nat → α} {i : Nat} {D : α → Prop}

variable {f : α → Int}

def initialRun (D : α → Prop) (f : α → Int) (x : α) :=
  D x ∧ ∀ y, ¬D y → f x < f y

theorem earlier {x y : α} (p : initialRun D f x) (v : f y ≤ f x) :
    initialRun D f y := by
  constructor
  · by_cases h : D y
    · exact h
    have := p.2 _ h;omega
  · intro z t;have := p.2 _ t;omega

theorem run_ideal (d : Listing R (↑K) f) (D : α → Prop) : Below R (initialRun D f) :=
  fun _ _ p r => earlier p (Int.le_of_lt (d.respects r))

theorem run_position (w : Roster A) (d : Listing R (↑K) f) (D : α → Prop) (x : α) :
    initialRun D f x ↔ f x < ↑(card A (initialRun D f)) := by
  let i := (f x).toNat
  have c := d.bound x
  have e : (↑i:Int)=f x := by unfold i;omega
  have h : i<K := by omega
  have b := cut_card w d h
  constructor
  · intro p
    have s : Sub (Prefix.cut f i) (initialRun D f) :=
      fun y q => earlier p (by unfold Prefix.cut at q;omega)
    have := card_mono s A;omega
  · intro v
    by_cases p : initialRun D f x
    · exact p
    have s : Sub (initialRun D f) (drop (Prefix.cut f i) x) := by
      intro y q
      have m : ¬f x ≤ f y := fun r => p (earlier q r)
      exact ⟨by unfold Prefix.cut;omega,by intro t;subst y;omega⟩
    have k := card_drop w (show Prefix.cut f i x by unfold Prefix.cut;omega)
    have := card_mono s A;omega

theorem run_iff (w : Roster A) (s : Sub H D) (d : Listing R (↑K) f) :
    World.run A D H f ↔ H=initialRun D f := by
  constructor
  · rintro ⟨q,u⟩
    funext x;apply propext
    constructor
    · intro t
      refine ⟨s x t,?_⟩
      intro y h
      have b := (q x).mp t
      have r : ¬ f y < ↑(card A H) := fun a => h (s _ ((q y).mpr a))
      omega
    · intro v
      apply (q x).mpr
      apply Int.lt_of_not_ge
      intro r
      have z := d.bound x
      obtain ⟨y,t⟩ := d.full (↑(card A H)) (by omega) (by omega)
      have b : ¬D y := fun a => u ⟨y,a,t⟩
      have := v.2 y b;omega
  · intro k
    subst H
    have q := run_position w d D
    refine ⟨q,?_⟩
    rintro ⟨x,v,t⟩
    have b : initialRun D f x := by
      refine ⟨v,?_⟩
      intro y h
      have z : ¬f y<↑(card A (initialRun D f)) := fun r => h (((q _).mpr r).1)
      have l : f x ≠ f y := fun r => h ((d.unique r) ▸ v)
      omega
    have := (q _).mp b;omega

namespace World
variable (w : World R A K L)
include w

theorem event (d : Below R H) (s : Sub H D) :
    tally L (fun f => if H=initialRun D f then 1 else 0) =
      number R A L H*exterior R A K L D (rest H) := by
  rw [←w.run_count d D]
  apply equal;intro f hf
  simp only [run_iff w.roster s ((w.lists.exactList _).mp hf)]

#print axioms Insertion.Ideals.World.event
end World
end Insertion.Ideals
