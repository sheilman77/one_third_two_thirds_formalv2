import NOTT.PilotWeights

/- Realize the six keys for the prefix 0,0,2 and identify the mode
   restriction as the nonempty first requirement. -/
namespace Insertion.Pilot
open Transfer Score.Check
set_option autoImplicit false
set_option maxRecDepth 32000
set_option maxHeartbeats 30000000

open Ranked Trace Ideals Classical
noncomputable section
variable {α : Type} {R : α → α → Prop} {A : List α}
variable {K : Nat} {L : List (α → Int)} {g : Nat → α} {D : α → Prop}

def initialSet (g : Nat → α) (n : Nat) (x : α) := ∃ i, i<n ∧ g i=x

theorem rank_ideal (p : Profile R K L g) {n : Nat} (_v : n ≤ K) :
    Below R (initialSet g n) := by
  rintro x _ ⟨i,h,rfl⟩ e
  obtain ⟨j,t,rfl⟩ := p.cover x
  have u := p.hyp.respects e
  refine ⟨j,?_,rfl⟩
  by_cases f : j<n
  · exact f
  have := p.sorted i j (by omega) t;omega

structure Shape (R : α → α → Prop) (D : α → Prop) (g : Nat → α) : Prop where
  labels : D=initialSet g 3
  a : ∀ i, ¬R i (g 0)
  b : ∀ i, ¬R i (g 1)
  c : ∀ i, R i (g 2) ↔ i=g 1
  all_min : ∀ x, ¬ D x → ∃ i, R i x

def cell (s : S) (i : Nat) := mask s &&& (2^i)=2^i

def code (g : Nat → α) (x : Key R D) : S :=
  if x.has (g 0) then if x.has (g 1) then if x.has (g 2) then .abc else .ab else .a
  else if x.has (g 1) then if x.has (g 2) then .bc else .b else .nil

namespace Shape
variable (h : Shape R D g)
include h

theorem named (i : Nat) (v : i<3) : D (g i) := by rw [h.labels];exact ⟨i,v,rfl⟩

theorem casesD {a : α} (v : D a) : a=g 0 ∨ a=g 1 ∨ a=g 2 := by
  rw [h.labels] at v
  obtain ⟨i,u,rfl⟩ := v
  rcases (show i=0 ∨ i=1 ∨ i=2 by omega) with rfl|rfl|rfl <;> simp

theorem member (x : Key R D) (i : Nat) (q : i<3) :
    x.has (g i) ↔ cell (code g x) i := by
  have l : x.has (g 2) → x.has (g 1) := fun p => x.ideal _ _ p ((h.c _).mpr rfl)
  rcases (show i=0 ∨ i=1 ∨ i=2 by omega) with rfl|rfl|rfl <;>
    by_cases a : x.has (g 0) <;> by_cases b : x.has (g 1) <;> by_cases c : x.has (g 2) <;>
    first | exact False.elim (b (l c)) | simp [code,a,b,c,cell,mask] <;> decide

theorem inject {x y : Key R D} (e : code g x=code g y) : x=y := by
  apply Trace.same
  intro a
  by_cases d : D a
  · obtain ⟨i,b,rfl⟩ := (show initialSet g 3 a by rw [←h.labels];exact d)
    rw [h.member x i b,e,h.member y i b]
  exact ⟨fun v => False.elim (d (x.named _ v)),fun v => False.elim (d (y.named _ v))⟩

theorem only (m : Model R A D) : m.Permits (fun x => code g x ≠ S.nil) := by
  intro i v r e
  obtain ⟨a,s⟩ := h.all_min _ v
  have d := r a s
  have u : (m.need [i]).has a := ⟨d,i,by simp,s⟩
  rw [h.labels] at d
  obtain ⟨j,w,rfl⟩ := d
  have k := (h.member _ _ w).mp u
  rw [e] at k
  rcases (show j=0 ∨ j=1 ∨ j=2 by omega) with rfl|rfl|rfl <;> revert k <;> unfold cell <;> decide

omit h in
theorem bits (x y : S) : below x y ↔
    ((cell x 0 → cell y 0) ∧ (cell x 1 → cell y 1) ∧ (cell x 2 → cell y 2)) := by
  unfold below cell;cases x <;> cases y <;> decide +kernel

theorem order (x y : Key R D) : Trace.le x y ↔ M.le (code g x) (code g y) := by
  change _ ↔ below _ _
  rw [bits,←h.member x 0 (by decide),←h.member x 1 (by decide),←h.member x 2 (by decide),
    ←h.member y 0 (by decide),←h.member y 1 (by decide),←h.member y 2 (by decide)]
  constructor
  · exact fun l => ⟨l _,l _,l _⟩
  rintro ⟨a,b,c⟩ i v
  rcases h.casesD (x.named _ v) with rfl|rfl|rfl <;> first | exact a v | exact b v | exact c v

theorem last (d : Below R D) : code g (Trace.full d) = S.abc := by
  simp only [code,Trace.full,h.named 0 (by decide),h.named 1 (by decide),h.named 2 (by decide),if_true]

theorem onto (p : Profile R K L g) (k : 3 ≤ K) (s : S) : ∃ x : Key R D, code g x=s := by
  let U := fun a => ∃ i, i<3 ∧ cell s i ∧ g i=a
  have d : Below R U := by
    rintro a b ⟨i,v,t,rfl⟩ u
    rcases (show i=0 ∨ i=1 ∨ i=2 by omega) with rfl|rfl|rfl
    · exact False.elim (h.a _ u)
    · exact False.elim (h.b _ u)
    have w : cell s 2 → cell s 1 := by cases s <;> unfold cell <;> decide
    exact ⟨1,by decide,w t,((h.c _).mp u).symm⟩
  have n : Ideals.Sub U D := by rintro a ⟨i,v,_,rfl⟩;exact h.named _ v
  let x : Key R D := ⟨U,d,n⟩
  have id : ∀ i, i<3 → (x.has (g i) ↔ cell s i) := by
    intro i v
    refine ⟨?_,fun t => ⟨i,v,t,rfl⟩⟩
    rintro ⟨j,l,t,e⟩
    have u : i=j := by
      by_cases a : i<j
      · have := p.sorted _ _ a (by omega);rw [e] at this;omega
      by_cases a : j<i
      · have := p.sorted _ _ a (by omega);rw [e] at this;omega
      omega
    rw [u];exact t
  refine ⟨x,?_⟩
  simp only [code,id 0 (by decide),id 1 (by decide),id 2 (by decide)]
  cases s <;> simp [cell,mask] <;> decide

#print axioms Insertion.Pilot.rank_ideal
#print axioms Insertion.Pilot.Shape.onto
end Shape
end
end Insertion.Pilot
