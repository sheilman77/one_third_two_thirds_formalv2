import NOTT.DelayMoves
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
variable {s : Scene d r}

def doubleGain (j : Nat) : Int := if j=9 then 440000 else 460000

theorem bare_test (a : 9≤j) (b : j≤25) :
    Endpoint j 3339220 0 0 (bench 9442000 j) := by
  rcases (show j=9 ∨ j=10 ∨ j=11 ∨ j=12 ∨ j=13 ∨ j=14 ∨ j=15 ∨ j=16 ∨ j=17 ∨ j=18 ∨ j=19 ∨ j=20 ∨ j=21 ∨ j=22 ∨ j=23 ∨ j=24 ∨ j=25 by omega) with
    rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
  · exact ⟨5000000,458800,by constructor <;> decide +kernel,by constructor <;> decide +kernel⟩
  · exact ⟨6000000,463500,by constructor <;> decide +kernel,by constructor <;> decide +kernel⟩
  · exact ⟨7000000,466800,by constructor <;> decide +kernel,by constructor <;> decide +kernel⟩
  · exact ⟨8000000,468900,by constructor <;> decide +kernel,by constructor <;> decide +kernel⟩
  · exact ⟨8000000,468900,by constructor <;> decide +kernel,by constructor <;> decide +kernel⟩
  · exact ⟨10000000,472300,by constructor <;> decide +kernel,by constructor <;> decide +kernel⟩
  · exact ⟨10000000,472300,by constructor <;> decide +kernel,by constructor <;> decide +kernel⟩
  · exact ⟨10000000,472300,by constructor <;> decide +kernel,by constructor <;> decide +kernel⟩
  · exact ⟨10000000,472300,by constructor <;> decide +kernel,by constructor <;> decide +kernel⟩
  · exact ⟨14000000,475500,by constructor <;> decide +kernel,by constructor <;> decide +kernel⟩
  · exact ⟨14000000,475500,by constructor <;> decide +kernel,by constructor <;> decide +kernel⟩
  · exact ⟨14000000,475500,by constructor <;> decide +kernel,by constructor <;> decide +kernel⟩
  · exact ⟨14000000,475500,by constructor <;> decide +kernel,by constructor <;> decide +kernel⟩
  · exact ⟨14000000,475500,by constructor <;> decide +kernel,by constructor <;> decide +kernel⟩
  · exact ⟨19000000,477300,by constructor <;> decide +kernel,by constructor <;> decide +kernel⟩
  · exact ⟨19000000,477300,by constructor <;> decide +kernel,by constructor <;> decide +kernel⟩
  · exact ⟨19000000,477300,by constructor <;> decide +kernel,by constructor <;> decide +kernel⟩


