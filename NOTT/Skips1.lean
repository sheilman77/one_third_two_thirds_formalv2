module

public import Lean

@[expose] public section

/- Appendix E. Tests on the actual row table with unbounded natural numbers.
   Wait and span are in millionths. Scores are in units of 1/100000.
   The output of a jump can use a row with lower wait one. -/
namespace Skips1
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 20000000
set_option maxRecDepth 16000

structure Row where
  u : Nat
  y : Nat
  s : Nat

/-- A binary search tree over the entire list of arrival-only rows at
    this level. Soundness of a successful lookup requires no ordering. -/
inductive Arrivals where
  | empty
  | node (y s : Nat) (l r : Arrivals)

def entries : Arrivals → List Row
  | .empty => []
  | .node y s l r => entries l ++ (⟨1000000,y,s⟩ :: entries r)

def covers (t a : Nat) : Arrivals → Bool
  | .empty => false
  | .node y s l r =>
    if a ≤ s then if y ≤ t then true else covers t a l
    else covers t a r

theorem lookup {t a : Nat} {f : Arrivals} (h : covers t a f = true) :
    ∃ x ∈ entries f, x.u = 1000000 ∧ x.y ≤ t ∧ a ≤ x.s := by
  induction f with
  | empty => contradiction
  | node y s l r ihl ihr =>
    simp only [covers] at h
    by_cases p : a ≤ s
    · rw [if_pos p] at h
      by_cases q : y ≤ t
      · exact ⟨⟨1000000,y,s⟩,List.mem_append.mpr (.inr List.mem_cons_self),rfl,q,p⟩
      · rw [if_neg q] at h
        obtain ⟨x,hx,b⟩ := ihl h
        exact ⟨x,List.mem_append.mpr (.inl hx),b⟩
    · rw [if_neg p] at h
      obtain ⟨x,hx,b⟩ := ihr h
      exact ⟨x,List.mem_append.mpr (.inr (List.mem_cons_of_mem _ hx)),b⟩

structure Stage where
  top : Nat
  twiceD : Nat
  bound : Nat
  late : Bool

def step1 : Stage := ⟨250000000,40000000,197000,false⟩
def step2 : Stage := ⟨27000000,4000000,148700,false⟩
def step3 : Stage := ⟨22000000,3000000,135600,true⟩
def H : Nat := 1000000
def cutoff (p : Stage) := p.top-550000
def weak (i : Nat) := (i/3)*2212500 + (i%3)*664650
def low (p : Stage) (i : Nat) := max (weak i) (i*H-p.twiceD)
def basic (i : Nat) : Nat :=
  [0,664650,1364600,2255300,2976500,3901300,4654700,5497500,6279500,7114000][i]?.getD 0
def bonus (i : Nat) : Nat :=
  [0,0,35000,42000,64000,92000,109000,137000,147000,163000][i]?.getD 0

def buildSpan (a : List Nat) (n : Nat) : Nat :=
  (List.range (min n 9)).foldl
    (fun z i => max z (basic (i+1) + (a[n-1-i]?.getD 0))) 0

def hard : List Nat := [0,664650,1364600,2255300,2976500,3901300,4654700,5497500,6279500,7114000,7802600,8556000,9398800,10180800,11015300,11777000,12611500,13393500,14228000,14916600,15678300,16512800,17294800,18129300,18891000]
theorem hard_ok : hard.length = 25 ∧ hard[0]?.getD 1 = 0 ∧
    (List.range 24).all (fun i => hard[i+1]?.getD 0 == buildSpan hard (i+1)) = true := by
  decide +kernel
#print axioms hard_ok

def gap (v : Nat) : Nat :=
  let r := if v < 4000000 then 441600 else if v < 5000000 then 452300 else
    if v < 6000000 then 458800 else if v < 7000000 then 463500 else
    if v < 8000000 then 466800 else if v < 10000000 then 468900 else
    if v < 14000000 then 472300 else if v < 19000000 then 475500 else 477300
  max (max 664650 (9*v/100)) (min 4593800
    (max (r+93*v/1000) (388900+728*(v+1000000)/10000)))

def improved (u g n : Nat) : Nat :=
  let b := fun j => hard[j]?.getD 0
  let q := max (b n) (g+b (n-1))
  (List.range (min 8 (n-2))).foldl (fun z i =>
    let a := bonus (i+2)
    let v := basic (i+2) + min (g+2*a) (max g 1164300+a)
    max z (min u v + b (n-i-3))) q

def reach (p : Stage) (r g k : Nat) (x : Row) : Nat :=
  let n := k-r
  let inc := if p.late then improved x.u g n else max (weak n) (g+weak (n-1))
  max (low p k) (x.y+inc)

/-- Test all possible intermediate levels k in order, excluding the last
    index at which the following positive contribution could occur. -/
def test (p : Stage) (r : Nat) (x : Row) (g : Nat) : Nat → List Arrivals → Bool
  | _, [] => true
  | k, f :: fs =>
    let t := reach p r g k x
    (decide (t > k*H ∨ t ≥ cutoff p) || covers t x.s f) && test p r x g (k+1) fs

theorem take_jump {p : Stage} {r k i : Nat} {x : Row} {fs : List Arrivals} {f : Arrivals}
    (ok : test p r x (gap x.u) k fs = true) (atLevel : fs[i]? = some f)
    (possible : reach p r (gap x.u) (k+i) x ≤ (k+i)*H)
    (live : reach p r (gap x.u) (k+i) x < cutoff p) :
    ∃ y ∈ entries f, y.u = H ∧ y.y ≤ reach p r (gap x.u) (k+i) x ∧ x.s ≤ y.s := by
  induction fs generalizing i k with
  | nil => simp at atLevel
  | cons a l ih =>
    simp only [test, Bool.and_eq_true, Bool.or_eq_true, decide_eq_true_eq] at ok
    cases i with
    | zero =>
      simp at atLevel
      subst a
      simp only [Nat.add_zero] at possible live ⊢
      apply lookup
      exact ok.1.resolve_left (by omega)
    | succ i =>
      rw [show k+(i+1) = k+1+i by omega] at possible live ⊢
      exact ih ok.2 (by simpa using atLevel) possible live
#print axioms take_jump

def chargeReady (p : Stage) (j : Nat) (x : Row) : Bool :=
  decide (H ≤ x.u ∧ x.u < p.top ∧ x.s ≤ p.bound ∧ x.y ≤ j*H ∧ x.y ≤ p.top)

def part (p : Stage) (r : Nat) (fs : List Arrivals) (xs : List Row) : Bool :=
  xs.all fun x => chargeReady p r x && test p r x (gap x.u) (r+1) fs

def opening (p : Stage) : List Row → Nat → Bool
  | [], u => u == p.top
  | x :: xs, u =>
    let v := match xs with | [] => p.top | y :: _ => y.u
    decide (x.u = u ∧ u < v ∧ x.y = 0 ∧ 55000*(v-H) ≤ x.s*v) && opening p xs v

/- Reduce the search, arithmetic and row folds with the primitive natural
   comparisons. The public statement of every row proof remains part. -/
namespace Scan
noncomputable section

def search : Arrivals → Nat → Nat → Bool :=
  Arrivals.rec (motive := fun _ => Nat → Nat → Bool) (fun _ _ => false)
    fun y s _ _ l r t a => bif Nat.ble a s then
      (bif Nat.ble y t then true else l t a) else r t a

theorem search_eq (f : Arrivals) (t a : Nat) : search f t a = covers t a f := by
  induction f with
  | empty => rfl
  | node y s l r il ir =>
    change (bif Nat.ble a s then (bif Nat.ble y t then true else search l t a)
      else search r t a) = _
    rw [il,ir,covers]
    simp only [Bool.cond_eq_ite,Nat.ble_eq]

def high (x y : Nat) := bif Nat.ble x y then y else x
def small (x y : Nat) := bif Nat.ble x y then x else y

theorem high_eq (x y : Nat) : high x y = max x y := by
  simp only [high,Bool.cond_eq_ite,Nat.ble_eq]
  split <;> omega
theorem small_eq (x y : Nat) : small x y = min x y := by
  simp only [small,Bool.cond_eq_ite,Nat.ble_eq]
  split <;> omega

def item : List Nat → Nat → Nat :=
  List.rec (motive := fun _ => Nat → Nat) (fun _ => 0)
    (fun x _ rest i => bif Nat.beq i 0 then x else rest (Nat.sub i 1))

theorem item_eq (xs : List Nat) (i : Nat) : item xs i = xs[i]?.getD 0 := by
  induction xs generalizing i with
  | nil => cases i <;> rfl
  | cons x xs ih =>
    cases i with
    | zero => rfl
    | succ i =>
      change (bif Nat.beq (Nat.succ i) 0 then x else item xs (Nat.sub (Nat.succ i) 1)) = _
      simp only [Bool.cond_eq_ite,Nat.beq_eq,Nat.succ_ne_zero,ite_false,Nat.sub_eq,
        Nat.add_one_sub_one,List.getElem?_cons_succ]
      exact ih _

def advanceN (f : Nat → Nat → Nat) (q : Nat) : Nat → Nat :=
  Nat.rec (motive := fun _ => Nat) q (fun i z => f z i)

theorem advanceN_eq (f : Nat → Nat → Nat) (q n : Nat) :
    advanceN f q n = (List.range n).foldl f q := by
  induction n with
  | zero => rfl
  | succ n ih =>
    change f (advanceN f q n) n = _
    rw [ih,List.range_succ,List.foldl_append]; rfl

def better (u g n : Nat) :=
  let q := high (item hard n) (Nat.add g (item hard (Nat.sub n 1)))
  advanceN (fun z i =>
    let a := bonus (Nat.add i 2)
    let v := Nat.add (basic (Nat.add i 2)) (small (Nat.add g (Nat.mul 2 a)) (Nat.add (high g 1164300) a))
    high z (Nat.add (small u v) (item hard (Nat.sub (Nat.sub n i) 3)))) q (small 8 (Nat.sub n 2))

theorem better_eq (u g n : Nat) : better u g n = improved u g n := by
  simp only [better,item_eq,small_eq,high_eq,advanceN_eq]
  rfl

def weakN (i : Nat) := Nat.add (Nat.mul (Nat.div i 3) 2212500) (Nat.mul (Nat.mod i 3) 664650)

def lowN (p : Stage) (i : Nat) :=
  high (weakN i) (Nat.sub (Nat.mul i H) p.twiceD)

def reachN (p : Stage) (r g k : Nat) (x : Row) :=
  let n := Nat.sub k r
  let inc := bif p.late then better x.u g n else high (weakN n) (Nat.add g (weakN (Nat.sub n 1)))
  high (lowN p k) (Nat.add x.y inc)

theorem reachN_eq (p : Stage) (r g k : Nat) (x : Row) : reachN p r g k x = reach p r g k x := by
  simp only [reachN,lowN,high_eq,better_eq,Bool.cond_eq_ite]
  rfl

def check (p : Stage) (r : Nat) (x : Row) (g : Nat) : List Arrivals → Nat → Bool :=
  List.rec (motive := fun _ => Nat → Bool) (fun _ => true) fun f _ next k =>
    let t := reachN p r g k x
    (Nat.ble (Nat.succ (Nat.mul k H)) t || Nat.ble (cutoff p) t || search f t x.s) &&
      next (Nat.succ k)

theorem check_eq (p : Stage) (r : Nat) (x : Row) (g : Nat) (fs : List Arrivals) (k : Nat) :
    check p r x g fs k = test p r x g k fs := by
  induction fs generalizing k with
  | nil => rfl
  | cons f fs ih =>
    change ((Nat.ble (Nat.succ (Nat.mul k H)) (reachN p r g k x) ||
      Nat.ble (cutoff p) (reachN p r g k x) || search f (reachN p r g k x) x.s) &&
      check p r x g fs (Nat.succ k)) = _
    rw [test, reachN_eq, ih, search_eq, Bool.eq_iff_iff]
    simp only [Bool.and_eq_true,Bool.or_eq_true,Nat.ble_eq,Nat.succ_le_iff,
      decide_eq_true_eq,Nat.mul_eq]
    <;> rfl

def valid (p : Stage) (r : Nat) (x : Row) :=
  Nat.ble H x.u && Nat.ble (Nat.succ x.u) p.top && Nat.ble x.s p.bound &&
    Nat.ble x.y (Nat.mul r H) && Nat.ble x.y p.top

theorem valid_eq (p : Stage) (r : Nat) (x : Row) : valid p r x = chargeReady p r x := by
  rw [Bool.eq_iff_iff]
  simp only [valid,chargeReady,Bool.and_eq_true,Nat.ble_eq,Nat.succ_le_iff,decide_eq_true_eq,
    Nat.mul_eq,and_assoc]

def partN (p : Stage) (r : Nat) (fs : List Arrivals) : List Row → Bool :=
  List.rec (motive := fun _ => Bool) true fun x _ next =>
    valid p r x && check p r x (gap x.u) fs (Nat.succ r) && next

theorem partN_eq (p : Stage) (r : Nat) (fs : List Arrivals) (xs : List Row) :
    partN p r fs xs = part p r fs xs := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    change (valid p r x && check p r x (gap x.u) fs (Nat.succ r) &&
      partN p r fs xs) = _
    rw [ih, check_eq, valid_eq]
    exact (List.all_cons ..).symm

end
end Scan

