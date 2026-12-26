import NOTT.ReplayTarget
set_option backward.isDefEq.respectTransparency false

/- Geometry of the graph used by the independent computations.
   Incoming edges delete a maximal bit. A local descent test certifies
   both saturation and coverage for every pair of comparable masks. -/
namespace Insertion.Rows.Graph
open Finite Ideals Tree Transfer Score.Check Replay
set_option autoImplicit false
set_option maxRecDepth 32000
set_option maxHeartbeats 16000000
variable {d : List Nat} {r i j k x y z : Nat} {h : Charges}

def top (d : List Nat) := 2^d.length-1
def ht (d : List Nat) (x : Nat) := (digits d.length x).length
def sub (x y : Nat) := y &&& x=x
instance (x y : Nat) : Decidable (sub x y) := by unfold sub; infer_instance
theorem refl (x : Nat) : sub x x := contained.mpr fun _ u => u
theorem trans (a : sub x y) (b : sub y z) : sub x z :=
  contained.mpr fun i t => contained.mp b i (contained.mp a i t)
theorem antisymm (a : sub x y) (b : sub y x) : x=y :=
  Tree.ext fun i => ⟨contained.mp a i,contained.mp b i⟩

def incoming (d : List Nat) (y : Nat) :=
  (digits d.length y).filter (fun i => decide (free d 0 y i))
def prev (y i : Nat) := y ^^^ 2^i

structure OrderData (d : List Nat) : Prop where
  distinct : (ideals d).Nodup
  start : 0 ∈ ideals d
  final : top d ∈ ideals d
  full : ht d (top d)=d.length
  last : ∀ y ∈ ideals d, sub y (top d)
  edge : ∀ y ∈ ideals d, ∀ i ∈ incoming d y,
    prev y i ∈ ideals d ∧ prev y i<y ∧ sub (prev y i) y ∧
      ht d (prev y i)+1=ht d y ∧ (prev y i).testBit i≠true
  down : ∀ y ∈ ideals d, ∀ x ∈ ideals d, sub x y → x≠y →
    ∃ i ∈ incoming d y, sub x (prev y i)

def checkOrder (d : List Nat) : Option {_s : Unit // OrderData d} := do
  let I := ideals d
  if q : I.Nodup ∧ 0 ∈ I ∧ top d ∈ I ∧ ht d (top d)=d.length then
    if a : ∀ y ∈ I, let t := incoming d y
          sub y (top d) ∧
          (∀ i ∈ t, prev y i ∈ I ∧ prev y i<y ∧ sub (prev y i) y ∧
            ht d (prev y i)+1=ht d y ∧ (prev y i).testBit i≠true) ∧
          (∀ x ∈ I, sub x y → x≠y → ∃ i ∈ t, sub x (prev y i)) then
      return ⟨(),q.1,q.2.1,q.2.2.1,q.2.2.2,fun y v => (a y v).1,
        fun y v => (a y v).2.1,fun y v => (a y v).2.2⟩
    else none
  else none

namespace OrderData
variable (g : OrderData d)
include g

theorem progress (m : x∈ideals d) (n : y∈ideals d) (a : sub x y) :
    x=y ∨ (ht d x<ht d y ∧ ∃ z ∈ ideals d, sub x z ∧ ht d z=ht d x+1 ∧ sub z y) := by
  induction y using Nat.strongRecOn with
  | ind y ih =>
    by_cases e : x=y
    · exact Or.inl e
    obtain ⟨i,b,c⟩ := g.down y n x m a e
    obtain ⟨l,u,t,w,_⟩ := g.edge y n i b
    right
    rcases ih (prev y i) u l c with eq|⟨k,z,v,f,j,p⟩
    · rw [←eq] at w
      exact ⟨by omega,y,n,a,w.symm,refl _⟩
    · exact ⟨by omega,z,v,f,j,trans p t⟩

theorem saturated (m : x∈ideals d) (n : y∈ideals d) (a : sub x y)
    (b : ht d y=ht d x+1) : ∃ i∈incoming d y, prev y i=x := by
  obtain ⟨i,p,v⟩ := g.down y n x m a (by intro e;rw [e] at b;omega)
  obtain ⟨l,_,_,w,_⟩ := g.edge y n i p
  refine ⟨i,p,?_⟩
  rcases g.progress m l v with e|⟨u,_⟩
  · exact e.symm
  omega
end OrderData

#eval (checkOrder [0,0,1,3,5,15,15,15,31]).isSome
#print axioms Insertion.Rows.Graph.OrderData.progress
#print axioms Insertion.Rows.Graph.OrderData.saturated
end Insertion.Rows.Graph
