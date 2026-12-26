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

def critical (j : Nat) : Int :=
  if j=10 then stepD 9530000 5360000
  else if j=11 then stepL (stepL 9530000 7030160) 5360000
  else stepL (bench 9530000 (j-1)) 5360000

theorem exact_left (a : 10≤j) (b : j≤25) :
    Endpoint j 2670160 84531 0 (stepL (bench 9530000 (j-1)) 6360000) := by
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


theorem exact_right (a : 10≤j) (b : j≤25) :
    ∃ b : Int, 5360000<critical j ∧
      (6674*3337)*1000000000000≤(10000*3326)*(critical j-5360000)*b ∧
      Endpoint j 3339220 b 0 (critical j) := by
  rcases (show j=10 ∨ j=11 ∨ j=12 ∨ j=13 ∨ j=14 ∨ j=15 ∨ j=16 ∨ j=17 ∨ j=18 ∨ j=19 ∨ j=20 ∨ j=21 ∨ j=22 ∨ j=23 ∨ j=24 ∨ j=25 by omega) with
    rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
  · exact ⟨120877,by decide +kernel,by decide +kernel,⟨6000000,463500,by constructor <;> decide +kernel,by constructor <;> decide +kernel⟩⟩
  · exact ⟨113419,by decide +kernel,by decide +kernel,⟨7000000,466800,by constructor <;> decide +kernel,by constructor <;> decide +kernel⟩⟩
  · exact ⟨101626,by decide +kernel,by decide +kernel,⟨8000000,468900,by constructor <;> decide +kernel,by constructor <;> decide +kernel⟩⟩
  · exact ⟨88444,by decide +kernel,by decide +kernel,⟨8000000,468900,by constructor <;> decide +kernel,by constructor <;> decide +kernel⟩⟩
  · exact ⟨80038,by decide +kernel,by decide +kernel,⟨10000000,472300,by constructor <;> decide +kernel,by constructor <;> decide +kernel⟩⟩
  · exact ⟨71343,by decide +kernel,by decide +kernel,⟨10000000,472300,by constructor <;> decide +kernel,by constructor <;> decide +kernel⟩⟩
  · exact ⟨65543,by decide +kernel,by decide +kernel,⟨10000000,472300,by constructor <;> decide +kernel,by constructor <;> decide +kernel⟩⟩
  · exact ⟨60078,by decide +kernel,by decide +kernel,⟨10000000,472300,by constructor <;> decide +kernel,by constructor <;> decide +kernel⟩⟩
  · exact ⟨55765,by decide +kernel,by decide +kernel,⟨14000000,475500,by constructor <;> decide +kernel,by constructor <;> decide +kernel⟩⟩
  · exact ⟨51796,by decide +kernel,by decide +kernel,⟨14000000,475500,by constructor <;> decide +kernel,by constructor <;> decide +kernel⟩⟩
  · exact ⟨49018,by decide +kernel,by decide +kernel,⟨14000000,475500,by constructor <;> decide +kernel,by constructor <;> decide +kernel⟩⟩
  · exact ⟨46397,by decide +kernel,by decide +kernel,⟨14000000,475500,by constructor <;> decide +kernel,by constructor <;> decide +kernel⟩⟩
  · exact ⟨43441,by decide +kernel,by decide +kernel,⟨14000000,475500,by constructor <;> decide +kernel,by constructor <;> decide +kernel⟩⟩
  · exact ⟨41310,by decide +kernel,by decide +kernel,⟨19000000,477300,by constructor <;> decide +kernel,by constructor <;> decide +kernel⟩⟩
  · exact ⟨38865,by decide +kernel,by decide +kernel,⟨19000000,477300,by constructor <;> decide +kernel,by constructor <;> decide +kernel⟩⟩
  · exact ⟨37078,by decide +kernel,by decide +kernel,⟨19000000,477300,by constructor <;> decide +kernel,by constructor <;> decide +kernel⟩⟩


theorem earlier_many (a : 11≤j) (b : j≤25) :
    Endpoint j 2670160 42266 0 (bench 9530000 j) := by
  rcases (show j=11 ∨ j=12 ∨ j=13 ∨ j=14 ∨ j=15 ∨ j=16 ∨ j=17 ∨ j=18 ∨ j=19 ∨ j=20 ∨ j=21 ∨ j=22 ∨ j=23 ∨ j=24 ∨ j=25 by omega) with
    rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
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


theorem later_many (a : 14≤j) (b : j≤25) :
    Endpoint j 3339220 84531 0 (bench 9530000 j) := by
  rcases (show j=14 ∨ j=15 ∨ j=16 ∨ j=17 ∨ j=18 ∨ j=19 ∨ j=20 ∨ j=21 ∨ j=22 ∨ j=23 ∨ j=24 ∨ j=25 by omega) with
    rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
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


theorem tight_many (l : 11≤j) (u : j≤13) (a : 9≤i) (b : i+2≤j) :
    Endpoint j 3339220 84531 0
      (stepN (stepL (bench 9530000 i) 5360000) 5360000 + Ranked.outside (j-2-i)) := by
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


theorem critical_11 : critical 11≤stepD (bench 9530000 10) 5360000 := by decide +kernel

#print axioms Insertion.Rows.Scene.exact_right
#print axioms Insertion.Rows.Scene.tight_many
end Scene
end
end Insertion.Rows
