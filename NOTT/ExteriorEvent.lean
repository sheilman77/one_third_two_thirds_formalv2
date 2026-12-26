import NOTT.DuoRows
set_option backward.isDefEq.respectTransparency false
/- The sum over initial-run coordinates whose mask omits label two
   counts every listing that uses an exterior point before that label. -/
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

def omissions (d : List Nat) := (ideals d).filter (fun z => !z.testBit 1)

namespace Scene
variable (s : Scene d r)
def escaped := tally (omissions d) (fun z => s.data (run z))

theorem escaped_eq (a : 1<d.length) (l : (omissions d).Nodup) :
    s.escaped=tally s.L (fun f => if initialRun s.D f (s.g 1) then 0 else 1) := by
  change tally (omissions d) (fun z =>
    tally s.L (fun f => if s.labels z=initialRun s.D f then 1 else 0))=_
  rw [swap]
  apply equal
  intro f v
  let y : Quota s.R s.g d.length :=
    ⟨initialRun s.D f,run_ideal ((s.world.lists.exactList _).mp v) s.D,fun _ t => t.1⟩
  have e : code y ∈ ideals d := by have q := represented y;rwa [s.shape] at q
  have t : code y ∈ omissions d ↔ ¬initialRun s.D f (s.g 1) := by
    rw [omissions,List.mem_filter,and_iff_right e,Bool.not_eq_eq_eq_not]
    change (code y).testBit 1=false ↔ ¬y.has (s.g 1)
    rw [←inside_code a]
    simp
  have m : tally (omissions d) (fun z => if s.labels z=initialRun s.D f then 1 else 0)=
      tally (omissions d) (fun z => @ite Int (z=code y) (Classical.propDecidable _) 1 0) := by
    apply equal
    intro z b
    obtain ⟨x,rfl⟩ := s.decode (List.mem_filter.mp b).1
    change (if members s.g d.length (code x)=y.has then (1:Int) else 0)=_
    rw [members_code]
    have q : x.has=y.has ↔ x=y :=
      ⟨fun u => Trace.same (fun i => by rw [u]),fun r => r ▸ rfl⟩
    simp only [q,exact_code]
  rw [m,pick l]
  by_cases j : initialRun s.D f (s.g 1)
  · rw [if_neg (fun h => (t.mp h) j),if_pos j]
  rw [if_pos (t.mpr j),if_neg j]

theorem escaped_nn : 0≤s.escaped := by
  apply Finite.positive
  intro z _
  change 0≤tally s.L (fun f => if s.labels z=initialRun s.D f then 1 else 0)
  exact Finite.positive (fun _ _ => by split <;> omega)

theorem escape_bound (a : 1<d.length) (l : (omissions d).Nodup)
    (b : ∀ x, s.R x (s.g j) → x=s.g 0 ∨ x=s.g 1)
    (c : s.R (s.g 0) (s.g i)) (t : s.R (s.g 1) (s.g i) ∨ (d.length≤i ∧ i<s.K)) :
    s.missed i j≤s.escaped := by
  rw [s.escaped_eq a l]
  apply Finite.mono
  intro f v
  have h := (s.world.lists.exactList _).mp v
  by_cases q : initialRun s.D f (s.g 1)
  · have z : f (s.g 1)<f (s.g i) := by
      rcases t with k|⟨m,u⟩
      · exact h.respects k
      exact q.2 _ (fun r => Nat.not_lt.mpr m ((named_iff s.prof s.room u).mp r))
    have e : Ideals.Sub (preds s.R (s.g j)) (Cuts.past (s.g i) f) := by
      intro x u
      rcases b x u with rfl|rfl
      · exact h.respects c
      exact z
    rw [if_pos q,if_neg (Classical.not_not.mpr e)]
    exact Int.le_refl _
  rw [if_neg q]
  split <;> omega
#print axioms Insertion.Rows.Scene.escape_bound
end Scene
end
end Insertion.Rows
