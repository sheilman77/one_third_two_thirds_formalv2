import NOTT.FirstTime
import NOTT.BalanceRows
set_option backward.isDefEq.respectTransparency false
namespace Insertion.Rows
open Rank Rank.One Finite Ideals Classical Tree Certificate
noncomputable section
set_option autoImplicit false
set_option maxRecDepth 32000
set_option maxHeartbeats 12000000
variable {d : List Nat} {r n i j k z : Nat}

open Opening

def ExactlyTwo (d : List Nat) (r : Nat) :=
  r≠0 ∧ 1<d.length ∧ d.getD 0 0=0 ∧ d.getD 1 0=0 ∧
    ∀ i, 2≤i → i<d.length → d.getD i 0≠0

namespace Scene
variable (s : Scene d r)
theorem positive : 0<s.N := s.prof.hyp.size
theorem plenty : 40≤s.K := s.many

theorem distinct (e : i<j) (u : j<s.K) : s.g i≠s.g j :=
  (s.prof.hyp.orientation (s.prof.sorted i j e u)).1

theorem rare (e : i<j) (u : j<s.K) : Rank.rare s.L (s.g i) (s.g j) :=
  (s.prof.hyp.orientation (s.prof.sorted i j e u)).2.2

theorem no_min (h : r≠0) (l : d.length≤i) (u : i<s.K) :
    digit s.R s.g i≠0 := by
  have b := s.mode.allow l u
  intro e
  rw [e] at b
  by_cases k : r=7
  · simp [Tree.allowed,k] at b
  simp [Tree.allowed,k,h] at b
  split at b <;> first | omega | (split at b <;> omega)

theorem two_min (p : ExactlyTwo d r) :
    MinPt s.R (s.g 0) ∧ MinPt s.R (s.g 1) ∧
    ∀ x, MinPt s.R x → x=s.g 0 ∨ x=s.g 1 := by
  obtain ⟨h,t,a,b,c⟩ := p
  rw [s.letter (by omega : 0<d.length)] at a
  rw [s.letter t] at b
  refine ⟨(minimal_iff s.prof).mp a,(minimal_iff s.prof).mp b,?_⟩
  intro x u
  obtain ⟨i,v,rfl⟩ := s.prof.cover x
  have w := (minimal_iff s.prof).mpr u
  have l := Nat.lt_of_not_ge (fun q => s.no_min h q v w)
  by_cases e : 2≤i
  · exact False.elim (c i e l ((s.letter l).trans w))
  rcases (show i=0 ∨ i=1 by omega) with rfl|rfl <;> simp

theorem first_max (p : ExactlyTwo d r) : 100000*s.H 0≤150083*s.N := by
  obtain ⟨a,b,v⟩ := s.two_min p
  have l : 1<s.K := by have := s.plenty;omega
  have m := s.distinct (by decide : 0<1) l
  have e := (options s.world everything (avail a trivial) (avail b trivial) m).2
    (fun x u => v x (fun i => u.2 i trivial))
  have t := before_cap s.world (above everything (avail b trivial))
    ⟨trivial,m⟩ (fun h => h.2 rfl) (s.rare (by decide : 0<1) l)
  have g : remaining s.R s.A s.K s.L full=s.N := s.world.initial
  unfold Scene.N at g
  rw [g] at e
  have q := (duration_bound s.world everything (avail a trivial)
    (h:=6663) (m:=10000) (by decide) (by rw [g];omega)).1
  rw [duration s.world,g] at q
  unfold Scene.H Scene.N
  have n := s.positive
  unfold Scene.N at n
  omega

end Scene
inductive MinRule (d : List Nat) (r : Nat) : Form → Prop
  | first (v : ExactlyTwo d r) : MinRule d r [(H 0,100000),(T,-150083)]

theorem min_standard (d : List Nat) (r : Nat) : Standard (MinRule d r) d r := by
  intro s _ q
  cases q with
  | first v =>
    simp only [value,Finite.cons,Finite.nil,H,s.count_rank,s.total]
    have := s.first_max v
    omega
#print axioms Insertion.Rows.min_standard
end
end Insertion.Rows
