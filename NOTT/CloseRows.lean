import NOTT.ExactClose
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

inductive NineBound (d : List Nat) : Int → Prop
  | bare (a : NoSides d) : NineBound d 9442000
  | deep (a : NoSides d) (h : DeepNine d) : NineBound d 9245000
  | dense (a : NoSides d) (g : DenseWord d) : NineBound d 8985000
  | ordinary (b : ¬Wing (d.getD 8 0)) : NineBound d 10238000
  | middle (b : PartialNine d) : NineBound d 9970000
  | precise (b : ExactNine d) : NineBound d 9530000

namespace Scene
variable (s : Scene d r)
theorem close (v : r=7) (w : d.length=9) (e : Demand d z) (q : NineBound d m)
    (l : 3≤i) (u : i<d.length) (b : 0<D)
    (p : D*(m-Ranked.outside (d.length-1-i))≤1000000*h) : D*s.H i≤h*s.N := by
  obtain ⟨j,o⟩ := s.delayed v w e
  apply s.lift_span l u o.far (by rw [w];exact o.low) o.in_range _ b p
  rw [w]
  cases q with
  | bare a => exact o.bare a
  | deep a h => exact o.deep a h
  | dense a g =>
    obtain ⟨n,k⟩ := dense_word g
    exact o.dense a k
  | ordinary b => exact o.ordinary b
  | middle b => exact o.partial_bound b
  | precise b => exact o.exact_bound b
end Scene

inductive CloseRule (d : List Nat) (r : Nat) : Form → Prop
  | upper {i z : Nat} {D m h : Int} (v : r=7) (w : d.length=9)
      (e : Demand d z) (q : NineBound d m) (l : 3≤i) (u : i<d.length) (b : 0<D)
      (p : D*(m-Ranked.outside (d.length-1-i))≤1000000*h) :
      CloseRule d r [(H i,D),(T,-h)]

theorem close_standard (d : List Nat) (r : Nat) : Standard (CloseRule d r) d r := by
  intro s _ t
  cases t with
  | upper v w e q l u b p =>
    have := s.close v w e q l u b p
    simp only [value,Finite.cons,Finite.nil,H,s.count_rank,s.total,Int.neg_mul]
    omega
#print axioms Insertion.Rows.close_standard
end
end Insertion.Rows
