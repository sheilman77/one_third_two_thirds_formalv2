import NOTT.DenseStep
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

namespace Delayed
def Tight (j : Nat) (h : Int) :=
  Endpoint j 3339220 0 255000 h ∧ Strength h 1 255000

theorem dense_end (a : 10≤j) (b : j≤13) :
    Tight j (stepD (bench 8985000 (j-1)) 6360000) := by
  rcases (show j=10 ∨ j=11 ∨ j=12 ∨ j=13 by omega) with
    rfl|rfl|rfl|rfl
  · exact ⟨⟨6000000,463500,by constructor <;> decide +kernel,by constructor <;> decide +kernel⟩,Or.inl ⟨rfl,rfl,by decide +kernel⟩⟩
  · exact ⟨⟨7000000,466800,by constructor <;> decide +kernel,by constructor <;> decide +kernel⟩,Or.inl ⟨rfl,rfl,by decide +kernel⟩⟩
  · exact ⟨⟨8000000,468900,by constructor <;> decide +kernel,by constructor <;> decide +kernel⟩,Or.inl ⟨rfl,rfl,by decide +kernel⟩⟩
  · exact ⟨⟨8000000,468900,by constructor <;> decide +kernel,by constructor <;> decide +kernel⟩,Or.inl ⟨rfl,rfl,by decide +kernel⟩⟩


theorem dense_late (l : 11≤j) (u : j≤13) (a : 9≤i) (b : i+2≤j) :
    Endpoint j 3339220 0 0 (stepD (bench 8985000 i) 4009380 + Ranked.outside (j-1-i)) := by
  rcases (show j=11 ∨ j=12 ∨ j=13 by omega) with
    rfl|rfl|rfl
  · have : i=9 := by omega
    subst i
    exact ⟨7000000,466800,by constructor <;> decide +kernel,by constructor <;> decide +kernel⟩
  · rcases (show i=9 ∨ i=10 by omega) with
      rfl|rfl
    all_goals exact ⟨8000000,468900,by constructor <;> decide +kernel,by constructor <;> decide +kernel⟩
  · rcases (show i=9 ∨ i=10 ∨ i=11 by omega) with
      rfl|rfl|rfl
    all_goals exact ⟨8000000,468900,by constructor <;> decide +kernel,by constructor <;> decide +kernel⟩


theorem dense_early (l : 11≤j) (u : j≤13) (a : 9≤i) (b : i+2≤j) :
    Tight j (stepL (firstBound i + Ranked.outside (j-2-i)) 6360000) := by
  rcases (show j=11 ∨ j=12 ∨ j=13 by omega) with
    rfl|rfl|rfl
  · have : i=9 := by omega
    subst i
    exact ⟨⟨7000000,466800,by constructor <;> decide +kernel,by constructor <;> decide +kernel⟩,Or.inl ⟨rfl,rfl,by decide +kernel⟩⟩
  · rcases (show i=9 ∨ i=10 by omega) with
      rfl|rfl
    all_goals exact ⟨⟨8000000,468900,by constructor <;> decide +kernel,by constructor <;> decide +kernel⟩,Or.inl ⟨rfl,rfl,by decide +kernel⟩⟩
  · rcases (show i=9 ∨ i=10 ∨ i=11 by omega) with
      rfl|rfl|rfl
    all_goals exact ⟨⟨8000000,468900,by constructor <;> decide +kernel,by constructor <;> decide +kernel⟩,Or.inl ⟨rfl,rfl,by decide +kernel⟩⟩


#print axioms Insertion.Rows.Scene.Delayed.dense_end
#print axioms Insertion.Rows.Scene.Delayed.dense_early
end Delayed
end Scene
end
end Insertion.Rows
