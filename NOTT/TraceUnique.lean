import NOTT.TracePaths

/- Uniqueness matters because probabilities are uniform on listings. -/
namespace Insertion.Trace
open Ideals Rank Finite Transfer Classical
noncomputable section
set_option autoImplicit false
set_option maxHeartbeats 8000000
set_option maxRecDepth 28000
variable {α : Type} {R : α → α → Prop} {A : List α}
variable {D : α → Prop} {a b : α} {p t q E : List α}

variable {x y z : Key R D}

namespace Model
variable (m : Model R A D)

theorem batch_nodup {L : List (List α)} (n : ¬D a) (d : L.Nodup) :
    (m.batch x y a L).Nodup := by
  apply distinct_flat d
  · intro p _
    apply List.Pairwise.map (R:=fun i j => i ≠ j)
    · intro i j u e
      exact u (List.append_cancel_right e)
    exact m.once x y
  · intro p _ t _ r h k
    obtain ⟨i,b,e⟩ := List.mem_map.mp h
    obtain ⟨j,c,v⟩ := List.mem_map.mp k
    exact (unique n (wholly ((m.slots _ _ _).mp b)) (wholly ((m.slots _ _ _).mp c))
      (e.trans v.symm)).2

theorem nodup (r : Outs R D E) : (m.paths E x).Nodup := by
  induction E generalizing x with
  | nil => exact m.once _ _
  | cons a E ih =>
    rw [paths]
    have n := r.2 a (by simp)
    apply distinct_flat m.distinct
    · intro y _
      split
      · exact m.batch_nodup n (ih (past r))
      exact List.nodup_nil
    · intro y _ z _ p u v
      split at u <;> try simp at u
      split at v <;> try simp at v
      obtain ⟨q,t,e,b,c⟩ := m.member.mp u
      obtain ⟨q',t',e',b',c'⟩ := m.member.mp v
      have w := (unique n (wholly b) (wholly b') (e.symm.trans e')).2
      subst t'
      exact identify ((m.all_paths (past r)).mp c) ((m.all_paths (past r)).mp c')

theorem diag : m.spans x x=[[]] := by
  have z : ∀ q, q ∈ m.spans x x ↔ q=[] := by
    intro q;rw [m.slots]
    constructor
    · intro v
      cases q with
      | nil => rfl
      | cons i q =>
        have u := (v.mem i).mp (by simp)
        exact False.elim (u.2 u.1)
    rintro rfl
    exact ⟨fun _ h => h,by unfold Well;simp,by simp⟩
  have d := m.once x x
  cases h : m.spans x x with
  | nil => have c := (z []).mpr rfl;simp [h] at c
  | cons i t =>
    have e := (z i).mp (by simp [h])
    subst i
    cases t with
    | nil => rfl
    | cons j t =>
      have a := (z j).mp (by simp [h])
      subst j
      simp [h] at d

theorem strict {q : List α} (h : q ∈ m.spans x y) (v : x ≠ y) :
    le x y ∧ card A x.has < card A y.has := by
  have f := ((m.slots _ _ _).mp h).inc
  obtain ⟨z,_,c,b⟩ := bridge m.order m.roster f v
  have t := size_mono b A
  exact ⟨f,by omega⟩

#print axioms Insertion.Trace.Model.nodup
end Model
end
end Insertion.Trace
