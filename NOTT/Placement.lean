import NOTT.SlotInput
import NOTT.Bands

/- From the double sum (26) to individual placements. Relative slots
   have integer coordinates, translated so x starts at zero. A true
   orientation places x first. A tie contributes both orientations. -/
namespace Insertion.Placement
set_option autoImplicit false
set_option maxHeartbeats 5000000
set_option maxRecDepth 20000

abbrev Pay := Int → Int → Bool → Int

def combine (u v : Int) (f : Bool → Int) :=
  (if u ≤ v then f true else 0)+(if v ≤ u then f false else 0)

def cells (m n : Nat) (s : Int) (g : Int → Int → Int) :=
  sum (fun i => sum (fun j => g i (s+j)) n) m

def all (m n : Nat) (s : Int) (f : Pay) :=
  cells m n s (fun u v => combine u v (f u v))

def dist (u v : Int) (xy : Bool) := if xy then v-u+1 else v-u-1
def delay (u v : Int) (xy : Bool) :=
  if xy then u+1 else u+1+(if 0 ≤ v then 1 else 0)
def early (w : Int) : Int := if w=1 then 1 else 0
def bill (p : Int → Int) (mass w : Int) := p w - mass*early w

def payment (r : Fees) (price : Int → Int) (m : Nat) (s : Int) : Pay :=
  fun u v xy => price (dist u v xy) + r.loss*pos (v-↑m+1) -
    bill (px r) r.mx (delay u v xy) - bill (py r) r.my (delay (v-s) (u-s) (!xy))

theorem swap_sum (g : Int → Int → Int) (m n : Nat) :
    sum (fun i => sum (g i) n) m = sum (fun j => sum (fun i => g i j) m) n := by
  induction m with
  | zero => simp only [sum,sum_const,Int.mul_zero]
  | succ m ih =>
    simp only [sum]
    rw [ih,sum_add (fun j => sum (fun i => g i j) m) (g ↑m)]

theorem add (m n : Nat) (s : Int) (f g : Pay) :
    all m n s (fun u v xy => f u v xy + g u v xy) = all m n s f + all m n s g := by
  have h : ∀ u v, combine u v (fun xy => f u v xy + g u v xy) =
      combine u v (f u v)+combine u v (g u v) := by
    intro u v
    simp only [combine]
    split <;> split <;> omega
  simp only [all,cells,h,sum_add]

theorem sub (m n : Nat) (s : Int) (f g : Pay) :
    all m n s (fun u v xy => f u v xy - g u v xy) = all m n s f - all m n s g := by
  have h : ∀ u v, combine u v (fun xy => f u v xy - g u v xy) =
      combine u v (f u v)-combine u v (g u v) := by
    intro u v
    simp only [combine]
    split <;> split <;> omega
  simp only [all,cells,h,sum_sub]

theorem distance (price : Int → Int) (m n : Nat) (s : Int) :
    all m n s (fun u v xy => price (dist u v xy)) = double (both price) m n s := by
  have h : ∀ u v, combine u v (fun xy => price (dist u v xy)) = both price (v-u) := by
    intro u v
    simp only [combine,both,dist,if_true,Bool.false_eq_true,if_false]
    simp only [show (0 ≤ v-u) = (u ≤ v) by apply propext; omega,
        show (v-u ≤ 0) = (v ≤ u) by apply propext; omega]
  simp only [all,cells,h,double]

theorem sum_eq_on {f g : Int → Int} {n : Nat} (h : ∀ i : Nat, i < n → f ↑i = g ↑i) :
    sum f n = sum g n := by
  induction n with
  | zero => rfl
  | succ n ih => rw [sum,sum,ih (fun i hi => h i (by omega)), h n (by omega)]

