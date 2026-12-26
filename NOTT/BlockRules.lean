import NOTT.BlockVector
import NOTT.Edges

/- Soundness of every nonrecursive row of the Appendix C.3 checker.
   The comparison path is only used to identify pairs. -/
namespace Insertion.Tree.Vector
open Span
set_option autoImplicit false
set_option maxHeartbeats 7000000
set_option maxRecDepth 24000

structure Rules (z : Tree.Vector) (n : Nat) (s b : Int) : Prop where
  floor : ∀ i, i < n → 13293*s ≤ 20000*z.gap i 1
  mass : ∀ i, i ≤ n → s ≤ 28*z.mass i
  wait : ∀ i k : Nat, i ≤ n →
    2*(↑k+1)*s ≤ 2*z.wait i+↑k*(↑k+1)*z.mass i
  edge : ∀ i, i < n → Rank.Edge s (z.gap i 1) (z.mass i) (z.mass (i+1))
    (z.wait i) (z.wait (i+1))
  mid : ∀ i, i+2 ≤ n → z.rel i 2 → 31487*s ≤ 10000*z.gap i 2+69000*z.mass (i+1)
  cmp : ∀ i k, i+k ≤ n → z.rel i k →
    z.wait i ≤ z.gap i k ∧ z.wait (i+k) ≤ z.gap i k ∧
    2666666*s ≤ 1000000*z.gap i k+1000000*(z.mass i+z.mass (i+k)) ∧
    3166666*s ≤ 1000000*z.gap i k+1500000*(z.mass i+z.mass (i+k)) ∧
    4000000*s ≤ 1000000*z.gap i k+2500000*(z.mass i+z.mass (i+k)) ∧
    4666666*s ≤ 1000000*z.gap i k+3500000*(z.mass i+z.mass (i+k))
  anti : ∀ i k, 1 ≤ k → k ≤ 3 → i+k ≤ n → (2 ≤ k → ¬z.rel i 2) →
    (3 ≤ k → ¬z.rel i 3 ∧ ¬z.rel (i+1) 2) →
    1000000*sum z.mass i (k+1) ≤ 964286*s-35714*b

variable {z : Tree.Vector} {n i k : Nat} {s b : Int} {h : Path}

theorem ask2 (v : Agrees h z.code) (p : h (2*i)=some false) : ¬ z.rel i 2 := by
  have u := ask v (i:=i) (k:=2) (b:=false) (by decide) (by decide) (by
    rw [show 2*i+2-2=2*i by omega];exact p)
  simp only [Bool.false_eq_true] at u
  exact u.mp

theorem request (v : Agrees h z.code) (p : 2 ≤ k ∧ k ≤ 3 ∧ i+k ≤ n ∧
    h (2*i+k-2)=some true) : z.rel i k :=
  (ask v p.1 p.2.1 p.2.2.2).mpr rfl

theorem wait_rule (r : z.Rules n s b) (u : i ≤ n) (k : Nat) :
    valid n z s b (form n ⟨.wait,i,k⟩) := by
  have f := r.wait i k u
  simp only [valid,form,plus,dw _ _ u,dm _ _ u,Int.natCast_mul,
    Int.natCast_add,Int.ofNat_zero,Int.ofNat_one,Int.zero_mul,Int.add_zero]
  change 10*((↑k+1)*1000000*s) ≤ 1000000*(10*z.wait i+5*↑k*(↑k+1)*z.mass i)
  rw [Int.mul_assoc (5:Int) (↑k),Int.mul_assoc (5:Int) (↑k*(↑k+1))]
  rw [show (↑k+1)*1000000*s = 500000*(2*(↑k+1)*s) by ipoly]
  omega

theorem cases_cost (r : z.Rules n s b) (u : i+k ≤ n) (e : z.rel i k)
    {j : Nat} (v : j < 4) :
    10*(endConst j*s+0*b) ≤
      1000000*(10*z.gap i k+endCoeff j*z.mass i+endCoeff j*z.mass (i+k)) := by
  have q := r.cmp i k u e
  rcases (show j=0 ∨ j=1 ∨ j=2 ∨ j=3 by omega) with rfl|rfl|rfl|rfl <;>
    simp [endConst,endCoeff] <;> omega

