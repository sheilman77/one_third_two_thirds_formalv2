import NOTT.SidePayments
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

inductive SideRule (d : List Nat) (r : Nat) : Form → Prop
  | span {i j t : Nat} (v : r=7) (m : Demand d t) (a : i≤j) (u : j<d.length) (b : 3≤i) :
      SideRule d r (spanForm i j)
  | triple {z : Nat} (v : r=7) (p : NoSides d) (u : z∈ideals d)
      (a : z.testBit 0=true) (b : z.testBit 1=true) (c : z.testBit 2=true) :
      SideRule d r [(startVar z,3),(lam z,-45)]
  | pair {z n k : Nat} (v : r=7) (u : z∈ideals d) (m : Middle k) (p : Wing (wing k))
      (w : Wing n) (h : Seen d n) (a : Absent d (wing k)) (e : n≠wing k)
      (l : z.testBit 0=true) (o : z.testBit k=true) :
      SideRule d r [(startVar z,2),(lam z,-45)]
  | point {z k : Nat} (v : r=7) (u : z∈ideals d) (m : Middle k) (p : Demand d (wing k))
      (l : z.testBit 0=true) (o : z.testBit k=true) : SideRule d r [(startVar z,1),(lam z,-45)]
  | both (v : r=7) (p : NoSides d) (u : 3∈ideals d) (h : 5∈ideals d) :
      SideRule d r [(T,1967),(lam 3,-90000),(lam 5,-90000)]

theorem side_standard (d : List Nat) (r : Nat) : Standard (SideRule d r) d r := by
  intro s f t
  cases t with
  | span v m a u b => exact s.span_seven v m a u b
  | triple v p u a b c =>
    have := s.all_three v p u a b c
    simp only [value,Finite.cons,Finite.nil,s.startVar_eq,s.lam_eq];omega
  | pair v u m p w h a e l o =>
    have := s.absent_two v u m p w h a e l o
    simp only [value,Finite.cons,Finite.nil,s.startVar_eq,s.lam_eq];omega
  | point v u m p l o =>
    have := s.absent_one v u m p l o
    simp only [value,Finite.cons,Finite.nil,s.startVar_eq,s.lam_eq];omega
  | both v p u h =>
    have := s.both_missing v p u h
    simp only [value,Finite.cons,Finite.nil,s.total,s.lam_eq];omega
#print axioms Insertion.Rows.side_standard
end
end Insertion.Rows