def a0 : Arrivals := .empty
def a1 : Arrivals := (.node 650000 62237 .empty .empty)
def a2 : Arrivals := (.node 1500000 91111 (.node 1300000 81199 .empty .empty) .empty)
def a3 : Arrivals := (.node 2350000 106701 (.node 2250000 100589 (.node 2200000 97318 .empty .empty) (.node 2300000 104003 .empty .empty)) (.node 2500000 114902 (.node 2400000 110242 .empty .empty) (.node 2650000 121933 .empty .empty)))
def a4 : Arrivals := (.node 3250000 118479 (.node 3050000 110417 (.node 2950000 105236 (.node 2900000 103395 (.node 2850000 101674 .empty .empty) .empty) (.node 3000000 108670 .empty .empty)) (.node 3150000 114048 (.node 3100000 111983 .empty .empty) (.node 3200000 116369 .empty .empty))) (.node 3500000 130026 (.node 3350000 123645 (.node 3300000 121228 .empty .empty) (.node 3400000 126121 .empty .empty)) (.node 3700000 136636 (.node 3600000 133310 .empty .empty) (.node 3800000 139994 .empty .empty))))
def a5 : Arrivals := (.node 4100000 126953 (.node 3850000 118169 (.node 3650000 109811 (.node 3600000 106925 (.node 3500000 103871 .empty .empty) .empty) (.node 3750000 113532 .empty .empty)) (.node 4000000 123114 (.node 3950000 120911 .empty .empty) (.node 4050000 124842 .empty .empty))) (.node 4550000 141940 (.node 4350000 136136 (.node 4250000 132259 (.node 4150000 129171 .empty .empty) .empty) (.node 4450000 138755 .empty .empty)) (.node 4800000 148419 (.node 4700000 145443 .empty .empty) (.node 4900000 197000 .empty .empty))))
def a6 : Arrivals := (.node 5050000 135487 (.node 4700000 126121 (.node 4500000 116359 (.node 4400000 112569 .empty .empty) (.node 4600000 122049 .empty .empty)) (.node 4950000 132636 (.node 4850000 129890 .empty .empty) .empty)) (.node 5400000 145970 (.node 5250000 141428 (.node 5150000 138826 .empty .empty) (.node 5300000 143365 .empty .empty)) (.node 5750000 197000 (.node 5500000 148692 .empty .empty) .empty)))
def a7 : Arrivals := (.node 5900000 140002 (.node 5600000 130730 (.node 5350000 122665 (.node 5200000 116469 (.node 5050000 109435 .empty .empty) .empty) (.node 5450000 127329 .empty .empty)) (.node 5800000 136107 (.node 5700000 133576 .empty .empty) (.node 5850000 138056 .empty .empty))) (.node 6150000 147404 (.node 6050000 145054 (.node 6000000 143483 (.node 5950000 140624 .empty .empty) .empty) (.node 6100000 146308 .empty .empty)) (.node 6450000 155061 (.node 6200000 148908 .empty .empty) (.node 6550000 197000 .empty .empty))))
def a8 : Arrivals := (.node 6650000 138980 (.node 6150000 124943 (.node 5950000 117320 (.node 5750000 112146 .empty .empty) (.node 6100000 123225 .empty .empty)) (.node 6450000 134460 (.node 6300000 128977 .empty .empty) (.node 6500000 135173 .empty .empty))) (.node 7050000 150473 (.node 6850000 145501 (.node 6700000 140639 .empty .empty) (.node 6950000 147930 .empty .empty)) (.node 7200000 155906 (.node 7150000 153556 .empty .empty) (.node 7850000 197000 .empty .empty))))
def a9 : Arrivals := (.node 7600000 145321 (.node 7100000 134685 (.node 6850000 126922 (.node 6600000 119963 .empty .empty) (.node 7050000 133125 .empty .empty)) (.node 7450000 142753 (.node 7250000 138334 .empty .empty) .empty)) (.node 8000000 153515 (.node 7750000 149571 (.node 7700000 147724 .empty .empty) .empty) (.node 8550000 197000 (.node 8050000 155892 .empty .empty) .empty)))
def a10 : Arrivals := (.node 8250000 144342 (.node 7850000 135479 (.node 7550000 126971 (.node 7300000 118649 .empty .empty) (.node 7700000 131641 .empty .empty)) (.node 8100000 140742 (.node 8000000 139184 .empty .empty) (.node 8200000 142708 .empty .empty))) (.node 8650000 151701 (.node 8400000 148039 (.node 8350000 146803 .empty .empty) (.node 8450000 148793 .empty .empty)) (.node 8750000 155517 (.node 8700000 153922 .empty .empty) (.node 9200000 197000 .empty .empty))))
def a11 : Arrivals := (.node 9200000 149377 (.node 8550000 136833 (.node 8250000 125197 (.node 7950000 116885 .empty .empty) (.node 8300000 127423 .empty .empty)) (.node 9050000 145495 (.node 8900000 141317 .empty .empty) .empty)) (.node 9400000 153288 (.node 9350000 152968 (.node 9250000 150120 .empty .empty) .empty) (.node 10050000 197000 (.node 9450000 155370 .empty .empty) .empty)))
def a12 : Arrivals := (.node 9800000 146596 (.node 9550000 140467 (.node 9250000 136654 (.node 8850000 130783 .empty .empty) .empty) (.node 9700000 144257 .empty .empty)) (.node 10300000 156388 (.node 10200000 153851 (.node 9900000 148884 .empty .empty) .empty) (.node 10750000 197000 .empty .empty)))
def a13 : Arrivals := (.node 10500000 146576 (.node 10050000 137758 (.node 9550000 124115 (.node 9500000 122789 .empty .empty) (.node 9850000 132326 .empty .empty)) (.node 10350000 143198 (.node 10150000 139456 .empty .empty) .empty)) (.node 11000000 155588 (.node 10850000 152364 (.node 10600000 148822 .empty .empty) (.node 10900000 154136 .empty .empty)) (.node 11650000 197000 (.node 11400000 161145 .empty .empty) .empty)))
def a14 : Arrivals := (.node 11550000 152751 (.node 11000000 140673 (.node 10650000 132537 (.node 10150000 125056 .empty .empty) (.node 10950000 138714 .empty .empty)) (.node 11400000 148903 (.node 11200000 146246 .empty .empty) .empty)) (.node 12250000 161986 (.node 11650000 155303 (.node 11600000 153582 .empty .empty) .empty) (.node 13100000 197000 (.node 12300000 164676 .empty .empty) .empty)))
def a15 : Arrivals := (.node 12100000 148905 (.node 11850000 144344 (.node 11550000 138554 (.node 11050000 132329 .empty .empty) .empty) (.node 12050000 148585 .empty .empty)) (.node 12950000 161268 (.node 12500000 156047 (.node 12400000 155151 .empty .empty) .empty) (.node 13200000 197000 .empty .empty)))
def a16 : Arrivals := (.node 13050000 153691 (.node 12600000 146302 (.node 12350000 142262 (.node 11700000 135240 .empty .empty) .empty) (.node 12800000 150494 .empty .empty)) (.node 13900000 164419 (.node 13650000 161218 (.node 13200000 155889 .empty .empty) .empty) (.node 14450000 197000 .empty .empty)))
def a17 : Arrivals := (.node 13850000 155406 (.node 13500000 149360 (.node 13050000 142183 (.node 12350000 131466 .empty .empty) .empty) (.node 13750000 153760 .empty .empty)) (.node 14550000 162682 (.node 14500000 160153 .empty .empty) (.node 15300000 197000 .empty .empty)))
def a18 : Arrivals := (.node 14600000 154185 (.node 14200000 148987 (.node 13900000 142898 (.node 13250000 134896 .empty .empty) .empty) (.node 14250000 149202 .empty .empty)) (.node 15400000 164433 (.node 15200000 161624 (.node 14650000 156043 .empty .empty) .empty) (.node 16000000 197000 .empty .empty)))
def a19 : Arrivals := (.node 15350000 156176 (.node 14900000 149701 (.node 14600000 144270 (.node 13900000 136070 .empty .empty) .empty) (.node 15300000 154721 .empty .empty)) (.node 16150000 162051 (.node 15850000 161179 .empty .empty) (.node 16700000 197000 .empty .empty)))
def a20 : Arrivals := (.node 16100000 155828 (.node 15650000 150674 (.node 15400000 146188 (.node 14600000 135412 .empty .empty) .empty) (.node 16000000 154355 .empty .empty)) (.node 16800000 163711 (.node 16700000 161548 .empty .empty) (.node 17550000 197000 .empty .empty)))
def a21 : Arrivals := (.node 16900000 155994 (.node 16150000 146382 (.node 15450000 139145 .empty .empty) (.node 16500000 152102 .empty .empty)) (.node 17600000 163671 (.node 17400000 161059 .empty .empty) (.node 18250000 197000 .empty .empty)))
def a22 : Arrivals := (.node 18050000 159650 (.node 17500000 154956 (.node 16900000 149689 (.node 16150000 140666 .empty .empty) .empty) (.node 17600000 156517 .empty .empty)) (.node 18900000 166738 (.node 18350000 163254 .empty .empty) (.node 19150000 197000 .empty .empty)))
def a23 : Arrivals := (.node 18900000 160392 (.node 18050000 153932 (.node 17650000 148526 (.node 16800000 138463 .empty .empty) .empty) (.node 18300000 156002 .empty .empty)) (.node 19750000 168793 (.node 18950000 161837 .empty .empty) (.node 19900000 197000 .empty .empty)))
def a24 : Arrivals := (.node 19050000 156856 (.node 18500000 149777 (.node 17750000 140385 (.node 17700000 140145 .empty .empty) .empty) (.node 18850000 154640 .empty .empty)) (.node 20450000 169010 (.node 19900000 163352 (.node 19600000 160600 .empty .empty) .empty) (.node 20800000 197000 .empty .empty)))
def a25 : Arrivals := (.node 20250000 159819 (.node 19500000 154309 (.node 19050000 150090 (.node 18350000 141736 .empty .empty) .empty) (.node 19750000 156739 .empty .empty)) (.node 21350000 171038 (.node 21100000 165922 (.node 20500000 162093 .empty .empty) .empty) (.node 21700000 197000 .empty .empty)))
def a26 : Arrivals := (.node 21100000 161208 (.node 19900000 152455 (.node 19000000 142292 .empty .empty) (.node 20450000 156224 .empty .empty)) (.node 21950000 166605 (.node 21150000 161359 .empty .empty) (.node 22350000 197000 .empty .empty)))
def a27 : Arrivals := (.node 21800000 160419 (.node 20750000 151164 (.node 19900000 145667 .empty .empty) (.node 21300000 156287 .empty .empty)) (.node 22650000 168278 (.node 22050000 162822 .empty .empty) (.node 23650000 197000 .empty .empty)))
def a28 : Arrivals := (.node 22750000 162020 (.node 21900000 156366 (.node 21450000 152311 (.node 20550000 144573 .empty .empty) .empty) (.node 22500000 159723 .empty .empty)) (.node 23600000 167914 (.node 23300000 165218 .empty .empty) (.node 24300000 197000 .empty .empty)))
def a29 : Arrivals := (.node 23350000 160461 (.node 22400000 154300 (.node 22050000 151503 (.node 21200000 144236 .empty .empty) .empty) (.node 22700000 156225 .empty .empty)) (.node 24150000 167635 (.node 23450000 162195 .empty .empty) (.node 24950000 197000 .empty .empty)))
def a30 : Arrivals := (.node 24250000 160818 (.node 23450000 155800 (.node 22850000 150241 (.node 22100000 142692 .empty .empty) .empty) (.node 24050000 158801 .empty .empty)) (.node 25150000 168424 (.node 24850000 165735 (.node 24350000 162650 .empty .empty) .empty) (.node 25850000 197000 .empty .empty)))
def a31 : Arrivals := (.node 24950000 160983 (.node 23850000 153721 (.node 22850000 147116 (.node 22750000 144506 .empty .empty) .empty) (.node 24700000 158952 (.node 24150000 156238 .empty .empty) .empty)) (.node 25800000 168297 (.node 25550000 165741 (.node 25050000 162312 .empty .empty) .empty) (.node 26650000 197000 .empty .empty)))
def a32 : Arrivals := (.node 25700000 162555 (.node 24850000 155659 (.node 24450000 151322 (.node 23450000 144517 .empty .empty) .empty) (.node 25550000 161090 .empty .empty)) (.node 26800000 169962 (.node 26400000 165110 .empty .empty) (.node 27500000 197000 .empty .empty)))
def a33 : Arrivals := (.node 26450000 162162 (.node 25700000 154623 (.node 25150000 149366 (.node 24300000 145080 .empty .empty) .empty) (.node 26250000 160317 (.node 25800000 156697 .empty .empty) .empty)) (.node 28050000 174464 (.node 27350000 166507 (.node 27100000 166058 .empty .empty) .empty) (.node 29000000 197000 .empty .empty)))
def a34 : Arrivals := (.node 27150000 162242 (.node 26150000 152724 (.node 25850000 150067 (.node 25000000 144955 .empty .empty) .empty) (.node 26900000 160024 (.node 26450000 155362 .empty .empty) .empty)) (.node 28750000 173210 (.node 28100000 167637 (.node 27750000 164915 .empty .empty) .empty) (.node 29050000 197000 .empty .empty)))
def a35 : Arrivals := (.node 27850000 160735 (.node 26950000 153652 (.node 26750000 153110 (.node 25650000 145118 .empty .empty) .empty) (.node 27750000 157858 (.node 27150000 155487 .empty .empty) .empty)) (.node 29400000 170731 (.node 28600000 166448 (.node 27900000 161855 .empty .empty) .empty) (.node 30550000 197000 (.node 29500000 173159 .empty .empty) .empty)))
def a36 : Arrivals := (.node 28750000 161374 (.node 27900000 153895 (.node 27350000 150600 (.node 26550000 146921 .empty .empty) .empty) (.node 28450000 157712 (.node 28000000 156525 .empty .empty) .empty)) (.node 29550000 167748 (.node 29300000 165493 (.node 28800000 162384 .empty .empty) .empty) (.node 31250000 197000 (.node 30250000 171355 .empty .empty) .empty)))
def a37 : Arrivals := (.node 29350000 160054 (.node 28550000 154988 (.node 28200000 153159 (.node 27200000 146966 .empty .empty) .empty) (.node 29100000 158003 (.node 28700000 156364 .empty .empty) .empty)) (.node 30200000 167294 (.node 29950000 165129 (.node 29450000 162115 .empty .empty) .empty) (.node 32100000 197000 (.node 30950000 170760 .empty .empty) .empty)))
def a38 : Arrivals := (.node 30100000 161817 (.node 28950000 154250 (.node 27950000 148060 (.node 27850000 144133 .empty .empty) .empty) (.node 29950000 160586 (.node 29200000 155953 .empty .empty) .empty)) (.node 31600000 169473 (.node 30900000 166267 (.node 30800000 163740 .empty .empty) .empty) (.node 32750000 197000 (.node 31750000 171907 .empty .empty) .empty)))
def a39 : Arrivals := (.node 31500000 164095 (.node 30200000 157329 (.node 29800000 153517 (.node 28750000 147443 .empty .empty) .empty) (.node 30900000 161595 .empty .empty)) (.node 32500000 171782 (.node 31850000 167424 (.node 31750000 165228 .empty .empty) .empty) (.node 33450000 197000 .empty .empty)))
def a40 : Arrivals := (.node 32150000 164294 (.node 30750000 155765 (.node 30300000 153707 (.node 29400000 144429 .empty .empty) .empty) (.node 31600000 161910 (.node 31350000 160331 .empty .empty) .empty)) (.node 33150000 172668 (.node 32750000 166743 (.node 32450000 164925 .empty .empty) .empty) (.node 34300000 197000 .empty .empty)))
def a41 : Arrivals := (.node 33150000 165267 (.node 31300000 155839 (.node 31100000 154417 (.node 30050000 145763 .empty .empty) .empty) (.node 33000000 163947 (.node 32200000 161217 .empty .empty) .empty)) (.node 34150000 172475 (.node 33950000 170064 (.node 33800000 167831 .empty .empty) .empty) (.node 35000000 197000 .empty .empty)))
def a42 : Arrivals := (.node 33700000 164236 (.node 32100000 156167 (.node 31850000 154741 (.node 30950000 145734 .empty .empty) .empty) (.node 33100000 161633 (.node 32900000 160886 .empty .empty) .empty)) (.node 34700000 168636 (.node 34100000 166143 (.node 34000000 164838 .empty .empty) .empty) (.node 36550000 197000 (.node 34900000 174499 .empty .empty) .empty)))
def a43 : Arrivals := (.node 34400000 163558 (.node 32700000 155976 (.node 32450000 154514 (.node 31600000 144449 .empty .empty) .empty) (.node 33800000 161490 (.node 33550000 160933 .empty .empty) .empty)) (.node 35350000 167565 (.node 34950000 165636 (.node 34650000 165060 .empty .empty) .empty) (.node 36550000 197000 (.node 35700000 169630 .empty .empty) .empty)))
def a44 : Arrivals := (.node 35650000 165988 (.node 34400000 160784 (.node 32600000 145532 (.node 32300000 143818 .empty .empty) (.node 33500000 156305 .empty .empty)) (.node 35250000 164126 (.node 34500000 161674 .empty .empty) .empty)) (.node 36450000 170043 (.node 36150000 168240 (.node 36050000 166708 .empty .empty) .empty) (.node 38050000 197000 (.node 37200000 174627 .empty .empty) .empty)))
def a45 : Arrivals := (.node 36300000 166319 (.node 35300000 161481 (.node 33950000 149485 (.node 33150000 144602 .empty .empty) (.node 34550000 158121 .empty .empty)) (.node 36200000 165159 (.node 35950000 163437 .empty .empty) .empty)) (.node 37100000 169239 (.node 37000000 168877 (.node 36900000 167380 .empty .empty) .empty) (.node 38750000 197000 (.node 37850000 178139 .empty .empty) .empty)))
def a46 : Arrivals := (.node 36850000 165437 (.node 35200000 155957 (.node 34900000 153904 (.node 33850000 146971 .empty .empty) .empty) (.node 36100000 162790 (.node 35750000 160062 .empty .empty) .empty)) (.node 37700000 169296 (.node 37600000 169131 (.node 37200000 167159 .empty .empty) .empty) (.node 39600000 197000 (.node 38750000 172669 .empty .empty) .empty)))
def a47 : Arrivals := (.node 37550000 165656 (.node 36600000 161904 (.node 35550000 156573 (.node 34500000 147433 .empty .empty) .empty) (.node 37450000 164125 .empty .empty)) (.node 39400000 172791 (.node 38600000 169966 (.node 38250000 168060 .empty .empty) .empty) (.node 40300000 197000 .empty .empty)))
def a48 : Arrivals := (.node 38500000 166466 (.node 37300000 161268 (.node 36400000 156273 (.node 35400000 148953 .empty .empty) .empty) (.node 38150000 164803 (.node 37550000 162839 .empty .empty) .empty)) (.node 40100000 173388 (.node 39350000 170082 (.node 39100000 168901 .empty .empty) .empty) (.node 40950000 197000 .empty .empty)))
def a49 : Arrivals := (.node 38800000 164069 (.node 37200000 156473 (.node 36850000 154777 (.node 36050000 149505 .empty .empty) .empty) (.node 38200000 162053 (.node 37950000 160247 .empty .empty) .empty)) (.node 40150000 169720 (.node 39800000 167824 (.node 39050000 165418 .empty .empty) .empty) (.node 41850000 197000 (.node 40950000 172374 .empty .empty) .empty)))
def a50 : Arrivals := (.node 40050000 166540 (.node 38800000 161239 (.node 38000000 157623 (.node 36700000 149114 .empty .empty) .empty) (.node 39650000 164561 (.node 38950000 162464 .empty .empty) .empty)) (.node 41600000 172865 (.node 40600000 169269 (.node 40450000 167824 .empty .empty) .empty) (.node 42950000 197000 .empty .empty)))
def a51 : Arrivals := (.node 40600000 166142 (.node 39500000 160332 (.node 37650000 150133 (.node 37600000 149885 .empty .empty) (.node 38950000 156671 .empty .empty)) (.node 40350000 165234 (.node 39750000 162286 .empty .empty) .empty)) (.node 42300000 172590 (.node 41550000 170020 (.node 41350000 168442 .empty .empty) .empty) (.node 43850000 197000 (.node 43150000 174932 .empty .empty) .empty)))
def a52 : Arrivals := (.node 41350000 165541 (.node 39700000 158088 (.node 39200000 154038 (.node 38250000 147409 .empty .empty) .empty) (.node 41000000 164004 (.node 40400000 162183 .empty .empty) .empty)) (.node 43150000 173300 (.node 42350000 169291 (.node 42000000 167870 .empty .empty) .empty) (.node 45550000 197000 (.node 44050000 175771 .empty .empty) .empty)))
def a53 : Arrivals := (.node 41850000 165395 (.node 40250000 155885 (.node 39950000 153910 (.node 38900000 147398 .empty .empty) .empty) (.node 41100000 161547 (.node 41050000 161460 .empty .empty) .empty)) (.node 43850000 172126 (.node 43000000 169495 (.node 42650000 167737 .empty .empty) .empty) (.node 46250000 197000 (.node 44700000 175725 .empty .empty) .empty)))
def a54 : Arrivals := (.node 42850000 166128 (.node 40950000 155997 (.node 40850000 155845 (.node 39800000 149138 .empty .empty) .empty) (.node 42550000 164739 (.node 41750000 161731 .empty .empty) .empty)) (.node 44500000 172529 (.node 43750000 169559 (.node 43550000 168460 .empty .empty) .empty) (.node 46900000 197000 (.node 45400000 174378 .empty .empty) .empty)))
def a55 : Arrivals := (.node 43800000 166961 (.node 42700000 162273 (.node 41850000 157978 (.node 40450000 151395 .empty .empty) (.node 42400000 160648 .empty .empty)) (.node 43500000 165333 (.node 43250000 164345 .empty .empty) .empty)) (.node 45400000 172546 (.node 44550000 170020 (.node 44350000 169160 .empty .empty) .empty) (.node 47750000 197000 (.node 46700000 175813 .empty .empty) .empty)))
def a56 : Arrivals := (.node 45000000 168745 (.node 43250000 162482 (.node 42400000 158259 (.node 41150000 149448 .empty .empty) .empty) (.node 44900000 167907 (.node 44100000 165389 .empty .empty) .empty)) (.node 46900000 174643 (.node 46050000 171986 (.node 45300000 170100 .empty .empty) .empty) (.node 49550000 197000 (.node 48450000 181242 .empty .empty) .empty)))
def a57 : Arrivals := (.node 45750000 169174 (.node 44150000 162927 (.node 43400000 159134 (.node 42000000 152399 .empty .empty) .empty) (.node 45050000 166369 .empty .empty)) (.node 48250000 176804 (.node 47600000 174260 (.node 46700000 171736 .empty .empty) .empty) (.node 50250000 197000 .empty .empty)))
def a58 : Arrivals := (.node 46750000 169835 (.node 44600000 161887 (.node 44050000 158145 (.node 42700000 151556 .empty .empty) .empty) (.node 46050000 167608 (.node 45450000 165132 .empty .empty) .empty)) (.node 48950000 176028 (.node 48450000 174924 (.node 47600000 172364 .empty .empty) .empty) (.node 50900000 197000 .empty .empty)))
def a59 : Arrivals := (.node 47450000 169820 (.node 45550000 163110 (.node 44700000 158636 (.node 43350000 152080 .empty .empty) .empty) (.node 47100000 168570 (.node 46400000 166293 .empty .empty) .empty)) (.node 49600000 176747 (.node 49150000 174499 (.node 48250000 172141 .empty .empty) .empty) (.node 51750000 197000 .empty .empty)))
def a60 : Arrivals := (.node 48050000 169259 (.node 46450000 163734 (.node 45400000 158673 (.node 44250000 152088 .empty .empty) .empty) (.node 47350000 166887 (.node 47250000 165848 .empty .empty) .empty)) (.node 50450000 175549 (.node 49800000 174980 (.node 48950000 172484 .empty .empty) .empty) (.node 52450000 197000 .empty .empty)))
def a61 : Arrivals := (.node 48750000 168147 (.node 46800000 162082 (.node 45900000 158654 (.node 44900000 152244 .empty .empty) .empty) (.node 48650000 168004 (.node 47650000 165540 .empty .empty) .empty)) (.node 50700000 174728 (.node 49800000 172108 (.node 49050000 169731 .empty .empty) .empty) (.node 53100000 197000 (.node 51150000 177009 .empty .empty) .empty)))
def a62 : Arrivals := (.node 49450000 168748 (.node 47650000 162269 (.node 46750000 158278 (.node 45550000 151699 .empty .empty) .empty) (.node 48900000 166701 (.node 48500000 165140 .empty .empty) .empty)) (.node 51350000 175314 (.node 50450000 171867 (.node 49650000 169583 .empty .empty) .empty) (.node 54000000 197000 (.node 51800000 175662 .empty .empty) .empty)))
def a63 : Arrivals := (.node 50400000 169904 (.node 48350000 162699 (.node 47600000 159016 (.node 46450000 152744 .empty .empty) .empty) (.node 50200000 168535 (.node 49200000 165578 .empty .empty) .empty)) (.node 52700000 176224 (.node 52000000 173784 (.node 51150000 172191 .empty .empty) .empty) (.node 54650000 197000 .empty .empty)))
def a64 : Arrivals := (.node 50850000 168718 (.node 49050000 161959 (.node 48250000 157498 (.node 47100000 150382 .empty .empty) .empty) (.node 50150000 166047 (.node 49850000 165608 .empty .empty) .empty)) (.node 52900000 175329 (.node 52000000 172716 (.node 51250000 170378 .empty .empty) .empty) (.node 55300000 197000 (.node 53350000 177624 .empty .empty) .empty)))
def a65 : Arrivals := (.node 51650000 169031 (.node 49900000 162236 (.node 49100000 159074 (.node 47750000 151923 .empty .empty) .empty) (.node 51100000 167108 (.node 50700000 165325 .empty .empty) .empty)) (.node 53550000 174016 (.node 52700000 171616 (.node 51850000 169305 .empty .empty) .empty) (.node 56200000 197000 (.node 54000000 176144 .empty .empty) .empty)))
def a66 : Arrivals := (.node 52600000 169607 (.node 50800000 163539 (.node 50000000 159477 (.node 48650000 152199 .empty .empty) .empty) (.node 52400000 168263 (.node 51700000 166434 .empty .empty) .empty)) (.node 55750000 176985 (.node 54250000 174397 (.node 53350000 171860 .empty .empty) .empty) (.node 57350000 197000 .empty .empty)))
def a67 : Arrivals := (.node 53200000 170202 (.node 51500000 162901 (.node 50700000 158937 (.node 49300000 151654 .empty .empty) .empty) (.node 52650000 166969 (.node 52350000 166380 .empty .empty) .empty)) (.node 56600000 180029 (.node 55100000 174947 (.node 54250000 172418 .empty .empty) .empty) (.node 58250000 197000 .empty .empty)))
def a68 : Arrivals := (.node 54050000 170451 (.node 52100000 162511 (.node 51250000 158179 (.node 50000000 151254 .empty .empty) .empty) (.node 53750000 168976 (.node 52950000 165738 .empty .empty) .empty)) (.node 57300000 177282 (.node 56250000 175786 (.node 54900000 172698 .empty .empty) .empty) (.node 58900000 197000 .empty .empty)))
def a69 : Arrivals := (.node 54700000 169667 (.node 52800000 162851 (.node 52300000 160779 (.node 50850000 154344 .empty .empty) .empty) (.node 54600000 169545 (.node 53650000 166924 .empty .empty) .empty)) (.node 59100000 182231 (.node 57100000 176354 (.node 55550000 172997 .empty .empty) .empty) (.node 59550000 197000 .empty .empty)))
def a70 : Arrivals := (.node 55400000 169954 (.node 53700000 164289 (.node 52650000 158971 (.node 51550000 153846 .empty .empty) .empty) (.node 54900000 166770 (.node 54300000 165953 .empty .empty) .empty)) (.node 57800000 176722 (.node 57300000 174681 (.node 56450000 172421 .empty .empty) .empty) (.node 60600000 197000 (.node 58850000 178577 .empty .empty) .empty)))
def a71 : Arrivals := (.node 56050000 170156 (.node 54300000 163437 (.node 53400000 159500 (.node 52200000 153928 .empty .empty) .empty) (.node 55950000 168840 (.node 55150000 166587 .empty .empty) .empty)) (.node 59500000 178029 (.node 58000000 174902 (.node 57100000 172612 .empty .empty) .empty) (.node 61100000 197000 .empty .empty)))
def a72 : Arrivals := (.node 56800000 169026 (.node 55000000 162015 (.node 54100000 160325 (.node 53100000 156694 .empty .empty) .empty) (.node 56150000 165590 (.node 55850000 165205 .empty .empty) .empty)) (.node 58650000 175274 (.node 57800000 172886 (.node 56950000 169602 .empty .empty) .empty) (.node 62150000 197000 (.node 60150000 180213 .empty .empty) .empty)))
def a73 : Arrivals := (.node 57500000 169516 (.node 55250000 160263 (.node 55150000 158712 (.node 53750000 153337 .empty .empty) .empty) (.node 56750000 166127 (.node 56000000 164338 .empty .empty) .empty)) (.node 61050000 180816 (.node 59550000 174278 (.node 58650000 172353 .empty .empty) .empty) (.node 63550000 197000 .empty .empty)))
def a74 : Arrivals := (.node 58300000 169874 (.node 56500000 163041 (.node 55850000 160831 (.node 54400000 154318 .empty .empty) .empty) (.node 58150000 168777 (.node 57350000 166355 .empty .empty) .empty)) (.node 60650000 176556 (.node 60200000 174519 (.node 59300000 172202 .empty .empty) .empty) (.node 64200000 197000 (.node 62850000 182406 .empty .empty) .empty)))
def a75 : Arrivals := (.node 59250000 171295 (.node 56800000 162011 (.node 56750000 160538 (.node 55300000 155315 .empty .empty) .empty) (.node 59050000 169557 (.node 58050000 165795 .empty .empty) .empty)) (.node 62400000 179053 (.node 60850000 176018 (.node 60000000 172495 .empty .empty) .empty) (.node 64350000 197000 .empty .empty)))
def a76 : Arrivals := (.node 60850000 172852 (.node 57900000 162889 (.node 57300000 160756 (.node 55950000 155562 .empty .empty) .empty) (.node 59700000 169952 (.node 58700000 166192 .empty .empty) .empty)) (.node 64150000 180179 (.node 62200000 176957 (.node 61750000 175048 .empty .empty) .empty) (.node 65750000 197000 .empty .empty)))
def a77 : Arrivals := (.node 60700000 169810 (.node 58800000 163978 (.node 57650000 157955 (.node 56600000 153176 .empty .empty) .empty) (.node 60350000 169417 (.node 59550000 166004 .empty .empty) .empty)) (.node 65050000 181751 (.node 62400000 175266 (.node 61550000 173061 .empty .empty) .empty) (.node 66450000 197000 .empty .empty)))
def a78 : Arrivals := (.node 61250000 170047 (.node 59650000 164201 (.node 58650000 159687 (.node 57500000 154023 .empty .empty) .empty) (.node 60550000 167935 .empty .empty)) (.node 65700000 180063 (.node 63100000 175545 (.node 62200000 173223 .empty .empty) .empty) (.node 67100000 197000 .empty .empty)))
def a79 : Arrivals := (.node 63100000 171557 (.node 60950000 166691 (.node 59600000 161822 (.node 58150000 155496 .empty .empty) (.node 60100000 163392 .empty .empty)) (.node 62250000 169630 (.node 61500000 168601 .empty .empty) .empty)) (.node 65450000 178016 (.node 64400000 175485 (.node 63950000 173628 .empty .empty) .empty) (.node 67950000 197000 (.node 66400000 181041 .empty .empty) .empty)))
def a80 : Arrivals := (.node 62600000 170282 (.node 60950000 163990 (.node 58900000 157478 (.node 58850000 156386 .empty .empty) .empty) (.node 62200000 168852 (.node 61800000 167142 .empty .empty) .empty)) (.node 65100000 176710 (.node 64600000 174743 (.node 63750000 172613 .empty .empty) .empty) (.node 68850000 197000 (.node 67750000 181374 .empty .empty) .empty)))
def a81 : Arrivals := (.node 64400000 172755 (.node 61850000 165720 (.node 60550000 159604 (.node 59700000 156174 .empty .empty) .empty) (.node 63450000 169823 (.node 62500000 167531 .empty .empty) .empty)) (.node 67950000 182399 (.node 65950000 175606 (.node 65300000 174997 .empty .empty) .empty) (.node 69850000 197000 .empty .empty)))
def a82 : Arrivals := (.node 64150000 169851 (.node 62550000 165390 (.node 61300000 159825 (.node 60400000 156034 .empty .empty) .empty) (.node 63750000 169366 .empty .empty)) (.node 68600000 182046 (.node 66650000 175872 (.node 65300000 173178 .empty .empty) .empty) (.node 70500000 197000 .empty .empty)))
def a83 : Arrivals := (.node 65950000 173339 (.node 64000000 167010 (.node 63150000 165390 (.node 61050000 157821 .empty .empty) .empty) (.node 64800000 170001 .empty .empty)) (.node 69450000 181271 (.node 67300000 176105 .empty .empty) (.node 71050000 197000 .empty .empty)))
def a84 : Arrivals := (.node 66650000 172569 (.node 63850000 163318 (.node 63050000 161067 (.node 61950000 156306 .empty .empty) .empty) (.node 65650000 170301 (.node 64700000 168310 .empty .empty) .empty)) (.node 70150000 180750 (.node 68150000 175053 (.node 67500000 174440 .empty .empty) .empty) (.node 72050000 197000 (.node 71000000 181268 .empty .empty) .empty)))
def a85 : Arrivals := (.node 67500000 172681 (.node 64500000 163498 (.node 62850000 157487 (.node 62600000 156062 .empty .empty) .empty) (.node 66350000 170355 (.node 65600000 168107 .empty .empty) .empty)) (.node 70800000 180085 (.node 69900000 177685 (.node 68400000 174872 .empty .empty) .empty) (.node 74550000 197000 (.node 72400000 183428 .empty .empty) .empty)))
def a86 : Arrivals := (.node 68150000 172093 (.node 66350000 167859 (.node 65350000 164532 (.node 63250000 158325 .empty .empty) .empty) (.node 67150000 169811 .empty .empty)) (.node 72200000 182871 (.node 70550000 177959 (.node 69050000 174115 .empty .empty) .empty) (.node 75300000 197000 .empty .empty)))
def a87 : Arrivals := (.node 68850000 172090 (.node 67150000 168110 (.node 66050000 164605 (.node 64150000 157412 .empty .empty) .empty) (.node 67900000 170121 .empty .empty)) (.node 72850000 183249 (.node 71250000 178285 (.node 69700000 174112 .empty .empty) .empty) (.node 75950000 197000 .empty .empty)))
def a88 : Arrivals := (.node 69700000 173150 (.node 67550000 166233 (.node 66300000 162779 (.node 64800000 156356 .empty .empty) .empty) (.node 68550000 170049 .empty .empty)) (.node 73850000 183830 (.node 72100000 177988 (.node 70600000 175257 .empty .empty) .empty) (.node 76750000 197000 .empty .empty)))
def a89 : Arrivals := (.node 70400000 172624 (.node 67650000 164956 (.node 66150000 158417 (.node 65450000 156551 .empty .empty) .empty) (.node 69350000 170220 (.node 68800000 168586 .empty .empty) .empty)) (.node 75300000 184674 (.node 72800000 178671 (.node 71250000 174552 .empty .empty) .empty) (.node 77500000 197000 .empty .empty)))
def a90 : Arrivals := (.node 71050000 171614 (.node 68500000 164566 (.node 67050000 159226 (.node 66350000 156014 .empty .empty) .empty) (.node 70100000 169748 (.node 69100000 167401 .empty .empty) .empty)) (.node 73450000 177555 (.node 72600000 175516 (.node 71950000 173596 .empty .empty) .empty) (.node 78150000 197000 (.node 75050000 182427 .empty .empty) .empty)))
def a91 : Arrivals := (.node 71950000 173100 (.node 69200000 166214 (.node 67250000 158647 (.node 67000000 157318 .empty .empty) .empty) (.node 70750000 169792 (.node 70350000 169369 .empty .empty) .empty)) (.node 76050000 182981 (.node 74300000 179345 (.node 72800000 175068 .empty .empty) .empty) (.node 78950000 197000 .empty .empty)))
def a92 : Arrivals := (.node 73450000 175223 (.node 71050000 169861 (.node 69800000 166050 (.node 67700000 158217 .empty .empty) .empty) (.node 72600000 173204 .empty .empty)) (.node 77500000 183786 (.node 76600000 181240 (.node 75000000 177970 .empty .empty) .empty) (.node 79700000 197000 .empty .empty)))
def a93 : Arrivals := (.node 74150000 173035 (.node 71350000 168370 (.node 69950000 162107 (.node 68550000 156548 .empty .empty) (.node 70500000 164255 .empty .empty)) (.node 73250000 172172 (.node 72300000 170222 .empty .empty) .empty)) (.node 77250000 181584 (.node 75650000 177055 (.node 74800000 174872 .empty .empty) .empty) (.node 80350000 197000 (.node 78150000 184146 .empty .empty) .empty)))
def a94 : Arrivals := (.node 74150000 172560 (.node 71450000 165491 (.node 69400000 159544 (.node 69250000 158691 .empty .empty) .empty) (.node 73300000 170489 (.node 72600000 168823 .empty .empty) .empty)) (.node 77450000 181036 (.node 75500000 176232 (.node 75000000 174484 .empty .empty) .empty) (.node 81150000 197000 (.node 78300000 183511 .empty .empty) .empty)))
def a95 : Arrivals := (.node 74800000 173801 (.node 72000000 163553 (.node 71250000 161305 (.node 69900000 155991 .empty .empty) .empty) (.node 73750000 170760 (.node 72850000 167755 .empty .empty) .empty)) (.node 79700000 184252 (.node 78300000 181477 (.node 76150000 175058 .empty .empty) .empty) (.node 81900000 197000 .empty .empty)))
def a96 : Arrivals := (.node 76350000 174801 (.node 72950000 166542 (.node 70950000 158848 (.node 70800000 157595 .empty .empty) .empty) (.node 75500000 172847 (.node 74500000 170913 .empty .empty) .empty)) (.node 80350000 183223 (.node 79000000 179918 (.node 77850000 177469 .empty .empty) .empty) (.node 82600000 197000 .empty .empty)))
def a97 : Arrivals := (.node 77700000 175567 (.node 74800000 169827 (.node 73350000 166221 (.node 71450000 159475 .empty .empty) .empty) (.node 76350000 173138 .empty .empty)) (.node 80350000 182549 (.node 78750000 177865 .empty .empty) (.node 83400000 197000 .empty .empty)))
def a98 : Arrivals := (.node 78350000 175725 (.node 75450000 170021 (.node 74200000 166721 (.node 72100000 160202 .empty .empty) .empty) (.node 77000000 172898 .empty .empty)) (.node 81350000 183054 (.node 80550000 180627 .empty .empty) (.node 84150000 197000 .empty .empty)))
def a99 : Arrivals := (.node 77700000 174569 (.node 75150000 165478 (.node 74900000 163780 (.node 73000000 158324 .empty .empty) .empty) (.node 76750000 171967 (.node 76050000 169607 .empty .empty) .empty)) (.node 82600000 183284 (.node 81700000 181214 (.node 80100000 176783 .empty .empty) .empty) (.node 85800000 197000 (.node 84800000 188809 .empty .empty) .empty)))
def a100 : Arrivals := (.node 79900000 175373 (.node 76750000 168954 (.node 75600000 164857 (.node 73650000 158317 .empty .empty) .empty) (.node 78550000 173053 (.node 77000000 170377 .empty .empty) .empty)) (.node 83450000 184113 (.node 82600000 181658 (.node 80950000 177561 .empty .empty) .empty) (.node 86450000 197000 .empty .empty)))
def a101 : Arrivals := (.node 79250000 173151 (.node 76500000 167633 (.node 74300000 161054 .empty .empty) (.node 78050000 170820 .empty .empty)) (.node 83550000 182132 (.node 80550000 177293 .empty .empty) (.node 86350000 197000 .empty .empty)))
def a102 : Arrivals := (.node 81450000 177644 (.node 78950000 170185 (.node 77350000 166100 (.node 75200000 158893 .empty .empty) .empty) (.node 79900000 173245 .empty .empty)) (.node 85300000 184320 (.node 84800000 182736 (.node 82300000 178319 .empty .empty) .empty) (.node 88000000 197000 .empty .empty)))
def a103 : Arrivals := (.node 83150000 176836 (.node 78950000 169875 (.node 77800000 166621 (.node 75850000 159133 .empty .empty) .empty) (.node 81650000 174372 (.node 79950000 171793 .empty .empty) .empty)) (.node 87800000 187164 (.node 85650000 183145 (.node 84100000 178998 .empty .empty) .empty) (.node 88700000 197000 .empty .empty)))
def a104 : Arrivals := (.node 83850000 178145 (.node 79900000 170059 (.node 78700000 166745 (.node 76550000 160156 .empty .empty) .empty) (.node 81450000 174443 .empty .empty)) (.node 88550000 188933 (.node 86350000 183481 (.node 85750000 181177 .empty .empty) .empty) (.node 89550000 197000 .empty .empty)))
def a105 : Arrivals := (.node 82100000 174140 (.node 80200000 168895 (.node 78000000 162896 (.node 77400000 161231 .empty .empty) .empty) (.node 81150000 170795 .empty .empty)) (.node 87550000 184059 (.node 85650000 181051 (.node 83650000 176973 .empty .empty) .empty) (.node 90250000 197000 .empty .empty)))
def a106 : Arrivals := (.node 83850000 174871 (.node 81850000 170606 (.node 80250000 167738 (.node 78100000 160907 .empty .empty) .empty) (.node 83000000 172786 .empty .empty)) (.node 87850000 184400 (.node 85400000 179351 .empty .empty) (.node 90900000 197000 .empty .empty)))
def a107 : Arrivals := (.node 84550000 175697 (.node 82100000 169364 (.node 80850000 165711 (.node 78750000 159756 .empty .empty) .empty) (.node 83650000 173258 (.node 82500000 169722 .empty .empty) .empty)) (.node 88550000 184721 (.node 87650000 182295 (.node 86050000 178091 .empty .empty) .empty) (.node 91800000 197000 .empty .empty)))
def a108 : Arrivals := (.node 85200000 175794 (.node 82650000 169628 (.node 81800000 166165 (.node 79650000 158923 .empty .empty) .empty) (.node 84350000 173539 (.node 83350000 171415 .empty .empty) .empty)) (.node 89450000 184972 (.node 88350000 182580 (.node 86700000 178237 .empty .empty) .empty) (.node 92450000 197000 .empty .empty)))
def a109 : Arrivals := (.node 86100000 176106 (.node 83400000 169355 (.node 82450000 165287 (.node 80300000 158383 .empty .empty) .empty) (.node 84400000 172733 .empty .empty)) (.node 92250000 186324 (.node 89350000 182858 (.node 88500000 180728 .empty .empty) .empty) (.node 94350000 197000 .empty .empty)))
def a110 : Arrivals := (.node 88250000 178730 (.node 84300000 170212 (.node 83050000 165933 (.node 80950000 159051 .empty .empty) .empty) (.node 85850000 174091 .empty .empty)) (.node 93000000 186679 (.node 90750000 183707 .empty .empty) (.node 95050000 197000 .empty .empty)))
def a111 : Arrivals := (.node 87400000 175194 (.node 85600000 170351 (.node 84000000 166362 (.node 81850000 161305 .empty .empty) .empty) (.node 85650000 171959 .empty .empty)) (.node 91450000 184016 (.node 90550000 181627 (.node 88100000 176901 .empty .empty) .empty) (.node 94650000 197000 .empty .empty)))
def a112 : Arrivals := (.node 88300000 175483 (.node 85550000 169297 (.node 84450000 165238 (.node 82500000 159785 .empty .empty) .empty) (.node 86600000 173079 .empty .empty)) (.node 92350000 184234 (.node 91450000 182003 (.node 89800000 177820 .empty .empty) .empty) (.node 95300000 197000 .empty .empty)))
def a113 : Arrivals := (.node 88100000 173049 (.node 86100000 167658 (.node 83400000 163089 (.node 83150000 161535 .empty .empty) .empty) (.node 87250000 171004 (.node 86500000 169117 .empty .empty) .empty)) (.node 92400000 182412 (.node 91600000 180211 (.node 88950000 175571 .empty .empty) .empty) (.node 97250000 197000 (.node 95200000 185835 .empty .empty) .empty)))
def a114 : Arrivals := (.node 89650000 175704 (.node 87800000 170547 (.node 86200000 166495 (.node 84050000 161368 .empty .empty) .empty) (.node 88750000 173543 .empty .empty)) (.node 95850000 188068 (.node 93650000 182979 (.node 92250000 180401 .empty .empty) .empty) (.node 98150000 197000 .empty .empty)))
def a115 : Arrivals := (.node 89650000 174202 (.node 87750000 169247 (.node 86650000 165087 (.node 84700000 159509 .empty .empty) .empty) (.node 88800000 172630 .empty .empty)) (.node 96650000 184440 (.node 94500000 183336 (.node 92000000 178419 .empty .empty) .empty) (.node 98800000 197000 .empty .empty)))
def a116 : Arrivals := (.node 91650000 176470 (.node 88750000 170467 (.node 87550000 167240 (.node 85400000 159974 .empty .empty) .empty) (.node 90300000 173377 .empty .empty)) (.node 97400000 187423 (.node 95400000 183723 (.node 94300000 181265 .empty .empty) .empty) (.node 99450000 197000 .empty .empty)))
def a117 : Arrivals := (.node 94500000 179547 (.node 90100000 172315 (.node 88400000 167747 (.node 86250000 163012 .empty .empty) .empty) (.node 91850000 175082 .empty .empty)) (.node 98050000 186919 (.node 95850000 181983 .empty .empty) (.node 100350000 197000 .empty .empty)))
def a118 : Arrivals := (.node 95150000 179715 (.node 90700000 171957 (.node 89100000 169083 (.node 86950000 161335 .empty .empty) .empty) (.node 92700000 175320 .empty .empty)) (.node 98850000 185842 (.node 96700000 182309 .empty .empty) (.node 101000000 197000 .empty .empty)))
def a119 : Arrivals := (.node 93400000 175443 (.node 90950000 170799 (.node 89800000 167538 (.node 87600000 161745 .empty .empty) .empty) (.node 91700000 172272 .empty .empty)) (.node 99600000 187597 (.node 97400000 182564 (.node 96000000 180017 .empty .empty) .empty) (.node 101650000 197000 .empty .empty)))
def a120 : Arrivals := (.node 94700000 176037 (.node 91250000 169774 (.node 88900000 163938 (.node 88500000 162545 .empty .empty) .empty) (.node 94050000 174498 (.node 92300000 172257 .empty .empty) .empty)) (.node 98300000 182928 (.node 98050000 181025 (.node 96700000 178707 .empty .empty) .empty) (.node 102550000 197000 (.node 100300000 185808 .empty .empty) .empty)))
def a121 : Arrivals := (.node 98050000 180846 (.node 94050000 174042 (.node 91900000 170750 (.node 89150000 164512 .empty .empty) .empty) (.node 95400000 176170 .empty .empty)) (.node 101100000 186131 (.node 99250000 183320 .empty .empty) (.node 104400000 197000 .empty .empty)))
def a122 : Arrivals := (.node 97100000 178627 (.node 93700000 172000 (.node 91950000 167523 (.node 89800000 161316 .empty .empty) .empty) (.node 95600000 174821 .empty .empty)) (.node 101850000 188033 (.node 99050000 182833 (.node 98250000 180746 .empty .empty) .empty) (.node 105050000 197000 .empty .empty)))
def a123 : Arrivals := (.node 97800000 177183 (.node 94450000 171806 (.node 92850000 167118 (.node 90700000 161364 .empty .empty) .empty) (.node 96250000 174892 .empty .empty)) (.node 102500000 186714 (.node 100300000 181777 (.node 98900000 179310 .empty .empty) .empty) (.node 104750000 197000 .empty .empty)))
def a124 : Arrivals := (.node 97150000 175158 (.node 94100000 169388 (.node 92250000 163436 (.node 91350000 160367 .empty .empty) .empty) (.node 95100000 171781 .empty .empty)) (.node 103300000 187048 (.node 101150000 182093 (.node 99550000 178034 .empty .empty) .empty) (.node 105450000 197000 .empty .empty)))
def a125 : Arrivals := (.node 99350000 177590 (.node 94950000 170603 (.node 92500000 164226 (.node 92000000 162601 .empty .empty) .empty) (.node 97800000 174235 (.node 96950000 173586 .empty .empty) .empty)) (.node 104050000 185279 (.node 102050000 182440 (.node 100950000 180096 .empty .empty) .empty) (.node 107250000 197000 (.node 105050000 187777 .empty .empty) .empty)))
def a126 : Arrivals := (.node 101950000 182918 (.node 97600000 173925 (.node 95050000 170149 (.node 92900000 165975 .empty .empty) .empty) (.node 99150000 177769 .empty .empty)) (.node 107000000 193276 (.node 103000000 185259 .empty .empty) (.node 107900000 197000 .empty .empty)))
def a127 : Arrivals := (.node 100850000 179126 (.node 95750000 170188 (.node 93550000 166344 .empty .empty) (.node 98500000 174214 .empty .empty)) (.node 105500000 188300 (.node 103350000 183513 .empty .empty) (.node 107650000 193560 .empty .empty)))
def a128 : Arrivals := (.node 102650000 181319 (.node 99150000 173151 (.node 97200000 170214 (.node 94250000 163654 .empty .empty) .empty) (.node 100500000 176636 .empty .empty)) (.node 106250000 188598 (.node 104050000 183725 .empty .empty) (.node 109450000 197000 .empty .empty)))
def a129 : Arrivals := (.node 103350000 181494 (.node 99800000 174631 (.node 97900000 170906 (.node 95100000 165371 .empty .empty) .empty) (.node 100700000 176616 .empty .empty)) (.node 106900000 186817 (.node 104150000 181975 .empty .empty) (.node 110150000 197000 .empty .empty)))
def a130 : Arrivals := (.node 103100000 179638 (.node 98550000 171149 (.node 95800000 163837 .empty .empty) (.node 100700000 175079 .empty .empty)) (.node 107700000 187120 (.node 104700000 182067 .empty .empty) (.node 111000000 197000 .empty .empty)))
def a131 : Arrivals := (.node 102700000 177802 (.node 99400000 171499 (.node 96450000 164176 .empty .empty) (.node 101350000 175285 .empty .empty)) (.node 108450000 187404 (.node 105350000 182223 .empty .empty) (.node 111700000 197000 .empty .empty)))
def a132 : Arrivals := (.node 103550000 178024 (.node 100100000 169700 (.node 97850000 164105 (.node 97350000 162658 .empty .empty) .empty) (.node 101300000 173579 .empty .empty)) (.node 111400000 192868 (.node 109150000 187669 (.node 106400000 182616 .empty .empty) .empty) (.node 112350000 197000 .empty .empty)))
def a133 : Arrivals := (.node 106200000 181008 (.node 100750000 170141 (.node 98200000 163205 (.node 98000000 163051 .empty .empty) .empty) (.node 102900000 175549 (.node 101350000 170515 .empty .empty) .empty)) (.node 113250000 193910 (.node 109950000 188243 (.node 107800000 183467 .empty .empty) .empty) (.node 115200000 197000 .empty .empty)))
def a134 : Arrivals := (.node 107100000 181527 (.node 101600000 170860 (.node 98650000 163632 .empty .empty) (.node 103550000 175817 .empty .empty)) (.node 110700000 186747 (.node 107900000 181999 .empty .empty) (.node 113900000 194416 .empty .empty)))
def a135 : Arrivals := (.node 107750000 180293 (.node 102300000 171117 (.node 99550000 164227 .empty .empty) (.node 104250000 175887 .empty .empty)) (.node 111350000 186976 (.node 109400000 184214 .empty .empty) (.node 114550000 194687 .empty .empty)))
def a136 : Arrivals := (.node 106000000 177638 (.node 102950000 169628 (.node 100750000 163929 (.node 100200000 162400 .empty .empty) .empty) (.node 104300000 173925 .empty .empty)) (.node 112150000 187270 (.node 109150000 182246 .empty .empty) (.node 115450000 197000 .empty .empty)))
def a137 : Arrivals := (.node 108200000 178765 (.node 103800000 170267 (.node 101300000 163209 (.node 100850000 162907 .empty .empty) .empty) (.node 105050000 174511 .empty .empty)) (.node 112900000 187544 (.node 110100000 182562 .empty .empty) (.node 118100000 197000 .empty .empty)))
def a138 : Arrivals := (.node 110450000 181062 (.node 106450000 174200 (.node 104800000 170468 (.node 101750000 165355 .empty .empty) .empty) (.node 108000000 178270 .empty .empty)) (.node 114550000 188139 (.node 111600000 183175 .empty .empty) (.node 118950000 197000 .empty .empty)))
def a139 : Arrivals := (.node 112200000 184337 (.node 107350000 174921 (.node 105450000 171026 (.node 102400000 165811 .empty .empty) .empty) (.node 109700000 180082 .empty .empty)) (.node 117650000 194664 (.node 114350000 187106 .empty .empty) (.node 119650000 197000 .empty .empty)))
def a140 : Arrivals := (.node 111500000 182179 (.node 106050000 170974 (.node 103100000 163442 .empty .empty) (.node 108000000 176659 .empty .empty)) (.node 118300000 194923 (.node 115100000 187354 .empty .empty) .empty))
def a141 : Arrivals := (.node 112650000 182599 (.node 106750000 173405 (.node 103950000 165600 .empty .empty) (.node 109550000 178185 .empty .empty)) (.node 121200000 197000 (.node 115750000 187569 .empty .empty) .empty))
def a142 : Arrivals := (.node 112850000 181093 (.node 107650000 173924 (.node 104650000 166130 .empty .empty) (.node 108700000 175922 .empty .empty)) (.node 116550000 187849 (.node 113550000 182871 .empty .empty) (.node 121850000 197000 .empty .empty)))
def a143 : Arrivals := (.node 114550000 183202 (.node 109400000 175641 (.node 108250000 174079 (.node 105300000 166470 .empty .empty) .empty) (.node 113700000 181309 .empty .empty)) (.node 118350000 188494 (.node 117300000 186204 .empty .empty) (.node 122500000 197000 .empty .empty)))
def a144 : Arrivals := (.node 112400000 178981 (.node 108950000 173084 (.node 106200000 165514 .empty .empty) (.node 109900000 175373 .empty .empty)) (.node 119000000 188717 (.node 115750000 183640 .empty .empty) (.node 123400000 197000 .empty .empty)))
def a145 : Arrivals := (.node 115750000 181951 (.node 110950000 175849 (.node 109600000 173889 (.node 106850000 165855 .empty .empty) .empty) (.node 115050000 181542 .empty .empty)) (.node 119650000 188941 (.node 118800000 186652 .empty .empty) (.node 124050000 197000 .empty .empty)))
def a146 : Arrivals := (.node 116450000 182088 (.node 110450000 173264 (.node 107500000 166285 .empty .empty) (.node 113300000 177840 .empty .empty)) (.node 120550000 189250 (.node 119550000 186886 .empty .empty) (.node 124700000 197000 .empty .empty)))
def a147 : Arrivals := (.node 117100000 182200 (.node 111150000 173477 (.node 108400000 166766 .empty .empty) (.node 113950000 177885 .empty .empty)) (.node 121200000 187471 (.node 120200000 187085 .empty .empty) (.node 125600000 197000 .empty .empty)))
def a148 : Arrivals := (.node 118000000 182467 (.node 112100000 173354 (.node 109050000 165406 .empty .empty) (.node 114850000 178110 .empty .empty)) (.node 126250000 197000 (.node 121000000 187358 .empty .empty) .empty))
def a149 : Arrivals := (.node 119550000 183079 (.node 112650000 173952 (.node 109700000 166117 .empty .empty) (.node 115950000 178462 .empty .empty)) (.node 122750000 187980 (.node 119750000 183183 .empty .empty) (.node 126950000 195955 .empty .empty)))
def a150 : Arrivals := (.node 118800000 181031 (.node 114350000 175386 (.node 110650000 168073 (.node 110600000 166700 .empty .empty) .empty) (.node 115300000 176739 .empty .empty)) (.node 123400000 188194 (.node 120200000 183205 .empty .empty) (.node 127800000 197000 .empty .empty)))
def a151 : Arrivals := (.node 121050000 183440 (.node 115350000 175636 (.node 114300000 174904 (.node 111250000 168846 .empty .empty) .empty) (.node 119500000 181153 .empty .empty)) (.node 124100000 188432 (.node 123200000 186136 .empty .empty) (.node 128500000 197000 .empty .empty)))
def a152 : Arrivals := (.node 121750000 182139 (.node 115300000 175163 (.node 112000000 167457 .empty .empty) (.node 119250000 179500 .empty .empty)) (.node 124950000 188711 (.node 123950000 186355 .empty .empty) (.node 129150000 197000 .empty .empty)))
def a153 : Arrivals := (.node 121500000 181752 (.node 115850000 174529 (.node 113000000 167366 .empty .empty) (.node 118400000 177615 .empty .empty)) (.node 126900000 189350 (.node 124600000 186538 .empty .empty) (.node 130050000 197000 .empty .empty)))
def a154 : Arrivals := (.node 125400000 184444 (.node 120800000 179232 (.node 117250000 175086 (.node 114000000 168578 .empty .empty) .empty) (.node 122400000 181437 .empty .empty)) (.node 130700000 194449 (.node 127550000 189004 .empty .empty) (.node 132000000 197000 .empty .empty)))
def a155 : Arrivals := (.node 126150000 185230 (.node 122550000 180552 (.node 118250000 175940 (.node 115000000 169618 .empty .empty) .empty) (.node 123400000 182333 .empty .empty)) (.node 131350000 195278 (.node 127200000 187457 .empty .empty) (.node 132850000 197000 .empty .empty)))
def a156 : Arrivals := (.node 124850000 183229 (.node 118850000 175631 (.node 116000000 170600 .empty .empty) (.node 123250000 181020 .empty .empty)) (.node 132250000 195963 (.node 127850000 188014 .empty .empty) .empty))
def a157 : Arrivals := (.node 125500000 183346 (.node 117600000 173873 (.node 117000000 172983 .empty .empty) (.node 121950000 178805 .empty .empty)) (.node 132900000 196197 (.node 128500000 188217 .empty .empty) .empty))
def a158 : Arrivals := (.node 126150000 182061 (.node 120250000 175715 (.node 118000000 173691 .empty .empty) (.node 124800000 181330 .empty .empty)) (.node 130450000 188859 (.node 128400000 186190 .empty .empty) (.node 135100000 197000 .empty .empty)))
def a159 : Arrivals := (.node 129050000 186356 (.node 122800000 177689 (.node 119000000 173734 .empty .empty) (.node 125950000 181699 .empty .empty)) (.node 135750000 197000 (.node 131300000 189125 .empty .empty) .empty))
def a160 : Arrivals := (.node 129850000 184861 (.node 123700000 177881 (.node 120000000 174152 .empty .empty) (.node 126850000 181929 .empty .empty)) (.node 136400000 197000 (.node 132000000 189344 .empty .empty) .empty))
def a161 : Arrivals := (.node 130600000 185039 (.node 124350000 177918 (.node 121000000 174351 .empty .empty) (.node 127800000 182188 .empty .empty)) (.node 135800000 194900 (.node 131600000 187195 .empty .empty) (.node 137300000 197000 .empty .empty)))
def a162 : Arrivals := (.node 131250000 184285 (.node 126550000 178001 (.node 125700000 177499 (.node 122000000 173720 .empty .empty) .empty) (.node 129050000 181712 .empty .empty)) (.node 133550000 188936 (.node 132250000 186482 .empty .empty) (.node 137950000 197000 .empty .empty)))
def a163 : Arrivals := (.node 132050000 185022 (.node 129150000 180748 (.node 126350000 178073 (.node 123000000 174481 .empty .empty) .empty) (.node 129900000 182450 .empty .empty)) (.node 137350000 195072 (.node 134200000 187653 .empty .empty) (.node 142150000 197000 .empty .empty)))
def a164 : Arrivals := (.node 130600000 181788 (.node 124550000 175610 (.node 124000000 175259 .empty .empty) (.node 129200000 181046 .empty .empty)) (.node 134850000 188388 (.node 132800000 185759 .empty .empty) (.node 139500000 196359 .empty .empty)))
def a165 : Arrivals := (.node 133450000 186061 (.node 128750000 179525 (.node 125000000 175641 .empty .empty) (.node 131250000 182023 .empty .empty)) (.node 140150000 197000 (.node 135750000 188812 .empty .empty) .empty))
def a166 : Arrivals := (.node 134250000 184619 (.node 127250000 177356 (.node 126000000 175871 .empty .empty) (.node 131250000 181767 .empty .empty)) (.node 140850000 197000 (.node 136400000 189009 .empty .empty) .empty))
def a167 : Arrivals := (.node 135000000 184783 (.node 131400000 180392 (.node 127000000 176101 .empty .empty) (.node 132250000 182038 .empty .empty)) (.node 137050000 189208 (.node 136050000 186895 .empty .empty) (.node 141700000 197000 .empty .empty)))
def a168 : Arrivals := (.node 135700000 184928 (.node 132100000 180480 (.node 128000000 176332 .empty .empty) (.node 132950000 182152 .empty .empty)) (.node 138900000 189759 (.node 136700000 187057 .empty .empty) (.node 142400000 197000 .empty .empty)))
def a169 : Arrivals := (.node 136500000 185120 (.node 132750000 180544 (.node 129000000 176562 .empty .empty) (.node 134350000 182629 .empty .empty)) (.node 146600000 197000 (.node 139800000 190027 .empty .empty) .empty))
def a170 : Arrivals := (.node 137250000 184197 (.node 132500000 177973 (.node 130000000 175696 .empty .empty) (.node 135000000 181628 .empty .empty)) (.node 142400000 191836 (.node 139300000 186764 .empty .empty) (.node 147250000 197000 .empty .empty)))
def a171 : Arrivals := (.node 137900000 184994 (.node 135150000 180828 (.node 132350000 178220 (.node 131000000 176589 .empty .empty) .empty) (.node 135950000 182539 .empty .empty)) (.node 141100000 189981 (.node 138900000 185404 .empty .empty) (.node 147900000 197000 .empty .empty)))
def a172 : Arrivals := (.node 140850000 188295 (.node 135700000 181282 (.node 132000000 177252 .empty .empty) (.node 138700000 185629 .empty .empty)) (.node 148800000 197000 (.node 145250000 196101 .empty .empty) .empty))
def a173 : Arrivals := (.node 140450000 186516 (.node 136350000 181657 (.node 133000000 177784 .empty .empty) (.node 139450000 184500 .empty .empty)) (.node 146150000 196698 (.node 141500000 188780 .empty .empty) .empty))
def a174 : Arrivals := (.node 141100000 186661 (.node 137350000 181915 (.node 134000000 178014 .empty .empty) (.node 140100000 184610 .empty .empty)) (.node 150150000 197000 (.node 143300000 189323 .empty .empty) .empty))
def a175 : Arrivals := (.node 141800000 186830 (.node 138750000 182374 (.node 135000000 178244 .empty .empty) (.node 140900000 184787 .empty .empty)) (.node 151000000 197000 (.node 144200000 189582 .empty .empty) .empty))
def a176 : Arrivals := (.node 142650000 185358 (.node 139450000 182481 (.node 136000000 178474 .empty .empty) (.node 141650000 184946 .empty .empty)) (.node 151700000 197000 (.node 144850000 189766 .empty .empty) .empty))
def a177 : Arrivals := (.node 143350000 185496 (.node 140100000 182566 (.node 137000000 178705 .empty .empty) (.node 142300000 185065 .empty .empty)) (.node 152350000 197000 (.node 145550000 189965 .empty .empty) .empty))
def a178 : Arrivals := (.node 143100000 185250 (.node 139400000 180708 (.node 138000000 178935 .empty .empty) (.node 141300000 182924 .empty .empty)) (.node 153250000 197000 (.node 146400000 190206 .empty .empty) .empty))
def a179 : Arrivals := (.node 145900000 188007 (.node 141100000 181312 (.node 139000000 179165 .empty .empty) (.node 143850000 183880 .empty .empty)) (.node 150550000 195780 (.node 147100000 188397 .empty .empty) (.node 153900000 197000 .empty .empty)))
def a180 : Arrivals := (.node 146800000 188259 (.node 141800000 181404 (.node 140000000 179395 .empty .empty) (.node 144550000 183998 .empty .empty)) (.node 154550000 197000 (.node 149950000 191221 .empty .empty) .empty))
def a181 : Arrivals := (.node 147450000 186572 (.node 142300000 181395 (.node 141000000 179625 .empty .empty) (.node 145350000 184162 .empty .empty)) (.node 155450000 197000 (.node 150600000 191398 .empty .empty) .empty))
def a182 : Arrivals := (.node 147100000 186337 (.node 143300000 181642 (.node 142000000 179855 .empty .empty) (.node 146100000 184306 .empty .empty)) (.node 156100000 197000 (.node 151250000 191582 .empty .empty) .empty))
def a183 : Arrivals := (.node 149000000 186935 (.node 144550000 182012 (.node 143000000 180085 .empty .empty) (.node 146750000 184411 .empty .empty)) (.node 156750000 197000 (.node 152150000 191838 .empty .empty) .empty))
def a184 : Arrivals := (.node 148400000 184931 (.node 145400000 182185 (.node 144000000 180315 .empty .empty) (.node 147550000 184582 .empty .empty)) (.node 157650000 197000 (.node 150850000 189416 .empty .empty) .empty))
def a185 : Arrivals := (.node 150350000 187240 (.node 146300000 182384 (.node 145000000 180546 .empty .empty) (.node 148300000 184734 .empty .empty)) (.node 158300000 197000 (.node 153500000 192221 .empty .empty) .empty))
def a186 : Arrivals := (.node 151250000 187475 (.node 147250000 182607 (.node 146000000 180776 .empty .empty) (.node 149950000 185255 .empty .empty)) (.node 159000000 197000 (.node 154350000 190373 .empty .empty) .empty))
def a187 : Arrivals := (.node 150650000 185391 (.node 147600000 181293 (.node 147000000 181006 .empty .empty) (.node 149750000 183518 .empty .empty)) (.node 155050000 190554 (.node 153050000 188003 .empty .empty) (.node 159850000 197000 .empty .empty)))
def a188 : Arrivals := (.node 153700000 188158 (.node 150500000 183649 (.node 148000000 181236 .empty .empty) (.node 151500000 185588 .empty .empty)) (.node 160550000 197000 (.node 155700000 190730 .empty .empty) .empty))
def a189 : Arrivals := (.node 154400000 188332 (.node 151150000 183741 (.node 149000000 181466 .empty .empty) (.node 152200000 185730 .empty .empty)) (.node 161200000 197000 (.node 156600000 190973 .empty .empty) .empty))
def a190 : Arrivals := (.node 154100000 186320 (.node 151950000 183897 (.node 150000000 181696 .empty .empty) .empty) (.node 162100000 197000 (.node 157250000 191149 .empty .empty) .empty))
def a191 : Arrivals := (.node 154750000 186449 (.node 152700000 184035 (.node 151000000 181926 .empty .empty) .empty) (.node 162750000 197000 (.node 157900000 191325 .empty .empty) .empty))
def a192 : Arrivals := (.node 155650000 186669 (.node 153400000 184155 (.node 152000000 182156 .empty .empty) .empty) (.node 163400000 197000 (.node 158800000 191568 .empty .empty) .empty))
def a193 : Arrivals := (.node 156300000 186803 (.node 154200000 184318 (.node 153000000 182386 .empty .empty) .empty) (.node 164300000 197000 (.node 159450000 189679 .empty .empty) .empty))
def a194 : Arrivals := (.node 158150000 187343 (.node 155950000 184865 (.node 154000000 182617 .empty .empty) .empty) (.node 164950000 197000 (.node 160100000 189847 .empty .empty) .empty))
def a195 : Arrivals := (.node 158800000 187484 (.node 156600000 184972 (.node 155000000 182847 .empty .empty) .empty) (.node 165600000 197000 (.node 161000000 190079 .empty .empty) .empty))
def a196 : Arrivals := (.node 159700000 187707 (.node 157250000 185081 (.node 156000000 183077 .empty .empty) .empty) (.node 166500000 197000 (.node 161650000 190246 .empty .empty) .empty))
def a197 : Arrivals := (.node 160350000 187853 (.node 158150000 185290 (.node 157000000 183307 .empty .empty) .empty) (.node 167150000 197000 (.node 162350000 190427 .empty .empty) .empty))
def a198 : Arrivals := (.node 163200000 190646 (.node 160100000 185886 (.node 158000000 183537 .empty .empty) .empty) (.node 170750000 197000 .empty .empty))
def a199 : Arrivals := (.node 163900000 188812 (.node 160750000 186004 (.node 159000000 183767 .empty .empty) .empty) (.node 171400000 197000 (.node 168700000 196534 .empty .empty) .empty))
def a200 : Arrivals := (.node 164550000 188958 (.node 161400000 186125 (.node 160000000 183997 .empty .empty) .empty) (.node 172300000 197000 (.node 169400000 196733 .empty .empty) .empty))
def a201 : Arrivals := (.node 165450000 189180 (.node 162300000 186336 (.node 161000000 184227 .empty .empty) .empty) (.node 172950000 197000 (.node 170050000 196917 .empty .empty) .empty))
def a202 : Arrivals := (.node 166100000 189341 (.node 164100000 186849 (.node 162000000 184457 .empty .empty) .empty) (.node 170950000 197000 .empty .empty))
def a203 : Arrivals := (.node 166750000 189503 (.node 164800000 186994 (.node 163000000 184688 .empty .empty) .empty) (.node 171600000 197000 .empty .empty))
def a204 : Arrivals := (.node 168950000 192127 (.node 165450000 187126 (.node 164000000 184918 .empty .empty) .empty) (.node 175200000 197000 .empty .empty))
def a205 : Arrivals := (.node 168300000 189884 (.node 166350000 187340 (.node 165000000 185148 .empty .empty) .empty) (.node 175850000 197000 (.node 173150000 195449 .empty .empty) .empty))
def a206 : Arrivals := (.node 170500000 190424 (.node 168950000 188054 (.node 166000000 185378 .empty .empty) .empty) (.node 176750000 197000 .empty .empty))
def a207 : Arrivals := (.node 171150000 190584 (.node 169850000 188262 (.node 167000000 185608 .empty .empty) .empty) (.node 177400000 197000 .empty .empty))
def a208 : Arrivals := (.node 171800000 190743 (.node 170500000 188403 (.node 168000000 185838 .empty .empty) .empty) (.node 178050000 197000 .empty .empty))
def a209 : Arrivals := (.node 172700000 190964 (.node 171200000 188561 (.node 169000000 186068 .empty .empty) .empty) (.node 178950000 197000 .empty .empty))
def a210 : Arrivals := (.node 176700000 196409 (.node 172050000 188762 (.node 170000000 186298 .empty .empty) .empty) (.node 179600000 197000 .empty .empty))
def a211 : Arrivals := (.node 177550000 194344 (.node 172750000 188925 (.node 171000000 186529 .empty .empty) .empty) (.node 180250000 197000 .empty .empty))
def a212 : Arrivals := (.node 178250000 194524 (.node 173400000 189079 (.node 172000000 186759 .empty .empty) .empty) (.node 181150000 197000 .empty .empty))
def a213 : Arrivals := (.node 178900000 194692 (.node 174300000 189300 (.node 173000000 186989 .empty .empty) .empty) (.node 181800000 197000 .empty .empty))
def a214 : Arrivals := (.node 179800000 194924 (.node 176250000 189765 (.node 174000000 187219 .empty .empty) .empty) (.node 182500000 197000 .empty .empty))
def a215 : Arrivals := (.node 180450000 195091 (.node 177100000 189964 (.node 175000000 187449 .empty .empty) .empty) (.node 183350000 197000 .empty .empty))
def a216 : Arrivals := (.node 181100000 195259 (.node 177800000 190127 (.node 176000000 187679 .empty .empty) .empty) (.node 184050000 197000 .empty .empty))
def a217 : Arrivals := (.node 178450000 190280 (.node 177000000 187909 .empty .empty) (.node 184700000 197000 .empty .empty))
def a218 : Arrivals := (.node 179350000 190490 (.node 178000000 188139 .empty .empty) (.node 185600000 197000 .empty .empty))
def a219 : Arrivals := (.node 183300000 193567 (.node 179000000 188369 .empty .empty) (.node 186250000 197000 .empty .empty))
def a220 : Arrivals := (.node 184200000 193788 (.node 180000000 188600 .empty .empty) (.node 186900000 197000 .empty .empty))
def a221 : Arrivals := (.node 184850000 193948 (.node 181000000 188830 .empty .empty) (.node 187800000 197000 .empty .empty))
def a222 : Arrivals := (.node 185550000 194120 (.node 182000000 189060 .empty .empty) (.node 188450000 197000 .empty .empty))
def a223 : Arrivals := (.node 186400000 194329 (.node 183000000 189290 .empty .empty) (.node 189100000 197000 .empty .empty))
def a224 : Arrivals := (.node 187100000 194501 (.node 184000000 189518 .empty .empty) (.node 190000000 197000 .empty .empty))
def a225 : Arrivals := (.node 190650000 197000 (.node 185000000 189741 .empty .empty) .empty)
def a226 : Arrivals := (.node 191350000 197000 (.node 186000000 189964 .empty .empty) .empty)
def a227 : Arrivals := (.node 192200000 197000 (.node 187000000 190187 .empty .empty) .empty)
def a228 : Arrivals := (.node 189950000 192971 (.node 188000000 190410 .empty .empty) (.node 196500000 197000 .empty .empty))
def a229 : Arrivals := (.node 190850000 193181 (.node 189000000 190633 .empty .empty) (.node 197400000 197000 .empty .empty))
def a230 : Arrivals := (.node 194450000 196306 (.node 190000000 190856 .empty .empty) (.node 198050000 197000 .empty .empty))
def a231 : Arrivals := (.node 195100000 196465 (.node 191000000 191079 .empty .empty) (.node 198700000 197000 .empty .empty))
def a232 : Arrivals := (.node 195750000 196625 (.node 192000000 191302 .empty .empty) (.node 199600000 197000 .empty .empty))
def a233 : Arrivals := (.node 196650000 196846 (.node 193000000 191525 .empty .empty) (.node 200250000 197000 .empty .empty))
def a234 : Arrivals := (.node 197300000 197000 (.node 194000000 191748 .empty .empty) .empty)
def a235 : Arrivals := (.node 201800000 197000 (.node 195000000 191971 .empty .empty) .empty)
def a236 : Arrivals := (.node 202450000 197000 (.node 196000000 192194 .empty .empty) .empty)
def a237 : Arrivals := (.node 203150000 197000 (.node 197000000 192417 .empty .empty) .empty)
def a238 : Arrivals := (.node 204000000 197000 (.node 198000000 192640 .empty .empty) .empty)
def a239 : Arrivals := (.node 204700000 197000 (.node 199000000 192863 .empty .empty) .empty)
def a240 : Arrivals := (.node 205350000 197000 (.node 200000000 193086 .empty .empty) .empty)
def a241 : Arrivals := (.node 206250000 197000 (.node 201000000 193309 .empty .empty) .empty)
def a242 : Arrivals := (.node 206900000 197000 (.node 202000000 193532 .empty .empty) .empty)
def a243 : Arrivals := (.node 207550000 197000 (.node 203000000 193755 .empty .empty) .empty)
def a244 : Arrivals := (.node 208450000 197000 (.node 204000000 193978 .empty .empty) .empty)
def a245 : Arrivals := (.node 209100000 197000 (.node 205000000 194201 .empty .empty) .empty)
def a246 : Arrivals := (.node 209750000 197000 (.node 206000000 194423 .empty .empty) .empty)
def a247 : Arrivals := (.node 210650000 197000 (.node 207000000 194646 .empty .empty) .empty)
def a248 : Arrivals := (.node 211300000 197000 (.node 208000000 194869 .empty .empty) .empty)
def a249 : Arrivals := (.node 212000000 197000 (.node 209000000 195092 .empty .empty) .empty)
def a250 : Arrivals := (.node 212850000 197000 (.node 210000000 195315 .empty .empty) .empty)
def a251 : Arrivals := (.node 213550000 197000 (.node 211000000 195538 .empty .empty) .empty)
def a252 : Arrivals := (.node 214200000 197000 (.node 212000000 195761 .empty .empty) .empty)
def a253 : Arrivals := (.node 215100000 197000 (.node 213000000 195984 .empty .empty) .empty)
def a254 : Arrivals := (.node 215750000 197000 (.node 214000000 196207 .empty .empty) .empty)
def a255 : Arrivals := (.node 216400000 197000 (.node 215000000 196430 .empty .empty) .empty)
def a256 : Arrivals := (.node 217300000 197000 (.node 216000000 196653 .empty .empty) .empty)
def a257 : Arrivals := (.node 217950000 197000 (.node 217000000 196876 .empty .empty) .empty)
def a258 : Arrivals := (.node 218000000 197000 .empty .empty)
def a259 : Arrivals := (.node 219000000 197000 .empty .empty)
def a260 : Arrivals := (.node 220000000 197000 .empty .empty)
def a261 : Arrivals := (.node 221000000 197000 .empty .empty)
def a262 : Arrivals := (.node 222000000 197000 .empty .empty)
def a263 : Arrivals := (.node 223000000 197000 .empty .empty)
def a264 : Arrivals := (.node 224000000 197000 .empty .empty)
def a265 : Arrivals := (.node 225000000 197000 .empty .empty)
def a266 : Arrivals := (.node 226000000 197000 .empty .empty)
def a267 : Arrivals := (.node 227000000 197000 .empty .empty)
def a268 : Arrivals := (.node 228000000 197000 .empty .empty)
def a269 : Arrivals := (.node 229000000 197000 .empty .empty)
def a270 : Arrivals := (.node 230000000 197000 .empty .empty)
def a271 : Arrivals := (.node 231000000 197000 .empty .empty)
def a272 : Arrivals := (.node 232000000 197000 .empty .empty)
def a273 : Arrivals := (.node 233000000 197000 .empty .empty)
def a274 : Arrivals := (.node 234000000 197000 .empty .empty)
def a275 : Arrivals := (.node 235000000 197000 .empty .empty)
def a276 : Arrivals := (.node 236000000 197000 .empty .empty)
def a277 : Arrivals := (.node 237000000 197000 .empty .empty)
def a278 : Arrivals := (.node 238000000 197000 .empty .empty)
def a279 : Arrivals := (.node 239000000 197000 .empty .empty)
def a280 : Arrivals := (.node 240000000 197000 .empty .empty)
def a281 : Arrivals := (.node 241000000 197000 .empty .empty)
def a282 : Arrivals := (.node 242000000 197000 .empty .empty)
def a283 : Arrivals := (.node 243000000 197000 .empty .empty)
def a284 : Arrivals := (.node 244000000 197000 .empty .empty)
def a285 : Arrivals := (.node 245000000 197000 .empty .empty)
def a286 : Arrivals := (.node 246000000 197000 .empty .empty)
def a287 : Arrivals := (.node 247000000 197000 .empty .empty)
def a288 : Arrivals := (.node 248000000 197000 .empty .empty)
def a289 : Arrivals := (.node 249000000 197000 .empty .empty)
def allArrivals : List Arrivals := [a0,a1,a2,a3,a4,a5,a6,a7,a8,a9,a10,a11,a12,a13,a14,a15,a16,a17,a18,a19,a20,a21,a22,a23,a24,a25,a26,a27,a28,a29,a30,a31,a32,a33,a34,a35,a36,a37,a38,a39,a40,a41,a42,a43,a44,a45,a46,a47,a48,a49,a50,a51,a52,a53,a54,a55,a56,a57,a58,a59,a60,a61,a62,a63,a64,a65,a66,a67,a68,a69,a70,a71,a72,a73,a74,a75,a76,a77,a78,a79,a80,a81,a82,a83,a84,a85,a86,a87,a88,a89,a90,a91,a92,a93,a94,a95,a96,a97,a98,a99,a100,a101,a102,a103,a104,a105,a106,a107,a108,a109,a110,a111,a112,a113,a114,a115,a116,a117,a118,a119,a120,a121,a122,a123,a124,a125,a126,a127,a128,a129,a130,a131,a132,a133,a134,a135,a136,a137,a138,a139,a140,a141,a142,a143,a144,a145,a146,a147,a148,a149,a150,a151,a152,a153,a154,a155,a156,a157,a158,a159,a160,a161,a162,a163,a164,a165,a166,a167,a168,a169,a170,a171,a172,a173,a174,a175,a176,a177,a178,a179,a180,a181,a182,a183,a184,a185,a186,a187,a188,a189,a190,a191,a192,a193,a194,a195,a196,a197,a198,a199,a200,a201,a202,a203,a204,a205,a206,a207,a208,a209,a210,a211,a212,a213,a214,a215,a216,a217,a218,a219,a220,a221,a222,a223,a224,a225,a226,a227,a228,a229,a230,a231,a232,a233,a234,a235,a236,a237,a238,a239,a240,a241,a242,a243,a244,a245,a246,a247,a248,a249,a250,a251,a252,a253,a254,a255,a256,a257,a258,a259,a260,a261,a262,a263,a264,a265,a266,a267,a268,a269,a270,a271,a272,a273,a274,a275,a276,a277,a278,a279,a280,a281,a282,a283,a284,a285,a286,a287,a288,a289]
def intermediate : List Arrivals := allArrivals.dropLast
theorem levels :
    allArrivals.length = 290 ∧ low step1 290 ≥ cutoff step1 ∧
    (List.range 290).all (fun j => (entries (allArrivals[j]?.getD .empty)).all (chargeReady step1 j)) = true := by
  decide +kernel
