import NOTT.WingTail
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

def capM (z : Nat) : Int := if z=5 then 3339220 else 2670160
def capB (z : Nat) : Int := if z=5 then 169062 else 84531
def capC (z : Nat) : Int := if z=5 then 84531 else 42266
def focus (z : Nat) := if z=5 then 2 else 1
def rootIndex (z : Nat) := if z=5 then 3 else 4

theorem kind (t : Wing z) :
    Middle (focus z) ∧ 1≤focus z ∧ focus z≤2 ∧ z=wing (focus z) := by
  rcases t with rfl|rfl <;> unfold Middle <;> decide

namespace Scene
variable {s : Scene d r}

namespace Delayed
variable (p : s.Delayed j)
include p

theorem time_cap : 1000000*s.last j≤capM (s.digitAt j)*s.N := by
  rcases p.side with e|e
  · rw [e];have h := s.max_left (i:=j) p.mode (fun x => (s.wing_pred (k:=1) e x).mp)
    change _≤2670160*s.N;omega
  rw [e];exact p.time

theorem gate_lives (u : Middle i) :
    let V := s.onPair i
    Below (Ranked.rev s.R) V ∧ Available s.R V (s.g (3-i)) ∧
    3326*s.rem V≤6674*s.rem (drop V (s.g (3-i))) ∧ 10000*s.rem V≤3337*s.N := by
  have h := s.gate p.mode u
  have f := s.triple_near p.mode
  dsimp -failIfUnchanged only
  rw [h.next]
  refine ⟨h.down,h.live,?_⟩
  rcases u with rfl|rfl
  · exact ⟨f.test,f.lt⟩
  exact ⟨f.sest,f.ls⟩

theorem miss_one (l : 3≤i) (t : i<j) (e : s.Prior k i) :
    1000000*s.missed i j≤capB (s.digitAt j)*s.N := by
  have w := p.in_range
  have b := e.2.2
  have x := s.outside_three l (by omega)
  have a := s.outside_three e.1 (by omega)
  have o := s.missed_races (j:=j) p.mode l (by omega)
  rcases p.side with f|f
  · obtain ⟨d,y,h,r⟩ := p.gate_lives (i:=2) (Or.inr rfl)
    have g := Cuts.tail_two s.world d y h (x:=s.g i) ⟨x.1.1,x.2⟩ ⟨a.1.1,a.2⟩ e.2.1
    rw [show (3:Nat)-2=1 by decide] at g
    dsimp -failIfUnchanged only at o
    rw [f,o.2 f]
    change 1000000*Cuts.race s.R s.A s.K s.L (s.g i) (s.g 1) (s.onPair 2)≤84531*s.N
    unfold rem at r
    have := s.positive;omega
  obtain ⟨d,y,h,r⟩ := p.gate_lives (i:=1) (Or.inl rfl)
  have g := Cuts.tail_two s.world d y h (x:=s.g i) x.1 a.1 e.2.1
  rw [show (3:Nat)-1=2 by decide] at g
  dsimp -failIfUnchanged only at o
  rw [f,o.1 f]
  change 1000000*(2*Cuts.race s.R s.A s.K s.L (s.g i) (s.g 2) (s.onPair 1))≤169062*s.N
  unfold rem at r
  have := s.positive;omega

theorem miss_two {u : Nat} (l : 3≤i) (t : i<j) (e : s.Prior k i)
    (e1 : s.Prior u i) (n : k≠u) : 1000000*s.missed i j≤capC (s.digitAt j)*s.N := by
  have w := p.in_range
  have b := e.2.2
  have b1 := e1.2.2
  have x := s.outside_three l (by omega)
  have a := s.outside_three e.1 (by omega)
  have g1 := s.outside_three e1.1 (by omega)
  have ne : s.g k≠s.g u := fun h => n (Tree.inject s.prof (by change k<s.K;omega)
    (by change u<s.K;omega) h)
  have o := s.missed_races (j:=j) p.mode l (by omega)
  rcases p.side with f|f
  · obtain ⟨d,y,h,r⟩ := p.gate_lives (i:=2) (Or.inr rfl)
    have g := Cuts.tail_three s.world d y h (x:=s.g i) ⟨x.1.1,x.2⟩ ⟨a.1.1,a.2⟩
      ⟨g1.1.1,g1.2⟩ e.2.1 e1.2.1 ne
    rw [show (3:Nat)-2=1 by decide] at g
    dsimp -failIfUnchanged only at o
    rw [f,o.2 f]
    change 1000000*Cuts.race s.R s.A s.K s.L (s.g i) (s.g 1) (s.onPair 2)≤42266*s.N
    unfold rem at r
    have := s.positive;omega
  obtain ⟨d,y,h,r⟩ := p.gate_lives (i:=1) (Or.inl rfl)
  have g := Cuts.tail_three s.world d y h (x:=s.g i) x.1 a.1 g1.1 e.2.1 e1.2.1 ne
  rw [show (3:Nat)-1=2 by decide] at g
  dsimp -failIfUnchanged only at o
  rw [f,o.1 f]
  change 1000000*(2*Cuts.race s.R s.A s.K s.L (s.g i) (s.g 2) (s.onPair 1))≤84531*s.N
  unfold rem at r
  have := s.positive;omega

#print axioms Insertion.Rows.Scene.Delayed.miss_one
#print axioms Insertion.Rows.Scene.Delayed.miss_two
end Delayed
end Scene
end
end Insertion.Rows
