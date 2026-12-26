import NOTT.Placement

namespace Insertion.Placement
set_option autoImplicit false
set_option maxHeartbeats 6000000

def onlyMass (y x : Int) : Fees := ⟨y,x,0,0,0,0,0,0,0⟩

def orderedPay (r : Fees) (price : Int → Int) (s u v : Int) :=
  price (v-u+1) + (if u=0 then r.mx else 0) + (if v=max u s then r.my else 0)

def kept (m n : Nat) (s : Int) (f : Int → Int → Int) :=
  cells m n s (fun u v => if u ≤ v then f u v else 0)

theorem mass_eq (x y : Int) (f : Int → Int) (m n : Nat) (s : Int) :
    total (onlyMass y x) f m n s = double f m n s + x*↑n + y*↑m := by
  simp [total,onlyMass,waits,px,py,sum_const]

theorem delta_sum (a : Int) (n : Nat) (k z : Int) :
    sum (fun j => if a+j=k then z else 0) n = if a ≤ k ∧ k < a+↑n then z else 0 := by
  induction n with
  | zero => simp only [sum,Int.ofNat_zero]; split <;> omega
  | succ n ih =>
    rw [sum,ih,Int.natCast_succ]
    split <;> split <;> split <;> omega

theorem ordered_eq (r : Fees) (price : Int → Int) {m n : Nat} {s : Int}
    (hm : 0 < m) (hn : 0 < n) (hs : 0 ≤ s) (he : ↑m ≤ s+↑n) :
    kept m n s (orderedPay r price s) =
    double (ordered price) m n s + r.mx*↑n + r.my*↑m := by
  let d := fun i j : Int => ordered price (s+j-i)
  let x := fun i : Int => if 0+i=0 then r.mx else 0
  let y := fun i j : Int => if s+j=max i s then r.my else 0
  have e : kept m n s (orderedPay r price s) =
      sum (fun i => sum (fun j => d i j + x i + y i j) n) m := by
    unfold kept cells
    apply sum_eq_on
    intro i _
    apply sum_eq_on
    intro j _
    simp only [orderedPay,d,x,y,ordered,Int.zero_add]
    by_cases q : ↑i ≤ s+↑j
    · rw [if_pos q,if_pos (by omega : 0 ≤ s+↑j-↑i)]
    · rw [if_neg q,if_neg (by omega : ¬0 ≤ s+↑j-↑i),
        if_neg (by omega : (↑i:Int) ≠ 0),if_neg (by omega : s+↑j ≠ max ↑i s)]
      omega
  have q : sum (fun i => sum (y i) n) m = ↑m*r.my := by
    rw [← sum_const]
    apply sum_eq_on
    intro i hi
    unfold y
    rw [delta_sum,if_pos (by omega)]
  have a : sum x m = r.mx := by
    unfold x
    rw [delta_sum,if_pos (by omega)]
  have t : ∀ i, sum (fun j => d i j+x i+y i j) n =
      sum (d i) n + ↑n*x i + sum (y i) n := by
    intro i
    rw [sum_add (fun j => d i j+x i) (y i),sum_add (d i) (fun _ => x i),sum_const]
  rw [e]
  simp only [t]
  rw [sum_add (fun i => sum (d i) n+↑n*x i) (fun i => sum (y i) n),
    sum_add (fun i => sum (d i) n) (fun i => ↑n*x i),q,sum_linear,a,
    Int.mul_comm (↑n:Int),Int.mul_comm (↑m:Int)]
  rfl

theorem ordered_conditional {r : Input} (h : OrderedValid r) {price : Int → Int}
    (e : r.value = ordered price) (f : r.fees = onlyMass r.fees.my r.fees.mx)
    {m n : Nat} {s : Int} (hm : 0 < m) (hn : 0 < n) (hs : 0 ≤ s) (he : ↑m ≤ s+↑n) :
    0 ≤ kept m n s (orderedPay r.fees price s) := by
  have u := h m n s hs he
  rw [e,f,mass_eq] at u
  rw [ordered_eq _ _ hm hn hs he]
  exact u

#print axioms Insertion.Placement.ordered_conditional
end Insertion.Placement
