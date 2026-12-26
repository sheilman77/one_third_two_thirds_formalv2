import NOTT.WingMiss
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

theorem common10 (w : Wing z) (a : 9≤j) (b : j≤25) :
    Endpoint j (capM z) (capB z) 0 (bench 10238000 j) := by
  rcases w with rfl|rfl
  · rcases (show j=9 ∨ j=10 ∨ j=11 ∨ j=12 ∨ j=13 ∨ j=14 ∨ j=15 ∨ j=16 ∨ j=17 ∨ j=18 ∨ j=19 ∨ j=20 ∨ j=21 ∨ j=22 ∨ j=23 ∨ j=24 ∨ j=25 by omega) with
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
  · rcases (show j=9 ∨ j=10 ∨ j=11 ∨ j=12 ∨ j=13 ∨ j=14 ∨ j=15 ∨ j=16 ∨ j=17 ∨ j=18 ∨ j=19 ∨ j=20 ∨ j=21 ∨ j=22 ∨ j=23 ∨ j=24 ∨ j=25 by omega) with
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


theorem common9 (w : Wing z) (a : 9≤j) (b : j≤25) :
    Endpoint j (capM z) (capC z) 0 (bench 9970000 j) := by
  rcases w with rfl|rfl
  · rcases (show j=9 ∨ j=10 ∨ j=11 ∨ j=12 ∨ j=13 ∨ j=14 ∨ j=15 ∨ j=16 ∨ j=17 ∨ j=18 ∨ j=19 ∨ j=20 ∨ j=21 ∨ j=22 ∨ j=23 ∨ j=24 ∨ j=25 by omega) with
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
  · rcases (show j=9 ∨ j=10 ∨ j=11 ∨ j=12 ∨ j=13 ∨ j=14 ∨ j=15 ∨ j=16 ∨ j=17 ∨ j=18 ∨ j=19 ∨ j=20 ∨ j=21 ∨ j=22 ∨ j=23 ∨ j=24 ∨ j=25 by omega) with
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


theorem left9 (a : 9≤j) (b : j≤25) :
    Endpoint j 2670160 84531 0 (bench 9970000 j) := by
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


theorem right9 (a : 10≤j) (b : j≤25) :
    Endpoint j 3339220 169062 0 (stepL (bench 9970000 (j-1)) 6360000) := by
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


#print axioms Insertion.Rows.Scene.common10
#print axioms Insertion.Rows.Scene.right9
end Scene
end
end Insertion.Rows
