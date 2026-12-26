import NOTT.IdealGlue

namespace Insertion.Ideals
open Rank Finite Classical
set_option autoImplicit false
set_option maxHeartbeats 8000000
set_option maxRecDepth 30000
variable {α : Type} {R : α → α → Prop} {A : List α}
variable {U V H : α → Prop} {a b t : α}

variable {K : Nat} {L : List (α → Int)}

open Prefix
variable {f g : α → Int} {i : Nat}

namespace World
variable (w : World R A K L)
include w

theorem fiber_eq (h : f ∈ L) (t : i<K) :
    let B := (pages R A L (Prefix.cut f i)).map (splice f i)
    B.Nodup ∧ (∀ g, g ∈ B ↔ g ∈ L ∧ suffix i g=suffix i f) := by
  have d := (w.lists.exactList _).mp h
  have b := w.book (below_cut d i)
  constructor
  · apply List.pairwise_map.mpr
    apply List.Pairwise.imp_of_mem _ b.unique
    intro u v hu hv n e
    apply n;funext x
    by_cases k : f x ≤ ↑i
    · have a := congrFun e x
      rwa [splice,splice,if_pos k,if_pos k] at a
    · rw [((b.lists u).mp hu).off x k,((b.lists v).mp hv).off x k]
  · intro g
    rw [List.mem_map,w.lists.exactList]
    constructor
    · rintro ⟨u,q,rfl⟩
      exact glued w.roster d t ((b.lists _).mp q)
    · rintro ⟨l,q⟩
      have e := cut_eq q
      have a := as_word w.roster l t
      rw [e] at a
      refine ⟨_,(b.lists _).mpr a,?_⟩
      funext x
      by_cases u : f x ≤ ↑i
      · rw [splice,if_pos u,snip,if_pos (show Prefix.cut f i x from u)]
      rw [splice,if_neg u]
      have r := congrFun q x
      unfold suffix at r
      omega

theorem uniform : Uniform L K (m L) (prob R A L) := by
  intro f hf i hi a
  have d := (w.lists.exactList _).mp hf
  have e := below_cut d i
  obtain ⟨p,q⟩ := w.fiber_eq hf hi
  refine ⟨_,p,q,?_⟩
  rw [List.length_map,mapped]
  have v : tally (pages R A L (Prefix.cut f i)) (fun g => Prefix.last a (splice f i g) i)
      = part (number R A L) R (Prefix.cut f i) a := by
    rw [←w.count_last e a]
    exact equal (fun g _ => last_splice w.roster d hi g a)
  rw [v]
  exact w.law e _

#print axioms Insertion.Ideals.World.uniform
end World
end Insertion.Ideals