theorem sound (r : z.Rules n s b) : z.proofs n s b := by
  intro h v u a p
  obtain ⟨tag,i,k⟩ := u
  cases tag with
  | span => exact False.elim (a rfl)
  | wait =>
    simp only [legal,decide_eq_true_eq] at p
    exact wait_rule r p.1 k
  | mass =>
    simp only [legal,decide_eq_true_eq] at p
    obtain ⟨u,w,d,e,f⟩ := p
    have j := r.anti i k u w d (fun g => ask2 v (e g)) (by
      intro g
      refine ⟨?_,ask2 v (by rw [show 2*(i+1)=2*i+2 by omega];exact (f g).2)⟩
      have q := ask (i:=i) (k:=3) (b:=false) v (by decide) (by decide)
        (by rw [show 2*i+3-2=2*i+1 by omega];exact (f g).1)
      simp only [Bool.false_eq_true] at q;exact q.mp)
    simp only [valid,form]
    rw [mass_dot _ _ _ _ (by omega)]
    omega
  | middle =>
    simp only [legal,Bool.and_eq_true,beq_iff_eq,decide_eq_true_eq] at p
    have t := r.mid i p.2.2.2.1 (request v p.2)
    simp only [valid,form]
    rw [plus,dg _ (by omega),dm _ _ (by omega)]
    omega
  | left =>
    simp only [legal,decide_eq_true_eq] at p
    have t := (r.cmp i k p.2.2.1 (request v p)).1
    simp only [valid,form]
    rw [minus,dg _ p.2.2.1,dw _ _ (by omega)];omega
  | right =>
    simp only [legal,decide_eq_true_eq] at p
    have t := (r.cmp i k p.2.2.1 (request v p)).2.1
    simp only [valid,form]
    rw [minus,dg _ p.2.2.1,Nat.add_assoc (n+1) i k,dw _ _ p.2.2.1];omega
  | ends =>
    simp only [legal,Bool.and_eq_true,decide_eq_true_eq] at p
    have t := cases_cost r p.2.2.2.1 (request v p.2) p.1
    simp only [valid,form]
    rw [plus,plus,dg _ p.2.2.2.1,dm _ _ (by omega),dm _ _ p.2.2.2.1]
    exact t
  | basic =>
    simp only [legal,decide_eq_true_eq] at p
    have v := r.floor i p.1
    simp only [valid,form]
    rw [dg _ (by omega)];omega
  | symmetric =>
    simp only [legal,decide_eq_true_eq] at p
    have v := (r.edge i p.1).ratio
    simp only [valid,form]
    rw [plus,plus,dg _ (by omega),dm _ _ (by omega),dm _ _ (by omega)]
    omega
  | unequal =>
    simp only [legal,decide_eq_true_eq] at p
    have g := r.edge i p.1
    have h1 := g.asymA (r.mass _ (by omega)) (r.mass _ (by omega))
    have h2 := g.asymB (r.mass _ (by omega)) (r.mass _ (by omega))
    simp only [valid,form]
    rw [plus,plus,dg _ (by omega),dm _ _ (by omega),dm _ _ (by omega)]
    rcases (show k=0 ∨ k=1 by omega) with rfl|rfl <;> simp <;> omega
  | small =>
    simp only [legal,decide_eq_true_eq] at p
    have h1 := (r.edge i p.1).smallA
    have h2 := (r.edge i p.1).smallB
    simp only [valid,form]
    rw [plus,dg _ (by omega),dm _ _ (by omega)]
    rcases (show k=0 ∨ k=1 by omega) with rfl|rfl <;> simp <;> omega
  | medium =>
    simp only [legal,decide_eq_true_eq] at p
    have h1 := (r.edge i p.1).mediumA
    have h2 := (r.edge i p.1).mediumB
    simp only [valid,form]
    rw [plus,dg _ (by omega),dm _ _ (by omega)]
    rcases (show k=0 ∨ k=1 by omega) with rfl|rfl <;> simp <;> omega
  | large =>
    simp only [legal,decide_eq_true_eq] at p
    have h1 := (r.edge i p.1).largeA
    have h2 := (r.edge i p.1).largeB
    simp only [valid,form]
    rw [plus,dg _ (by omega),dm _ _ (by omega)]
    rcases (show k=0 ∨ k=1 by omega) with rfl|rfl <;> simp <;> omega

#print axioms Insertion.Tree.Vector.sound
end Insertion.Tree.Vector
