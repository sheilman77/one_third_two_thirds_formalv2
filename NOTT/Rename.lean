import NOTT.Balance
import NOTT.Concavity

/- Change of labels. The images of two chosen distinct points may
   be named x and y without changing extension counts or any costs. -/
namespace Insertion.Rank
open One Finite Classical
set_option autoImplicit false
set_option maxHeartbeats 6000000
set_option maxRecDepth 18000

structure Rename (α β : Type) where
  toOld : β → α
  toNew : α → β
  left : ∀ t, toOld (toNew t)=t
  right : ∀ t, toNew (toOld t)=t

namespace Rename
variable {α β : Type} {R : α → α → Prop} {S : β → β → Prop}
variable {N : Int} {L : List (α → Int)} {f : α → Int} {g : β → Int}
variable (e : Rename α β)

def fold (f : α → Int) (i : β) := f (e.toOld i)
def back (g : β → Int) (i : α) := g (e.toNew i)
def ren (R : α → α → Prop) (i j : β) := R (e.toOld i) (e.toOld j)
def lifts (L : List (α → Int)) := L.map e.fold

theorem fst (f : α → Int) : e.back (e.fold f) = f := by funext i;simp [back,fold,e.left]
theorem snd (g : β → Int) : e.fold (e.back g) = g := by funext i;simp [back,fold,e.right]

theorem inj {i j : β} (h : e.toOld i=e.toOld j) : i=j := by
  rw [← e.right i,← e.right j,h]

theorem strict (ord : Strict R) : Strict (e.ren R) :=
  ⟨fun i => ord.irrefl (e.toOld i),fun h k => ord.trans h k⟩

theorem list (h : Listing R N f) : Listing (e.ren R) N (e.fold f) := by
  refine ⟨h.size,fun i => h.bound _,fun p => e.inj (h.unique p),?_,fun p => h.respects p⟩
  intro k lo hi
  obtain ⟨i,hi⟩ := h.full k lo hi
  exact ⟨e.toNew i,by rw [fold,e.left,hi]⟩

theorem inverse (h : Listing (e.ren R) N g) : Listing R N (e.back g) := by
  refine ⟨h.size,fun i => h.bound _,?_,?_,?_⟩
  · intro i j p
    have u : e.toNew i=e.toNew j := h.unique p
    rw [←e.left i,←e.left j,u]
  · intro k lo hi
    obtain ⟨i,hi⟩ := h.full k lo hi
    exact ⟨e.toOld i,by rw [back,e.right,hi]⟩
  · intro i j p
    exact h.respects (i:=e.toNew i) (j:=e.toNew j) (by rw [ren,e.left,e.left];exact p)

theorem all (h : Enumerates R N L) : Enumerates (e.ren R) N (e.lifts L) := by
  constructor
  · apply List.pairwise_map.mpr
    apply List.Pairwise.imp _ h.unique
    intro i j ne q
    exact ne (by rw [←e.fst i,←e.fst j,q])
  · intro g
    rw [lifts,List.mem_map]
    constructor
    · rintro ⟨f,p,rfl⟩;exact e.list ((h.exactList _).mp p)
    · exact fun u => ⟨_,(h.exactList _).mpr (e.inverse u),e.snd _⟩

theorem distances (L : List (α → Int)) (x y : β) :
    Law.ofPair (e.lifts L) x y = Law.ofPair L (e.toOld x) (e.toOld y) := by
  simp only [Law.ofPair,lifts,List.map_map,Function.comp_def,fold,V]
  rfl

theorem times (ord : Strict R) (ls : Listing R N f) (i : β) :
    wait (e.ren R) (e.fold f) i = wait R f (e.toOld i) ∧
    first (e.ren R) N (e.fold f) i = first R N f (e.toOld i) := by
  let X := window ord (ι:=id) ls (e.toOld i)
  have u : Lower (e.ren R) id (e.fold f) i X.lo := by
    refine ⟨X.lower.floor,fun j p => X.lower.bounds (e.toOld j) p,?_⟩
    rcases X.lower.hit with a|⟨j,p,t⟩
    · exact Or.inl a
    · exact Or.inr ⟨e.toNew j,by simp only [id_eq,ren,e.left];exact p,
          by rw [fold,e.left];exact t⟩
  have v : Upper (e.ren R) id N (e.fold f) i X.hi := by
    refine ⟨X.upper.ceiling,fun j p => X.upper.bounds (e.toOld j) p,?_⟩
    rcases X.upper.hit with a|⟨j,p,t⟩
    · exact Or.inl a
    · exact Or.inr ⟨e.toNew j,by simp only [id_eq,ren,e.left];exact p,
          by rw [fold,e.left];exact t⟩
  unfold wait first
  rw [u.eq,v.eq,X.lower.eq,X.upper.eq]
  exact ⟨rfl,rfl⟩

theorem observables (ord : Strict R) (ls : Enumerates R N L) (i : β) (p : Int → Int) :
    tally (e.lifts L) (fun g => p (wait (e.ren R) g i)) =
    tally L (fun f => p (wait R f (e.toOld i))) := by
  rw [lifts,mapped]
  apply equal
  intro f h
  rw [(e.times ord ((ls.exactList _).mp h) i).1]

open Point
abbrev Others (a b : α) := { i : α // i ≠ a ∧ i ≠ b }

def unpack (a b : α) : Point (Others a b) → α
  | x => a
  | y => b
  | old i => i.val

noncomputable def label (a b : α) (i : α) : Point (Others a b) :=
  if h : i=a then x else if k : i=b then y else old ⟨i,h,k⟩

noncomputable def pair {a b : α} (ne : a ≠ b) : Rename α (Point (Others a b)) where
  toOld := unpack a b
  toNew := label a b
  left := by
    intro i
    unfold label
    split
    · exact Eq.symm (by assumption)
    · split
      · exact Eq.symm (by assumption)
      · rfl
  right := by
    intro i
    cases i with
    | x => simp [unpack,label]
    | y => simp [unpack,label,Ne.symm ne]
    | old i => simp [label,unpack,i.property.1,i.property.2]

#print axioms Insertion.Rank.Rename.all
#print axioms Insertion.Rank.Rename.times
end Rename
end Insertion.Rank
