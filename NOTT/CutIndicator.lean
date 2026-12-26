import NOTT.CutMoments
import NOTT.RaceBound
set_option backward.isDefEq.respectTransparency false
/- Putting a specified point before the cut is positively associated
   with choosing x immediately after the pivot. -/
namespace Insertion.Cuts
open Rank Finite Ideals Classical
noncomputable section
set_option autoImplicit false
set_option maxHeartbeats 12000000
set_option maxRecDepth 30000
variable {α : Type} {R : α → α → Prop} {A : List α} {U V H J : α → Prop}
variable {x y a b : α} {K : Nat} {L : List (α → Int)}

open Ranked (rev dual)
variable {t : α} {m : Nat}

def tagged (E : Weight α) (b : α) (U : α → Prop) := if U b then E U else 0
def atom (b : α) (v : α) := v=b

theorem flag {E : Weight α} (e : Counter R A E) (b : α) :
    Timed R empty E (tagged E b) := by
  constructor
  · intro U d _
    unfold tagged
    split
    · exact Int.le_of_lt (e.pos d)
    exact Int.le_refl _
  intro U V d v _ f
  by_cases q : U b
  · simp only [tagged,if_pos q,if_pos (f _ q)]
    rw [Int.mul_comm]
    exact Int.le_refl _
  rw [tagged,if_neg q,Int.zero_mul]
  apply Int.mul_nonneg _ (Int.le_of_lt (e.pos d))
  unfold tagged
  split
  · exact Int.le_of_lt (e.pos v)
  exact Int.le_refl _

theorem tagged_sum (R : α → α → Prop) (A : List α) (a x b : α) (E F : Weight α) :
    sum A R a x empty (tagged E b) F=sum A R a x (atom b) E F := by
  apply equal
  intro U _
  by_cases c : Cut R a x (atom b) U
  · rw [mass,mass,if_pos c,if_pos c.plain,tagged,if_pos (c.extra b rfl)]
  rw [mass,mass,if_neg c]
  split
  · rename_i h
    have q : ¬U b := fun v => c (h.require (fun t z => (show t=b from z).symm ▸ v))
    rw [tagged,if_neg q,Int.zero_mul]
  rfl

variable (w : World R A K L)
include w

theorem association (n : a≠x) (b : α) :
    collect L a x (atom b) (fun _ => 1)*collect L a x empty (next a x)≤
    collect L a x empty (fun _ => 1)*collect L a x (atom b) (next a x) := by
  rw [counts w n,adjacency w n,counts w n,adjacency w n,←tagged_sum,←tagged_sum]
  exact near w.counter w.dual_world.counter n (flag w.counter b)

theorem partition (u : R a x) (e : a≠b) (f : Trial α) :
    collect L a x (atom b) f+collect L a b empty f=tally L f := by
  unfold collect
  rw [←plus]
  apply equal
  intro g v
  have p := (w.lists.exactList _).mp v
  have z : g a≠g b := fun h => e (p.unique h)
  have h : selected a x (atom b) g ↔ g b<g a :=
    ⟨fun t => t.2 b rfl,fun h => ⟨p.respects u,fun t k => by rw [show t=b from k];exact h⟩⟩
  have q : selected a b empty g ↔ g a<g b :=
    ⟨And.left,fun h => ⟨h,fun _ t => False.elim t⟩⟩
  simp only [h,q]
  split <;> split <;> omega

theorem simple_all (u : R a x) (f : Trial α) : collect L a x empty f=tally L f := by
  apply equal
  intro g v
  exact if_pos ⟨((w.lists.exactList _).mp v).respects u,fun _ t => False.elim t⟩

theorem opposite (u : R a x) (e : a≠b) :
    (↑L.length:Int)*collect L a b empty (next a x) ≤
      collect L a b empty (fun _ => 1)*tally L (next a x) := by
  have z := association w (x:=x) (a:=a) (fun h => w.strict.irrefl _ (h ▸ u)) b
  rw [simple_all w u,simple_all w u,const,Int.mul_one] at z
  have t := partition w u e (fun _ => 1)
  rw [const,Int.mul_one] at t
  have p := partition w u e (next a x)
  rw [show collect L a x (atom b) (fun _ => 1)=↑L.length-collect L a b empty (fun _ => 1)
        by omega,show collect L a x (atom b) (next a x)=
          tally L (next a x)-collect L a b empty (next a x) by omega,
      Int.sub_mul,Int.mul_sub] at z
  omega

#print axioms Insertion.Cuts.opposite
end
end Insertion.Cuts
