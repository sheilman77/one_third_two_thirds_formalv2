import NOTT.Chord

/- Unconditional price estimates. All terms in the signed price are
   accounted for, including adjustment pairs, positive premiums, loss
   and the extra negative tail after distance 48. -/
namespace Insertion.Law
open Finite Rank.One Offer
set_option autoImplicit false
set_option maxHeartbeats 5000000
set_option maxRecDepth 18000

variable {a : Law} {d : Offer} {j : Int}

def prem (a : Law) : List Int → Int → Int
  | [],_ => 0
  | c::B,j => c*a.freq j+a.prem B (j+1)

def pay : List Int → Int → Int → Int
  | [],_,_ => 0
  | c::B,j,v => c*atom j v + pay B (j+1) v

theorem pay_zero (B : List Int) {j v : Int} (h : v < j) : pay B j v = 0 := by
  induction B generalizing j with
  | nil => rfl
  | cons c B ih =>
    rw [pay,atom,if_neg (by omega),ih (by omega),Int.mul_zero,Int.add_zero]

theorem eq_bonus (B : List Int) {j v : Int} (h : j ≤ v) :
    pay B j v = B[(v-j).toNat]?.getD 0 := by
  induction B generalizing j with
  | nil => simp [pay]
  | cons c B ih =>
    rw [pay,atom]
    by_cases e : v=j
    · subst v
      rw [pay_zero _ (by omega)]
      simp
    · rw [if_neg e,Int.mul_zero,Int.zero_add,ih (by omega),
        show (v-j).toNat=(v-(j+1)).toNat+1 by omega,List.getElem?_cons_succ]

theorem pay_sum (a : Law) (B : List Int) (j : Int) :
    tally a.vals (pay B j) = a.prem B j := by
  induction B generalizing j with
  | nil => exact Finite.zero _
  | cons c B ih =>
    change tally a.vals (fun v => c*atom j v+pay B (j+1) v) = _
    rw [plus _ (fun v => c*atom j v) (pay B (j+1)),Finite.scale,ih,prem]
    rfl

theorem adjust_zero (H : List (Int × Int)) {j v : Int} (h : -j < v) :
    adjust H j v = 0 := by
  induction H generalizing j with
  | nil => rfl
  | cons w H ih =>
    obtain ⟨c,k⟩ := w
    rw [adjust,if_neg (by omega),if_neg (by omega),ih (by omega)]
    rfl

theorem average_adjust (t : a.Setup) (v : 1000*a.P ≤ d.right*a.b)
    (H : List (Int × Int)) (j : Int) (hj : 1 ≤ j)
    (ok : H.all (fun w => decide (0 ≤ w.1 ∧ 1000*w.2=d.right*w.1)) = true) :
    tally a.vals (adjust H j) ≤ 0 := by
  induction H generalizing j with
  | nil => rw [show adjust [] j=(fun _ => 0) by rfl,Finite.zero];exact Int.le_refl _
  | cons w H ih =>
    obtain ⟨c,k⟩ := w
    simp only [List.all_cons,Bool.and_eq_true,decide_eq_true_eq] at ok
    obtain ⟨⟨hc,e⟩,ok⟩ := ok
    have t1 := Int.mul_le_mul_of_nonneg_left (first_tail t hj) (show (0:Int) ≤ 1000 by decide)
    rw [←Int.mul_assoc 1000 a.P] at t1
    have t2 := Int.mul_le_mul_of_nonneg_right v (a.frequency (-j))
    have t3 := Int.mul_le_mul_of_nonneg_left (Int.le_trans t1 t2) hc
    rw [show c*(1000*(a.b*a.tail j))=a.b*(1000*(c*a.tail j)) by ipoly,
        show c*(d.right*a.b*a.freq (-j))=a.b*(d.right*c*a.freq (-j)) by ipoly,
        ←e,Int.mul_assoc 1000 k] at t3
    have t4 := Int.le_of_mul_le_mul_left (Int.le_of_mul_le_mul_left t3 t.pos)
      (by decide : (0:Int)<1000)
    have z : adjust ((c,k)::H) j = (fun v =>
        (c*(if v ≤ -j then 1 else 0) - k*atom (-j) v)+adjust H (j+1) v) := by
      funext w
      rw [adjust,atom]
      split <;> split <;> simp
    rw [z,plus _ (fun v => c*(if v ≤ -j then 1 else 0) - k*atom (-j) v) (adjust H (j+1)),
        minus _ (fun v => c*(if v ≤ -j then 1 else 0)) (fun v => k*atom (-j) v),
        Finite.scale _ c,Finite.scale _ k]
    change c*a.tail j - k*a.freq (-j) + tally a.vals (adjust H (j+1)) ≤ 0
    have s := ih (j+1) (by omega) ok
    omega

theorem parts (d : Offer) {v : Int} (h : v ≠ 0) :
    d.price v = d.A*v-d.U +
      (d.C*(if v ≤ -1 then 1 else 0)+d.eta*pos (-v-0)+d.tail*pos (-v-48)+
        pay d.B 1 v+adjust d.H 2 v) := by
  rw [price]
  by_cases e : 0 < v
  · rw [if_pos e,if_neg (show ¬v ≤ -1 by omega),eq_bonus _ (by omega),
        adjust_zero _ (by omega),bonus,
        show pos (-v-0)=0 by unfold pos;omega,
        show pos (-v-48)=0 by unfold pos;omega]
    simp
  · rw [if_neg e,if_pos (show v ≤ -1 by omega),pay_zero _ (by omega),
        show pos (-v-0)= -v by unfold pos;omega]
    ipoly

def expense (a : Law) (d : Offer) (loss : Int) :=
  d.C*a.P+(d.eta+loss)*a.neg 0+d.tail*a.neg 48+a.prem d.B 1

theorem expected (t : a.Setup) (std : d.Standard = true) (v : d.H=[] ∨ 1000*a.P ≤ d.right*a.b)
    (loss : Int) : tally a.vals d.price + loss*a.neg 0 ≤
      d.A*a.D-d.U*a.S+a.expense d loss := by
  have m : tally a.vals (adjust d.H 2) ≤ 0 := by
    rcases v with e|e
    · rw [e,show adjust [] 2=(fun _ => 0) by rfl,Finite.zero]; exact Int.le_refl _
    · exact average_adjust t e d.H 2 (by decide) (Bool.and_eq_true_iff.mp std).2
  have p := equal (xs:=a.vals) (f:=d.price)
    (g:=fun v => d.A*v-d.U +
      (d.C*(if v ≤ -1 then 1 else 0)+d.eta*pos (-v-0)+d.tail*pos (-v-48)+
        pay d.B 1 v+adjust d.H 2 v)) (fun w hw => parts d (t.nz w hw))
  simp only [plus,minus,Finite.scale,const,pay_sum] at p
  have f : tally a.vals (HMul.hMul d.A) = d.A*a.D := Finite.scale a.vals d.A id
  rw [f] at p
  change tally a.vals d.price = d.A*a.D-a.S*d.U +
    (d.C*a.P+d.eta*a.neg 0+d.tail*a.neg 48+a.prem d.B 1+tally a.vals (adjust d.H 2)) at p
  rw [p,expense,Int.add_mul,Int.mul_comm a.S d.U]
  omega

#print axioms Insertion.Law.expected
end Insertion.Law
