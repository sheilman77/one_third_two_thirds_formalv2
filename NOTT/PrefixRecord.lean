import NOTT.PrefixSample
import NOTT.Integrated
set_option backward.isDefEq.respectTransparency false

namespace Insertion.Prefix
open Rank Rank.One Finite
set_option autoImplicit false
set_option maxHeartbeats 9000000
set_option maxRecDepth 30000

variable {α : Type} {R : α → α → Prop} {K : Nat} {L : List (α → Int)}
variable {a b : α} {i : Nat} {m : Int} {Q : (α → Prop) → α → Int}

open Ledger.Overlap ToLedger
variable {p : Int} {z : Ledger.Data} {g : Nat → α}

structure Record (R : α → α → Prop) (K : Nat) (L : List (α → Int))
    (g : Nat → α) (p : Int) (z : Ledger.Data) (m : Int) (Q : (α → Prop) → α → Int) : Prop where
  layout : Layout R K L g p z
  unit_eq : 10*m=z.N
  weights : ∀ j, j ≤ z.last → z.L j=Q (ideal z g) (back z g j)
  expected : ∀ j, j ≤ z.last → ↑L.length*z.G j =
    1000000*count L K (charge Q (back z g j) (z.L j))
  values : ∀ j, j ≤ z.last → z.F j*z.N=z.G j*z.N-(z.T j+550000*z.N)*z.L j
  cost : ∀ k, k < z.last → z.C (k+1)=ToLedger.unit p*(link R K L z g k).C
  exact : ∀ k, k < z.last → 0 < z.F (k+1) → ∃ E,
    (link R K L z g k).law.b*E=ToLedger.unit p*(link R K L z g k).law.P*↑L.length

def intersection (z : Ledger.Data) (g : Nat → α) (f : α → Int) (i : Nat) :=
  fun x => ideal z g x ∧ cut f i x

structure Probabilities (K : Nat) (L : List (α → Int)) (g : Nat → α) (z : Ledger.Data)
    (m : Int) (Q : (α → Prop) → α → Int) : Prop where
  uniform : Uniform L K m Q
  nonneg : ∀ j, j ≤ z.last → 0 ≤ Q (ideal z g) (back z g j)
  one : Ledger.total (fun j => Q (ideal z g) (back z g j)) z.last = m
  subsetI : ∀ f ∈ L, ∀ i, i<K → ∀ j, j ≤ z.last → cut f i (back z g j) →
    Q (ideal z g) (back z g j) ≤ Q (intersection z g f i) (back z g j)
  subsetJ : ∀ f ∈ L, ∀ i, i<K → ∀ j, j ≤ z.last →
    Q (cut f i) (back z g j) ≤ Q (intersection z g f i) (back z g j)
  pool : ∀ f ∈ L, ∀ i, i<K →
    Ledger.total (fun j => Q (intersection z g f i) (back z g j)) z.last ≤ m

namespace Record
variable (v : Record R K L g p z m Q)
include v

theorem positive : 0 < m := by have := v.layout.size;have := v.unit_eq;omega

theorem copies : 0 < L.length*K := Nat.mul_pos
  (by have := v.layout.hyp.size;omega) (by have := v.layout.many;omega)

theorem offset_eq : offset z (observe L K z g Q) =
    ↑L.length*↑K - ↑L.length*(↑z.last+1) := by
  have u := v.copies
  simp only [offset,observe,Ledger.Overlap.size]
  rw [←Int.natCast_add_one,Nat.sub_add_cancel u,Int.natCast_mul]

theorem hit_count (j : Nat) :
    Ledger.total (fun r => hit (observe L K z g Q) r j) (observe L K z g Q).endRow =
      ↑L.length*↑K-mean L (back z g j) := by
  rw [←hits v.layout.hyp.lists,←integrate v.copies]
  apply sum_eq
  intro i _
  simp only [hit,observe,bit,decide_eq_true_eq,contained,back]

theorem rank_id (j : Nat) (u : j ≤ z.last) :
    1000000*z.N*(↑L.length*↑K-mean L (back z g j)) =
    1000000*z.N*offset z (observe L K z g Q) + ↑L.length*(1000000*z.N+10*z.D+z.T j) := by
  have e := v.layout.attained
  unfold dev at e
  rw [v.offset_eq,v.layout.time _ u,v.layout.common,
      show 10*z.D = -(ToLedger.unit p*(mean L (g z.last)-↑z.last*↑L.length)) by omega]
  unfold ToLedger.unit
  ipoly

theorem act_id (j : Nat) :
    Ledger.total (fun r => active (observe L K z g Q) r j) (observe L K z g Q).endRow =
    count L K (moving Q (back z g j)) := by
  rw [←integrate v.copies]
  apply sum_eq
  intro i _
  simp only [active,observe,bit,decide_eq_true_eq,moving,back]

theorem wait_id (h : Uniform L K m Q) (j : Nat) (u : j ≤ z.last) :
    1000000*z.N*count L K (moving Q (back z g j)) ≤ ↑L.length*z.U j := by
  have d := active_span v.layout.hyp.strict v.layout.hyp.lists h v.positive (back z g j)
  apply Int.le_trans (Int.mul_le_mul_of_nonneg_left d
    (show 0 ≤ 1000000*z.N by have := v.layout.size;omega))
  rw [v.layout.common,v.layout.wait _ u,ToLedger.unit,
      show ∀ t : Int, 1000000*(p*↑L.length)*t=↑L.length*(1000000*p*t) by intro t;ipoly]
  omega

theorem normalized (q : Probabilities K L g z m Q) : mass z=m := by
  rw [←q.one];exact sum_eq v.weights

theorem scores (q : Probabilities K L g z m Q) : Scores z (observe L K z g Q) := by
  have h := v.layout.hyp
  refine ⟨fun j d => by rw [v.weights j d];exact q.nonneg j d,
    by change 10*mass z=z.N;rw [v.normalized q,v.unit_eq],v.values,⟨h.size,?_,?_,?_,?_,?_,?_,?_,?_⟩⟩
  · intro r j hr hj e
    have l := sample v.copies hr
    rw [v.weights j hj]
    exact q.subsetI _ l.1 _ l.2 _ hj (by unfold cut back;exact of_decide_eq_true e)
  · intro r j hr hj
    have l := sample v.copies hr
    exact q.subsetJ _ l.1 _ l.2 _ hj
  · intro r j hr _
    have l := sample v.copies hr
    exact (possible q.uniform v.positive l.1 l.2 (back z g j)).1
  · intro r hr
    have l := sample v.copies hr
    rw [v.normalized q]
    exact q.pool _ l.1 _ l.2
  · intro j _
    rw [v.normalized q,←show count L K (fun f i => Q (cut f i) (back z g j)) =
      (observe L K z g Q).copies*m from sum_prob h.lists q.uniform _,←integrate v.copies]
    rfl
  · intro j hj
    have t := v.expected j hj
    rw [←integrate v.copies] at t
    exact t
  · intro j hj
    rw [v.hit_count]
    exact v.rank_id _ hj
  · intro j hj
    rw [v.act_id]
    exact v.wait_id q.uniform _ hj

#print axioms Insertion.Prefix.Record.scores
end Record
end Insertion.Prefix