#print axioms levels

def r0x0 : List Row := [⟨1000000,0,28383⟩,⟨2000000,0,32498⟩,⟨2431012,0,35764⟩,⟨2814199,0,38161⟩,⟨3257785,0,40097⟩,⟨3591707,0,41835⟩,⟨4157848,0,44675⟩,⟨5306583,0,52475⟩,⟨20802462,0,155303⟩]
theorem ok_r0x0 : part step1 0 (intermediate.drop 1) r0x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
theorem first : opening step1 r0x0 H = true := by decide +kernel
#print axioms first
def r1x0 : List Row := [⟨1200000,650000,62678⟩,⟨1600000,650000,64015⟩,⟨1600000,750000,70903⟩,⟨1800000,700000,66994⟩,⟨1800000,800000,75628⟩,⟨1900000,700000,68414⟩,⟨1900000,850000,79819⟩,⟨2100000,700000,69353⟩]
theorem ok_r1x0 : part step1 1 (intermediate.drop 2) r1x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r1x1 : List Row := [⟨2100000,750000,73319⟩,⟨2205000,900000,83125⟩,⟨2431012,750000,74596⟩,⟨2431012,800000,77503⟩,⟨2431012,900000,84147⟩,⟨2552562,850000,81726⟩,⟨2680190,800000,78943⟩,⟨2680190,950000,87271⟩]
theorem ok_r1x1 : part step1 1 (intermediate.drop 2) r1x1 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r1x2 : List Row := [⟨3102653,900000,85463⟩]
theorem ok_r1x2 : part step1 1 (intermediate.drop 2) r1x2 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r2x0 : List Row := [⟨1800000,1300000,82126⟩,⟨2000000,1450000,90006⟩,⟨2205000,1400000,86696⟩,⟨2205000,1550000,96730⟩,⟨2315250,1500000,93815⟩,⟨2431012,1600000,99552⟩,⟨2680190,1350000,86333⟩,⟨2680190,1400000,89437⟩]
theorem ok_r2x0 : part step1 2 (intermediate.drop 3) r2x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r2x1 : List Row := [⟨2680190,1450000,92313⟩,⟨2680190,1650000,103518⟩,⟨2680190,1750000,108189⟩,⟨2814199,1550000,98334⟩,⟨2954908,1350000,87187⟩,⟨2954908,1400000,90840⟩,⟨2954908,1500000,96421⟩,⟨2954908,1600000,101739⟩]
theorem ok_r2x1 : part step1 2 (intermediate.drop 3) r2x1 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r2x2 : List Row := [⟨2954908,1700000,106861⟩,⟨2954908,1800000,111225⟩,⟨3102653,1450000,93448⟩,⟨3257785,1450000,94249⟩,⟨3257785,1700000,107504⟩,⟨3257785,1850000,113517⟩,⟨3420674,1500000,97800⟩,⟨3420674,1550000,100294⟩]
theorem ok_r2x2 : part step1 2 (intermediate.drop 3) r2x2 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r2x3 : List Row := [⟨3420674,1600000,103053⟩,⟨3420674,1650000,105547⟩,⟨3591707,1550000,101211⟩,⟨3591707,1600000,103859⟩,⟨3591707,1750000,110244⟩,⟨3591707,1800000,112666⟩,⟨3591707,1850000,114615⟩,⟨3771292,1650000,106587⟩]
theorem ok_r2x3 : part step1 2 (intermediate.drop 3) r2x3 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r2x4 : List Row := [⟨3771292,1700000,108652⟩,⟨3771292,1900000,117151⟩,⟨3959856,1500000,98638⟩,⟨3959856,1850000,115704⟩,⟨3959856,1950000,120012⟩,⟨4365740,1700000,109792⟩,⟨4365740,1750000,111882⟩,⟨4365740,1800000,113968⟩]
theorem ok_r2x4 : part step1 2 (intermediate.drop 3) r2x4 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r2x5 : List Row := [⟨5053889,1900000,120263⟩]
theorem ok_r2x5 : part step1 2 (intermediate.drop 3) r2x5 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r3x0 : List Row := [⟨2680190,2200000,101429⟩,⟨2814199,2350000,109811⟩,⟨2954908,2200000,102892⟩,⟨2954908,2250000,105236⟩,⟨2954908,2300000,108663⟩,⟨2954908,2400000,111983⟩,⟨2954908,2500000,116369⟩,⟨3102653,2600000,120911⟩]
theorem ok_r3x0 : part step1 3 (intermediate.drop 4) r3x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r3x1 : List Row := [⟨3420674,2200000,104651⟩,⟨3420674,2300000,109811⟩,⟨3420674,2350000,111983⟩,⟨3420674,2400000,113532⟩,⟨3420674,2450000,116369⟩,⟨3420674,2500000,118169⟩,⟨3420674,2550000,120911⟩,⟨3420674,2650000,124842⟩]
theorem ok_r3x1 : part step1 3 (intermediate.drop 4) r3x1 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r3x2 : List Row := [⟨3420674,2750000,128977⟩,⟨3591707,2250000,107947⟩,⟨3771292,2600000,123645⟩,⟨3959856,2200000,106738⟩,⟨3959856,2250000,109811⟩,⟨3959856,2300000,111454⟩,⟨3959856,2350000,113532⟩,⟨3959856,2400000,115941⟩]
theorem ok_r3x2 : part step1 3 (intermediate.drop 4) r3x2 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r3x3 : List Row := [⟨3959856,2450000,118169⟩,⟨3959856,2500000,120881⟩,⟨3959856,2550000,122739⟩,⟨3959856,2600000,124842⟩,⟨3959856,2700000,128769⟩,⟨3959856,2800000,132259⟩,⟨4365740,2300000,113102⟩,⟨4365740,2350000,114733⟩]
theorem ok_r3x3 : part step1 3 (intermediate.drop 4) r3x3 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r3x4 : List Row := [⟨4365740,2650000,127527⟩,⟨4365740,2750000,131620⟩,⟨4365740,2850000,135173⟩,⟨4584027,2400000,117355⟩,⟨4584027,2450000,120368⟩,⟨4584027,2500000,122261⟩,⟨4584027,2550000,123822⟩,⟨4584027,2600000,125774⟩]
theorem ok_r3x4 : part step1 3 (intermediate.drop 4) r3x4 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r3x5 : List Row := [⟨4813228,2400000,118322⟩,⟨4813228,2950000,138334⟩,⟨5053889,2650000,128375⟩,⟨5053889,2700000,131152⟩,⟨5053889,2750000,132259⟩,⟨5053889,2800000,134760⟩,⟨5053889,2900000,138334⟩,⟨5306583,2350000,116011⟩]
theorem ok_r3x5 : part step1 3 (intermediate.drop 4) r3x5 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r3x6 : List Row := [⟨5306583,2500000,122952⟩,⟨5306583,2550000,124658⟩,⟨5306583,2600000,127167⟩,⟨5306583,2650000,129890⟩,⟨5306583,2700000,131801⟩,⟨5571912,2450000,121498⟩,⟨5850507,2750000,134398⟩,⟨5850507,2850000,138334⟩]
theorem ok_r3x6 : part step1 3 (intermediate.drop 4) r3x6 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r3x7 : List Row := [⟨6143032,2600000,128576⟩]
theorem ok_r3x7 : part step1 3 (intermediate.drop 4) r3x7 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r4x0 : List Row := [⟨3420674,2950000,109435⟩,⟨3420674,3000000,111209⟩,⟨3591707,3100000,114404⟩,⟨3771292,3200000,120780⟩,⟨3959856,3300000,125327⟩,⟨3959856,3400000,128977⟩,⟨3959856,3500000,132259⟩,⟨4157848,3100000,115791⟩]
theorem ok_r4x0 : part step1 4 (intermediate.drop 5) r4x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r4x1 : List Row := [⟨4157848,3150000,118644⟩,⟨4157848,3250000,123760⟩,⟨4157848,3350000,127329⟩,⟨4157848,3550000,133576⟩,⟨4157848,3600000,135487⟩,⟨4157848,3650000,138056⟩,⟨4365740,3850000,142753⟩,⟨4584027,3750000,140624⟩]
theorem ok_r4x1 : part step1 4 (intermediate.drop 5) r4x1 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r4x2 : List Row := [⟨4584027,3950000,145970⟩,⟨4813228,3300000,127329⟩,⟨4813228,3400000,130460⟩,⟨4813228,3500000,133576⟩,⟨5053889,3250000,125442⟩,⟨5053889,3350000,129866⟩,⟨5053889,3450000,132636⟩,⟨5053889,3550000,135487⟩]
theorem ok_r4x2 : part step1 4 (intermediate.drop 5) r4x2 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r4x3 : List Row := [⟨5053889,3600000,138056⟩,⟨5053889,3700000,140624⟩,⟨5053889,3800000,143198⟩,⟨5053889,3900000,145970⟩,⟨5306583,3200000,123161⟩,⟨5306583,3650000,140002⟩,⟨5306583,3750000,142708⟩,⟨5306583,3800000,144342⟩]
theorem ok_r4x3 : part step1 4 (intermediate.drop 5) r4x3 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r4x4 : List Row := [⟨5571912,3300000,128447⟩,⟨5571912,3400000,132636⟩,⟨5571912,3500000,135487⟩,⟨5571912,3550000,138056⟩,⟨5571912,3650000,140624⟩,⟨5571912,3850000,145970⟩,⟨5571912,3900000,148039⟩,⟨5571912,3950000,148692⟩]
theorem ok_r4x4 : part step1 4 (intermediate.drop 5) r4x4 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r4x5 : List Row := [⟨5850507,3400000,133534⟩,⟨5850507,3600000,140002⟩,⟨5850507,3700000,142708⟩,⟨5850507,3750000,144342⟩,⟨5850507,3850000,146803⟩,⟨6143032,3350000,130859⟩,⟨6143032,3650000,141940⟩,⟨6143032,3800000,145970⟩]
theorem ok_r4x5 : part step1 4 (intermediate.drop 5) r4x5 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r4x6 : List Row := [⟨6143032,3850000,148039⟩,⟨6143032,3900000,148692⟩,⟨6450183,3350000,131938⟩,⟨6450183,3450000,136107⟩,⟨6450183,3500000,138056⟩,⟨6450183,3550000,139829⟩,⟨6450183,3600000,140624⟩,⟨6450183,3650000,142753⟩]
theorem ok_r4x6 : part step1 4 (intermediate.drop 5) r4x6 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r4x7 : List Row := [⟨6450183,3700000,144342⟩,⟨6450183,3750000,145321⟩,⟨6450183,3800000,147404⟩,⟨6450183,3850000,148692⟩,⟨7111326,3450000,137715⟩,⟨7111326,3600000,143198⟩,⟨7111326,3650000,144342⟩,⟨7111326,3700000,145970⟩]
theorem ok_r4x7 : part step1 4 (intermediate.drop 5) r4x7 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r4x8 : List Row := [⟨7111326,3750000,148039⟩,⟨7466892,3800000,148692⟩,⟨7840236,3650000,146803⟩,⟨7840236,3700000,148039⟩,⟨8232247,3600000,145970⟩]
theorem ok_r4x8 : part step1 4 (intermediate.drop 5) r4x8 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r5x0 : List Row := [⟨4157848,3700000,111769⟩,⟨4157848,3750000,115924⟩,⟨4365740,3850000,117320⟩,⟨4365740,3900000,120741⟩,⟨4584027,3950000,123493⟩,⟨4584027,4000000,124943⟩,⟨4584027,4150000,128977⟩,⟨4813228,4250000,132537⟩]
theorem ok_r5x0 : part step1 5 (intermediate.drop 6) r5x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r5x1 : List Row := [⟨4813228,4300000,135173⟩,⟨5053889,4050000,126563⟩,⟨5053889,4100000,127823⟩,⟨5053889,4200000,131685⟩,⟨5053889,4450000,140639⟩,⟨5306583,4600000,145495⟩,⟨5306583,4750000,147930⟩,⟨5306583,4800000,148793⟩]
theorem ok_r5x1 : part step1 5 (intermediate.drop 6) r5x1 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r5x2 : List Row := [⟨5571912,4400000,140639⟩,⟨5571912,4550000,142183⟩,⟨5571912,4850000,152102⟩,⟨5571912,4900000,153288⟩,⟨5850507,4350000,136833⟩,⟨6143032,4500000,145428⟩,⟨6143032,4700000,148692⟩,⟨6143032,4800000,152102⟩]
theorem ok_r5x2 : part step1 5 (intermediate.drop 6) r5x2 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r5x3 : List Row := [⟨6450183,4600000,147930⟩,⟨6450183,4750000,150473⟩,⟨6450183,4800000,152724⟩,⟨6772692,4050000,127985⟩,⟨6772692,4100000,130067⟩,⟨6772692,4150000,132464⟩,⟨6772692,4250000,135443⟩,⟨6772692,4300000,138196⟩]
theorem ok_r5x3 : part step1 5 (intermediate.drop 6) r5x3 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r5x4 : List Row := [⟨6772692,4450000,145174⟩,⟨7111326,4600000,148692⟩,⟨7111326,4700000,152102⟩,⟨7111326,4750000,153288⟩,⟨7466892,4550000,147930⟩,⟨7466892,4700000,152724⟩,⟨7466892,4750000,154355⟩,⟨7466892,4800000,155303⟩]
theorem ok_r5x4 : part step1 5 (intermediate.drop 6) r5x4 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r5x5 : List Row := [⟨7840236,4150000,135042⟩,⟨7840236,4350000,142629⟩,⟨7840236,4400000,145495⟩,⟨7840236,4600000,150120⟩,⟨7840236,4650000,152724⟩,⟨7840236,4700000,153288⟩,⟨8232247,4600000,152102⟩,⟨8232247,4700000,155303⟩]
theorem ok_r5x5 : part step1 5 (intermediate.drop 6) r5x5 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r5x6 : List Row := [⟨8643859,4650000,155303⟩,⟨9076051,4550000,152724⟩,⟨9076051,4600000,154355⟩,⟨9529853,4500000,152724⟩]
theorem ok_r5x6 : part step1 5 (intermediate.drop 6) r5x6 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r6x0 : List Row := [⟨4813228,4400000,113665⟩,⟨5053889,4550000,119963⟩,⟨5053889,4600000,123572⟩,⟨5306583,4700000,126271⟩,⟨5306583,4900000,131873⟩,⟨5306583,4950000,133626⟩,⟨5306583,5000000,134603⟩,⟨5571912,5150000,138922⟩]
theorem ok_r6x0 : part step1 6 (intermediate.drop 7) r6x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r6x1 : List Row := [⟨5571912,5250000,142753⟩,⟨5850507,5450000,148884⟩,⟨6143032,4800000,130259⟩,⟨6143032,5250000,143151⟩,⟨6143032,5350000,147724⟩,⟨6143032,5700000,153517⟩,⟨6450183,5100000,139528⟩,⟨6772692,5600000,151164⟩]
theorem ok_r6x1 : part step1 6 (intermediate.drop 7) r6x1 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r6x2 : List Row := [⟨7840236,5000000,139316⟩,⟨7840236,5150000,145321⟩,⟨7840236,5300000,148884⟩,⟨7840236,5500000,152102⟩,⟨7840236,5550000,153851⟩,⟨7840236,5600000,155303⟩,⟨8643859,5450000,153517⟩,⟨9076051,5400000,152102⟩]
theorem ok_r6x2 : part step1 6 (intermediate.drop 7) r6x2 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r6x3 : List Row := [⟨10506662,5050000,146930⟩]
theorem ok_r6x3 : part step1 6 (intermediate.drop 7) r6x3 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r7x0 : List Row := [⟨5850507,5400000,127090⟩,⟨5850507,5450000,128007⟩,⟨5850507,5550000,129673⟩,⟨6143032,5700000,136327⟩,⟨6143032,5750000,138094⟩,⟨6450183,5900000,143031⟩,⟨6450183,6200000,148793⟩,⟨7111326,6350000,155303⟩]
theorem ok_r7x0 : part step1 7 (intermediate.drop 8) r7x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r7x1 : List Row := [⟨7466892,5950000,146398⟩,⟨8232247,6150000,152102⟩,⟨8232247,6700000,157329⟩,⟨8643859,6650000,157329⟩,⟨9076051,6600000,157329⟩,⟨10006345,6050000,154136⟩,⟨10006345,6500000,157329⟩,⟨10506662,6450000,157329⟩]
theorem ok_r7x1 : part step1 7 (intermediate.drop 8) r7x1 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r7x2 : List Row := [⟨11031995,6400000,157329⟩]
theorem ok_r7x2 : part step1 7 (intermediate.drop 8) r7x2 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r8x0 : List Row := [⟨6450183,6150000,127423⟩,⟨6772692,6300000,132282⟩,⟨7111326,6600000,141672⟩,⟨7111326,6700000,143996⟩,⟨7466892,6800000,148324⟩,⟨7466892,6950000,153288⟩,⟨7466892,7050000,155303⟩,⟨8232247,7650000,160062⟩]
theorem ok_r8x0 : part step1 8 (intermediate.drop 9) r8x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r8x1 : List Row := [⟨9076051,7450000,157329⟩,⟨9529853,7400000,157329⟩,⟨9529853,7500000,160054⟩,⟨9529853,7550000,161217⟩,⟨10006345,7350000,157329⟩,⟨10006345,7450000,160054⟩,⟨10506662,7300000,157329⟩,⟨10506662,7400000,160054⟩]
theorem ok_r8x1 : part step1 8 (intermediate.drop 9) r8x1 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r8x2 : List Row := [⟨10506662,7450000,161217⟩,⟨11031995,7350000,160054⟩]
theorem ok_r8x2 : part step1 8 (intermediate.drop 9) r8x2 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r9x0 : List Row := [⟨7111326,6850000,130133⟩,⟨7466892,7100000,137371⟩,⟨7840236,7500000,145604⟩,⟨8232247,7800000,155303⟩,⟨8643859,8450000,160818⟩,⟨9076051,8150000,157329⟩,⟨10506662,8300000,161217⟩]
theorem ok_r9x0 : part step1 9 (intermediate.drop 10) r9x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r10x0 : List Row := [⟨8232247,7850000,137964⟩,⟨8643859,8100000,144346⟩,⟨8643859,8500000,155303⟩,⟨9076051,8850000,157329⟩,⟨9529853,9050000,160054⟩,⟨10506662,9000000,161217⟩,⟨12162773,9350000,162790⟩]
theorem ok_r10x0 : part step1 10 (intermediate.drop 11) r10x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r11x0 : List Row := [⟨9076051,8600000,137649⟩,⟨9076051,8700000,139379⟩,⟨9529853,9150000,153496⟩,⟨9529853,9250000,155303⟩,⟨10006345,9750000,161217⟩,⟨11583594,10250000,162790⟩,⟨12162773,10350000,164126⟩,⟨13409456,10100000,162790⟩]
theorem ok_r11x0 : part step1 11 (intermediate.drop 12) r11x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r11x1 : List Row := [⟨13409456,10200000,164004⟩,⟨14079928,10100000,163947⟩]
theorem ok_r11x1 : part step1 11 (intermediate.drop 12) r11x1 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r12x0 : List Row := [⟨9529853,9300000,138141⟩,⟨10506662,9950000,154735⟩,⟨11031995,10450000,160818⟩,⟨11583594,10950000,162790⟩,⟨12770911,11100000,164126⟩,⟨13409456,11050000,164126⟩,⟨13409456,11150000,165267⟩,⟨14079928,11100000,165267⟩]
theorem ok_r12x0 : part step1 12 (intermediate.drop 13) r12x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r13x0 : List Row := [⟨10506662,10250000,145962⟩,⟨11031995,10650000,154557⟩,⟨11583594,11100000,160983⟩,⟨12162773,11850000,164004⟩,⟨14079928,11750000,164925⟩]
theorem ok_r13x0 : part step1 13 (intermediate.drop 14) r13x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r14x0 : List Row := [⟨11031995,11000000,144631⟩,⟨12162773,11750000,161217⟩,⟨12770911,12550000,164126⟩,⟨13409456,12700000,165267⟩,⟨15523120,12900000,166701⟩,⟨16299276,12850000,166701⟩,⟨16299276,12950000,167565⟩,⟨17969950,12700000,166701⟩]
theorem ok_r14x0 : part step1 14 (intermediate.drop 15) r14x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r15x0 : List Row := [⟨12162773,11750000,146369⟩,⟨12162773,12000000,152891⟩,⟨13409456,13050000,162927⟩,⟨14079928,13300000,165267⟩,⟨16299276,13700000,166887⟩,⟨17114239,13650000,166887⟩,⟨17114239,13700000,167565⟩,⟨17114239,13750000,168147⟩]
theorem ok_r15x0 : part step1 15 (intermediate.drop 16) r15x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r15x1 : List Row := [⟨17969950,13750000,169174⟩]
theorem ok_r15x1 : part step1 15 (intermediate.drop 16) r15x1 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r16x0 : List Row := [⟨12770911,12700000,151458⟩,⟨13409456,13100000,159548⟩,⟨14079928,14150000,165132⟩,⟨15523120,14450000,166770⟩,⟨17969950,14600000,169174⟩]
theorem ok_r16x0 : part step1 16 (intermediate.drop 17) r16x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r17x0 : List Row := [⟨13409456,13400000,153190⟩,⟨14079928,14000000,161217⟩,⟨14783924,14400000,162790⟩,⟨16299276,15050000,166701⟩,⟨17969950,15300000,169174⟩]
theorem ok_r17x0 : part step1 17 (intermediate.drop 18) r17x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r18x0 : List Row := [⟨14079928,14150000,151631⟩,⟨14783924,14300000,156118⟩,⟨15523120,15400000,165267⟩,⟨17114239,16650000,169174⟩,⟨18868447,16050000,169174⟩,⟨21842585,16350000,171557⟩]
theorem ok_r18x0 : part step1 18 (intermediate.drop 19) r18x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r19x0 : List Row := [⟨15523120,15150000,156509⟩,⟨15523120,15250000,159089⟩,⟨15523120,15600000,161359⟩,⟨17114239,16700000,167565⟩,⟨17969950,16850000,169174⟩,⟨21842585,17250000,171557⟩]
theorem ok_r19x0 : part step1 19 (intermediate.drop 20) r19x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r20x0 : List Row := [⟨16299276,15900000,156370⟩,⟨16299276,16000000,158918⟩,⟨16299276,16450000,162790⟩,⟨17969950,17500000,169174⟩,⟨21842585,17900000,171557⟩]
theorem ok_r20x0 : part step1 20 (intermediate.drop 21) r20x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r21x0 : List Row := [⟨17114239,16650000,156158⟩,⟨17114239,16900000,161217⟩,⟨17969950,18200000,169174⟩,⟨21842585,18600000,171557⟩,⟨26549797,19000000,172546⟩]
theorem ok_r21x0 : part step1 21 (intermediate.drop 22) r21x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r22x0 : List Row := [⟨17969950,17600000,158574⟩,⟨17969950,18050000,164925⟩,⟨20802462,19300000,169259⟩,⟨21842585,19450000,171557⟩]
theorem ok_r22x0 : part step1 22 (intermediate.drop 23) r22x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r23x0 : List Row := [⟨17969950,18250000,159288⟩,⟨18868447,18450000,162420⟩,⟨19811869,19600000,169174⟩,⟨22934714,20200000,171557⟩,⟨26549797,20650000,172546⟩,⟨29271150,20750000,174091⟩]
theorem ok_r23x0 : part step1 23 (intermediate.drop 24) r23x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r24x0 : List Row := [⟨18868447,19000000,158345⟩,⟨19811869,19300000,164126⟩,⟨21842585,20800000,171557⟩,⟨25285521,21850000,172997⟩,⟨27877286,21350000,172546⟩,⟨30734707,21600000,174091⟩]
theorem ok_r24x0 : part step1 24 (intermediate.drop 25) r24x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r25x0 : List Row := [⟨19811869,20000000,160771⟩,⟨19811869,20100000,163709⟩,⟨21842585,21650000,171557⟩,⟨22934714,22500000,172546⟩,⟨29271150,22300000,174091⟩]
theorem ok_r25x0 : part step1 25 (intermediate.drop 26) r25x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r26x0 : List Row := [⟨20802462,20750000,160606⟩,⟨20802462,21000000,165181⟩,⟨21842585,22350000,171557⟩,⟨22934714,23150000,172546⟩,⟨29271150,23000000,174091⟩]
theorem ok_r26x0 : part step1 26 (intermediate.drop 27) r26x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r27x0 : List Row := [⟨21842585,21500000,163510⟩,⟨22934714,22900000,171557⟩,⟨29271150,23650000,172997⟩,⟨30734707,23800000,174091⟩,⟨30734707,24550000,175053⟩]
theorem ok_r27x0 : part step1 27 (intermediate.drop 28) r27x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r28x0 : List Row := [⟨22934714,22500000,165418⟩,⟨24081449,23700000,171557⟩,⟨25285521,24900000,174091⟩]
theorem ok_r28x0 : part step1 28 (intermediate.drop 29) r28x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r29x0 : List Row := [⟨22934714,23150000,165267⟩,⟨24081449,23600000,169174⟩,⟨24081449,24350000,171557⟩,⟨25285521,25550000,174091⟩,⟨35579264,25800000,175053⟩]
theorem ok_r29x0 : part step1 29 (intermediate.drop 30) r29x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r30x0 : List Row := [⟨24081449,23950000,163830⟩,⟨24081449,24350000,169174⟩,⟨25285521,24900000,171557⟩,⟨26549797,26350000,174091⟩,⟨30734707,26800000,175053⟩]
theorem ok_r30x0 : part step1 30 (intermediate.drop 31) r30x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r31x0 : List Row := [⟨25285521,24950000,168147⟩,⟨25285521,25000000,169174⟩,⟨26549797,27150000,174091⟩,⟨35579264,28100000,176170⟩]
theorem ok_r31x0 : part step1 31 (intermediate.drop 32) r31x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r32x0 : List Row := [⟨25285521,25600000,163237⟩,⟨25285521,25800000,168836⟩,⟨29271150,27400000,174091⟩,⟨30734707,28350000,175053⟩,⟨37358227,29000000,176170⟩]
theorem ok_r32x0 : part step1 32 (intermediate.drop 33) r32x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r33x0 : List Row := [⟨26549797,26400000,162514⟩,⟨26549797,27000000,171557⟩,⟨30734707,29000000,175053⟩,⟨37358227,29650000,176170⟩,⟨39226138,29800000,177293⟩,⟨41187444,29200000,176170⟩]
theorem ok_r33x0 : part step1 33 (intermediate.drop 34) r33x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r34x0 : List Row := [⟨26549797,27250000,163780⟩,⟨27877286,27800000,171557⟩,⟨30734707,29850000,175053⟩,⟨39226138,30200000,176170⟩,⟨45409156,30350000,177973⟩]
theorem ok_r34x0 : part step1 34 (intermediate.drop 35) r34x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r35x0 : List Row := [⟨27877286,28050000,163584⟩,⟨27877286,28650000,171557⟩,⟨30734707,30550000,175053⟩,⟨39226138,31350000,177293⟩,⟨45409156,31000000,177293⟩]
theorem ok_r35x0 : part step1 35 (intermediate.drop 36) r35x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r36x0 : List Row := [⟨29271150,28850000,162987⟩,⟨29271150,29500000,171294⟩,⟨30734707,31200000,175053⟩,⟨32271442,32200000,176170⟩,⟨37358227,32350000,177293⟩,⟨45409156,31700000,177293⟩]
theorem ok_r36x0 : part step1 36 (intermediate.drop 37) r36x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r37x0 : List Row := [⟨29271150,29700000,163137⟩,⟨30734707,30650000,172546⟩,⟨30734707,31000000,173178⟩,⟨35579264,32550000,176170⟩,⟨39226138,32900000,177293⟩,⟨45409156,33350000,180708⟩,⟨47679613,33300000,180293⟩,⟨50063593,32500000,177769⟩]
theorem ok_r37x0 : part step1 37 (intermediate.drop 38) r37x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r37x1 : List Row := [⟨55195110,32950000,180293⟩]
theorem ok_r37x1 : part step1 37 (intermediate.drop 38) r37x1 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r38x0 : List Row := [⟨30734707,30550000,163185⟩,⟨32271442,31750000,174091⟩,⟨32271442,32850000,175053⟩,⟨37358227,33400000,176170⟩,⟨41187444,33750000,177973⟩,⟨45409156,34000000,180096⟩,⟨50063593,34200000,180708⟩,⟨52566772,33400000,177973⟩]
theorem ok_r38x0 : part step1 38 (intermediate.drop 39) r38x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r38x1 : List Row := [⟨52566772,34150000,181236⟩]
theorem ok_r38x1 : part step1 38 (intermediate.drop 39) r38x1 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r39x0 : List Row := [⟨30734707,31200000,163436⟩,⟨32271442,32500000,174091⟩,⟨37358227,34050000,176170⟩,⟨41187444,34400000,177973⟩,⟨45409156,33900000,177293⟩,⟨45409156,34650000,180096⟩,⟨52566772,34800000,180776⟩,⟨52566772,35200000,181236⟩]
theorem ok_r39x0 : part step1 39 (intermediate.drop 40) r39x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r39x1 : List Row := [⟨55195110,34300000,180096⟩]
theorem ok_r39x1 : part step1 39 (intermediate.drop 40) r39x1 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r40x0 : List Row := [⟨32271442,32200000,164403⟩,⟨32271442,32950000,172546⟩,⟨35579264,34750000,176170⟩,⟨39226138,35100000,177252⟩,⟨41187444,35300000,177973⟩,⟨45409156,35550000,180293⟩,⟨47679613,35700000,180708⟩,⟨52566772,35400000,180293⟩]
theorem ok_r40x0 : part step1 40 (intermediate.drop 41) r40x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r40x1 : List Row := [⟨52566772,35700000,181236⟩]
theorem ok_r40x1 : part step1 40 (intermediate.drop 41) r40x1 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r41x0 : List Row := [⟨32271442,32900000,163740⟩,⟨33885014,34350000,174091⟩,⟨33885014,34950000,175053⟩,⟨39226138,35750000,177252⟩,⟨41187444,35950000,177973⟩,⟨41187444,36800000,181236⟩,⟨43246816,36550000,180708⟩,⟨45409156,36200000,180096⟩]
theorem ok_r41x0 : part step1 41 (intermediate.drop 42) r41x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r42x0 : List Row := [⟨33885014,33700000,164236⟩,⟨33885014,34850000,174091⟩,⟨35579264,35200000,175053⟩,⟨37358227,36300000,176170⟩,⟨41187444,36650000,177973⟩,⟨45409156,36900000,180096⟩,⟨45409156,37250000,180776⟩,⟨47679613,37550000,181236⟩]
theorem ok_r42x0 : part step1 42 (intermediate.drop 43) r42x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r43x0 : List Row := [⟨33885014,34600000,164960⟩,⟨35579264,36050000,175053⟩,⟨39226138,37300000,177252⟩,⟨41187444,38350000,181236⟩,⟨45409156,37750000,180293⟩]
theorem ok_r43x0 : part step1 43 (intermediate.drop 44) r43x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r44x0 : List Row := [⟨35579264,35400000,164418⟩,⟨37358227,36950000,174597⟩,⟨41187444,38700000,180096⟩,⟨41187444,39000000,181236⟩,⟨45409156,37850000,177973⟩]
theorem ok_r44x0 : part step1 44 (intermediate.drop 45) r44x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r45x0 : List Row := [⟨35579264,36050000,164882⟩,⟨37358227,38400000,176170⟩,⟨41187444,38050000,176170⟩,⟨43246816,39750000,181236⟩,⟨45409156,39100000,180096⟩,⟨52566772,41150000,182607⟩]
theorem ok_r45x0 : part step1 45 (intermediate.drop 46) r45x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r46x0 : List Row := [⟨37358227,37100000,165927⟩,⟨39226138,39500000,177252⟩,⟨41187444,38950000,176170⟩,⟨41187444,40250000,180293⟩,⟨41187444,40550000,181236⟩,⟨52566772,41950000,182607⟩,⟨57954865,41500000,182607⟩,⟨63895238,41150000,182607⟩]
theorem ok_r46x0 : part step1 46 (intermediate.drop 47) r46x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r47x0 : List Row := [⟨37358227,37800000,166170⟩,⟨37358227,38250000,168060⟩,⟨39226138,39850000,176170⟩,⟨41187444,40350000,177973⟩,⟨41187444,41250000,181236⟩,⟨52566772,42700000,182607⟩,⟨55195110,42550000,182607⟩,⟨57954865,42400000,182607⟩]
theorem ok_r47x0 : part step1 47 (intermediate.drop 48) r47x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r47x1 : List Row := [⟨60852608,42300000,182607⟩,⟨63895238,41850000,182607⟩]
theorem ok_r47x1 : part step1 47 (intermediate.drop 48) r47x1 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r48x0 : List Row := [⟨37358227,38450000,165349⟩,⟨37358227,38500000,166466⟩,⟨39226138,40100000,173388⟩,⟨41187444,41000000,177769⟩,⟨41187444,41850000,180708⟩,⟨43246816,43850000,182607⟩,⟨55195110,43300000,182607⟩,⟨57954865,43000000,182607⟩]
theorem ok_r48x0 : part step1 48 (intermediate.drop 49) r48x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r48x1 : List Row := [⟨63895238,42500000,182607⟩]
theorem ok_r48x1 : part step1 48 (intermediate.drop 49) r48x1 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r49x0 : List Row := [⟨39226138,39500000,167322⟩,⟨41187444,41050000,172511⟩,⟨41187444,41850000,177973⟩,⟨43246816,42850000,181236⟩,⟨43246816,44550000,182607⟩,⟨55195110,44200000,182607⟩,⟨57954865,43700000,182607⟩,⟨57954865,44550000,183537⟩]
theorem ok_r49x0 : part step1 49 (intermediate.drop 50) r49x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r49x1 : List Row := [⟨63895238,43400000,182607⟩]
theorem ok_r49x1 : part step1 49 (intermediate.drop 50) r49x1 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r50x0 : List Row := [⟨39226138,40150000,167327⟩,⟨41187444,41700000,172984⟩,⟨41187444,42550000,176423⟩,⟨43246816,43500000,181236⟩,⟨55195110,44750000,182607⟩,⟨63895238,44050000,182607⟩]
theorem ok_r50x0 : part step1 50 (intermediate.drop 51) r50x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r51x0 : List Row := [⟨41187444,41000000,167875⟩,⟨43246816,42650000,173852⟩,⟨43246816,44200000,181236⟩,⟨52566772,43650000,177588⟩,⟨55195110,45750000,182607⟩,⟨60852608,45250000,182607⟩,⟨60852608,45900000,183537⟩]
theorem ok_r51x0 : part step1 51 (intermediate.drop 52) r51x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r52x0 : List Row := [⟨41187444,41900000,166456⟩,⟨41187444,41950000,167791⟩,⟨43246816,43400000,173592⟩,⟨43246816,44800000,178655⟩,⟨45409156,45150000,181236⟩,⟨55195110,46400000,182607⟩,⟨57954865,45900000,182607⟩,⟨57954865,46750000,183518⟩]
theorem ok_r52x0 : part step1 52 (intermediate.drop 53) r52x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r52x1 : List Row := [⟨63895238,46450000,183537⟩]
theorem ok_r52x1 : part step1 52 (intermediate.drop 53) r52x1 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r53x0 : List Row := [⟨41187444,42550000,167577⟩,⟨41187444,42600000,167657⟩,⟨43246816,44650000,175681⟩,⟨45409156,45850000,181236⟩,⟨47679613,45550000,179386⟩,⟨55195110,46950000,182607⟩,⟨55195110,48100000,183537⟩,⟨63895238,48150000,184457⟩]
theorem ok_r53x0 : part step1 53 (intermediate.drop 54) r53x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r54x0 : List Row := [⟨43246816,43400000,168232⟩,⟨43246816,43600000,168534⟩,⟨45409156,46550000,180373⟩,⟨47679613,45600000,176526⟩,⟨47679613,47200000,181236⟩,⟨52566772,47800000,182607⟩,⟨60852608,48100000,183537⟩]
theorem ok_r54x0 : part step1 54 (intermediate.drop 55) r54x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r55x0 : List Row := [⟨43246816,44300000,168478⟩,⟨43246816,44400000,169798⟩,⟨45409156,46600000,175724⟩,⟨47679613,47400000,178573⟩,⟨47679613,48150000,181236⟩,⟨52566772,47600000,181236⟩,⟨55195110,48600000,182607⟩,⟨60852608,49100000,183537⟩]
theorem ok_r55x0 : part step1 55 (intermediate.drop 56) r55x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r55x1 : List Row := [⟨67089999,49750000,184457⟩]
theorem ok_r55x1 : part step1 55 (intermediate.drop 56) r55x1 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r56x0 : List Row := [⟨45409156,45050000,168820⟩,⟨45409156,46500000,174240⟩,⟨47679613,48100000,180916⟩,⟨57954865,47950000,181140⟩,⟨60852608,49650000,183537⟩,⟨63895238,50400000,184457⟩]
theorem ok_r56x0 : part step1 56 (intermediate.drop 57) r56x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r57x0 : List Row := [⟨45409156,45700000,169100⟩,⟨47679613,47850000,174487⟩,⟨47679613,48700000,179283⟩,⟨47679613,49450000,181236⟩,⟨52566772,50000000,182607⟩,⟨60852608,50350000,183537⟩,⟨67089999,51300000,184457⟩,⟨70444498,51600000,185378⟩]
theorem ok_r57x0 : part step1 57 (intermediate.drop 58) r57x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r58x0 : List Row := [⟨45409156,46600000,168435⟩,⟨47679613,47950000,174410⟩,⟨50063593,49600000,178712⟩,⟨50063593,50400000,181236⟩,⟨50063593,51250000,182607⟩,⟨63895238,50850000,183537⟩,⟨67089999,51900000,184457⟩,⟨70444498,52500000,185378⟩]
theorem ok_r58x0 : part step1 58 (intermediate.drop 59) r58x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r59x0 : List Row := [⟨47679613,47250000,168784⟩,⟨47679613,49150000,174499⟩,⟨50063593,50600000,179769⟩,⟨50063593,51100000,181236⟩,⟨60852608,51900000,183537⟩,⟨63895238,52600000,184457⟩]
theorem ok_r59x0 : part step1 59 (intermediate.drop 60) r59x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r60x0 : List Row := [⟨47679613,47950000,167783⟩,⟨47679613,49350000,174524⟩,⟨50063593,51250000,178973⟩,⟨52566772,52200000,181404⟩,⟨60852608,52650000,183537⟩,⟨67089999,53200000,184457⟩,⟨67089999,54250000,185378⟩,⟨73966722,54100000,185378⟩]
theorem ok_r60x0 : part step1 60 (intermediate.drop 61) r60x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r61x0 : List Row := [⟨47679613,48800000,168217⟩,⟨50063593,50700000,174728⟩,⟨52566772,52050000,180029⟩,⟨57954865,53400000,183537⟩,⟨67089999,54100000,184457⟩,⟨67089999,55000000,185378⟩]
theorem ok_r61x0 : part step1 61 (intermediate.drop 62) r61x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r62x0 : List Row := [⟨47679613,49500000,169374⟩,⟨50063593,51600000,175507⟩,⟨52566772,52700000,178421⟩,⟨55195110,53600000,182607⟩,⟨63895238,54800000,184457⟩]
theorem ok_r62x0 : part step1 62 (intermediate.drop 63) r62x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r63x0 : List Row := [⟨50063593,50150000,168466⟩,⟨52566772,52350000,175928⟩,⟨52566772,54000000,179475⟩,⟨55195110,54600000,182607⟩,⟨67089999,55650000,184457⟩,⟨67089999,56450000,185378⟩]
theorem ok_r63x0 : part step1 63 (intermediate.drop 64) r63x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r64x0 : List Row := [⟨50063593,51050000,168991⟩,⟨52566772,53350000,177624⟩,⟨55195110,55200000,182607⟩,⟨67089999,56350000,184457⟩,⟨73966722,56950000,185378⟩]
theorem ok_r64x0 : part step1 64 (intermediate.drop 65) r64x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r65x0 : List Row := [⟨50063593,51700000,169100⟩,⟨52566772,54550000,178518⟩,⟨55195110,55800000,181862⟩,⟨63895238,57000000,184457⟩,⟨67089999,58000000,185378⟩,⟨77665058,58950000,187126⟩,⟨81548310,58550000,187126⟩]
theorem ok_r65x0 : part step1 65 (intermediate.drop 66) r65x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r66x0 : List Row := [⟨52566772,52500000,168395⟩,⟨52566772,52600000,169607⟩,⟨52566772,53350000,171860⟩,⟨55195110,55750000,176985⟩,⟨55195110,56600000,179851⟩,⟨57954865,57150000,183537⟩,⟨67089999,58700000,185378⟩]
theorem ok_r66x0 : part step1 66 (intermediate.drop 67) r66x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r67x0 : List Row := [⟨52566772,53400000,170502⟩,⟨52566772,53600000,171612⟩,⟨55195110,56650000,180066⟩,⟨55195110,57350000,180879⟩,⟨67089999,58500000,184457⟩,⟨70444498,59650000,185378⟩]
theorem ok_r67x0 : part step1 67 (intermediate.drop 68) r67x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r68x0 : List Row := [⟨52566772,54050000,170451⟩,⟨55195110,57050000,177098⟩,⟨57954865,58400000,180269⟩,⟨57954865,58700000,183537⟩,⟨67089999,60250000,185378⟩,⟨81548310,60800000,187126⟩]
theorem ok_r68x0 : part step1 68 (intermediate.drop 69) r68x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r69x0 : List Row := [⟨55195110,54950000,171182⟩,⟨57954865,58200000,177296⟩,⟨57954865,58950000,182115⟩,⟨70444498,60450000,185378⟩,⟨81548310,62200000,187126⟩,⟨85625725,61750000,187126⟩]
theorem ok_r69x0 : part step1 69 (intermediate.drop 70) r69x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r70x0 : List Row := [⟨55195110,55850000,171702⟩,⟨57954865,57550000,176494⟩,⟨57954865,59950000,181618⟩,⟨60852608,61000000,183537⟩,⟨73966722,61400000,185378⟩,⟨81548310,62850000,187126⟩,⟨85625725,62500000,187126⟩,⟨85625725,63250000,188369⟩]
theorem ok_r70x0 : part step1 70 (intermediate.drop 71) r70x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r70x1 : List Row := [⟨89907011,62850000,188369⟩,⟨94402361,61550000,187126⟩]
theorem ok_r70x1 : part step1 70 (intermediate.drop 71) r70x1 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r71x0 : List Row := [⟨55195110,56500000,170729⟩,⟨57954865,57600000,174501⟩,⟨60852608,60350000,182267⟩,⟨70444498,62050000,185378⟩,⟨77665058,63400000,187126⟩]
theorem ok_r71x0 : part step1 71 (intermediate.drop 72) r71x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r72x0 : List Row := [⟨55195110,57150000,170745⟩,⟨57954865,57750000,172829⟩,⟨60852608,60700000,182607⟩,⟨67089999,63100000,185378⟩,⟨81548310,64400000,187126⟩,⟨85625725,64050000,187126⟩]
theorem ok_r72x0 : part step1 72 (intermediate.drop 73) r72x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r73x0 : List Row := [⟨57954865,58300000,171723⟩,⟨60852608,60450000,178403⟩,⟨60852608,62350000,183537⟩,⟨63895238,65050000,185378⟩,⟨70444498,65600000,187126⟩,⟨85625725,64650000,187126⟩,⟨85625725,65500000,188369⟩]
theorem ok_r73x0 : part step1 73 (intermediate.drop 74) r73x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r74x0 : List Row := [⟨57954865,58950000,170660⟩,⟨57954865,59050000,171913⟩,⟨57954865,59850000,174160⟩,⟨60852608,62950000,182476⟩,⟨67089999,64650000,185378⟩,⟨73966722,66200000,187126⟩,⟨89907011,65900000,187449⟩]
theorem ok_r74x0 : part step1 74 (intermediate.drop 75) r74x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r75x0 : List Row := [⟨57954865,59600000,172031⟩,⟨60852608,60850000,176018⟩,⟨63895238,63900000,182223⟩,⟨67089999,65300000,185378⟩,⟨81548310,66600000,187126⟩]
theorem ok_r75x0 : part step1 75 (intermediate.drop 76) r75x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r76x0 : List Row := [⟨60852608,60750000,172742⟩,⟨60852608,61850000,176632⟩,⟨63895238,64850000,182844⟩,⟨63895238,65750000,184457⟩,⟨77665058,67300000,187126⟩,⟨85625725,67700000,188369⟩]
theorem ok_r76x0 : part step1 76 (intermediate.drop 77) r76x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r77x0 : List Row := [⟨60852608,61450000,172950⟩,⟨63895238,63650000,176731⟩,⟨67089999,65700000,184410⟩,⟨77665058,67800000,187126⟩,⟨85625725,68550000,188369⟩]
theorem ok_r77x0 : part step1 77 (intermediate.drop 78) r77x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r78x0 : List Row := [⟨60852608,62100000,171972⟩,⟨60852608,62200000,173223⟩,⟨60852608,62700000,173763⟩,⟨63895238,66100000,182455⟩,⟨67089999,67550000,185378⟩,⟨85625725,69250000,188369⟩]
theorem ok_r78x0 : part step1 78 (intermediate.drop 79) r78x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r79x0 : List Row := [⟨60852608,63000000,171450⟩,⟨63895238,66350000,181008⟩,⟨70444498,68500000,185378⟩,⟨85625725,69900000,188369⟩]
theorem ok_r79x0 : part step1 79 (intermediate.drop 80) r79x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r80x0 : List Row := [⟨63895238,63900000,172773⟩,⟨63895238,65050000,176665⟩,⟨67089999,68050000,183763⟩,⟨77665058,70050000,187126⟩,⟨77665058,71350000,187449⟩]
theorem ok_r80x0 : part step1 80 (intermediate.drop 81) r80x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r81x0 : List Row := [⟨63895238,64600000,172971⟩,⟨63895238,66050000,177250⟩,⟨67089999,68700000,184199⟩,⟨67089999,69750000,185378⟩,⟨85625725,71450000,188369⟩]
theorem ok_r81x0 : part step1 81 (intermediate.drop 82) r81x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r82x0 : List Row := [⟨63895238,65450000,173337⟩,⟨63895238,66200000,175456⟩,⟨67089999,69450000,182616⟩,⟨70444498,70700000,185378⟩,⟨77665058,72900000,188369⟩,⟨81548310,71700000,187126⟩]
theorem ok_r82x0 : part step1 82 (intermediate.drop 83) r82x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r83x0 : List Row := [⟨63895238,66150000,173554⟩,⟨67089999,69750000,182654⟩,⟨70444498,70750000,183293⟩,⟨77665058,72250000,187126⟩,⟨81548310,73450000,188369⟩]
theorem ok_r83x0 : part step1 83 (intermediate.drop 84) r83x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r84x0 : List Row := [⟨67089999,67100000,173032⟩,⟨67089999,69150000,179077⟩,⟨70444498,71450000,183741⟩,⟨70444498,72250000,185378⟩,⟨81548310,73250000,187126⟩,⟨81548310,74600000,188369⟩,⟨104078602,75300000,189741⟩,⟨109282532,75000000,189741⟩]
theorem ok_r84x0 : part step1 84 (intermediate.drop 85) r84x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r85x0 : List Row := [⟨67089999,67950000,173139⟩,⟨67089999,69300000,177214⟩,⟨73966722,72400000,183428⟩,⟨73966722,73300000,185378⟩,⟨85625725,74350000,188369⟩,⟨104078602,76000000,188600⟩]
theorem ok_r85x0 : part step1 85 (intermediate.drop 86) r85x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r86x0 : List Row := [⟨67089999,68650000,173728⟩,⟨67089999,69300000,175309⟩,⟨70444498,72650000,184457⟩,⟨85625725,75200000,188369⟩]
theorem ok_r86x0 : part step1 86 (intermediate.drop 87) r86x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r87x0 : List Row := [⟨67089999,69300000,172541⟩,⟨67089999,69350000,173771⟩,⟨70444498,71650000,178574⟩,⟨73966722,73650000,185378⟩,⟨81548310,76350000,188369⟩,⟨104078602,77500000,188762⟩]
theorem ok_r87x0 : part step1 87 (intermediate.drop 88) r87x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r88x0 : List Row := [⟨70444498,70500000,175164⟩,⟨70444498,71300000,177347⟩,⟨73966722,74600000,185378⟩,⟨77665058,77350000,188369⟩,⟨104078602,78200000,188600⟩]
theorem ok_r88x0 : part step1 88 (intermediate.drop 89) r88x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r89x0 : List Row := [⟨70444498,71150000,174458⟩,⟨70444498,71350000,175929⟩,⟨73966722,75200000,184616⟩,⟨81548310,77900000,188369⟩,⟨99122479,79500000,189341⟩]
theorem ok_r89x0 : part step1 89 (intermediate.drop 90) r89x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r90x0 : List Row := [⟨70444498,71800000,173455⟩,⟨70444498,73100000,175936⟩,⟨73966722,76000000,185081⟩,⟨81548310,79000000,188369⟩,⟨99122479,80600000,189741⟩]
theorem ok_r90x0 : part step1 90 (intermediate.drop 91) r90x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r91x0 : List Row := [⟨70444498,72700000,174976⟩,⟨73966722,76850000,185378⟩,⟨81548310,79900000,188369⟩,⟨104078602,80400000,188600⟩]
theorem ok_r91x0 : part step1 91 (intermediate.drop 92) r91x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r92x0 : List Row := [⟨70444498,73350000,175129⟩,⟨73966722,74350000,177454⟩,⟨77665058,78050000,185378⟩,⟨81548310,80100000,188369⟩,⟨99122479,81750000,189741⟩]
theorem ok_r92x0 : part step1 92 (intermediate.drop 93) r92x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r93x0 : List Row := [⟨73966722,74350000,174474⟩,⟨73966722,75350000,176821⟩,⟨77665058,78500000,184341⟩,⟨85625725,80300000,188369⟩,⟨104078602,81950000,189741⟩]
theorem ok_r93x0 : part step1 93 (intermediate.drop 94) r93x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r94x0 : List Row := [⟨73966722,75200000,174661⟩,⟨77665058,79250000,185378⟩,⟨81548310,81450000,188369⟩,⟨99122479,83050000,188600⟩,⟨120483990,84050000,191971⟩]
theorem ok_r94x0 : part step1 94 (intermediate.drop 95) r94x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r95x0 : List Row := [⟨73966722,75900000,174840⟩,⟨77665058,79200000,183987⟩,⟨81548310,82800000,188369⟩,⟨85625725,85150000,189741⟩,⟨120483990,84950000,191971⟩]
theorem ok_r95x0 : part step1 95 (intermediate.drop 96) r95x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r96x0 : List Row := [⟨73966722,76550000,174982⟩,⟨81548310,81050000,185378⟩,⟨81548310,83000000,188369⟩,⟨85625725,86500000,189741⟩,⟨99122479,85050000,189741⟩,⟨120483990,85600000,191971⟩]
theorem ok_r96x0 : part step1 96 (intermediate.drop 97) r96x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r97x0 : List Row := [⟨77665058,77750000,175609⟩,⟨77665058,78350000,177559⟩,⟨81548310,84300000,188369⟩,⟨85625725,82300000,186449⟩,⟨104078602,85700000,189741⟩]
theorem ok_r97x0 : part step1 97 (intermediate.drop 98) r97x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r98x0 : List Row := [⟨77665058,78450000,175811⟩,⟨77665058,80550000,180627⟩,⟨81548310,83650000,187126⟩,⟨81548310,84550000,188369⟩,⟨99122479,86600000,189741⟩]
theorem ok_r98x0 : part step1 98 (intermediate.drop 99) r98x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r99x0 : List Row := [⟨77665058,79100000,175977⟩,⟨81548310,81500000,181100⟩,⟨81548310,84300000,187126⟩,⟨85625725,84700000,188369⟩,⟨99122479,87250000,189741⟩,⟨120483990,87800000,190424⟩]
theorem ok_r99x0 : part step1 99 (intermediate.drop 100) r99x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r100x0 : List Row := [⟨77665058,80000000,175456⟩,⟨81548310,81350000,179017⟩,⟨85625725,85400000,188168⟩,⟨85625725,88900000,189341⟩,⟨104078602,87900000,189741⟩,⟨120483990,88500000,191971⟩]
theorem ok_r100x0 : part step1 100 (intermediate.drop 101) r100x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r101x0 : List Row := [⟨77665058,80650000,177377⟩,⟨81548310,82900000,179851⟩,⟨85625725,86250000,188369⟩,⟨99122479,88800000,189741⟩,⟨114746658,89750000,190187⟩]
theorem ok_r101x0 : part step1 101 (intermediate.drop 102) r101x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r102x0 : List Row := [⟨81548310,81650000,177808⟩,⟨81548310,84550000,182616⟩,⟨89907011,87300000,188369⟩,⟨99122479,89450000,189741⟩,⟨114746658,90750000,191971⟩]
theorem ok_r102x0 : part step1 102 (intermediate.drop 103) r102x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r103x0 : List Row := [⟨81548310,82550000,176376⟩,⟨81548310,83350000,178484⟩,⟨89907011,87200000,186847⟩,⟨99122479,90350000,189741⟩,⟨114746658,91750000,191971⟩]
theorem ok_r103x0 : part step1 103 (intermediate.drop 104) r103x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r104x0 : List Row := [⟨81548310,83200000,177010⟩,⟨85625725,87300000,186055⟩,⟨85625725,88500000,188369⟩,⟨99122479,91000000,189741⟩,⟨114746658,91950000,190187⟩]
theorem ok_r104x0 : part step1 104 (intermediate.drop 105) r104x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r105x0 : List Row := [⟨81548310,83850000,177134⟩,⟨81548310,83900000,177174⟩,⟨85625725,85350000,180872⟩,⟨89907011,89500000,188064⟩,⟨89907011,93500000,189741⟩,⟨120483990,92250000,191971⟩]
theorem ok_r105x0 : part step1 105 (intermediate.drop 106) r105x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r106x0 : List Row := [⟨81548310,84750000,177074⟩,⟨85625725,85400000,179351⟩,⟨85625725,86500000,181749⟩,⟨94402361,90550000,188369⟩,⟨99122479,92550000,189741⟩,⟨114746658,93950000,191971⟩]
theorem ok_r106x0 : part step1 106 (intermediate.drop 107) r106x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r107x0 : List Row := [⟨85625725,85800000,177905⟩,⟨89907011,89500000,187126⟩,⟨99122479,93250000,189741⟩,⟨104078602,95650000,191971⟩]
theorem ok_r107x0 : part step1 107 (intermediate.drop 108) r107x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r108x0 : List Row := [⟨85625725,86450000,178049⟩,⟨85625725,86800000,178310⟩,⟨94402361,91300000,188072⟩,⟨94402361,97000000,191971⟩,⟨114746658,95100000,191971⟩]
theorem ok_r108x0 : part step1 108 (intermediate.drop 109) r108x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r109x0 : List Row := [⟨85625725,87350000,178387⟩,⟨89907011,92400000,188369⟩,⟨99122479,94750000,189741⟩,⟨109282532,96500000,191971⟩]
theorem ok_r109x0 : part step1 109 (intermediate.drop 110) r109x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r110x0 : List Row := [⟨85625725,88000000,177204⟩,⟨85625725,88100000,178619⟩,⟨85625725,88650000,179017⟩,⟨94402361,93650000,188369⟩,⟨94402361,96050000,189741⟩,⟨114746658,96850000,191971⟩]
theorem ok_r110x0 : part step1 110 (intermediate.drop 111) r110x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r111x0 : List Row := [⟨85625725,88650000,177325⟩,⟨89907011,89650000,179425⟩,⟨94402361,94300000,188369⟩,⟨99122479,96100000,189741⟩,⟨109282532,98050000,191971⟩]
theorem ok_r111x0 : part step1 111 (intermediate.drop 112) r111x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r112x0 : List Row := [⟨89907011,89950000,177927⟩,⟨89907011,90100000,179461⟩,⟨89907011,92650000,184371⟩,⟨99122479,97000000,189741⟩,⟨109282532,98750000,191971⟩]
theorem ok_r112x0 : part step1 112 (intermediate.drop 113) r112x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r113x0 : List Row := [⟨89907011,90600000,178062⟩,⟨89907011,91100000,179883⟩,⟨94402361,98250000,189741⟩,⟨99122479,96300000,188369⟩,⟨114746658,99050000,191971⟩]
theorem ok_r113x0 : part step1 113 (intermediate.drop 114) r113x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r114x0 : List Row := [⟨89907011,91250000,178202⟩,⟨94402361,95350000,187839⟩,⟨109282532,100300000,191971⟩]
theorem ok_r114x0 : part step1 114 (intermediate.drop 115) r114x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r115x0 : List Row := [⟨89907011,92150000,178526⟩,⟨94402361,95250000,183694⟩,⟨99122479,99200000,189741⟩,⟨104078602,101600000,191971⟩]
theorem ok_r115x0 : part step1 115 (intermediate.drop 116) r115x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r116x0 : List Row := [⟨89907011,92800000,177324⟩,⟨89907011,92900000,178749⟩,⟨89907011,93050000,178854⟩,⟨99122479,98550000,187976⟩,⟨114746658,101250000,191971⟩]
theorem ok_r116x0 : part step1 116 (intermediate.drop 117) r116x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r117x0 : List Row := [⟨89907011,93450000,177442⟩,⟨99122479,98350000,188369⟩,⟨109282532,102500000,191971⟩]
theorem ok_r117x0 : part step1 117 (intermediate.drop 118) r117x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r118x0 : List Row := [⟨94402361,94750000,178014⟩,⟨94402361,94900000,179552⟩,⟨94402361,97500000,184631⟩,⟨99122479,101400000,189741⟩,⟨104078602,103850000,191971⟩]
theorem ok_r118x0 : part step1 118 (intermediate.drop 119) r118x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r119x0 : List Row := [⟨94402361,95400000,178144⟩,⟨99122479,99700000,187640⟩,⟨99122479,100750000,188369⟩,⟨114746658,103500000,191971⟩]
theorem ok_r119x0 : part step1 119 (intermediate.drop 120) r119x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r120x0 : List Row := [⟨94402361,96100000,178313⟩,⟨99122479,100350000,187925⟩,⟨109282532,104700000,191971⟩]
theorem ok_r120x0 : part step1 120 (intermediate.drop 121) r120x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r121x0 : List Row := [⟨94402361,96950000,178587⟩,⟨99122479,99300000,183344⟩,⟨104078602,103400000,189741⟩,⟨104078602,106050000,191971⟩]
theorem ok_r121x0 : part step1 121 (intermediate.drop 122) r121x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r122x0 : List Row := [⟨94402361,97650000,180356⟩,⟨99122479,101400000,187845⟩,⟨114746658,105700000,191971⟩]
theorem ok_r122x0 : part step1 122 (intermediate.drop 123) r122x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r123x0 : List Row := [⟨94402361,98300000,177524⟩,⟨99122479,98950000,179342⟩,⟨99122479,99900000,181560⟩,⟨104078602,108100000,191971⟩,⟨109282532,104500000,189741⟩,⟨114746658,110150000,193560⟩]
theorem ok_r123x0 : part step1 123 (intermediate.drop 124) r123x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r124x0 : List Row := [⟨99122479,99600000,178066⟩,⟨99122479,99650000,179532⟩,⟨99122479,100650000,180133⟩,⟨104078602,108250000,191971⟩,⟨109282532,105200000,189741⟩]
theorem ok_r124x0 : part step1 124 (intermediate.drop 125) r124x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r125x0 : List Row := [⟨99122479,100250000,178190⟩,⟨99122479,101000000,180125⟩,⟨109282532,106050000,189741⟩,⟨109282532,109350000,191971⟩]
theorem ok_r125x0 : part step1 125 (intermediate.drop 126) r125x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r126x0 : List Row := [⟨99122479,100950000,180795⟩,⟨99122479,101000000,180827⟩,⟨104078602,106300000,189741⟩,⟨109282532,109150000,191971⟩]
theorem ok_r126x0 : part step1 126 (intermediate.drop 127) r126x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r127x0 : List Row := [⟨99122479,101800000,181055⟩,⟨104078602,105300000,188220⟩,⟨114746658,109450000,191971⟩,⟨114746658,112800000,194416⟩]
theorem ok_r127x0 : part step1 127 (intermediate.drop 128) r127x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r128x0 : List Row := [⟨99122479,102500000,181225⟩,⟨104078602,106250000,188369⟩,⟨114746658,110100000,191971⟩,⟨114746658,113700000,194416⟩]
theorem ok_r128x0 : part step1 128 (intermediate.drop 129) r128x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r129x0 : List Row := [⟨99122479,103150000,179986⟩,⟨99122479,103350000,181494⟩,⟨104078602,106550000,186680⟩,⟨109282532,111350000,191971⟩,⟨114746658,114550000,194416⟩]
theorem ok_r129x0 : part step1 129 (intermediate.drop 130) r129x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r130x0 : List Row := [⟨104078602,104500000,181949⟩,⟨104078602,107250000,186949⟩,⟨114746658,111650000,191971⟩,⟨114746658,115000000,194416⟩]
theorem ok_r130x0 : part step1 130 (intermediate.drop 131) r130x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r131x0 : List Row := [⟨104078602,105150000,180645⟩,⟨109282532,109650000,189741⟩,⟨109282532,113800000,191971⟩,⟨120483990,115500000,194416⟩]
theorem ok_r131x0 : part step1 131 (intermediate.drop 132) r131x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r132x0 : List Row := [⟨104078602,105800000,180766⟩,⟨109282532,110350000,189741⟩,⟨109282532,113550000,191971⟩,⟨120483990,116150000,194416⟩]
theorem ok_r132x0 : part step1 132 (intermediate.drop 133) r132x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r133x0 : List Row := [⟨104078602,106700000,181312⟩,⟨104078602,108050000,183598⟩,⟨114746658,113850000,191971⟩,⟨114746658,117200000,194416⟩]
theorem ok_r133x0 : part step1 133 (intermediate.drop 134) r133x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r134x0 : List Row := [⟨104078602,107350000,181678⟩,⟨104078602,108350000,183824⟩,⟨114746658,114550000,191971⟩,⟨114746658,118100000,194687⟩]
theorem ok_r134x0 : part step1 134 (intermediate.drop 135) r134x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r135x0 : List Row := [⟨104078602,108000000,181812⟩,⟨109282532,109350000,184188⟩,⟨114746658,115200000,191971⟩,⟨114746658,118750000,194923⟩]
theorem ok_r135x0 : part step1 135 (intermediate.drop 136) r135x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r136x0 : List Row := [⟨109282532,109350000,182360⟩,⟨109282532,110350000,184553⟩,⟨114746658,116100000,191971⟩,⟨114746658,119450000,194923⟩]
theorem ok_r136x0 : part step1 136 (intermediate.drop 137) r136x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r137x0 : List Row := [⟨109282532,110050000,182533⟩,⟨114746658,116750000,191971⟩,⟨120483990,119950000,194923⟩]
theorem ok_r137x0 : part step1 137 (intermediate.drop 138) r137x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r138x0 : List Row := [⟨109282532,110700000,181207⟩,⟨109282532,110950000,182824⟩,⟨114746658,117400000,191971⟩,⟨120483990,120600000,194923⟩]
theorem ok_r138x0 : part step1 138 (intermediate.drop 139) r138x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r139x0 : List Row := [⟨109282532,111600000,182498⟩,⟨114746658,115150000,189388⟩,⟨120483990,121600000,194923⟩]
theorem ok_r139x0 : part step1 139 (intermediate.drop 140) r139x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r140x0 : List Row := [⟨109282532,112250000,182618⟩,⟨114746658,116050000,189713⟩,⟨120483990,122150000,195955⟩]
theorem ok_r140x0 : part step1 140 (intermediate.drop 141) r140x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r141x0 : List Row := [⟨109282532,112900000,182743⟩,⟨114746658,119650000,191971⟩,⟨120483990,122800000,195955⟩]
theorem ok_r141x0 : part step1 141 (intermediate.drop 142) r141x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r142x0 : List Row := [⟨109282532,113800000,183013⟩,⟨120483990,119450000,191971⟩,⟨120483990,123450000,195955⟩]
theorem ok_r142x0 : part step1 142 (intermediate.drop 143) r142x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r143x0 : List Row := [⟨114746658,114950000,183421⟩,⟨120483990,120350000,191971⟩,⟨120483990,124350000,195955⟩]
theorem ok_r143x0 : part step1 143 (intermediate.drop 144) r143x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r144x0 : List Row := [⟨114746658,115600000,183560⟩,⟨120483990,121000000,191971⟩,⟨120483990,125000000,195955⟩]
theorem ok_r144x0 : part step1 144 (intermediate.drop 145) r144x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r145x0 : List Row := [⟨114746658,116500000,183837⟩,⟨120483990,122550000,191971⟩,⟨120483990,125700000,195955⟩]
theorem ok_r145x0 : part step1 145 (intermediate.drop 146) r145x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r146x0 : List Row := [⟨114746658,117150000,182476⟩,⟨120483990,122550000,191971⟩,⟨126508189,126400000,195955⟩]
theorem ok_r146x0 : part step1 146 (intermediate.drop 147) r146x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r147x0 : List Row := [⟨114746658,117850000,182617⟩,⟨126508189,122950000,191971⟩,⟨126508189,127800000,195955⟩]
theorem ok_r147x0 : part step1 147 (intermediate.drop 148) r147x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r148x0 : List Row := [⟨114746658,118700000,182851⟩,⟨120483990,123900000,191971⟩,⟨126508189,128450000,195955⟩]
theorem ok_r148x0 : part step1 148 (intermediate.drop 149) r148x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r149x0 : List Row := [⟨114746658,119400000,182999⟩,⟨120483990,125650000,191971⟩,⟨126508189,128600000,195963⟩]
theorem ok_r149x0 : part step1 149 (intermediate.drop 150) r149x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r150x0 : List Row := [⟨120483990,120550000,183387⟩,⟨126508189,126000000,191971⟩,⟨126508189,129500000,195963⟩]
theorem ok_r150x0 : part step1 150 (intermediate.drop 151) r150x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r151x0 : List Row := [⟨120483990,121450000,183646⟩,⟨126508189,126650000,191971⟩,⟨126508189,130650000,195963⟩]
theorem ok_r151x0 : part step1 151 (intermediate.drop 152) r151x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r152x0 : List Row := [⟨120483990,122100000,183780⟩,⟨126508189,126500000,191305⟩,⟨126508189,130850000,195963⟩]
theorem ok_r152x0 : part step1 152 (intermediate.drop 153) r152x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r153x0 : List Row := [⟨120483990,122800000,182450⟩,⟨126508189,127450000,191632⟩,⟨126508189,131700000,195963⟩]
theorem ok_r153x0 : part step1 153 (intermediate.drop 154) r153x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r154x0 : List Row := [⟨120483990,123800000,182175⟩,⟨126508189,128850000,191554⟩,⟨132833598,131850000,195963⟩]
theorem ok_r154x0 : part step1 154 (intermediate.drop 155) r154x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r155x0 : List Row := [⟨120483990,124800000,183055⟩,⟨126508189,129750000,191971⟩,⟨132833598,131700000,195404⟩]
theorem ok_r155x0 : part step1 155 (intermediate.drop 156) r155x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r156x0 : List Row := [⟨120483990,125800000,183700⟩,⟨126508189,130400000,191971⟩,⟨132833598,132350000,195999⟩]
theorem ok_r156x0 : part step1 156 (intermediate.drop 157) r156x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r157x0 : List Row := [⟨126508189,127350000,185858⟩,⟨126508189,130200000,190828⟩,⟨132833598,135200000,196359⟩]
theorem ok_r157x0 : part step1 157 (intermediate.drop 158) r157x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r158x0 : List Row := [⟨126508189,128350000,186169⟩,⟨132833598,131750000,191336⟩,⟨132833598,134950000,196359⟩]
theorem ok_r158x0 : part step1 158 (intermediate.drop 159) r158x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r159x0 : List Row := [⟨126508189,129350000,186480⟩,⟨132833598,132400000,191549⟩,⟨132833598,135600000,196359⟩]
theorem ok_r159x0 : part step1 159 (intermediate.drop 160) r159x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r160x0 : List Row := [⟨126508189,130350000,186790⟩,⟨132833598,132950000,191729⟩,⟨132833598,137400000,196359⟩]
theorem ok_r160x0 : part step1 160 (intermediate.drop 161) r160x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r161x0 : List Row := [⟨126508189,131350000,187101⟩,⟨132833598,133950000,191971⟩,⟨132833598,138050000,196359⟩]
theorem ok_r161x0 : part step1 161 (intermediate.drop 162) r161x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r162x0 : List Row := [⟨132833598,132950000,186735⟩,⟨132833598,137850000,196359⟩,⟨139475277,136900000,194386⟩]
theorem ok_r162x0 : part step1 162 (intermediate.drop 163) r162x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r163x0 : List Row := [⟨132833598,133950000,187569⟩,⟨132833598,136100000,191971⟩,⟨132833598,138500000,195467⟩]
theorem ok_r163x0 : part step1 163 (intermediate.drop 164) r163x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r164x0 : List Row := [⟨132833598,134950000,188420⟩,⟨139475277,138450000,195998⟩]
theorem ok_r164x0 : part step1 164 (intermediate.drop 165) r164x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r165x0 : List Row := [⟨132833598,135950000,188876⟩,⟨139475277,139600000,196546⟩]
theorem ok_r165x0 : part step1 165 (intermediate.drop 166) r165x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r166x0 : List Row := [⟨132833598,136950000,189178⟩,⟨132833598,137500000,191401⟩,⟨139475277,141300000,196698⟩]
theorem ok_r166x0 : part step1 166 (intermediate.drop 167) r166x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r167x0 : List Row := [⟨132833598,137950000,189476⟩,⟨139475277,141150000,194757⟩,⟨139475277,142200000,196698⟩]
theorem ok_r167x0 : part step1 167 (intermediate.drop 168) r167x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r168x0 : List Row := [⟨139475277,139550000,191971⟩,⟨139475277,141350000,194822⟩,⟨139475277,142850000,196698⟩]
theorem ok_r168x0 : part step1 168 (intermediate.drop 169) r168x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r169x0 : List Row := [⟨139475277,140550000,191971⟩,⟨139475277,142000000,195035⟩,⟨139475277,144650000,196698⟩]
theorem ok_r169x0 : part step1 169 (intermediate.drop 170) r169x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r170x0 : List Row := [⟨139475277,141550000,191570⟩,⟨139475277,144400000,196698⟩]
theorem ok_r170x0 : part step1 170 (intermediate.drop 171) r170x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r171x0 : List Row := [⟨139475277,142550000,191971⟩,⟨139475277,144000000,195258⟩,⟨139475277,145050000,195602⟩]
theorem ok_r171x0 : part step1 171 (intermediate.drop 172) r171x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r172x0 : List Row := [⟨139475277,143550000,191971⟩,⟨139475277,144200000,193494⟩,⟨139475277,145750000,196265⟩]
theorem ok_r172x0 : part step1 172 (intermediate.drop 173) r172x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r173x0 : List Row := [⟨139475277,144550000,193906⟩,⟨146449040,146150000,196698⟩]
theorem ok_r173x0 : part step1 173 (intermediate.drop 174) r173x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r174x0 : List Row := [⟨139475277,145550000,194218⟩,⟨146449040,149000000,197000⟩]
theorem ok_r174x0 : part step1 174 (intermediate.drop 175) r174x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r175x0 : List Row := [⟨146449040,147150000,194718⟩,⟨146449040,148550000,197000⟩]
theorem ok_r175x0 : part step1 175 (intermediate.drop 176) r175x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r176x0 : List Row := [⟨146449040,148150000,195031⟩,⟨146449040,149400000,197000⟩]
theorem ok_r176x0 : part step1 176 (intermediate.drop 177) r176x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r177x0 : List Row := [⟨146449040,149150000,195343⟩,⟨146449040,150100000,197000⟩]
theorem ok_r177x0 : part step1 177 (intermediate.drop 178) r177x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r178x0 : List Row := [⟨146449040,150150000,195655⟩,⟨146449040,151900000,197000⟩]
theorem ok_r178x0 : part step1 178 (intermediate.drop 179) r178x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r179x0 : List Row := [⟨146449040,151150000,195968⟩,⟨146449040,152550000,197000⟩]
theorem ok_r179x0 : part step1 179 (intermediate.drop 180) r179x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r180x0 : List Row := [⟨146449040,152150000,196280⟩,⟨146449040,152300000,196327⟩,⟨153771492,152950000,197000⟩]
theorem ok_r180x0 : part step1 180 (intermediate.drop 181) r180x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r181x0 : List Row := [⟨146449040,153150000,196593⟩,⟨153771492,154750000,197000⟩]
theorem ok_r181x0 : part step1 181 (intermediate.drop 182) r181x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r182x0 : List Row := [⟨153771492,154800000,197000⟩]
theorem ok_r182x0 : part step1 182 (intermediate.drop 183) r182x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r183x0 : List Row := [⟨153771492,155800000,197000⟩]
theorem ok_r183x0 : part step1 183 (intermediate.drop 184) r183x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r184x0 : List Row := [⟨153771492,156800000,197000⟩]
theorem ok_r184x0 : part step1 184 (intermediate.drop 185) r184x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r185x0 : List Row := [⟨153771492,157800000,197000⟩]
theorem ok_r185x0 : part step1 185 (intermediate.drop 186) r185x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r186x0 : List Row := [⟨153771492,158800000,197000⟩]
theorem ok_r186x0 : part step1 186 (intermediate.drop 187) r186x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r187x0 : List Row := [⟨153771492,159800000,197000⟩]
theorem ok_r187x0 : part step1 187 (intermediate.drop 188) r187x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r188x0 : List Row := [⟨153771492,160800000,197000⟩]
theorem ok_r188x0 : part step1 188 (intermediate.drop 189) r188x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r189x0 : List Row := [⟨161460066,162500000,197000⟩]
theorem ok_r189x0 : part step1 189 (intermediate.drop 190) r189x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r190x0 : List Row := [⟨161460066,163500000,197000⟩]
theorem ok_r190x0 : part step1 190 (intermediate.drop 191) r190x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r191x0 : List Row := [⟨161460066,164500000,197000⟩]
theorem ok_r191x0 : part step1 191 (intermediate.drop 192) r191x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r192x0 : List Row := [⟨161460066,165500000,197000⟩]
theorem ok_r192x0 : part step1 192 (intermediate.drop 193) r192x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r193x0 : List Row := [⟨161460066,166500000,197000⟩]
theorem ok_r193x0 : part step1 193 (intermediate.drop 194) r193x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r194x0 : List Row := [⟨161460066,167500000,197000⟩]
theorem ok_r194x0 : part step1 194 (intermediate.drop 195) r194x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r195x0 : List Row := [⟨161460066,168500000,197000⟩]
theorem ok_r195x0 : part step1 195 (intermediate.drop 196) r195x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r196x0 : List Row := [⟨169533069,170250000,197000⟩]
theorem ok_r196x0 : part step1 196 (intermediate.drop 197) r196x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r197x0 : List Row := [⟨169533069,171250000,197000⟩]
theorem ok_r197x0 : part step1 197 (intermediate.drop 198) r197x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r198x0 : List Row := [⟨169533069,172250000,197000⟩]
theorem ok_r198x0 : part step1 198 (intermediate.drop 199) r198x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r199x0 : List Row := [⟨169533069,173250000,197000⟩]
theorem ok_r199x0 : part step1 199 (intermediate.drop 200) r199x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r200x0 : List Row := [⟨169533069,174250000,197000⟩]
theorem ok_r200x0 : part step1 200 (intermediate.drop 201) r200x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r201x0 : List Row := [⟨169533069,175250000,197000⟩]
theorem ok_r201x0 : part step1 201 (intermediate.drop 202) r201x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r202x0 : List Row := [⟨169533069,176250000,197000⟩]
theorem ok_r202x0 : part step1 202 (intermediate.drop 203) r202x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r203x0 : List Row := [⟨169533069,177250000,197000⟩]
theorem ok_r203x0 : part step1 203 (intermediate.drop 204) r203x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r204x0 : List Row := [⟨178009722,179000000,197000⟩]
theorem ok_r204x0 : part step1 204 (intermediate.drop 205) r204x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r205x0 : List Row := [⟨178009722,180000000,197000⟩]
theorem ok_r205x0 : part step1 205 (intermediate.drop 206) r205x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r206x0 : List Row := [⟨178009722,181000000,197000⟩]
theorem ok_r206x0 : part step1 206 (intermediate.drop 207) r206x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r207x0 : List Row := [⟨178009722,182000000,197000⟩]
theorem ok_r207x0 : part step1 207 (intermediate.drop 208) r207x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r208x0 : List Row := [⟨178009722,183000000,197000⟩]
theorem ok_r208x0 : part step1 208 (intermediate.drop 209) r208x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r209x0 : List Row := [⟨178009722,184000000,197000⟩]
theorem ok_r209x0 : part step1 209 (intermediate.drop 210) r209x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r210x0 : List Row := [⟨178009722,185000000,197000⟩]
theorem ok_r210x0 : part step1 210 (intermediate.drop 211) r210x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r211x0 : List Row := [⟨178009722,186000000,197000⟩]
theorem ok_r211x0 : part step1 211 (intermediate.drop 212) r211x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r212x0 : List Row := [⟨186910208,187800000,197000⟩]
theorem ok_r212x0 : part step1 212 (intermediate.drop 213) r212x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r213x0 : List Row := [⟨186910208,188800000,197000⟩]
theorem ok_r213x0 : part step1 213 (intermediate.drop 214) r213x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r214x0 : List Row := [⟨186910208,189800000,197000⟩]
theorem ok_r214x0 : part step1 214 (intermediate.drop 215) r214x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r215x0 : List Row := [⟨186910208,190800000,197000⟩]
theorem ok_r215x0 : part step1 215 (intermediate.drop 216) r215x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r216x0 : List Row := [⟨186910208,191800000,197000⟩]
theorem ok_r216x0 : part step1 216 (intermediate.drop 217) r216x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r217x0 : List Row := [⟨186910208,192800000,197000⟩]
theorem ok_r217x0 : part step1 217 (intermediate.drop 218) r217x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r218x0 : List Row := [⟨186910208,193800000,197000⟩]
theorem ok_r218x0 : part step1 218 (intermediate.drop 219) r218x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r219x0 : List Row := [⟨186910208,194800000,197000⟩]
theorem ok_r219x0 : part step1 219 (intermediate.drop 220) r219x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r220x0 : List Row := [⟨196255718,196650000,197000⟩]
theorem ok_r220x0 : part step1 220 (intermediate.drop 221) r220x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r221x0 : List Row := [⟨196255718,197650000,197000⟩]
theorem ok_r221x0 : part step1 221 (intermediate.drop 222) r221x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r222x0 : List Row := [⟨196255718,198650000,197000⟩]
theorem ok_r222x0 : part step1 222 (intermediate.drop 223) r222x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r223x0 : List Row := [⟨196255718,199650000,197000⟩]
theorem ok_r223x0 : part step1 223 (intermediate.drop 224) r223x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r224x0 : List Row := [⟨196255718,200650000,197000⟩]
theorem ok_r224x0 : part step1 224 (intermediate.drop 225) r224x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r225x0 : List Row := [⟨196255718,201650000,197000⟩]
theorem ok_r225x0 : part step1 225 (intermediate.drop 226) r225x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r226x0 : List Row := [⟨196255718,202650000,197000⟩]
theorem ok_r226x0 : part step1 226 (intermediate.drop 227) r226x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r227x0 : List Row := [⟨196255718,203650000,197000⟩]
theorem ok_r227x0 : part step1 227 (intermediate.drop 228) r227x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r228x0 : List Row := [⟨196255718,204650000,197000⟩]
theorem ok_r228x0 : part step1 228 (intermediate.drop 229) r228x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r229x0 : List Row := [⟨206068503,206500000,197000⟩]
theorem ok_r229x0 : part step1 229 (intermediate.drop 230) r229x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r230x0 : List Row := [⟨206068503,207500000,197000⟩]
theorem ok_r230x0 : part step1 230 (intermediate.drop 231) r230x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r231x0 : List Row := [⟨206068503,208500000,197000⟩]
theorem ok_r231x0 : part step1 231 (intermediate.drop 232) r231x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r232x0 : List Row := [⟨206068503,209500000,197000⟩]
theorem ok_r232x0 : part step1 232 (intermediate.drop 233) r232x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r233x0 : List Row := [⟨206068503,210500000,197000⟩]
theorem ok_r233x0 : part step1 233 (intermediate.drop 234) r233x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r234x0 : List Row := [⟨206068503,211500000,197000⟩]
theorem ok_r234x0 : part step1 234 (intermediate.drop 235) r234x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r235x0 : List Row := [⟨206068503,212500000,197000⟩]
theorem ok_r235x0 : part step1 235 (intermediate.drop 236) r235x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r236x0 : List Row := [⟨206068503,213500000,197000⟩]
theorem ok_r236x0 : part step1 236 (intermediate.drop 237) r236x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r237x0 : List Row := [⟨206068503,214500000,197000⟩]
theorem ok_r237x0 : part step1 237 (intermediate.drop 238) r237x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r238x0 : List Row := [⟨206068503,215500000,197000⟩]
theorem ok_r238x0 : part step1 238 (intermediate.drop 239) r238x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r239x0 : List Row := [⟨216371928,217450000,197000⟩]
theorem ok_r239x0 : part step1 239 (intermediate.drop 240) r239x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r240x0 : List Row := [⟨216371928,218450000,197000⟩]
theorem ok_r240x0 : part step1 240 (intermediate.drop 241) r240x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r241x0 : List Row := [⟨216371928,219450000,197000⟩]
theorem ok_r241x0 : part step1 241 (intermediate.drop 242) r241x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r242x0 : List Row := [⟨216371928,220450000,197000⟩]
theorem ok_r242x0 : part step1 242 (intermediate.drop 243) r242x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r243x0 : List Row := [⟨216371928,221450000,197000⟩]
theorem ok_r243x0 : part step1 243 (intermediate.drop 244) r243x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r244x0 : List Row := [⟨216371928,222450000,197000⟩]
theorem ok_r244x0 : part step1 244 (intermediate.drop 245) r244x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r245x0 : List Row := [⟨216371928,223450000,197000⟩]
theorem ok_r245x0 : part step1 245 (intermediate.drop 246) r245x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r246x0 : List Row := [⟨216371928,224450000,197000⟩]
theorem ok_r246x0 : part step1 246 (intermediate.drop 247) r246x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r247x0 : List Row := [⟨216371928,225450000,197000⟩]
theorem ok_r247x0 : part step1 247 (intermediate.drop 248) r247x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r248x0 : List Row := [⟨216371928,226450000,197000⟩]
theorem ok_r248x0 : part step1 248 (intermediate.drop 249) r248x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r249x0 : List Row := [⟨227190524,228400000,197000⟩]
theorem ok_r249x0 : part step1 249 (intermediate.drop 250) r249x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r250x0 : List Row := [⟨227190524,229400000,197000⟩]
theorem ok_r250x0 : part step1 250 (intermediate.drop 251) r250x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r251x0 : List Row := [⟨227190524,230400000,197000⟩]
theorem ok_r251x0 : part step1 251 (intermediate.drop 252) r251x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r252x0 : List Row := [⟨227190524,231400000,197000⟩]
theorem ok_r252x0 : part step1 252 (intermediate.drop 253) r252x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r253x0 : List Row := [⟨227190524,232400000,197000⟩]
theorem ok_r253x0 : part step1 253 (intermediate.drop 254) r253x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r254x0 : List Row := [⟨227190524,233400000,197000⟩]
theorem ok_r254x0 : part step1 254 (intermediate.drop 255) r254x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r255x0 : List Row := [⟨227190524,234400000,197000⟩]
theorem ok_r255x0 : part step1 255 (intermediate.drop 256) r255x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r256x0 : List Row := [⟨227190524,235400000,197000⟩]
theorem ok_r256x0 : part step1 256 (intermediate.drop 257) r256x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r257x0 : List Row := [⟨227190524,236400000,197000⟩]
theorem ok_r257x0 : part step1 257 (intermediate.drop 258) r257x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r258x0 : List Row := [⟨227190524,237400000,197000⟩]
theorem ok_r258x0 : part step1 258 (intermediate.drop 259) r258x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
#print axioms ok_r258x0
end Skips1
