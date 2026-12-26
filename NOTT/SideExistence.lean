import NOTT.WingPosition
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

abbrev rem (U : s.α → Prop) := remaining s.R s.A s.K s.L U

theorem triple_near (v : r=7) :
    Near s.N (s.rem (s.onPair 1)) (s.rem (s.onPair 2)) (s.rem s.outside3)
      (s.H 0) (s.H 1) (s.H 2) := by
  have z := s.plenty
  exact (s.triad v).ranks s.world (Tree.forbid s.prof s.world (by have := s.many;omega)
    (s.valid_seven v).2) (s.rare (by decide) (by omega)) (s.rare (by decide) (by omega))

theorem gate (v : r=7) (m : Middle k) :
    Gate s.R s.outside3 (s.onPair k) (s.g (3-k)) := by
  rcases m with rfl|rfl
  · exact (s.triad v).gate_b s.world.strict
  exact (s.triad v).gate_c s.world.strict

theorem first_gain (v : r=7) :
    ∃ k, Middle k ∧ 33*s.rem s.outside3≤32*s.rem (s.onPair k) := by
  obtain ⟨j,l,w,u,h⟩ := s.first_wing v
  have a := s.wing_limit v w u h
  obtain ⟨k,m,e⟩ := middle_cases u
  have z := s.gate v m
  have f := s.wing_live l w m e
  have i := s.outside_three l w
  have b := z.option s.world i f
  have g := s.rate32 w a m e z.downmost (z.stays i f)
  refine ⟨k,m,?_⟩
  unfold rem;omega

theorem prices (v : r=7) :
    Price s.N (s.rem s.outside3) (s.rem (s.onPair 1)) (s.rem (s.onPair 2)) ∧
    Price s.N (s.rem s.outside3) (s.rem (s.onPair 2)) (s.rem (s.onPair 1)) := by
  obtain ⟨k,m,e⟩ := s.first_gain v
  apply (s.triple_near v).both
  rcases m with rfl|rfl
  · exact Or.inl e
  exact Or.inr e

theorem has_wing (v : r=7) (m : Middle k) :
    ∃ i, 3≤i ∧ i<s.K ∧ s.digitAt i=wing k := by
  have a := s.gate v m
  have n : 0<s.rem s.outside3 := s.world.dual_world.pos a.downmost
  have t : 37*s.rem s.outside3≤36*s.rem (s.onPair k) := by
    rcases m with rfl|rfl
    · exact (s.prices v).2.floor
    exact (s.prices v).1.floor
  obtain ⟨x,h,b⟩ := a.other s.world (show s.rem s.outside3<s.rem (s.onPair k) by omega)
  obtain ⟨i,w,rfl⟩ := s.prof.cover x
  have l := s.off_three w h
  exact ⟨i,l,w,s.live_wing v l w m b⟩

theorem exists_code (v : r=7) (m : Wing z) :
    ∃ i, 3≤i ∧ i<s.K ∧ s.digitAt i=z := by
  obtain ⟨k,w,rfl⟩ := middle_cases m
  exact s.has_wing v w

#print axioms Insertion.Rows.Scene.exists_code
end Scene
end
end Insertion.Rows