theorem one_test (a : 9≤j) (b : j≤25) :
    Endpoint j 3339220 0 255000 (bench 9245000 j) ∧ Strength (bench 9245000 j) 1 255000 := by
  rcases (show j=9 ∨ j=10 ∨ j=11 ∨ j=12 ∨ j=13 ∨ j=14 ∨ j=15 ∨ j=16 ∨ j=17 ∨ j=18 ∨ j=19 ∨ j=20 ∨ j=21 ∨ j=22 ∨ j=23 ∨ j=24 ∨ j=25 by omega) with
    rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
  · exact ⟨⟨5000000,458800,by constructor <;> decide +kernel,by constructor <;> decide +kernel⟩,Or.inl ⟨rfl,rfl,by decide +kernel⟩⟩
  · exact ⟨⟨6000000,463500,by constructor <;> decide +kernel,by constructor <;> decide +kernel⟩,Or.inl ⟨rfl,rfl,by decide +kernel⟩⟩
  · exact ⟨⟨7000000,466800,by constructor <;> decide +kernel,by constructor <;> decide +kernel⟩,Or.inl ⟨rfl,rfl,by decide +kernel⟩⟩
  · exact ⟨⟨8000000,468900,by constructor <;> decide +kernel,by constructor <;> decide +kernel⟩,Or.inl ⟨rfl,rfl,by decide +kernel⟩⟩
  · exact ⟨⟨8000000,468900,by constructor <;> decide +kernel,by constructor <;> decide +kernel⟩,Or.inl ⟨rfl,rfl,by decide +kernel⟩⟩
  · exact ⟨⟨10000000,472300,by constructor <;> decide +kernel,by constructor <;> decide +kernel⟩,Or.inl ⟨rfl,rfl,by decide +kernel⟩⟩
  · exact ⟨⟨10000000,472300,by constructor <;> decide +kernel,by constructor <;> decide +kernel⟩,Or.inl ⟨rfl,rfl,by decide +kernel⟩⟩
  · exact ⟨⟨10000000,472300,by constructor <;> decide +kernel,by constructor <;> decide +kernel⟩,Or.inl ⟨rfl,rfl,by decide +kernel⟩⟩
  · exact ⟨⟨10000000,472300,by constructor <;> decide +kernel,by constructor <;> decide +kernel⟩,Or.inl ⟨rfl,rfl,by decide +kernel⟩⟩
  · exact ⟨⟨14000000,475500,by constructor <;> decide +kernel,by constructor <;> decide +kernel⟩,Or.inl ⟨rfl,rfl,by decide +kernel⟩⟩
  · exact ⟨⟨14000000,475500,by constructor <;> decide +kernel,by constructor <;> decide +kernel⟩,Or.inl ⟨rfl,rfl,by decide +kernel⟩⟩
  · exact ⟨⟨14000000,475500,by constructor <;> decide +kernel,by constructor <;> decide +kernel⟩,Or.inl ⟨rfl,rfl,by decide +kernel⟩⟩
  · exact ⟨⟨14000000,475500,by constructor <;> decide +kernel,by constructor <;> decide +kernel⟩,Or.inl ⟨rfl,rfl,by decide +kernel⟩⟩
  · exact ⟨⟨14000000,475500,by constructor <;> decide +kernel,by constructor <;> decide +kernel⟩,Or.inl ⟨rfl,rfl,by decide +kernel⟩⟩
  · exact ⟨⟨19000000,477300,by constructor <;> decide +kernel,by constructor <;> decide +kernel⟩,Or.inl ⟨rfl,rfl,by decide +kernel⟩⟩
  · exact ⟨⟨19000000,477300,by constructor <;> decide +kernel,by constructor <;> decide +kernel⟩,Or.inl ⟨rfl,rfl,by decide +kernel⟩⟩
  · exact ⟨⟨19000000,477300,by constructor <;> decide +kernel,by constructor <;> decide +kernel⟩,Or.inl ⟨rfl,rfl,by decide +kernel⟩⟩


