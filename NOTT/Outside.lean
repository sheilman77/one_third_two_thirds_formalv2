import NOTT.Spread

/- Both outside-point rules follow from the time bound on a positive
   charge and the antichain inequality on the actual extensions. -/
namespace Insertion.ToLedger
open Rank Rank.One Ledger.Geometry Ledger.Overlap
set_option autoImplicit false
set_option maxHeartbeats 9000000
set_option maxRecDepth 28000

variable {α : Type} {R : α → α → Prop} {K : Nat} {L : List (α → Int)}
variable {p : Int} {a : Ledger.Data} {g : Nat → α}

namespace Layout
variable (c : Layout R K L g p a)
include c

theorem positive {j : Nat} (d : 0 < a.F j)
    (w : 0 ≤ a.L j) (e : a.F j*a.N=a.G j*a.N-(a.T j+550000*a.N)*a.L j)
    (r : a.G j*a.N ≤ a.U j*a.L j) :
    a.T j < a.U j ∧ 0 < a.L j := by
  have t := Int.mul_pos d c.size
  have u := c.size
  constructor
  · apply Int.lt_of_not_ge
    intro f
    have := Int.mul_le_mul_of_nonneg_right (show a.U j ≤ a.T j+550000*a.N by omega) w
    omega
  · apply Int.lt_of_not_ge
    intro h
    rw [show a.L j=0 by omega,Int.mul_zero] at e r
    omega

theorem between {i j : Nat} (v : i ≤ j) (d : j ≤ a.last) : a.T i ≤ a.T j := by
  by_cases q : i=j
  · rw [q];omega
  have s := Int.mul_nonneg (Int.le_of_lt c.scale_pos)
    (show 0 ≤ mean L (back a g i)-mean L (back a g j) by have := c.ordered (i:=i) (by omega) d;omega)
  rw [←c.diff (by omega) d] at s
  omega

theorem away {i j : Nat} (v : i < j) (d : j ≤ a.last) (e : a.T j < a.U j) :
    Tree.Apart R (back a g j) (back a g i) := by
  apply c.apart v d
  have := c.between (Nat.zero_le i) (by omega)
  have := c.zero
  omega

theorem mass {i : Nat} (d : a.D ≤ 149000*a.N) :
    ↑L.length ≤ 28*M R L (back a g i) :=
  Int.le_of_lt (c.heavy d _ (by have := c.top;omega))

theorem single_out {k : Nat} (d : a.D ≤ 149000*a.N) (v : k < a.last)
    (e : a.T (k+1) < a.U (k+1)) : BlockProof.Window a.N a.T 0 0 k := by
  have z : Tree.Outside R L (back a g) k 0 [back a g (k+1)] := by
    constructor
    · constructor
      · simp
      · intro x hx y hy
        rw [List.mem_singleton] at hx hy
        rw [hx,hy]
        exact c.hyp.strict.irrefl _
    · intro x hx i hi
      rw [List.mem_singleton.mp hx]
      exact c.away (by omega) v e
    · simp only [Int.natCast_zero,Int.zero_add,Int.one_mul,Finite.cons,Finite.nil,Int.add_zero]
      exact c.mass d
  have q := Tree.supply c.hyp z (fun _ _ a1 _ => c.ordered a1 (by omega))
    (fun _ _ => c.mass d)
  rw [c.common]
  exact Tree.window c.hyp q (fun i j b f => c.track i j b (by omega)) c.pos

theorem pair_out {k r i : Nat} (d : a.D ≤ 149000*a.N) (v : k < a.last)
    (e : a.T (k+1) < a.U (k+1)) (w : r+i+1 ≤ k)
    (u : a.T (r+i+1)-a.T r < a.U r) :
    BlockProof.Window a.N a.T (bonusCase a r) (r+1) i := by
  have z : Tree.Outside R L (fun j => back a g (r+1+j)) i (bonusCase a r)
      [back a g (k+1),back a g r] := by
    constructor
    · have l := c.away (i:=r) (by omega) v e
      refine ⟨by simp [l.1],?_⟩
      intro x hx y hy
      simp only [List.mem_cons,List.not_mem_nil,or_false] at hx hy
      rcases hx with rfl|rfl <;> rcases hy with rfl|rfl <;>
        first | exact c.hyp.strict.irrefl _ | exact l.2.1 | exact l.2.2
    · intro x hx j hj
      simp only [List.mem_cons,List.not_mem_nil,or_false] at hx
      rcases hx with rfl|rfl
      · exact c.away (by omega) v e
      · have f := c.between (i:=r+1+j) (j:=r+i+1) (by omega) (by omega)
        have m := c.apart (i:=r) (j:=r+1+j) (by omega) (by omega) (by omega)
        exact ⟨Ne.symm m.1,m.2.2,m.2.1⟩
    · simp only [Finite.cons,Finite.nil,Int.add_zero]
      have l := c.mass (i:=k+1) d
      unfold bonusCase
      split
      · rename_i h
        have a1 := c.medium (by omega) h
        change 3*(L.length:Int) ≤ _
        omega
      · have a1 := c.mass (i:=r) d
        change 2*(L.length:Int) ≤ _
        omega
  have q := Tree.supply c.hyp z (fun _ _ _ _ => c.ordered (by omega) (by omega))
    (fun _ _ => c.mass d)
  have t := Tree.shorten (i:=r+1) (k:=i) c.track (by omega)
  rw [Nat.zero_add] at t
  rw [c.common]
  exact Tree.window c.hyp q t c.pos

#print axioms Insertion.ToLedger.Layout.single_out
#print axioms Insertion.ToLedger.Layout.pair_out
end Layout
end Insertion.ToLedger