theorem loss (z : Int) (m n : Nat) (s : Int) :
    all m n s (fun _ v _ => z*pos (v-↑m+1)) =
    z*↑m*sum (fun j => pos (s+j-↑m+1)) n := by
  have h : ∀ i : Nat, i < m → ∀ j : Nat,
      combine ↑i (s+↑j) (fun _ => z*pos (s+↑j-↑m+1)) = z*pos (s+↑j-↑m+1) := by
    intro i hi j
    simp only [combine]
    split
    · split
      · rw [show pos (s+↑j-↑m+1) = 0 by unfold pos; omega]
        simp
      · omega
    · rw [if_pos (by omega : s+↑j ≤ ↑i)]
      omega
  unfold all cells
  have e : ∀ i : Nat, i < m →
      sum (fun j => combine ↑i (s+j) (fun _ => z*pos (s+j-↑m+1))) n =
      z*sum (fun j => pos (s+j-↑m+1)) n := by
    intro i hi
    rw [← sum_linear]
    exact sum_ext (h i hi) n
  let f := fun i => sum (fun j => combine i (s+j) (fun _ => z*pos (s+j-↑m+1))) n
  let g := fun _ : Int => z*sum (fun j => pos (s+j-↑m+1)) n
  have a : sum f m = sum g m :=
    sum_eq_on e
  unfold f g at a
  rw [a,sum_const]
  ipoly

def commonBit (m : Nat) (v : Int) : Int := if 0 ≤ v ∧ v < ↑m then 1 else 0

theorem one_wait (p : Int → Int) (m : Nat) (v : Int) :
    sum (fun u => combine u v (fun b => p (delay u v b))) m =
    sum (fun u => p (u+1)) m + commonBit m v * p (↑m+1) := by
  induction m with
  | zero =>
    have q : commonBit 0 v = 0 := by unfold commonBit; split <;> omega
    rw [q,Int.zero_mul,Int.add_zero,sum,sum]
  | succ m ih =>
    rw [sum,sum,ih]
    simp only [commonBit,combine,delay,if_true,Bool.false_eq_true,if_false,Int.natCast_succ]
    by_cases hv : v < 0
    · simp [show ¬ 0 ≤ v by omega,show ¬ ↑m ≤ v by omega,show v ≤ ↑m by omega]
    by_cases q : v < ↑m
    · simp only [if_pos (show 0 ≤ v by omega),if_neg (show ¬ ↑m ≤ v by omega),
        if_pos (show v ≤ ↑m by omega),if_pos (show 0 ≤ v ∧ v < ↑m by omega),
        if_pos (show 0 ≤ v ∧ v < ↑m+1 by omega),Int.one_mul]
      omega
    by_cases t : v = ↑m
    · simp only [if_pos (show 0 ≤ v by omega),if_pos (show ↑m ≤ v by omega),
        if_pos (show v ≤ ↑m by omega),if_neg (show ¬(0 ≤ v ∧ v < ↑m) by omega),
        if_pos (show 0 ≤ v ∧ v < ↑m+1 by omega),Int.one_mul,Int.zero_mul]
      omega
    · simp [show ¬ v < ↑m by omega,show ↑m ≤ v by omega,show ¬ v ≤ ↑m by omega,
        show ¬ v < ↑m+1 by omega]

theorem sum_bit (m n : Nat) (s : Int) :
    sum (fun j => commonBit m (s+j)) n = common ↑m ↑n s := by
  induction n with
  | zero =>
    simp only [sum,common,Int.ofNat_zero]
    omega
  | succ n ih =>
    rw [sum,ih,Int.natCast_succ]
    unfold commonBit common
    split <;> omega

theorem waitX (p : Int → Int) (m n : Nat) (s : Int) :
    all m n s (fun u v xy => p (delay u v xy)) = waits p m ↑n (common ↑m ↑n s) := by
  unfold all cells
  rw [swap_sum (fun i j => combine i (s+j) (fun b => p (delay i (s+j) b)))]
  simp only [one_wait]
  rw [sum_add (fun _ => sum (fun u => p (u+1)) m)
        (fun j => commonBit m (s+j)*p (↑m+1)),sum_const]
  simp only [Int.mul_comm _ (p (↑m+1)),sum_linear,sum_bit,waits]