theorem two_test (a : 9≤j) (b : j≤25) :
    Endpoint j 3339220 0 (doubleGain j) (bench 8985000 j) ∧
      Strength (bench 8985000 j) 2 (doubleGain j) := by
  rcases (show j=9 ∨ j=10 ∨ j=11 ∨ j=12 ∨ j=13 ∨ j=14 ∨ j=15 ∨ j=16 ∨ j=17 ∨ j=18 ∨ j=19 ∨ j=20 ∨ j=21 ∨ j=22 ∨ j=23 ∨ j=24 ∨ j=25 by omega) with
    rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
  · exact ⟨⟨5000000,458800,by constructor <;> decide +kernel,by constructor <;> decide +kernel⟩,Or.inr (Or.inl ⟨rfl,rfl,by decide +kernel⟩)⟩
  · exact ⟨⟨6000000,463500,by constructor <;> decide +kernel,by constructor <;> decide +kernel⟩,Or.inr (Or.inr ⟨rfl,rfl,by decide +kernel⟩)⟩
  · exact ⟨⟨7000000,466800,by constructor <;> decide +kernel,by constructor <;> decide +kernel⟩,Or.inr (Or.inr ⟨rfl,rfl,by decide +kernel⟩)⟩
  · exact ⟨⟨8000000,468900,by constructor <;> decide +kernel,by constructor <;> decide +kernel⟩,Or.inr (Or.inr ⟨rfl,rfl,by decide +kernel⟩)⟩
  · exact ⟨⟨8000000,468900,by constructor <;> decide +kernel,by constructor <;> decide +kernel⟩,Or.inr (Or.inr ⟨rfl,rfl,by decide +kernel⟩)⟩
  · exact ⟨⟨10000000,472300,by constructor <;> decide +kernel,by constructor <;> decide +kernel⟩,Or.inr (Or.inr ⟨rfl,rfl,by decide +kernel⟩)⟩
  · exact ⟨⟨10000000,472300,by constructor <;> decide +kernel,by constructor <;> decide +kernel⟩,Or.inr (Or.inr ⟨rfl,rfl,by decide +kernel⟩)⟩
  · exact ⟨⟨10000000,472300,by constructor <;> decide +kernel,by constructor <;> decide +kernel⟩,Or.inr (Or.inr ⟨rfl,rfl,by decide +kernel⟩)⟩
  · exact ⟨⟨10000000,472300,by constructor <;> decide +kernel,by constructor <;> decide +kernel⟩,Or.inr (Or.inr ⟨rfl,rfl,by decide +kernel⟩)⟩
  · exact ⟨⟨14000000,475500,by constructor <;> decide +kernel,by constructor <;> decide +kernel⟩,Or.inr (Or.inr ⟨rfl,rfl,by decide +kernel⟩)⟩
  · exact ⟨⟨14000000,475500,by constructor <;> decide +kernel,by constructor <;> decide +kernel⟩,Or.inr (Or.inr ⟨rfl,rfl,by decide +kernel⟩)⟩
  · exact ⟨⟨14000000,475500,by constructor <;> decide +kernel,by constructor <;> decide +kernel⟩,Or.inr (Or.inr ⟨rfl,rfl,by decide +kernel⟩)⟩
  · exact ⟨⟨14000000,475500,by constructor <;> decide +kernel,by constructor <;> decide +kernel⟩,Or.inr (Or.inr ⟨rfl,rfl,by decide +kernel⟩)⟩
  · exact ⟨⟨14000000,475500,by constructor <;> decide +kernel,by constructor <;> decide +kernel⟩,Or.inr (Or.inr ⟨rfl,rfl,by decide +kernel⟩)⟩
  · exact ⟨⟨19000000,477300,by constructor <;> decide +kernel,by constructor <;> decide +kernel⟩,Or.inr (Or.inr ⟨rfl,rfl,by decide +kernel⟩)⟩
  · exact ⟨⟨19000000,477300,by constructor <;> decide +kernel,by constructor <;> decide +kernel⟩,Or.inr (Or.inr ⟨rfl,rfl,by decide +kernel⟩)⟩
  · exact ⟨⟨19000000,477300,by constructor <;> decide +kernel,by constructor <;> decide +kernel⟩,Or.inr (Or.inr ⟨rfl,rfl,by decide +kernel⟩)⟩


theorem jump_test (a : 10≤j) (b : j≤25) :
    Endpoint j 3339220 0 0 (stepD (bench 8985000 (j-1)) 4009380) := by
  rcases (show j=10 ∨ j=11 ∨ j=12 ∨ j=13 ∨ j=14 ∨ j=15 ∨ j=16 ∨ j=17 ∨ j=18 ∨ j=19 ∨ j=20 ∨ j=21 ∨ j=22 ∨ j=23 ∨ j=24 ∨ j=25 by omega) with
    rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
  · exact ⟨6000000,463500,by constructor <;> decide +kernel,by constructor <;> decide +kernel⟩
  · exact ⟨7000000,466800,by constructor <;> decide +kernel,by constructor <;> decide +kernel⟩
  · exact ⟨8000000,468900,by constructor <;> decide +kernel,by constructor <;> decide +kernel⟩
  · exact ⟨8000000,468900,by constructor <;> decide +kernel,by constructor <;> decide +kernel⟩
  · exact ⟨10000000,472300,by constructor <;> decide +kernel,by constructor <;> decide +kernel⟩
  · exact ⟨10000000,472300,by constructor <;> decide +kernel,by constructor <;> decide +kernel⟩
  · exact ⟨10000000,472300,by constructor <;> decide +kernel,by constructor <;> decide +kernel⟩
  · exact ⟨10000000,472300,by constructor <;> decide +kernel,by constructor <;> decide +kernel⟩
  · exact ⟨14000000,475500,by constructor <;> decide +kernel,by constructor <;> decide +kernel⟩
  · exact ⟨14000000,475500,by constructor <;> decide +kernel,by constructor <;> decide +kernel⟩
  · exact ⟨14000000,475500,by constructor <;> decide +kernel,by constructor <;> decide +kernel⟩
  · exact ⟨14000000,475500,by constructor <;> decide +kernel,by constructor <;> decide +kernel⟩
  · exact ⟨14000000,475500,by constructor <;> decide +kernel,by constructor <;> decide +kernel⟩
  · exact ⟨19000000,477300,by constructor <;> decide +kernel,by constructor <;> decide +kernel⟩
  · exact ⟨19000000,477300,by constructor <;> decide +kernel,by constructor <;> decide +kernel⟩
  · exact ⟨19000000,477300,by constructor <;> decide +kernel,by constructor <;> decide +kernel⟩


