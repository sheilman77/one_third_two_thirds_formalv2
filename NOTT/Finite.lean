import Lean

/- Finite sums without a chosen enumeration order. The argument uses
   exact multiplicity one in the list and in each proposed fiber. -/
namespace Insertion.Finite
set_option autoImplicit false
set_option maxHeartbeats 3000000
variable {α β : Type}

def tally (xs : List α) (cost : α → Int) := (xs.map cost).sum

theorem nil (f : α → Int) : tally [] f = 0 := rfl
theorem cons (a : α) (xs : List α) (f : α → Int) :
    tally (a::xs) f = f a + tally xs f := rfl

theorem append (xs ys : List α) (f : α → Int) :
    tally (xs++ys) f = tally xs f + tally ys f := by
  induction xs with
  | nil => simp [nil]
  | cons a xs ih => rw [List.cons_append,cons,cons,ih]; omega

theorem flat (xs : List α) (g : α → List β) (f : β → Int) :
    tally (xs.flatMap g) f = tally xs (fun x => tally (g x) f) := by
  induction xs with
  | nil => rfl
  | cons a xs ih => rw [List.flatMap_cons,append,cons,ih]

theorem mapped (xs : List α) (g : α → β) (f : β → Int) :
    tally (xs.map g) f = tally xs (fun x => f (g x)) := by
  simp only [tally,List.map_map,Function.comp_def]

theorem equal {xs : List α} {f g : α → Int} (h : ∀ a ∈ xs, f a = g a) :
    tally xs f = tally xs g := by
  induction xs with
  | nil => rfl
  | cons a xs ih =>
    rw [cons,cons,h a (by simp),ih (fun i k => h i (by simp [k]))]

theorem positive {xs : List α} {f : α → Int} (h : ∀ a ∈ xs, 0 ≤ f a) :
    0 ≤ tally xs f := by
  induction xs with
  | nil => exact Int.le_refl _
  | cons a xs ih =>
    rw [cons]
    exact Int.add_nonneg (h a (by simp)) (ih (fun i k => h i (by simp [k])))

theorem plus (xs : List α) (f g : α → Int) :
    tally xs (fun x => f x+g x) = tally xs f + tally xs g := by
  induction xs with
  | nil => rfl
  | cons a xs ih => simp only [cons,ih]; omega

theorem zero (xs : List α) : tally xs (fun _ => 0) = 0 := by
  induction xs with
  | nil => rfl
  | cons a xs ih => rw [cons,ih]; rfl

theorem swap (xs : List α) (ys : List β) (f : α → β → Int) :
    tally xs (fun x => tally ys (f x)) = tally ys (fun y => tally xs (fun x => f x y)) := by
  induction xs with
  | nil => simp only [nil,zero]
  | cons a xs ih =>
    simp only [cons,ih]
    rw [plus ys (f a) (fun y => tally xs (fun x => f x y))]

theorem dedup (xs : List α) : ∃ ys : List α, ys.Nodup ∧ (∀ x, x ∈ ys ↔ x ∈ xs) := by
  induction xs with
  | nil => exact ⟨[],by simp⟩
  | cons a xs ih =>
    obtain ⟨ys,d,t⟩ := ih
    by_cases h : a ∈ ys
    · refine ⟨ys,d,?_⟩
      intro x
      rw [List.mem_cons,← t]
      exact ⟨Or.inr,fun g => g.elim (fun e => by rw [e]; exact h) id⟩
    · exact ⟨a::ys,List.nodup_cons.mpr ⟨h,d⟩,by intro x; simp only [List.mem_cons,t]⟩

theorem distinct_flat {xs : List α} {g : α → List β} (d : xs.Nodup)
    (inner : ∀ a ∈ xs, (g a).Nodup)
    (outer : ∀ a ∈ xs, ∀ b ∈ xs, ∀ x ∈ g a, x ∈ g b → a=b) :
    (xs.flatMap g).Nodup := by
  apply List.pairwise_flatMap.mpr
  refine ⟨inner,?_⟩
  apply List.Pairwise.imp_of_mem _ d
  intro i j hi hj h t f u e eq
  subst u
  exact h (outer i hi j hj t f e)

section
open Classical

theorem pick {xs : List α} (h : xs.Nodup) (a : α) (z : Int) :
    tally xs (fun x => if x=a then z else 0) = if a ∈ xs then z else 0 := by
  induction xs with
  | nil => simp [nil]
  | cons b xs ih =>
    obtain ⟨p,q⟩ := List.nodup_cons.mp h
    rw [cons,ih q]
    by_cases e : b=a
    · subst b
      simp [p]
    · simp [e,Ne.symm e]

theorem slice {xs ys : List α} (g : α → β) (b : β) (f : α → Int)
    (d : xs.Nodup) (e : ys.Nodup) (h : ∀ a, a ∈ ys ↔ a ∈ xs ∧ g a = b) :
    tally xs (fun a => if g a=b then f a else 0) = tally ys f := by
  let w := fun a z => if z=a then f a else 0
  have t1 : tally xs (fun a => if g a=b then f a else 0) =
      tally xs (fun a => tally ys (w a)) := by
    apply equal
    intro a ha
    unfold w
    rw [pick e]
    simp [h,ha]
  rw [t1,swap]
  apply equal
  intro z hz
  have hx := ((h z).mp hz).1
  have t2 : (fun a => w a z) = (fun a => if a=z then f z else 0) := by
    funext a
    unfold w
    by_cases q : a=z
    · subst a; simp
    · simp [q,Ne.symm q]
  rw [t2,pick d,if_pos hx]

/-- Sum an inequality over the nonempty fibers of any map. The number
    of members of each fiber, hence its weight, is allowed to vary. -/
theorem group {xs : List α} (d : xs.Nodup) (g : α → β) (f : α → Int)
    (h : ∀ a ∈ xs, ∃ ys : List α, ys.Nodup ∧ (∀ t, t ∈ ys ↔ t ∈ xs ∧ g t=g a) ∧
      0 ≤ tally ys f) : 0 ≤ tally xs f := by
  obtain ⟨bs,e,t⟩ := dedup (xs.map g)
  have eq : tally xs f = tally xs (fun a => tally bs (fun b => if b=g a then f a else 0)) := by
    apply equal
    intro a ha
    rw [pick e,if_pos ((t _).mpr (List.mem_map.mpr ⟨a,ha,rfl⟩))]
  rw [eq,swap xs bs (fun a b => if b=g a then f a else 0)]
  apply positive
  intro b hb
  obtain ⟨a,ha,rfl⟩ := List.mem_map.mp ((t _).mp hb)
  obtain ⟨ys,n,m,y⟩ := h a ha
  have u := slice g (g a) f d n m
  rw [← u] at y
  simpa only [eq_comm (a:=g a)] using y

end
#print axioms Insertion.Finite.group
end Insertion.Finite
