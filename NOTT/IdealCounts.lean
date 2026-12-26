import NOTT.Enumerate

/- Elementary calculus of ideals. All quantities are integer sums. -/
namespace Insertion.Ideals
open Rank Finite Classical
set_option autoImplicit false
set_option maxHeartbeats 8000000
set_option maxRecDepth 30000
variable {α : Type} {R : α → α → Prop} {A : List α}
variable {U V H : α → Prop} {a b t : α}

def Below (R : α → α → Prop) (H : α → Prop) := ∀ x y, H y → R x y → H x
def Sub (H U : α → Prop) := ∀ x, H x → U x
def Peak (R : α → α → Prop) (H : α → Prop) (a : α) := H a ∧ ∀ y, H y → ¬R a y
def drop (H : α → Prop) (a : α) := fun y => H y ∧ y ≠ a

noncomputable def part (E : (α → Prop) → Int) (R : α → α → Prop)
    (H : α → Prop) (a : α) := if Peak R H a then E (drop H a) else 0

noncomputable def card (A : List α) (H : α → Prop) : Nat :=
  (tally A (fun x => if H x then 1 else 0)).toNat

theorem card_eq (A : List α) (H : α → Prop) :
    (↑(card A H):Int) = tally A (fun x => if H x then 1 else 0) := by
  apply Int.toNat_of_nonneg
  apply Finite.positive
  intro x _
  split <;> decide

theorem card_drop (w : Roster A) (s : U a) : card A (drop U a)+1=card A U := by
  have t : tally A (fun x => if x=a then 1 else 0)=1 := by
    rw [pick w.unique,if_pos (w.covers a)]
  have e : tally A (fun x => if drop U a x then 1 else 0) +
      tally A (fun x => if x=a then 1 else 0) = tally A (fun x => if U x then 1 else 0) := by
    rw [←plus]
    apply equal
    intro x _
    by_cases q : x=a
    · subst x;simp [drop,s]
    simp [drop,q]
  rw [t,←card_eq,←card_eq] at e
  omega

theorem below_drop (w : Below R U) (p : Peak R U a) : Below R (drop U a) := by
  intro x y s r
  refine ⟨w _ _ s.1 r,?_⟩
  intro v;subst x;exact p.2 y s.1 r

theorem retain (p : Peak R U a) (n : a ≠ b) : Peak R (drop U b) a :=
  ⟨⟨p.1,n⟩,fun y e => p.2 y e.1⟩

theorem commute (U : α → Prop) (a b : α) : drop (drop U a) b=drop (drop U b) a := by
  funext x;apply propext
  exact ⟨fun h => ⟨⟨h.1.1,h.2⟩,h.1.2⟩,fun h => ⟨⟨h.1.1,h.2⟩,h.1.2⟩⟩

theorem absent {E : (α → Prop) → Int} (p : ¬U a) : part E R U a=0 :=
  if_neg (fun t => p t.1)

theorem active {E : (α → Prop) → Int} (p : Peak R U a) : part E R U a=E (drop U a) :=
  if_pos p

theorem removed (E : (α → Prop) → Int) (R : α → α → Prop) (U : α → Prop) (a : α) :
    part E R (drop U a) a=0 := absent (fun p => p.2 rfl)

theorem sub_drop (v : Sub H U) (n : ¬H a) : Sub H (drop U a) :=
  fun x s => ⟨v x s,fun t => n (t ▸ s)⟩

theorem pick_peak_list (ord : Strict R) (V : α → Prop) (xs : List α)
    (e : ∃ x ∈ xs, V x) :
    ∃ a ∈ xs, V a ∧ ∀ y ∈ xs, V y → ¬R a y := by
  induction xs with
  | nil => simp at e
  | cons x xs ih =>
    by_cases h : ∃ z ∈ xs, V z
    · obtain ⟨a,v,p,m⟩ := ih h
      by_cases t : V x ∧ R a x
      · refine ⟨x,by simp,t.1,?_⟩
        intro y hy b q
        rcases List.mem_cons.mp hy with rfl|l
        · exact ord.irrefl _ q
        exact m y l b (ord.trans t.2 q)
      · refine ⟨a,by simp [v],p,?_⟩
        intro y hy b q
        rcases List.mem_cons.mp hy with rfl|l
        · exact t ⟨b,q⟩
        exact m y l b q
    · obtain ⟨a,v,p⟩ := e
      rcases List.mem_cons.mp v with rfl|w
      · refine ⟨a,by simp,p,?_⟩
        intro y hy b q
        rcases List.mem_cons.mp hy with rfl|l
        · exact ord.irrefl _ q
        exact h ⟨y,l,b⟩
      · exact False.elim (h ⟨a,w,p⟩)

theorem pick_peak (ord : Strict R) (w : Roster A) (h : Below R H)
    (s : ∃ x, U x ∧ ¬H x) : ∃ b, Peak R U b ∧ ¬H b := by
  obtain ⟨x,v⟩ := s
  obtain ⟨b,_,p,k⟩ := pick_peak_list ord (fun y => U y ∧ ¬H y) A ⟨x,w.covers x,v⟩
  exact ⟨b,⟨p.1,fun y t r => k y (w.covers y) ⟨t,fun j => p.2 (h _ _ j r)⟩ r⟩,p.2⟩

/-- E is the number of extensions of a down-set. Outside that
    domain the function can be arbitrary. -/
structure Counter (R : α → α → Prop) (A : List α) (E : (α → Prop) → Int) : Prop where
  strict : Strict R
  roster : Roster A
  pos : ∀ {U}, Below R U → 0 < E U
  last : ∀ {U}, Below R U → (∃ a, U a) → tally A (part E R U)=E U

#print axioms Insertion.Ideals.pick_peak
end Insertion.Ideals
