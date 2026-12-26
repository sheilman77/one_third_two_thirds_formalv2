import NOTT.Layout

namespace Insertion.ToLedger
open Rank Rank.One Ledger.Geometry Ledger.Overlap
set_option autoImplicit false
set_option maxHeartbeats 9000000
set_option maxRecDepth 28000

variable {α : Type} {R : α → α → Prop} {K : Nat} {L : List (α → Int)}
variable {p : Int} {a : Ledger.Data} {g : Nat → α}

theorem flip_space {n u v d : Int} (s : Space n u v d) : Space n v u d := by
  refine ⟨s.basic,by rw [Int.max_comm];exact s.ratio,?_,by rw [Int.add_comm v u];exact s.joint⟩
  rw [Int.max_comm]
  exact s.single

theorem base_space {n u d : Int} (pos : 0 < n) (lo : 1000000*n ≤ u)
    (gap : u ≤ d) : Space n u (1000000*n) d := by
  refine ⟨by omega,by omega,?_,by omega⟩
  intro i j t _
  have g : j ≤ 477300 := by
    simp only [thresholds,List.mem_cons,List.not_mem_nil,or_false,Prod.mk.injEq] at t
    omega
  have v := SpanStep.mono (Int.le_of_lt pos) g
  change SpanStep.mul j n ≤ 477300*n at v
  omega

theorem wait_floor {x : α} (h : Hyp R ↑K L) :
    W R L x ≤ mean L x + ↑L.length := by
  rw [←Int.mul_one (↑L.length:Int),←Finite.const,mean,←Finite.plus]
  apply Finite.mono
  intro e he
  let X := window h.strict (ι:=id) ((h.lists.exactList _).mp he) x
  have q := X.lower.floor
  rw [Rank.wait,X.lower.eq]
  omega

namespace Layout
variable (c : Layout R K L g p a)
include c

theorem neighbor :
    ∃ V d, Space a.N a.W V d ∧ d ≤ 1000000*a.N+10*a.D := by
  obtain ⟨i,v,e⟩ := c.maximum
  obtain ⟨r,q,t,b⟩ := c.next i v
  have z := spacing c.hyp c.pos (c.sorted r (r+1) (by omega) q)
  rw [←c.common] at z
  rw [e]
  rcases t with rfl|rfl
  · exact ⟨_,_,flip_space z,b⟩
  · exact ⟨_,_,z,b⟩

theorem heavy (d : a.D ≤ 149000*a.N) (i : Nat) (u : i < K) :
    ↑L.length < 28*M R L (g i) := by
  obtain ⟨r,q,t,v⟩ := c.next i u
  have z : 100*(mean L (g (r+1))-mean L (g r)) ≤ 249*↑L.length := by
    apply Int.le_of_mul_le_mul_left _ c.pos
    rw [unit,Int.mul_assoc] at v
    rw [Int.mul_left_comm,Int.mul_left_comm p 249,←c.common]
    omega
  have e := c.hyp.incident (c.sorted r (r+1) (by omega) q) z
  rcases t with rfl|rfl
  · exact e.1
  · exact e.2

theorem gap (j : Nat) (v : j ≤ a.last) :
    Space a.N (a.U j) (a.U (j+1)) (a.T (j+1)-a.T j) := by
  by_cases z : j=a.last
  · subst j
    rw [c.bottom]
    apply base_space c.size (c.low _ (by omega))
    rw [c.sentinel,c.time _ v,c.wait _ v,←Int.mul_sub,
        show mean L (g a.last)+↑L.length-(mean L (g a.last)-mean L (back a g a.last)) =
          mean L (back a g a.last)+↑L.length by omega]
    exact Int.mul_le_mul_of_nonneg_left (wait_floor c.hyp) (Int.le_of_lt c.scale_pos)
  rw [c.diff v (by omega),c.wait j v,c.wait _ (by omega),c.common]
  exact spacing c.hyp c.pos (c.ordered (by omega) (by omega))

theorem three (j : Nat) (v : j+3 ≤ a.last) :
    2212500*a.N ≤ a.T (j+3)-a.T j := by
  have q := c.hyp.triple (c.ordered (i:=j+2) (j:=j+3) (by omega) v)
    (c.ordered (i:=j+1) (by omega) (by omega)) (c.ordered (i:=j) (by omega) (by omega))
  have b := Int.mul_le_mul_of_nonneg_left q (Int.le_of_lt c.pos)
  rw [Int.mul_left_comm,Int.mul_left_comm p 10000,←c.common] at b
  rw [c.diff (by omega) v,unit,Int.mul_assoc]
  omega

theorem apart {i j : Nat} (d : i < j) (u : j ≤ a.last)
    (q : a.T j-a.T i < max (a.U i) (a.U j)) :
    Tree.Apart R (back a g j) (back a g i) := by
  obtain ⟨n,b,_⟩ := c.hyp.orientation (c.ordered d u)
  refine ⟨n,?_,b⟩
  intro f
  have t := c.hyp.cmp f
  rw [c.wait i (by omega),c.wait j u,c.diff (by omega) u,
    max_scale (Int.le_of_lt c.scale_pos)] at q
  exact (Int.not_le.mpr q) (Int.mul_le_mul_of_nonneg_left (Int.max_le.mpr ⟨t.2.1,t.1⟩)
    (Int.le_of_lt c.scale_pos))

theorem medium {i : Nat} (d : i ≤ a.last) (u : a.U i ≤ 7500000*a.N) :
    ↑L.length ≤ 14*M R L (back a g i) := by
  apply c.hyp.wait14
  apply Int.le_of_mul_le_mul_left _ c.pos
  rw [Int.mul_left_comm,Int.mul_left_comm p 15,←c.common]
  rw [c.wait _ d,unit,Int.mul_assoc] at u
  omega

#print axioms Insertion.ToLedger.Layout.heavy
#print axioms Insertion.ToLedger.Layout.gap
end Layout
end Insertion.ToLedger
