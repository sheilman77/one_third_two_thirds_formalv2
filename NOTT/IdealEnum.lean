import NOTT.IdealWords

namespace Insertion.Ideals
open Rank Finite Classical
set_option autoImplicit false
set_option maxHeartbeats 8000000
set_option maxRecDepth 30000
variable {α : Type} {R : α → α → Prop} {A : List α}
variable {U V H : α → Prop} {a b t : α}

variable {K : Nat} {L : List (α → Int)}

structure World (R : α → α → Prop) (A : List α) (K : Nat) (L : List (α → Int)) : Prop where
  strict : Strict R
  roster : Roster A
  size : A.length=K
  lists : Enumerates R (↑K) L

theorem select {β : Type} (xs : List β) (P : β → Prop) :
    ∃ ys : List β, ys.Nodup ∧ ys.length ≤ xs.length ∧ (∀ x, x ∈ ys ↔ x ∈ xs ∧ P x) := by
  induction xs with
  | nil => exact ⟨[],by simp⟩
  | cons a xs ih =>
    obtain ⟨ys,d,u,c⟩ := ih
    by_cases q : a ∈ ys
    · refine ⟨ys,d,by simp;omega,?_⟩
      intro x;rw [List.mem_cons]
      constructor
      · intro v
        have t := (c _).mp v
        exact ⟨Or.inr t.1,t.2⟩
      · rintro ⟨rfl|v,j⟩
        · exact q
        exact (c _).mpr ⟨v,j⟩
    by_cases v : P a
    · refine ⟨a::ys,List.nodup_cons.mpr ⟨q,d⟩,by simp [u],?_⟩
      intro x;rw [List.mem_cons,List.mem_cons,c]
      by_cases z : x=a
      · simp [z,v]
      · simp [z]
    · refine ⟨ys,d,by simp;omega,?_⟩
      intro x
      by_cases z : x=a
      · simp [z,q,v]
      · simp [c,z]

structure Book (R : α → α → Prop) (A : List α) (L : List (α → Int))
    (H : α → Prop) (B : List (α → Int)) : Prop where
  unique : B.Nodup
  bound : B.length ≤ L.length
  lists : ∀ f, f ∈ B ↔ Word R A H f

noncomputable def pages (R : α → α → Prop) (A : List α) (L : List (α → Int))
    (H : α → Prop) :=
  choose (select (L.map (snip H)) (Word R A H))

noncomputable def number (R : α → α → Prop) (A : List α) (L : List (α → Int))
    (H : α → Prop) : Int := ↑(pages R A L H).length

namespace World
variable (w : World R A K L)
include w

theorem book (e : Below R H) : Book R A L H (pages R A L H) := by
  obtain ⟨d,q,v⟩ := choose_spec (select (L.map (snip H)) (Word R A H))
  refine ⟨d,Nat.le_trans q (Nat.le_of_eq (List.length_map _)),?_⟩
  intro f
  rw [pages,v]
  refine ⟨And.right,fun t => ⟨?_,t⟩⟩
  obtain ⟨g,h,b⟩ := enlarge (U:=fun _ => True) w.strict w.roster (fun _ _ _ _ => True.intro)
    e (fun _ _ => trivial) t
  have s : Listing R (↑K) g := by
    rw [←w.size,←whole]
    refine ⟨Int.ofNat_nonneg _,fun x => h.inRange x trivial,
      fun {i j} => h.inject i j trivial trivial,?_,fun {i j} => h.order i j trivial trivial⟩
    intro k l r
    obtain ⟨x,_,u⟩ := h.onto k l r
    exact ⟨x,u⟩
  apply List.mem_map.mpr
  refine ⟨g,(w.lists.exactList g).mpr s,?_⟩
  funext x
  by_cases k : H x
  · rw [snip,if_pos k,b x k]
  · rw [snip,if_neg k,t.off x k]

theorem pos (e : Below R H) : 0 < number R A L H := by
  obtain ⟨f,d⟩ := exists_word w.strict w.roster e
  have q := List.length_pos_of_mem (((w.book e).lists f).mpr d)
  unfold number;omega

theorem bound (e : Below R H) : number R A L H ≤ ↑L.length := by
  have q := (w.book e).bound
  unfold number;omega

end World

theorem same_tally {β : Type} {xs ys : List β}
    (p : xs.Nodup) (q : ys.Nodup) (e : ∀ z, z ∈ xs ↔ z ∈ ys)
    (f : β → Int) : tally xs f=tally ys f := by
  let g := fun x y => if y=x then f x else 0
  have t : tally xs f = tally xs (fun x => tally ys (g x)) := by
    apply equal
    intro x h
    unfold g
    rw [pick q,if_pos ((e _).mp h)]
  rw [t,swap]
  apply equal
  intro y v
  have r : (fun x => g x y)=(fun x => if x=y then f y else 0) := by
    funext x;unfold g
    by_cases b : x=y
    · simp [b]
    · simp [b,Ne.symm b]
  rw [r,pick p,if_pos ((e _).mpr v)]

#print axioms Insertion.Ideals.World.book
end Insertion.Ideals
