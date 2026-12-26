import NOTT.Sparse

/- Common rows of convert, with individual denominators cleared.
   Labels i,j are zero-based. Form.valid allows any further positive
   scaling needed to put all rows over one denominator. -/
namespace Insertion.Score
open Rank Rank.One Ranked Trace Certificate Finite Classical
noncomputable section
set_option autoImplicit false
set_option maxHeartbeats 10000000
set_option maxRecDepth 32000
variable {α : Type} {R : α → α → Prop} {D : α → Prop} {A : List α}
variable {K : Nat} {L : List (α → Int)} {g : Nat → α} {i j k n : Nat}

def reversal (x y : α) : Form α := ⟨-10000,[(.earlier y x,30000)],11⟩
def ub (i : Nat) (x : α) : Form α := ⟨-(100*↑i+236),[(.rank x,100)],0⟩
def gap (x y : α) : Form α := ⟨13293,[(.rank x,20000),(.rank y,-20000)],0⟩
def wg (x y z : α) : Form α :=
  ⟨4416,[(.rank x,10000),(.rank y,-10000),(.rank z,930),(.last z,-930)],0⟩
def vg (x y : α) : Form α :=
  ⟨3889,[(.rank x,10728),(.rank y,-9272),(.last x,-728),(.last y,-728)],0⟩
def succRow (x y : α) : Form α := ⟨0,[(.rank x,2),(.rank y,-1),(.last x,-1)],0⟩
def endRow (i : Nat) (x : α) : Form α :=
  ⟨-(10000*↑i+29184),[(.rank x,10930),(.last x,-930)],0⟩
def span (n : Nat) (x y : α) : Form α :=
  ⟨outside n,[(.rank x,1000000),(.rank y,-1000000)],0⟩

variable (h : Profile R K L g) (D : α → Prop)
include h

theorem reversal_ok (s : i<j) (v : j<K) :
    (reversal (g i) (g j)).bound R D L := by
  have t := (h.hyp.orientation (h.sorted _ _ s v)).2.2
  unfold rare at t
  simp only [Form.bound,cost,reversal,cons,Finite.nil,earlier_eq]
  omega

theorem ub_ok (v : i<K) : (ub i (g i)).bound R D L := by
  have e := (h.bounds v).1.2
  unfold Ranked.error at e
  simp only [Form.bound,cost,ub,cons,Finite.nil,rank_eq,Int.neg_mul,Int.add_mul,
    Int.mul_assoc]
  omega

theorem gap_ok (s : i<j) (v : j<K) : (gap (g i) (g j)).bound R D L := by
  have e := (h.gaps s v).basic
  simp only [Form.bound,cost,gap,cons,Finite.nil,rank_eq]
  omega

theorem wg_ok (s : i<j) (v : j<K) (b : k=i ∨ k=j) :
    (wg (g i) (g j) (g k)).bound R D L := by
  have e := (h.gaps s v).lines 1000000 441600 (by decide)
    (by have := (h.hyp.waits (g i)).1;change 1000000*(L.length:Int) ≤ _;omega)
  change 441600*(L.length:Int)+93000*max _ _ ≤ _ at e
  simp only [Form.bound,cost,wg,cons,Finite.nil,rank_eq,last_eq]
  rcases b with rfl|rfl <;> omega

theorem vg_ok (s : i<j) (v : j<K) : (vg (g i) (g j)).bound R D L := by
  have e := (h.gaps s v).both
  simp only [Form.bound,cost,vg,cons,Finite.nil,rank_eq,last_eq]
  omega

theorem succ_ok {x y : α} (p : R x y) : (succRow x y).bound R D L := by
  have e := Pair.wait_gap h.hyp.strict h.hyp.lists p
  rw [Pair.D_eq] at e
  simp only [Form.bound,cost,succRow,cons,Finite.nil,rank_eq,last_eq,mean]
  omega

theorem end_ok (v : i+1<K) : (endRow i (g i)).bound R D L := by
  have e := h.end_bound v
  simp only [Form.bound,cost,endRow,cons,Finite.nil,rank_eq,last_eq,
    Int.neg_mul,Int.add_mul]
  omega

theorem span_ok {x : α} (v : i+n<K) (f : Far R g x i n) :
    (span n (g i) (g (i+n))).bound R D L := by
  have e := h.span v f
  simp only [Form.bound,cost,span,cons,Finite.nil,rank_eq]
  omega

#print axioms Insertion.Score.reversal_ok
#print axioms Insertion.Score.ub_ok
#print axioms Insertion.Score.gap_ok
#print axioms Insertion.Score.wg_ok
#print axioms Insertion.Score.vg_ok
#print axioms Insertion.Score.succ_ok
#print axioms Insertion.Score.end_ok
#print axioms Insertion.Score.span_ok
end
end Insertion.Score
