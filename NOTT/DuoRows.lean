import NOTT.DuoRanks
import NOTT.SharpRows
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

def TwoChildren (r : Nat) := r=2 ∨ r=5 ∨ r=6

namespace Scene
variable (s : Scene d r)
theorem duo_info (t : TwoChildren r) :
    4≤d.length ∧ PairStart (digit s.R s.g) s.K := by
  have m := s.mode
  rcases t with rfl|rfl|rfl
  · cases m with | two l p _ => exact ⟨l,p⟩
  · cases m with | five l p _ => exact ⟨l,p⟩
  cases m with | six l p _ => exact ⟨l,p⟩

include s
theorem duo_min (t : TwoChildren r) : ExactlyTwo d r := by
  obtain ⟨a,⟨b,c,e⟩,f,g⟩ := s.duo_info t
  refine ⟨by unfold TwoChildren at t;omega,by omega,(s.letter (by omega)).trans b,
    (s.letter (by omega)).trans c,?_⟩
  intro i m n
  rw [s.letter n]
  by_cases h : 4≤i
  · have := g i h (s.valid n);omega
  rcases (show i=2 ∨ i=3 by omega) with rfl|rfl <;> omega

theorem duo (t : TwoChildren r) : Duo s.R (s.g 0) (s.g 1) (s.g 2) (s.g 3) := by
  obtain ⟨l,⟨_,_,a⟩,b,c⟩ := s.duo_info t
  obtain ⟨u,v,h⟩ := s.two_min (s.duo_min t)
  have m := s.many
  have n := s.plenty
  refine ⟨s.distinct (by decide) (by omega),s.distinct (by decide) (by omega),
    s.distinct (by decide) (by omega),s.distinct (by decide) (by omega),
    s.distinct (by decide) (by omega),s.distinct (by decide) (by omega),u,v,h,
    (alone_iff s.prof (by omega) (by omega) (by decide)).mp a,
    (alone_iff s.prof (by omega) (by omega) (by decide)).mp b,?_⟩
  intro x p
  obtain ⟨i,w,rfl⟩ := s.prof.cover x
  have q := Tree.increasing s.prof (i:=0) (j:=i) (by omega) ((p _).mpr rfl)
  have r := (alone_iff s.prof w (by omega) q).mpr p
  by_cases z : 4≤i
  · have := c i z w;omega
  by_cases k : i=1
  · subst i;exact False.elim (v _ ((p _).mpr rfl))
  rcases (show i=2 ∨ i=3 by omega) with rfl|rfl <;> simp

theorem mean12 (v : TwoChildren r) : 1000*(s.H 0+s.H 1)≤4245*s.N := by
  have := s.plenty
  exact (s.duo v).both s.world (s.rare (by decide) (by omega))
    (s.rare (by decide) (by omega)) (s.rare (by decide) (by omega))

theorem duo_max (v : TwoChildren r) (h : ∀ x, s.R x (s.g i) → x=s.g 0 ∨ x=s.g 1) :
    1000000*s.last i≤3245000*s.N := by
  have := s.at_most_pair h
  have := s.mean12 v
  omega

end Scene
inductive DuoRule (r : Nat) : Form → Prop
  | mean12 (v : TwoChildren r) : DuoRule r [(H 0,1000),(H 1,1000),(T,-4245)]

theorem duo_standard (d : List Nat) (r : Nat) : Standard (DuoRule r) d r := by
  intro s _ w
  cases w with
  | mean12 v =>
    have := s.mean12 v
    simp only [value,H,Finite.cons,Finite.nil,s.count_rank,s.total]
    omega
#print axioms Insertion.Rows.duo_standard
end
end Insertion.Rows
