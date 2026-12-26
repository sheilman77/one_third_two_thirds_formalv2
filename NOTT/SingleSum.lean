import NOTT.Remove
import NOTT.FiniteMean

namespace Insertion.Rank.One
open Finite
set_option autoImplicit false
set_option maxHeartbeats 6000000
set_option maxRecDepth 20000

variable {α : Type} {R : α → α → Prop} {N : Int} {x : α}
variable {e : Rest x → Int} {f : α → Int}
variable {L : List (α → Int)} {E : List (Rest x → Int)}

abbrev Slots (R : α → α → Prop) (N : Int) {x : α} (e : Rest x → Int) :=
  Window R Subtype.val N e x

def count (X : Slots R N e) := (X.hi-X.lo).toNat

theorem count_val (X : Slots R N e) : (↑(count X) : Int) = X.hi-X.lo := by
  have h := X.width
  unfold count
  omega

theorem count_pos (X : Slots R N e) : 0 < count X := by
  have h := X.width
  have t := count_val X
  omega

theorem allowed {i : Nat} {X : Slots R N e} (h : i < count X) : X.allows (X.lo+↑i) := by
  have v := count_val X
  unfold Window.allows
  omega

noncomputable def fiber (X : Slots R N e) :=
  (List.range (count X)).map (fun i : Nat => insert x e (X.lo+↑i))

theorem fiber_nodup (X : Slots R N e) : (fiber X).Nodup := by
  apply List.pairwise_map.mpr
  apply List.Pairwise.imp _ (List.nodup_range (n:=count X))
  intro i j h eq
  have t := congrFun eq x
  change insert x e (X.lo+↑i) x = insert x e (X.lo+↑j) x at t
  rw [at_x,at_x] at t
  exact h (by omega)

theorem member (ord : Strict R) (g : Listing (induced R x) N e) (X : Slots R N e) :
    f ∈ fiber X ↔ Listing R (N+1) f ∧ remove x f = e := by
  rw [fiber,List.mem_map]
  constructor
  · rintro ⟨i,h,rfl⟩
    exact ⟨insert_listing ord g X (allowed (List.mem_range.mp h)),remove_insert _ _ _⟩
  · rintro ⟨h,rfl⟩
    have q := allowed_remove x h X
    have v := count_val X
    unfold Window.allows at q
    refine ⟨(f x-X.lo).toNat,List.mem_range.mpr (by omega),?_⟩
    rw [show X.lo+(↑(f x-X.lo).toNat:Int) = f x by omega]
    exact funext (insert_remove x h)

theorem erased (ord : Strict R) (ls : Enumerates R (N+1) L) (x : α) :
    ∃ E : List (Rest x → Int), Enumerates (induced R x) N E := by
  obtain ⟨E,d,u⟩ := dedup (L.map (remove x))
  refine ⟨E,d,?_⟩
  intro e
  rw [u,List.mem_map]
  constructor
  · rintro ⟨f,t,rfl⟩
    exact remove_listing _ ((ls.exactList _).mp t)
  · intro g
    let X : Slots R N e := window ord (ι:=Subtype.val) g x
    exact ⟨insert x e X.lo,(ls.exactList _).mpr
      (insert_listing ord g X ⟨Int.le_refl _,X.width⟩),remove_insert _ _ _⟩

theorem identity (ord : Strict R) (ls : Enumerates R (N+1) L)
    (g : Listing (induced R x) N e) (X : Slots R N e)
    (cost : (α → Int) → Int) :
    part L (remove x) cost e = tally (fiber X) cost := by
  apply slice _ _ _ ls.unique (fiber_nodup X)
  intro f
  rw [member ord g X,ls.exactList]

theorem evaluate (X : Slots R N e) (cost : (α → Int) → Int) (g : Int → Int)
    (at_slot : ∀ a : Int, X.allows a → cost (insert x e a) = g (a-X.lo)) :
    tally (fiber X) cost = sum g (count X) := by
  rw [fiber,mapped,← range_sum]
  apply equal
  intro i hi
  rw [at_slot _ (allowed (List.mem_range.mp hi)),show X.lo+↑i-X.lo=↑i by omega]

theorem assemble (ord : Strict R) (ls : Enumerates R (N+1) L)
    (ds : Enumerates (induced R x) N E)
    (cost : (α → Int) → Int) (F : (Rest x → Int) → Int)
    (at_erase : ∀ e, Listing (induced R x) N e → ∀ X : Slots R N e,
        tally (fiber X) cost = F e) :
    tally L cost = tally E F := by
  rw [partition L ds.unique (remove x)
    (fun f hf => (ds.exactList _).mpr (remove_listing x ((ls.exactList _).mp hf)))]
  apply equal
  intro e h
  have g := (ds.exactList _).mp h
  let X : Slots R N e := window ord (ι:=Subtype.val) g x
  rw [identity ord ls g X,at_erase e g X]

theorem universal (ord : Strict R) (ls : Enumerates R (N+1) L)
    (x : α) (cost : (α → Int) → Int)
    (cond : ∀ (e : Rest x → Int) (X : Slots R N e), 0 ≤ tally (fiber X) cost) :
    0 ≤ tally L cost := by
  apply group ls.unique (remove x)
  intro f h
  have g := remove_listing x ((ls.exactList _).mp h)
  let X : Slots R N (remove x f) := window ord (ι:=Subtype.val) g x
  refine ⟨fiber X,fiber_nodup X,?_,cond _ X⟩
  intro i
  rw [member ord g X,ls.exactList]

#print axioms Insertion.Rank.One.assemble
#print axioms Insertion.Rank.One.universal
end Insertion.Rank.One