theorem waitY (p : Int → Int) (m n : Nat) (s : Int) :
    all m n s (fun u v xy => p (delay (v-s) (u-s) (!xy))) =
    waits p n ↑m (common ↑m ↑n s) := by
  have h : ∀ i j, combine i (s+j) (fun b => p (delay (s+j-s) (i-s) (!b))) =
      combine j (i-s) (fun b => p (delay j (i-s) b)) := by
    intro i j
    simp only [combine,Bool.not_true,Bool.not_false,show s+j-s=j by omega]
    simp only [show (i ≤ s+j) = (i-s ≤ j) by apply propext; omega,
        show (s+j ≤ i) = (j ≤ i-s) by apply propext; omega, Int.add_comm]
  simp only [all,cells,h,one_wait]
  rw [sum_add (fun _ => sum (fun u => p (u+1)) n)
    (fun i => commonBit n (i-s)*p (↑n+1)),sum_const]
  have e : ∀ i, (i-s:Int) = -s+i := by intro; omega
  have k : common ↑n ↑m (-s) = common ↑m ↑n s := by unfold common; omega
  simp only [e,Int.mul_comm _ (p (↑n+1)),sum_linear,sum_bit,k,waits]

theorem one_mass {m : Nat} (h : 0 < m) :
    sum (fun u => early (u+1)) m = 1 := by
  induction m with
  | zero => omega
  | succ m ih =>
    by_cases z : m = 0
    · subst m
      decide
    rw [sum,ih (by omega)]
    unfold early
    rw [if_neg (by omega : (↑m:Int)+1 ≠ 1),Int.add_zero]

theorem bill_eq (p : Int → Int) (mass : Int) {m : Nat} (n o : Int) (h : 0 < m) :
    waits (bill p mass) m n o = waits p m n o - mass*n := by
  unfold waits bill
  rw [sum_sub (fun i => p (i+1)) (fun i => mass*early (i+1)),
      sum_linear mass (fun i => early (i+1)),one_mass h,
      show early (↑m+1) = 0 by unfold early; rw [if_neg (by omega)]]
  ipoly

theorem placement_eq (r : Fees) (price : Int → Int) {m n : Nat}
    (hm : 0 < m) (hn : 0 < n) (s : Int) :
    all m n s (payment r price m s) = total r (both price) m n s := by
  let d : Pay := fun u v xy => price (dist u v xy)
  let l : Pay := fun _ v _ => r.loss*pos (v-↑m+1)
  let x : Pay := fun u v xy => bill (px r) r.mx (delay u v xy)
  let y : Pay := fun u v xy => bill (py r) r.my (delay (v-s) (u-s) (!xy))
  unfold payment total
  rw [sub m n s (fun u v xy => d u v xy + l u v xy - x u v xy) y,
    sub m n s (fun u v xy => d u v xy + l u v xy) x,add m n s d l]
  unfold d l x y
  rw [distance,loss,waitX (bill (px r) r.mx),waitY (bill (py r) r.my),
    bill_eq _ _ _ _ hm, bill_eq _ _ _ _ hn]
  omega

theorem conditional {r : Input} (h : Valid r) {price : Int → Int}
    (e : r.value = both price) {m n : Nat} (hm : 0 < m) (hn : 0 < n) (s : Int) :
    0 ≤ all m n s (payment r.fees price m s) := by
  rw [placement_eq _ _ hm hn, ← e]
  exact h _ _ _

/-- The total number of placements, useful for the denominator in (25). -/
theorem cardinality (m n : Nat) (s : Int) :
    all m n s (fun _ _ _ => 1) = ↑m*↑n + common ↑m ↑n s := by
  have t : ∀ u v : Int, combine u v (fun _ => 1) = 1 + Bands.atSlot 0 (v-u) := by
    intro u v
    simp only [combine,Bands.atSlot]
    split <;> split <;> split <;> omega
  have h : all m n s (fun _ _ _ => 1) =
      double (fun z => 1 + Bands.atSlot 0 z) m n s := by simp only [all,cells,double,t]
  rw [h,double_add (fun _ => 1) (Bands.atSlot 0),double_const,Bands.count,Int.sub_zero,
    Int.mul_one]

#print axioms Insertion.Placement.conditional
end Insertion.Placement
