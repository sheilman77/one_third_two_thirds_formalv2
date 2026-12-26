import NOTT.SideCode
set_option backward.isDefEq.respectTransparency false
namespace Insertion.Rows
open Rank Rank.One Finite Ideals Classical Tree Certificate
noncomputable section
set_option autoImplicit false
set_option maxRecDepth 32000
set_option maxHeartbeats 12000000
variable {d : List Nat} {r n i j k z : Nat}

open Delay
open Ledger.Geometry
variable {D m b c t h F : Int} {u v : Nat}

open Opening

namespace Scene
variable (s : Scene d r)

def High (i : Nat) :=
  s.R (s.g 0) (s.g i) ∧ s.R (s.g 1) (s.g i) ∧ s.R (s.g 2) (s.g i)

theorem not_all (v : r=7) : ∃ i, 3≤i ∧ i<s.K ∧ ¬s.High i := by
  let D := fun t => t=s.g 0 ∨ t=s.g 1 ∨ t=s.g 2
  have q := s.triad v
  have b : Ordinal.IsBlock s.R D := by
    refine Or.inr ⟨_,_,_,q.ab,q.ac,q.bc,fun _ => Iff.rfl,?_⟩
    intro x y _ d
    constructor
    · intro t
      rcases d with rfl|rfl|rfl
      · exact False.elim (q.left _ t)
      · exact False.elim (q.right _ t)
      exact ⟨(q.child _).mp t,rfl⟩
    rintro ⟨rfl,rfl⟩;exact (q.child _).mpr rfl
  apply Classical.byContradiction
  intro no
  apply s.reduced.2 D b
  intro x y t u
  obtain ⟨i,w,rfl⟩ := s.prof.cover y
  have h : 3≤i := s.off_three w ⟨⟨⟨trivial,fun e => u (Or.inl e)⟩,fun e => u (Or.inr (Or.inl e))⟩,
    fun e => u (Or.inr (Or.inr e))⟩
  have l : s.High i := Classical.byContradiction (fun e => no ⟨i,h,w,e⟩)
  rcases t with rfl|rfl|rfl
  · exact l.1
  · exact l.2.1
  exact l.2.2

theorem first_wing (v : r=7) :
    ∃ j, 3≤j ∧ j<s.K ∧ Wing (s.digitAt j) ∧ ∀ i, 3≤i → i<j → s.High i := by
  obtain ⟨j,⟨l,w,q⟩,u⟩ := first_index (s.not_all v)
  have f : ∀ i, 3≤i → i<j → s.High i :=
    fun i n b => Classical.byContradiction (fun e => u i b ⟨n,by omega,e⟩)
  refine ⟨j,l,w,?_,f⟩
  have p := s.root_one v l w
  have z : ∀ x, s.R x (s.g j) → x=s.g 0 ∨ x=s.g 1 ∨ x=s.g 2 := by
    intro x e
    obtain ⟨i,k,rfl⟩ := s.prof.cover x
    by_cases b : 3≤i
    · have h := f i b (Tree.increasing s.prof k e)
      exact False.elim (q ⟨p,s.world.strict.trans h.2.1 e,s.world.strict.trans h.2.2 e⟩)
    rcases (show i=0 ∨ i=1 ∨ i=2 by omega) with rfl|rfl|rfl <;> simp
  have m := s.outside_three l w
  rcases s.root_two v l w with e|e
  · apply Or.inl
    apply s.live_wing (k:=1) v l w (Or.inl rfl)
    refine ⟨m.1,?_⟩
    intro x a t
    rcases z x t with rfl|rfl|rfl
    · exact a.1.2 rfl
    · exact a.2 rfl
    exact q ⟨p,e,t⟩
  apply Or.inr
  apply s.live_wing (k:=2) v l w (Or.inr rfl)
  refine ⟨⟨m.1.1,m.2⟩,?_⟩
  intro x a t
  rcases z x t with rfl|rfl|rfl
  · exact a.1.2 rfl
  · exact q ⟨p,t,e⟩
  exact a.2 rfl

#print axioms Insertion.Rows.Scene.first_wing
end Scene
end
end Insertion.Rows
