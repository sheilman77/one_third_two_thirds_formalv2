import NOTT.SixRows
import NOTT.CoveredBounds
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

theorem simple_choice {U : s.α → Prop} (w : i<s.K) (e : Below (Ranked.rev s.R) U)
    (v : Available s.R U (s.g i)) :
    remaining s.R s.A s.K s.L U≤(2*↑i+4)*remaining s.R s.A s.K s.L (drop U (s.g i)) := by
  have k := s.world.coefficient s.prof w e v
  have p : 0<remaining s.R s.A s.K s.L (drop U (s.g i)) := s.world.dual_world.pos (above e v)
  have r := Int.mul_le_mul_of_nonneg_right
    (show 200*(↑i:Int)+372-100*↑(card s.A (preds s.R (s.g i)))≤100*(2*↑i+4) by omega)
      (Int.le_of_lt p)
  rw [Int.mul_assoc 100] at r
  omega

theorem four_lower (p : TwoChildren r) :
    11*s.N<10000*remaining s.R s.A s.K s.L (skip4 (s.g 0) (s.g 1) (s.g 2) (s.g 3)) := by
  have h := s.duo p
  have z := s.plenty
  have a := (s.first_pair (s.duo_min p)).2.2
  have b := s.simple_choice (by omega) h.da h.ab1
  have c := s.simple_choice (by omega) h.dab (h.abc s.world.strict)
  have t : Below (Ranked.rev s.R) (skip3 (s.g 0) (s.g 1) (s.g 2)) :=
    above h.dab (h.abc s.world.strict)
  have d1 := s.simple_choice (by omega) t (h.abcd s.world.strict)
  have := s.positive
  unfold opening skip4 skip3 skip2 at *
  omega

theorem mode_five (q : r=5) : Covered s.R (s.g 0) (s.g 1) (s.g 2) (s.g 3) := by
  have g := s.mode
  subst r
  cases g with
  | five l v k =>
    have a : ∀ i, 4≤i → i<s.K → s.R (s.g 2) (s.g i) ∨ s.R (s.g 3) (s.g i) := by
      intro i
      induction i using Nat.strongRecOn with
      | ind i ih =>
        intro p w
        have z : ∃ j, 2≤j ∧ j<i ∧ s.R (s.g j) (s.g i) := by
          apply Classical.byContradiction
          intro no
          have e : digit s.R s.g i=mask (fun j => s.R (s.g j) (s.g i)) 2 := by
            apply Tree.ext
            intro j
            rw [digit_bit,bit]
            exact ⟨fun b => ⟨Nat.lt_of_not_ge (fun t => no ⟨j,t,b.1,b.2⟩),b.2⟩,
              fun b => ⟨Nat.lt_trans b.1 (by omega),b.2⟩⟩
          have t := k i p w
          rw [e] at t
          have := mask_lt (fun j => s.R (s.g j) (s.g i)) 2
          omega
        obtain ⟨j,b,t,e⟩ := z
        by_cases h : 4≤j
        · exact (ih j t h (by omega)).imp (fun a => s.world.strict.trans a e)
            (fun a => s.world.strict.trans a e)
        rcases (show j=2 ∨ j=3 by omega) with rfl|rfl
        · exact Or.inl e
        exact Or.inr e
    intro x b
    obtain ⟨i,t,rfl⟩ := s.prof.cover x
    apply a i _ t
    have h : i≠0 := fun e => b.1.1.1.2 (congrArg s.g e)
    have h1 : i≠1 := fun e => b.1.1.2 (congrArg s.g e)
    have h2 : i≠2 := fun e => b.1.2 (congrArg s.g e)
    have h3 : i≠3 := fun e => b.2 (congrArg s.g e)
    omega

theorem mode_five_rows (v : r=5) :
    30000*s.start 13≤10000*s.start 7+11*s.N ∧
    40000*s.start 13≤30000*s.start 11+11*s.N := by
  have p : TwoChildren r := Or.inr (Or.inl v)
  have m := s.plenty
  have t := (s.duo p).nominal s.world (s.mode_five v) (s.rare (by decide) (by omega))
    (s.rare (by decide) (by omega)) (s.four_lower p)
  have a := (s.duo_info p).1
  have l : 0<d.length := by omega
  have b : 1<d.length := by omega
  have c : 2<d.length := by omega
  have e : 3<d.length := by omega
  dsimp -failIfUnchanged only at t
  rw [s.after_three l c e,s.after_three l b c,s.after_three l b e] at t
  exact t
end Scene

inductive Nominal (r : Nat) : Form → Prop
  | nom1 (v : r=5) : Nominal r [(T,-11),(startVar 13,30000),(startVar 7,-10000)]
  | nom2 (v : r=5) : Nominal r [(T,-11),(startVar 13,40000),(startVar 11,-30000)]

theorem nominal_standard (d : List Nat) (r : Nat) : Standard (Nominal r) d r := by
  intro s _ w
  cases w <;> rename_i v <;>
    obtain ⟨a,b⟩ := s.mode_five_rows v <;>
    simp only [value,Finite.cons,Finite.nil,s.startVar_eq,s.total] <;> omega
#print axioms Insertion.Rows.nominal_standard
end
end Insertion.Rows