theorem later_test (a : 14≤j) (b : j≤25) :
    Endpoint j 3339220 0 255000 (bench 8985000 j) ∧ Strength (bench 8985000 j) 1 255000 := by
  rcases (show j=14 ∨ j=15 ∨ j=16 ∨ j=17 ∨ j=18 ∨ j=19 ∨ j=20 ∨ j=21 ∨ j=22 ∨ j=23 ∨ j=24 ∨ j=25 by omega) with
    rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
  · exact ⟨⟨10000000,472300,by constructor <;> decide +kernel,by constructor <;> decide +kernel⟩,Or.inl ⟨rfl,rfl,by decide +kernel⟩⟩
  · exact ⟨⟨10000000,472300,by constructor <;> decide +kernel,by constructor <;> decide +kernel⟩,Or.inl ⟨rfl,rfl,by decide +kernel⟩⟩
  · exact ⟨⟨10000000,472300,by constructor <;> decide +kernel,by constructor <;> decide +kernel⟩,Or.inl ⟨rfl,rfl,by decide +kernel⟩⟩
  · exact ⟨⟨10000000,472300,by constructor <;> decide +kernel,by constructor <;> decide +kernel⟩,Or.inl ⟨rfl,rfl,by decide +kernel⟩⟩
  · exact ⟨⟨14000000,475500,by constructor <;> decide +kernel,by constructor <;> decide +kernel⟩,Or.inl ⟨rfl,rfl,by decide +kernel⟩⟩
  · exact ⟨⟨14000000,475500,by constructor <;> decide +kernel,by constructor <;> decide +kernel⟩,Or.inl ⟨rfl,rfl,by decide +kernel⟩⟩
  · exact ⟨⟨14000000,475500,by constructor <;> decide +kernel,by constructor <;> decide +kernel⟩,Or.inl ⟨rfl,rfl,by decide +kernel⟩⟩
  · exact ⟨⟨14000000,475500,by constructor <;> decide +kernel,by constructor <;> decide +kernel⟩,Or.inl ⟨rfl,rfl,by decide +kernel⟩⟩
  · exact ⟨⟨14000000,475500,by constructor <;> decide +kernel,by constructor <;> decide +kernel⟩,Or.inl ⟨rfl,rfl,by decide +kernel⟩⟩
  · exact ⟨⟨19000000,477300,by constructor <;> decide +kernel,by constructor <;> decide +kernel⟩,Or.inl ⟨rfl,rfl,by decide +kernel⟩⟩
  · exact ⟨⟨19000000,477300,by constructor <;> decide +kernel,by constructor <;> decide +kernel⟩,Or.inl ⟨rfl,rfl,by decide +kernel⟩⟩
  · exact ⟨⟨19000000,477300,by constructor <;> decide +kernel,by constructor <;> decide +kernel⟩,Or.inl ⟨rfl,rfl,by decide +kernel⟩⟩


#print axioms Insertion.Rows.Scene.bare_test
#print axioms Insertion.Rows.Scene.two_test
#print axioms Insertion.Rows.Scene.jump_test
end Scene
end
end Insertion.Rows
