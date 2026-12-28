module

public import Lean

@[expose] public section

/- Appendix E. Tests on the actual row table with unbounded natural numbers.
   Wait and span are in millionths. Scores are in units of 1/100000.
   The output of a jump can use a row with lower wait one. -/
namespace Skips3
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
def a1 : Arrivals := (.node 756000 60514 (.node 664000 49902 .empty .empty) .empty)
def a2 : Arrivals := (.node 1508000 77375 (.node 1440000 71758 (.node 1404000 68453 (.node 1328000 65450 .empty .empty) .empty) (.node 1480000 74862 (.node 1476000 74432 .empty .empty) .empty)) (.node 1660000 86989 (.node 1596000 83174 (.node 1556000 80006 .empty .empty) .empty) (.node 1664000 87278 .empty .empty)))
def a3 : Arrivals := (.node 2412000 94446 (.node 2308000 87835 (.node 2276000 85707 (.node 2264000 84954 (.node 2260000 84701 (.node 2212000 84332 .empty .empty) .empty) (.node 2272000 85457 (.node 2268000 85210 .empty .empty) .empty)) (.node 2292000 86744 (.node 2288000 86479 (.node 2284000 86218 .empty .empty) .empty) (.node 2300000 87313 (.node 2296000 87058 .empty .empty) .empty))) (.node 2344000 90236 (.node 2324000 88966 (.node 2316000 88389 (.node 2312000 88101 .empty .empty) .empty) (.node 2336000 89724 (.node 2332000 89473 .empty .empty) .empty)) (.node 2380000 92629 (.node 2368000 91826 (.node 2356000 91034 .empty .empty) .empty) (.node 2396000 93475 .empty .empty)))) (.node 2636000 103810 (.node 2512000 98483 (.node 2468000 96725 (.node 2448000 95723 (.node 2428000 94812 .empty .empty) .empty) (.node 2504000 97954 (.node 2488000 97181 .empty .empty) .empty)) (.node 2572000 101322 (.node 2548000 100367 (.node 2524000 99307 .empty .empty) .empty) (.node 2616000 102954 (.node 2592000 102167 .empty .empty) .empty))) (.node 2728000 107497 (.node 2696000 106044 (.node 2680000 105130 (.node 2656000 104703 .empty .empty) .empty) (.node 2724000 107172 (.node 2700000 106108 .empty .empty) .empty)) (.node 2812000 110909 (.node 2780000 109769 (.node 2752000 108602 .empty .empty) .empty) (.node 2852000 112484 .empty .empty)))))
def a4 : Arrivals := (.node 3548000 112088 (.node 3232000 101418 (.node 3088000 94986 (.node 3024000 91937 (.node 2988000 89751 (.node 2876000 89063 .empty .empty) (.node 3004000 90667 .empty .empty)) (.node 3068000 93764 (.node 3048000 92922 .empty .empty) (.node 3072000 94002 .empty .empty))) (.node 3152000 97766 (.node 3120000 96350 (.node 3092000 95240 .empty .empty) (.node 3140000 97128 .empty .empty)) (.node 3184000 99268 (.node 3168000 98822 .empty .empty) (.node 3204000 100288 .empty .empty)))) (.node 3368000 106687 (.node 3296000 104119 (.node 3264000 102708 (.node 3240000 101701 .empty .empty) (.node 3272000 103017 .empty .empty)) (.node 3328000 105531 (.node 3300000 104286 .empty .empty) (.node 3364000 106512 .empty .empty))) (.node 3452000 109380 (.node 3428000 108523 (.node 3400000 107676 .empty .empty) (.node 3432000 108655 .empty .empty)) (.node 3488000 110667 (.node 3480000 110320 .empty .empty) (.node 3520000 111554 .empty .empty))))) (.node 3712000 118053 (.node 3636000 114823 (.node 3600000 113670 (.node 3580000 112982 (.node 3568000 112575 .empty .empty) (.node 3592000 113428 .empty .empty)) (.node 3616000 114241 (.node 3612000 114124 .empty .empty) (.node 3632000 114617 .empty .empty))) (.node 3668000 116312 (.node 3656000 115701 (.node 3648000 115272 .empty .empty) (.node 3660000 115920 .empty .empty)) (.node 3696000 117272 (.node 3684000 116806 .empty .empty) (.node 3700000 117355 .empty .empty)))) (.node 3828000 121386 (.node 3776000 119764 (.node 3744000 119149 (.node 3728000 118592 .empty .empty) (.node 3768000 119460 .empty .empty)) (.node 3804000 120685 (.node 3788000 120319 .empty .empty) (.node 3816000 121029 .empty .empty))) (.node 3876000 123869 (.node 3840000 122245 (.node 3832000 121669 .empty .empty) (.node 3860000 123208 .empty .empty)) (.node 3952000 126280 (.node 3900000 125305 .empty .empty) .empty)))))
def a5 : Arrivals := (.node 4412000 118980 (.node 4180000 111409 (.node 4080000 107723 (.node 3980000 104620 (.node 3936000 102488 (.node 3576000 100904 .empty .empty) (.node 3948000 103004 .empty .empty)) (.node 4032000 106586 (.node 3988000 104987 .empty .empty) .empty)) (.node 4144000 110057 (.node 4112000 109320 (.node 4088000 107903 .empty .empty) .empty) (.node 4176000 111289 (.node 4152000 110267 .empty .empty) .empty))) (.node 4324000 116053 (.node 4268000 114681 (.node 4236000 113367 (.node 4204000 112511 .empty .empty) (.node 4256000 114184 .empty .empty)) (.node 4304000 115474 (.node 4296000 115329 .empty .empty) .empty)) (.node 4368000 117663 (.node 4352000 117010 (.node 4340000 116629 .empty .empty) .empty) (.node 4396000 118389 (.node 4380000 117948 .empty .empty) .empty)))) (.node 4548000 122884 (.node 4492000 121318 (.node 4460000 120250 (.node 4436000 119620 (.node 4424000 119354 .empty .empty) (.node 4444000 119934 .empty .empty)) (.node 4484000 120948 (.node 4472000 120573 .empty .empty) .empty)) (.node 4524000 122226 (.node 4512000 121810 (.node 4500000 121522 .empty .empty) .empty) (.node 4544000 122846 (.node 4532000 122390 .empty .empty) .empty))) (.node 4616000 124962 (.node 4588000 124153 (.node 4572000 123664 (.node 4556000 123318 .empty .empty) (.node 4580000 123911 .empty .empty)) (.node 4604000 124672 (.node 4600000 124450 .empty .empty) .empty)) (.node 4640000 125750 (.node 4632000 125485 (.node 4624000 125222 .empty .empty) .empty) (.node 4868000 135600 (.node 4832000 128999 .empty .empty) .empty)))))
def a6 : Arrivals := (.node 5276000 121639 (.node 5092000 116025 (.node 4964000 112521 (.node 4816000 108741 (.node 4728000 104477 (.node 4424000 102204 .empty .empty) (.node 4776000 106149 .empty .empty)) (.node 4928000 111338 (.node 4892000 110413 .empty .empty) .empty)) (.node 5052000 114432 (.node 5032000 114029 (.node 5004000 113431 .empty .empty) .empty) (.node 5072000 115417 (.node 5060000 114656 .empty .empty) .empty))) (.node 5204000 119952 (.node 5156000 118283 (.node 5124000 117153 (.node 5108000 116552 .empty .empty) (.node 5140000 117652 .empty .empty)) (.node 5180000 119412 (.node 5164000 118613 .empty .empty) .empty)) (.node 5240000 120830 (.node 5232000 120641 (.node 5212000 120132 .empty .empty) .empty) (.node 5272000 121592 (.node 5256000 121212 .empty .empty) .empty)))) (.node 5380000 124478 (.node 5340000 123366 (.node 5316000 122749 (.node 5300000 122347 (.node 5288000 121982 .empty .empty) (.node 5312000 122586 .empty .empty)) (.node 5332000 123157 (.node 5324000 122952 .empty .empty) .empty)) (.node 5360000 123970 (.node 5352000 123758 (.node 5344000 123544 .empty .empty) .empty) (.node 5376000 124399 (.node 5368000 124184 .empty .empty) .empty))) (.node 5496000 127727 (.node 5408000 125326 (.node 5392000 124874 (.node 5384000 124652 .empty .empty) (.node 5396000 125069 .empty .empty)) (.node 5420000 125713 (.node 5412000 125519 .empty .empty) .empty)) (.node 5612000 131777 (.node 5576000 130599 (.node 5532000 128992 .empty .empty) .empty) (.node 5952000 135600 (.node 5656000 133568 .empty .empty) .empty)))))
def a7 : Arrivals := (.node 6120000 123286 (.node 5800000 113641 (.node 5624000 108499 (.node 5504000 105296 (.node 5188000 105200 .empty .empty) (.node 5616000 108268 .empty .empty)) (.node 5784000 113091 (.node 5716000 110822 .empty .empty) .empty)) (.node 6028000 119803 (.node 5944000 117885 (.node 5864000 116156 .empty .empty) (.node 6004000 119257 .empty .empty)) (.node 6084000 121717 (.node 6072000 121234 .empty .empty) .empty))) (.node 6332000 129048 (.node 6288000 127719 (.node 6220000 125833 (.node 6172000 124650 .empty .empty) (.node 6256000 126852 .empty .empty)) (.node 6324000 128817 (.node 6292000 127914 .empty .empty) .empty)) (.node 6396000 131173 (.node 6368000 130210 (.node 6360000 129968 .empty .empty) .empty) (.node 6616000 135600 (.node 6408000 131453 .empty .empty) .empty))))
def a8 : Arrivals := (.node 6980000 123506 (.node 6804000 119299 (.node 6456000 112483 (.node 6312000 107221 (.node 5980000 106194 .empty .empty) .empty) (.node 6728000 117724 (.node 6624000 115709 .empty .empty) .empty)) (.node 6932000 122230 (.node 6900000 121493 (.node 6856000 120456 .empty .empty) .empty) (.node 6952000 122764 .empty .empty))) (.node 7072000 126441 (.node 7032000 124890 (.node 7012000 124304 (.node 6988000 123706 .empty .empty) .empty) (.node 7056000 125526 .empty .empty)) (.node 7280000 132030 (.node 7232000 130610 (.node 7168000 128831 .empty .empty) .empty) (.node 7360000 135600 .empty .empty))))
def a9 : Arrivals := (.node 7852000 125364 (.node 7660000 121034 (.node 7488000 117603 (.node 7320000 114831 (.node 6824000 110019 .empty .empty) .empty) (.node 7588000 119534 .empty .empty)) (.node 7760000 123193 (.node 7712000 122160 .empty .empty) (.node 7780000 123700 .empty .empty))) (.node 8032000 130430 (.node 7988000 129118 (.node 7948000 127894 (.node 7904000 126699 .empty .empty) .empty) (.node 8020000 130001 .empty .empty)) (.node 8064000 131570 (.node 8060000 131362 .empty .empty) (.node 8204000 135600 .empty .empty))))
def a10 : Arrivals := (.node 8576000 124329 (.node 8372000 120424 (.node 8088000 115738 (.node 7604000 110797 .empty .empty) (.node 8264000 118493 .empty .empty)) (.node 8492000 122613 (.node 8440000 121693 .empty .empty) (.node 8528000 123364 .empty .empty))) (.node 8840000 130775 (.node 8728000 127885 (.node 8660000 126283 .empty .empty) (.node 8756000 128479 .empty .empty)) (.node 9004000 135600 (.node 8916000 132885 .empty .empty) .empty)))
def a11 : Arrivals := (.node 9440000 125857 (.node 9264000 122370 (.node 8960000 117369 (.node 8440000 112128 .empty .empty) (.node 9152000 120405 .empty .empty)) (.node 9396000 124937 (.node 9340000 123786 .empty .empty) .empty)) (.node 9672000 131053 (.node 9588000 129037 (.node 9448000 126015 .empty .empty) (.node 9596000 129216 .empty .empty)) (.node 9840000 135600 (.node 9728000 132583 .empty .empty) .empty)))
def a12 : Arrivals := (.node 10320000 127583 (.node 10076000 122942 (.node 9780000 118293 (.node 9128000 113487 .empty .empty) (.node 9968000 121114 .empty .empty)) (.node 10248000 126096 (.node 10148000 124252 .empty .empty) (.node 10252000 126227 .empty .empty))) (.node 10460000 130528 (.node 10380000 128847 (.node 10328000 127740 .empty .empty) (.node 10424000 129829 .empty .empty)) (.node 10724000 135600 (.node 10488000 131077 .empty .empty) .empty)))
def a13 : Arrivals := (.node 11172000 128254 (.node 10932000 123878 (.node 10620000 119100 (.node 10000000 113740 .empty .empty) (.node 10816000 121959 .empty .empty)) (.node 11060000 126116 (.node 11008000 125175 .empty .empty) .empty)) (.node 11304000 131051 (.node 11240000 129625 (.node 11180000 128405 .empty .empty) (.node 11284000 130573 .empty .empty)) (.node 11504000 135600 (.node 11492000 135295 .empty .empty) .empty)))
def a14 : Arrivals := (.node 11956000 128095 (.node 11668000 123260 (.node 11392000 119404 (.node 11000000 115015 .empty .empty) (.node 11568000 121814 .empty .empty)) (.node 11768000 124876 (.node 11676000 123377 .empty .empty) (.node 11880000 126759 .empty .empty))) (.node 12084000 130522 (.node 12016000 129210 (.node 11964000 128233 .empty .empty) (.node 12052000 129924 .empty .empty)) (.node 12264000 134338 (.node 12096000 130810 .empty .empty) (.node 12408000 135600 .empty .empty))))
def a15 : Arrivals := (.node 12808000 128880 (.node 12468000 123507 (.node 12268000 120768 (.node 12000000 117546 .empty .empty) (.node 12396000 122463 .empty .empty)) (.node 12648000 126148 (.node 12524000 124286 .empty .empty) (.node 12660000 126368 .empty .empty))) (.node 12920000 130931 (.node 12868000 129956 (.node 12812000 128901 .empty .empty) (.node 12896000 130503 .empty .empty)) (.node 13068000 133909 (.node 12940000 131351 .empty .empty) (.node 13148000 135600 .empty .empty))))
def a16 : Arrivals := (.node 13672000 129840 (.node 13500000 127029 (.node 13312000 124271 (.node 13200000 122749 (.node 13000000 120237 .empty .empty) .empty) (.node 13408000 125663 .empty .empty)) (.node 13644000 129336 (.node 13628000 129082 (.node 13592000 128467 .empty .empty) .empty) (.node 13664000 129710 .empty .empty))) (.node 13712000 130499 (.node 13696000 130234 (.node 13688000 130102 (.node 13684000 129987 .empty .empty) .empty) (.node 13704000 130366 .empty .empty)) (.node 13856000 133124 (.node 13752000 131178 .empty .empty) (.node 13984000 135600 .empty .empty))))
def a17 : Arrivals := (.node 14532000 130610 (.node 14272000 126559 (.node 14092000 124086 (.node 14000000 122926 .empty .empty) (.node 14144000 124781 .empty .empty)) (.node 14492000 129985 (.node 14416000 128784 .empty .empty) .empty)) (.node 14764000 134767 (.node 14628000 132278 (.node 14556000 130993 .empty .empty) (.node 14644000 132547 .empty .empty)) (.node 14812000 135600 (.node 14800000 135490 .empty .empty) .empty)))
def a18 : Arrivals := (.node 15312000 130115 (.node 15268000 129427 (.node 15172000 127990 (.node 15064000 126437 (.node 15000000 125615 .empty .empty) .empty) (.node 15240000 128982 .empty .empty)) (.node 15296000 129880 (.node 15288000 129676 .empty .empty) (.node 15308000 130011 .empty .empty))) (.node 15476000 132799 (.node 15340000 130489 (.node 15328000 130352 (.node 15320000 130233 .empty .empty) .empty) (.node 15356000 130820 .empty .empty)) (.node 15592000 134789 (.node 15544000 133863 .empty .empty) (.node 15636000 135600 .empty .empty))))
def a19 : Arrivals := (.node 16172000 130802 (.node 16088000 129575 (.node 16032000 128730 (.node 16000000 128305 .empty .empty) .empty) (.node 16160000 130587 (.node 16132000 130232 .empty .empty) .empty)) (.node 16404000 134552 (.node 16292000 132679 (.node 16252000 132072 .empty .empty) .empty) (.node 16464000 135600 (.node 16452000 135455 .empty .empty) .empty)))
def a20 : Arrivals := (.node 17188000 133856 (.node 17120000 132792 (.node 17092000 132339 (.node 17000000 130994 .empty .empty) .empty) (.node 17172000 133613 .empty .empty)) (.node 17292000 135583 (.node 17248000 134832 (.node 17224000 134458 .empty .empty) .empty) (.node 17296000 135600 .empty .empty)))
def a21 : Arrivals := (.node 18096000 135199 (.node 18048000 134384 (.node 18000000 133683 .empty .empty) (.node 18080000 134958 .empty .empty)) (.node 18304000 135600 (.node 18120000 135565 .empty .empty) .empty))
def a22 : Arrivals := (.node 19000000 135600 .empty .empty)
def a23 : Arrivals := (.node 20000000 135600 .empty .empty)
def a24 : Arrivals := (.node 21000000 135600 .empty .empty)
def allArrivals : List Arrivals := [a0,a1,a2,a3,a4,a5,a6,a7,a8,a9,a10,a11,a12,a13,a14,a15,a16,a17,a18,a19,a20,a21,a22,a23,a24]
def intermediate : List Arrivals := allArrivals.dropLast
theorem levels :
    allArrivals.length = 25 ∧ low step3 25 ≥ cutoff step3 ∧
    (List.range 25).all (fun j => (entries (allArrivals[j]?.getD .empty)).all (chargeReady step3 j)) = true := by
  decide +kernel
#print axioms levels

def r0x0 : List Row := [⟨1000000,0,22404⟩,⟨1680000,0,25575⟩,⟨1840000,0,26936⟩,⟨1920000,0,27720⟩,⟨2000000,0,28615⟩,⟨2080000,0,29647⟩,⟨2160000,0,30475⟩,⟨2240000,0,31326⟩,⟨2320000,0,32034⟩,⟨2360000,0,32476⟩,⟨2440000,0,33185⟩,⟨2520000,0,33792⟩,⟨2560000,0,34065⟩,⟨2600000,0,34335⟩,⟨2640000,0,34647⟩,⟨2680000,0,34927⟩,⟨2720000,0,35192⟩,⟨2760000,0,35518⟩,⟨2800000,0,35809⟩,⟨2840000,0,36118⟩,⟨2880000,0,36295⟩,⟨2920000,0,36620⟩,⟨2960000,0,36845⟩,⟨3000000,0,37178⟩,⟨3080000,0,37505⟩,⟨3120000,0,37776⟩,⟨3160000,0,38042⟩,⟨3240000,0,38436⟩,⟨3320000,0,38829⟩,⟨3400000,0,39221⟩,⟨3480000,0,39522⟩,⟨3520000,0,39749⟩,⟨3600000,0,40170⟩,⟨3680000,0,40560⟩,⟨3800000,0,41086⟩,⟨3920000,0,41693⟩,⟨4120000,0,42609⟩,⟨4400000,0,44236⟩,⟨5080000,0,48560⟩,⟨8520000,0,87278⟩]
theorem ok_r0x0 : part step3 0 (intermediate.drop 1) r0x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
theorem first : opening step3 r0x0 H = true := by decide +kernel
#print axioms first
def r1x0 : List Row := [⟨1200000,664000,50232⟩,⟨1200000,668000,50712⟩,⟨1280000,700000,54632⟩,⟨1320000,684000,53033⟩,⟨1320000,688000,53611⟩,⟨1440000,676000,52116⟩,⟨1440000,728000,58484⟩,⟨1520000,704000,56464⟩,⟨1560000,664000,51139⟩,⟨1560000,792000,64644⟩,⟨1600000,664000,51553⟩,⟨1600000,668000,52046⟩,⟨1600000,672000,52571⟩,⟨1600000,676000,53328⟩]
theorem ok_r1x0 : part step3 1 (intermediate.drop 2) r1x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r1x1 : List Row := [⟨1600000,680000,53868⟩,⟨1600000,684000,54487⟩,⟨1600000,692000,55279⟩,⟨1600000,704000,56868⟩,⟨1600000,740000,60055⟩,⟨1640000,696000,56237⟩,⟨1640000,708000,57511⟩,⟨1640000,748000,61089⟩,⟨1680000,664000,52338⟩,⟨1680000,668000,52965⟩,⟨1680000,712000,57937⟩,⟨1720000,664000,52772⟩,⟨1720000,672000,53869⟩,⟨1720000,676000,54359⟩]
theorem ok_r1x1 : part step3 1 (intermediate.drop 2) r1x1 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r1x2 : List Row := [⟨1720000,684000,55146⟩,⟨1720000,688000,55807⟩,⟨1720000,724000,59356⟩,⟨1720000,756000,61931⟩,⟨1720000,816000,67066⟩,⟨1760000,668000,53646⟩,⟨1760000,680000,55071⟩,⟨1760000,700000,57363⟩,⟨1760000,716000,58905⟩,⟨1760000,728000,59877⟩,⟨1760000,740000,60948⟩,⟨1760000,768000,63316⟩,⟨1760000,784000,64750⟩,⟨1800000,676000,54743⟩]
theorem ok_r1x2 : part step3 1 (intermediate.drop 2) r1x2 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r1x3 : List Row := [⟨1800000,684000,56052⟩,⟨1800000,692000,56784⟩,⟨1800000,696000,57187⟩,⟨1800000,708000,58239⟩,⟨1800000,840000,69585⟩,⟨1840000,680000,55817⟩,⟨1840000,688000,56598⟩,⟨1840000,704000,57991⟩,⟨1840000,712000,59057⟩,⟨1840000,720000,59601⟩,⟨1840000,732000,60570⟩,⟨1840000,740000,61273⟩,⟨1840000,748000,62126⟩,⟨1840000,756000,62761⟩]
theorem ok_r1x3 : part step3 1 (intermediate.drop 2) r1x3 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r1x4 : List Row := [⟨1840000,800000,66440⟩,⟨1840000,848000,70324⟩,⟨1880000,684000,56523⟩,⟨1880000,688000,56892⟩,⟨1880000,692000,57247⟩,⟨1880000,696000,57512⟩,⟨1880000,700000,57877⟩,⟨1880000,708000,58829⟩,⟨1880000,724000,60253⟩,⟨1880000,736000,61258⟩,⟨1880000,740000,61585⟩,⟨1880000,744000,61889⟩,⟨1880000,752000,62669⟩,⟨1880000,764000,63782⟩]
theorem ok_r1x4 : part step3 1 (intermediate.drop 2) r1x4 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r1x5 : List Row := [⟨1880000,772000,64504⟩,⟨1880000,800000,66645⟩,⟨1880000,828000,68857⟩,⟨1880000,888000,73345⟩,⟨1920000,704000,58702⟩,⟨1920000,712000,59348⟩,⟨1920000,716000,59730⟩,⟨1920000,720000,60235⟩,⟨1920000,728000,60837⟩,⟨1920000,736000,61444⟩,⟨1920000,748000,62593⟩,⟨1920000,756000,63326⟩,⟨1920000,760000,63677⟩,⟨1920000,784000,65611⟩]
theorem ok_r1x5 : part step3 1 (intermediate.drop 2) r1x5 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r1x6 : List Row := [⟨1960000,696000,58129⟩,⟨1960000,700000,58605⟩,⟨1960000,704000,59061⟩,⟨1960000,716000,59921⟩,⟨1960000,724000,60585⟩,⟨1960000,728000,61033⟩,⟨1960000,740000,62138⟩,⟨1960000,744000,62566⟩,⟨1960000,748000,62926⟩,⟨1960000,752000,63224⟩,⟨1960000,756000,63576⟩,⟨1960000,764000,64276⟩,⟨1960000,776000,65027⟩,⟨1960000,780000,65566⟩]
theorem ok_r1x6 : part step3 1 (intermediate.drop 2) r1x6 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r1x7 : List Row := [⟨1960000,792000,66502⟩,⟨1960000,812000,68152⟩,⟨2000000,708000,59526⟩,⟨2000000,720000,60562⟩,⟨2000000,732000,61592⟩,⟨2000000,736000,61996⟩,⟨2000000,756000,63857⟩,⟨2000000,760000,64254⟩,⟨2000000,764000,64511⟩,⟨2000000,768000,64761⟩,⟨2000000,772000,65006⟩,⟨2000000,776000,65344⟩,⟨2000000,788000,66410⟩,⟨2000000,804000,67774⟩]
theorem ok_r1x7 : part step3 1 (intermediate.drop 2) r1x7 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r1x8 : List Row := [⟨2000000,852000,71512⟩,⟨2040000,712000,60236⟩,⟨2040000,724000,61190⟩,⟨2040000,728000,61446⟩,⟨2040000,740000,62654⟩,⟨2040000,748000,63326⟩,⟨2040000,752000,63765⟩,⟨2040000,756000,64017⟩,⟨2040000,760000,64487⟩,⟨2040000,764000,64738⟩,⟨2040000,768000,64983⟩,⟨2040000,772000,65321⟩,⟨2040000,776000,65669⟩,⟨2040000,780000,65954⟩]
theorem ok_r1x8 : part step3 1 (intermediate.drop 2) r1x8 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r1x9 : List Row := [⟨2040000,784000,66346⟩,⟨2040000,792000,66974⟩,⟨2040000,796000,67293⟩,⟨2040000,800000,67588⟩,⟨2040000,816000,68840⟩,⟨2040000,820000,69299⟩,⟨2040000,908000,75324⟩,⟨2080000,716000,60768⟩,⟨2080000,732000,62143⟩,⟨2080000,736000,62567⟩,⟨2080000,744000,63301⟩,⟨2080000,748000,63652⟩,⟨2080000,764000,64777⟩,⟨2080000,776000,65927⟩]
theorem ok_r1x9 : part step3 1 (intermediate.drop 2) r1x9 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r1x10 : List Row := [⟨2080000,780000,66274⟩,⟨2080000,784000,66517⟩,⟨2080000,788000,66872⟩,⟨2080000,808000,68524⟩,⟨2080000,824000,69890⟩,⟨2080000,828000,70135⟩,⟨2080000,860000,72409⟩,⟨2120000,720000,61253⟩,⟨2120000,724000,61580⟩,⟨2120000,728000,62106⟩,⟨2120000,732000,62446⟩,⟨2120000,740000,63191⟩,⟨2120000,756000,64499⟩,⟨2120000,768000,65333⟩]
theorem ok_r1x10 : part step3 1 (intermediate.drop 2) r1x10 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r1x11 : List Row := [⟨2120000,772000,65872⟩,⟨2120000,776000,66226⟩,⟨2120000,780000,66470⟩,⟨2120000,784000,66844⟩,⟨2120000,788000,67100⟩,⟨2120000,792000,67420⟩,⟨2120000,796000,67782⟩,⟨2120000,800000,68120⟩,⟨2120000,808000,68664⟩,⟨2120000,844000,71556⟩,⟨2120000,936000,77417⟩,⟨2160000,724000,61887⟩,⟨2160000,736000,62940⟩,⟨2160000,744000,63816⟩]
theorem ok_r1x11 : part step3 1 (intermediate.drop 2) r1x11 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r1x12 : List Row := [⟨2160000,748000,64185⟩,⟨2160000,760000,64966⟩,⟨2160000,764000,65304⟩,⟨2160000,792000,67716⟩,⟨2160000,796000,68090⟩,⟨2160000,800000,68350⟩,⟨2160000,804000,68592⟩,⟨2160000,812000,69335⟩,⟨2160000,816000,69612⟩,⟨2160000,828000,70494⟩,⟨2160000,876000,73860⟩,⟨2200000,728000,62604⟩,⟨2200000,740000,63629⟩,⟨2200000,752000,64662⟩]
theorem ok_r1x12 : part step3 1 (intermediate.drop 2) r1x12 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r1x13 : List Row := [⟨2200000,784000,67247⟩,⟨2200000,788000,67542⟩,⟨2200000,792000,67927⟩,⟨2200000,800000,68555⟩,⟨2200000,804000,68793⟩,⟨2200000,808000,69252⟩,⟨2200000,812000,69581⟩,⟨2200000,820000,70140⟩,⟨2200000,824000,70428⟩,⟨2200000,828000,70710⟩,⟨2200000,832000,70973⟩,⟨2200000,848000,72111⟩,⟨2200000,860000,72977⟩,⟨2200000,880000,74289⟩]
theorem ok_r1x13 : part step3 1 (intermediate.drop 2) r1x13 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r1x14 : List Row := [⟨2200000,912000,76298⟩,⟨2200000,980000,80231⟩,⟨2240000,732000,63244⟩,⟨2240000,772000,66462⟩,⟨2240000,776000,66817⟩,⟨2240000,800000,68707⟩,⟨2240000,804000,69175⟩,⟨2240000,808000,69527⟩,⟨2240000,812000,69786⟩,⟨2240000,840000,71792⟩,⟨2280000,744000,64433⟩,⟨2280000,760000,65655⟩,⟨2280000,768000,66335⟩,⟨2280000,792000,68362⟩]
theorem ok_r1x14 : part step3 1 (intermediate.drop 2) r1x14 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r1x15 : List Row := [⟨2280000,796000,68604⟩,⟨2280000,800000,68910⟩,⟨2280000,816000,70246⟩,⟨2280000,820000,70497⟩,⟨2280000,824000,70793⟩,⟨2280000,828000,71206⟩,⟨2280000,848000,72409⟩,⟨2280000,864000,73595⟩,⟨2280000,900000,75832⟩,⟨2320000,752000,65234⟩,⟨2320000,764000,66261⟩,⟨2320000,784000,67891⟩,⟨2320000,820000,70751⟩,⟨2320000,824000,71143⟩]
theorem ok_r1x15 : part step3 1 (intermediate.drop 2) r1x15 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r1x16 : List Row := [⟨2320000,828000,71402⟩,⟨2320000,832000,71637⟩,⟨2320000,840000,72121⟩,⟨2320000,852000,72971⟩,⟨2320000,884000,75022⟩,⟨2320000,956000,79347⟩,⟨2360000,772000,67122⟩,⟨2360000,780000,67715⟩,⟨2360000,812000,70294⟩,⟨2360000,816000,70631⟩,⟨2360000,832000,71767⟩,⟨2360000,836000,72041⟩,⟨2360000,840000,72319⟩,⟨2360000,844000,72567⟩]
theorem ok_r1x16 : part step3 1 (intermediate.drop 2) r1x16 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r1x17 : List Row := [⟨2360000,848000,72906⟩,⟨2360000,856000,73359⟩,⟨2360000,868000,74202⟩,⟨2360000,876000,74673⟩,⟨2360000,880000,74927⟩,⟨2360000,896000,75866⟩,⟨2360000,916000,77153⟩,⟨2360000,928000,77847⟩,⟨2400000,836000,72164⟩,⟨2400000,840000,72529⟩,⟨2400000,844000,72863⟩,⟨2400000,848000,73093⟩,⟨2400000,860000,73823⟩,⟨2400000,864000,74083⟩]
theorem ok_r1x17 : part step3 1 (intermediate.drop 2) r1x17 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r1x18 : List Row := [⟨2400000,940000,78677⟩,⟨2440000,792000,69217⟩,⟨2440000,832000,72098⟩,⟨2440000,836000,72327⟩,⟨2440000,848000,73245⟩,⟨2440000,852000,73509⟩,⟨2440000,856000,73748⟩,⟨2440000,872000,74713⟩,⟨2440000,884000,75511⟩,⟨2440000,904000,76747⟩,⟨2480000,784000,68664⟩,⟨2480000,844000,73165⟩,⟨2480000,848000,73468⟩,⟨2480000,852000,73707⟩]
theorem ok_r1x18 : part step3 1 (intermediate.drop 2) r1x18 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r1x19 : List Row := [⟨2480000,856000,73941⟩,⟨2480000,860000,74168⟩,⟨2480000,864000,74388⟩,⟨2480000,868000,74677⟩,⟨2480000,876000,75162⟩,⟨2480000,880000,75461⟩,⟨2480000,892000,76176⟩,⟨2520000,840000,73036⟩,⟨2520000,860000,74350⟩,⟨2520000,864000,74581⟩,⟨2520000,868000,74813⟩,⟨2520000,872000,75057⟩,⟨2520000,884000,75776⟩,⟨2520000,888000,76043⟩]
theorem ok_r1x19 : part step3 1 (intermediate.drop 2) r1x19 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r1x20 : List Row := [⟨2520000,900000,76795⟩,⟨2520000,920000,77986⟩,⟨2520000,972000,80954⟩,⟨2560000,828000,72345⟩,⟨2560000,836000,72860⟩,⟨2560000,868000,75016⟩,⟨2560000,872000,75248⟩,⟨2560000,876000,75473⟩,⟨2560000,880000,75693⟩,⟨2560000,892000,76429⟩,⟨2560000,896000,76668⟩,⟨2560000,904000,77189⟩,⟨2560000,912000,77664⟩,⟨2560000,928000,78584⟩]
theorem ok_r1x20 : part step3 1 (intermediate.drop 2) r1x20 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r1x21 : List Row := [⟨2560000,944000,79456⟩,⟨2560000,952000,79922⟩,⟨2600000,856000,74330⟩,⟨2600000,880000,75870⟩,⟨2600000,884000,76113⟩,⟨2600000,888000,76333⟩,⟨2600000,892000,76592⟩,⟨2600000,900000,77091⟩,⟨2600000,924000,78518⟩,⟨2600000,928000,78735⟩,⟨2640000,820000,72156⟩,⟨2640000,876000,75709⟩,⟨2640000,880000,76032⟩,⟨2640000,884000,76290⟩]
theorem ok_r1x21 : part step3 1 (intermediate.drop 2) r1x21 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r1x22 : List Row := [⟨2640000,888000,76519⟩,⟨2640000,892000,76740⟩,⟨2640000,896000,76992⟩,⟨2640000,900000,77250⟩,⟨2640000,904000,77470⟩,⟨2640000,916000,78177⟩,⟨2640000,936000,79266⟩,⟨2640000,960000,80601⟩,⟨2640000,984000,81981⟩,⟨2680000,808000,71532⟩,⟨2680000,892000,76922⟩,⟨2680000,896000,77138⟩,⟨2680000,908000,77726⟩,⟨2680000,932000,79175⟩]
theorem ok_r1x22 : part step3 1 (intermediate.drop 2) r1x22 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r1x23 : List Row := [⟨2720000,884000,76521⟩,⟨2720000,888000,76790⟩,⟨2720000,896000,77239⟩,⟨2720000,900000,77423⟩,⟨2720000,904000,77673⟩,⟨2720000,908000,77921⟩,⟨2720000,912000,78192⟩,⟨2720000,916000,78389⟩,⟨2720000,920000,78583⟩,⟨2720000,924000,78799⟩,⟨2720000,940000,79721⟩,⟨2760000,876000,76162⟩,⟨2760000,904000,77861⟩,⟨2760000,908000,78094⟩]
theorem ok_r1x23 : part step3 1 (intermediate.drop 2) r1x23 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r1x24 : List Row := [⟨2760000,920000,78713⟩,⟨2760000,928000,79130⟩,⟨2760000,944000,80027⟩,⟨2760000,956000,80737⟩,⟨2760000,968000,81430⟩,⟨2800000,868000,75759⟩,⟨2800000,900000,77762⟩,⟨2800000,904000,78002⟩,⟨2800000,908000,78194⟩,⟨2800000,912000,78425⟩,⟨2800000,916000,78625⟩,⟨2800000,924000,79019⟩,⟨2800000,932000,79505⟩,⟨2800000,944000,80164⟩]
theorem ok_r1x24 : part step3 1 (intermediate.drop 2) r1x24 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r1x25 : List Row := [⟨2800000,948000,80415⟩,⟨2800000,952000,80658⟩,⟨2840000,864000,75619⟩,⟨2840000,896000,77566⟩,⟨2840000,920000,78941⟩,⟨2840000,924000,79182⟩,⟨2840000,932000,79613⟩,⟨2840000,936000,79798⟩,⟨2840000,940000,79995⟩,⟨2840000,956000,80957⟩,⟨2840000,980000,82256⟩,⟨2840000,988000,82696⟩,⟨2880000,920000,79021⟩,⟨2880000,924000,79275⟩]
theorem ok_r1x25 : part step3 1 (intermediate.drop 2) r1x25 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r1x26 : List Row := [⟨2880000,928000,79489⟩,⟨2880000,960000,81243⟩,⟨2880000,972000,81933⟩,⟨2920000,916000,78847⟩,⟨2920000,932000,79775⟩,⟨2920000,936000,80038⟩,⟨2920000,940000,80296⟩,⟨2920000,944000,80561⟩,⟨2920000,948000,80759⟩,⟨2960000,928000,79707⟩,⟨2960000,932000,79957⟩,⟨2960000,936000,80189⟩,⟨2960000,952000,81044⟩,⟨2960000,964000,81686⟩]
theorem ok_r1x26 : part step3 1 (intermediate.drop 2) r1x26 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r1x27 : List Row := [⟨2960000,976000,82338⟩,⟨2960000,992000,83250⟩,⟨3000000,924000,79476⟩,⟨3000000,940000,80479⟩,⟨3000000,944000,80670⟩,⟨3000000,952000,81119⟩,⟨3000000,956000,81339⟩,⟨3000000,964000,81813⟩,⟨3040000,912000,78981⟩,⟨3040000,920000,79385⟩,⟨3040000,948000,81048⟩,⟨3040000,956000,81437⟩,⟨3040000,960000,81628⟩,⟨3040000,972000,82337⟩]
theorem ok_r1x27 : part step3 1 (intermediate.drop 2) r1x27 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r1x28 : List Row := [⟨3040000,976000,82583⟩,⟨3040000,984000,82957⟩,⟨3080000,968000,82175⟩,⟨3080000,972000,82417⟩,⟨3120000,900000,78520⟩,⟨3120000,944000,80966⟩,⟨3120000,964000,82092⟩,⟨3120000,980000,83024⟩,⟨3120000,988000,83516⟩,⟨3160000,960000,81954⟩,⟨3160000,964000,82168⟩,⟨3160000,992000,83815⟩,⟨3200000,976000,82973⟩,⟨3200000,980000,83248⟩]
theorem ok_r1x28 : part step3 1 (intermediate.drop 2) r1x28 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r1x29 : List Row := [⟨3200000,984000,83501⟩,⟨3240000,968000,82619⟩,⟨3240000,972000,82902⟩,⟨3320000,952000,81881⟩]
theorem ok_r1x29 : part step3 1 (intermediate.drop 2) r1x29 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r2x0 : List Row := [⟨1840000,1328000,66589⟩,⟨1880000,1328000,66717⟩,⟨1920000,1392000,68900⟩,⟨1960000,1400000,69587⟩,⟨1960000,1420000,71102⟩,⟨2000000,1372000,67580⟩,⟨2000000,1460000,74974⟩,⟨2040000,1516000,79455⟩,⟨2080000,1384000,68595⟩,⟨2080000,1428000,72474⟩,⟨2080000,1472000,76235⟩,⟨2080000,1508000,79170⟩,⟨2120000,1588000,84332⟩,⟨2160000,1548000,81883⟩]
theorem ok_r2x0 : part step3 2 (intermediate.drop 3) r2x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r2x1 : List Row := [⟨2160000,1620000,86218⟩,⟨2200000,1408000,71305⟩,⟨2200000,1436000,74011⟩,⟨2240000,1480000,77669⟩,⟨2240000,1648000,88101⟩,⟨2280000,1336000,68058⟩,⟨2280000,1396000,70730⟩,⟨2280000,1412000,72172⟩,⟨2280000,1440000,74526⟩,⟨2280000,1444000,74768⟩,⟨2280000,1704000,91689⟩,⟨2320000,1368000,68497⟩,⟨2320000,1376000,69191⟩,⟨2320000,1404000,71580⟩]
theorem ok_r2x1 : part step3 2 (intermediate.drop 3) r2x1 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r2x2 : List Row := [⟨2320000,1520000,80563⟩,⟨2360000,1388000,70448⟩,⟨2360000,1416000,73101⟩,⟨2360000,1448000,75618⟩,⟨2360000,1472000,77644⟩,⟨2360000,1572000,84274⟩,⟨2400000,1380000,69924⟩,⟨2400000,1392000,70986⟩,⟨2400000,1428000,74272⟩,⟨2400000,1468000,77381⟩,⟨2400000,1488000,78847⟩,⟨2400000,1564000,83900⟩,⟨2440000,1396000,71804⟩,⟨2440000,1460000,77076⟩]
theorem ok_r2x2 : part step3 2 (intermediate.drop 3) r2x2 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r2x3 : List Row := [⟨2440000,1532000,81696⟩,⟨2440000,1592000,84701⟩,⟨2440000,1728000,93475⟩,⟨2480000,1384000,70692⟩,⟨2480000,1400000,72406⟩,⟨2480000,1408000,73201⟩,⟨2480000,1448000,76293⟩,⟨2480000,1500000,79959⟩,⟨2480000,1524000,81462⟩,⟨2480000,1548000,83156⟩,⟨2480000,1600000,85457⟩,⟨2480000,1628000,87313⟩,⟨2480000,1672000,90236⟩,⟨2520000,1352000,69363⟩]
theorem ok_r2x3 : part step3 2 (intermediate.drop 3) r2x3 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r2x4 : List Row := [⟨2520000,1388000,71489⟩,⟨2520000,1416000,74014⟩,⟨2520000,1432000,75112⟩,⟨2520000,1476000,78617⟩,⟨2520000,1536000,82475⟩,⟨2560000,1368000,69855⟩,⟨2560000,1376000,70631⟩,⟨2560000,1440000,76023⟩,⟨2560000,1444000,76280⟩,⟨2560000,1504000,80495⟩,⟨2560000,1736000,94446⟩,⟨2600000,1392000,72364⟩,⟨2600000,1404000,73569⟩,⟨2600000,1408000,73781⟩]
theorem ok_r2x4 : part step3 2 (intermediate.drop 3) r2x4 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r2x5 : List Row := [⟨2600000,1420000,74627⟩,⟨2600000,1428000,75295⟩,⟨2600000,1452000,77284⟩,⟨2600000,1464000,78214⟩,⟨2600000,1472000,78600⟩,⟨2600000,1488000,79627⟩,⟨2600000,1508000,80854⟩,⟨2600000,1556000,84103⟩,⟨2600000,1596000,85707⟩,⟨2600000,1616000,87058⟩,⟨2600000,1636000,88389⟩,⟨2600000,1808000,97181⟩,⟨2640000,1396000,73125⟩,⟨2640000,1412000,74208⟩]
theorem ok_r2x5 : part step3 2 (intermediate.drop 3) r2x5 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r2x6 : List Row := [⟨2640000,1456000,77828⟩,⟨2640000,1484000,79518⟩,⟨2640000,1488000,79776⟩,⟨2640000,1512000,81225⟩,⟨2640000,1516000,81600⟩,⟨2640000,1524000,82208⟩,⟨2640000,1528000,82431⟩,⟨2640000,1532000,82659⟩,⟨2640000,1584000,85210⟩,⟨2640000,1604000,86479⟩,⟨2640000,1608000,86744⟩,⟨2640000,1640000,88966⟩,⟨2680000,1380000,71715⟩,⟨2680000,1396000,73340⟩]
theorem ok_r2x6 : part step3 2 (intermediate.drop 3) r2x6 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r2x7 : List Row := [⟨2680000,1424000,75278⟩,⟨2680000,1432000,75975⟩,⟨2680000,1448000,77494⟩,⟨2680000,1476000,79260⟩,⟨2680000,1536000,83224⟩,⟨2680000,1548000,83899⟩,⟨2680000,1572000,84701⟩,⟨2680000,1576000,84954⟩,⟨2680000,1596000,86218⟩,⟨2680000,1620000,87835⟩,⟨2680000,1644000,89473⟩,⟨2680000,1680000,91768⟩,⟨2680000,1724000,94228⟩,⟨2720000,1388000,72828⟩]
theorem ok_r2x7 : part step3 2 (intermediate.drop 3) r2x7 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r2x8 : List Row := [⟨2720000,1416000,75002⟩,⟨2720000,1440000,76956⟩,⟨2720000,1492000,80418⟩,⟨2720000,1500000,80804⟩,⟨2720000,1568000,84701⟩,⟨2720000,1580000,85457⟩,⟨2720000,1592000,86218⟩,⟨2720000,1664000,91034⟩,⟨2720000,1692000,92629⟩,⟨2720000,1776000,96725⟩,⟨2760000,1404000,74314⟩,⟨2760000,1436000,76695⟩,⟨2760000,1440000,77201⟩,⟨2760000,1468000,79067⟩]
theorem ok_r2x8 : part step3 2 (intermediate.drop 3) r2x8 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r2x9 : List Row := [⟨2760000,1472000,79266⟩,⟨2760000,1504000,81340⟩,⟨2760000,1516000,82156⟩,⟨2760000,1544000,83877⟩,⟨2760000,1564000,84701⟩,⟨2760000,1572000,85210⟩,⟨2760000,1588000,86218⟩,⟨2760000,1600000,87058⟩,⟨2760000,1604000,87313⟩,⟨2760000,1616000,88101⟩,⟨2760000,1648000,90219⟩,⟨2760000,1828000,99268⟩,⟨2760000,1900000,102167⟩,⟨2800000,1400000,74120⟩]
theorem ok_r2x9 : part step3 2 (intermediate.drop 3) r2x9 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r2x10 : List Row := [⟨2800000,1404000,74508⟩,⟨2800000,1428000,76393⟩,⟨2800000,1456000,78487⟩,⟨2800000,1476000,79693⟩,⟨2800000,1484000,80205⟩,⟨2800000,1492000,80742⟩,⟨2800000,1508000,81728⟩,⟨2800000,1520000,82575⟩,⟨2800000,1524000,83000⟩,⟨2800000,1536000,83665⟩,⟨2800000,1548000,84332⟩,⟨2800000,1560000,84701⟩,⟨2800000,1564000,84954⟩,⟨2800000,1568000,85210⟩]
theorem ok_r2x10 : part step3 2 (intermediate.drop 3) r2x10 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r2x11 : List Row := [⟨2800000,1576000,85707⟩,⟨2800000,1584000,86218⟩,⟨2800000,1588000,86479⟩,⟨2800000,1608000,87835⟩,⟨2800000,1624000,88966⟩,⟨2800000,1668000,91593⟩,⟨2800000,1788000,97181⟩,⟨2840000,1376000,72497⟩,⟨2840000,1416000,75632⟩,⟨2840000,1424000,76141⟩,⟨2840000,1444000,77917⟩,⟨2840000,1460000,78851⟩,⟨2840000,1500000,81314⟩,⟨2840000,1512000,82131⟩]
theorem ok_r2x11 : part step3 2 (intermediate.drop 3) r2x11 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r2x12 : List Row := [⟨2840000,1528000,83314⟩,⟨2840000,1556000,84701⟩,⟨2840000,1560000,84954⟩,⟨2840000,1564000,85210⟩,⟨2840000,1568000,85457⟩,⟨2840000,1580000,86218⟩,⟨2840000,1592000,87058⟩,⟨2840000,1612000,88346⟩,⟨2840000,1628000,89365⟩,⟨2840000,1632000,89575⟩,⟨2840000,1708000,93960⟩,⟨2840000,1744000,95240⟩,⟨2880000,1408000,75149⟩,⟨2880000,1484000,80520⟩]
theorem ok_r2x12 : part step3 2 (intermediate.drop 3) r2x12 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r2x13 : List Row := [⟨2880000,1492000,81076⟩,⟨2880000,1500000,81490⟩,⟨2880000,1504000,81878⟩,⟨2880000,1516000,82741⟩,⟨2880000,1540000,84155⟩,⟨2880000,1552000,84701⟩,⟨2880000,1556000,84954⟩,⟨2880000,1564000,85457⟩,⟨2880000,1568000,85707⟩,⟨2880000,1576000,86218⟩,⟨2880000,1580000,86464⟩,⟨2880000,1584000,86607⟩,⟨2880000,1588000,86974⟩,⟨2880000,1600000,87796⟩]
theorem ok_r2x13 : part step3 2 (intermediate.drop 3) r2x13 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r2x14 : List Row := [⟨2880000,1616000,88797⟩,⟨2880000,1648000,90606⟩,⟨2880000,1676000,92318⟩,⟨2920000,1428000,77104⟩,⟨2920000,1448000,78425⟩,⟨2920000,1472000,79951⟩,⟨2920000,1476000,80144⟩,⟨2920000,1492000,81247⟩,⟨2920000,1508000,82287⟩,⟨2920000,1512000,82515⟩,⟨2920000,1520000,83112⟩,⟨2920000,1532000,83787⟩,⟨2920000,1536000,84123⟩,⟨2920000,1548000,84701⟩]
theorem ok_r2x14 : part step3 2 (intermediate.drop 3) r2x14 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r2x15 : List Row := [⟨2920000,1552000,84954⟩,⟨2920000,1556000,85210⟩,⟨2920000,1572000,86218⟩,⟨2920000,1592000,87313⟩,⟨2920000,1596000,87756⟩,⟨2920000,1604000,88254⟩,⟨2920000,1636000,90133⟩,⟨2920000,1656000,91407⟩,⟨2920000,1684000,92883⟩,⟨2920000,1700000,93804⟩,⟨2920000,1860000,101322⟩,⟨2960000,1432000,77643⟩,⟨2960000,1456000,79111⟩,⟨2960000,1464000,79598⟩]
theorem ok_r2x15 : part step3 2 (intermediate.drop 3) r2x15 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r2x16 : List Row := [⟨2960000,1488000,81046⟩,⟨2960000,1496000,81633⟩,⟨2960000,1500000,81849⟩,⟨2960000,1524000,83572⟩,⟨2960000,1544000,84670⟩,⟨2960000,1560000,85628⟩,⟨2960000,1568000,86117⟩,⟨2960000,1572000,86395⟩,⟨2960000,1576000,86539⟩,⟨2960000,1580000,86774⟩,⟨2960000,1584000,87014⟩,⟨2960000,1588000,87270⟩,⟨2960000,1592000,87564⟩,⟨2960000,1608000,88645⟩]
theorem ok_r2x16 : part step3 2 (intermediate.drop 3) r2x16 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r2x17 : List Row := [⟨2960000,1620000,89329⟩,⟨2960000,1640000,90541⟩,⟨2960000,1752000,96350⟩,⟨2960000,1760000,96725⟩,⟨2960000,1796000,98483⟩,⟨3000000,1416000,76522⟩,⟨3000000,1468000,79926⟩,⟨3000000,1472000,80263⟩,⟨3000000,1504000,82444⟩,⟨3000000,1508000,82676⟩,⟨3000000,1512000,82909⟩,⟨3000000,1516000,83219⟩,⟨3000000,1528000,83904⟩,⟨3000000,1540000,84636⟩]
theorem ok_r2x17 : part step3 2 (intermediate.drop 3) r2x17 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r2x18 : List Row := [⟨3000000,1548000,85128⟩,⟨3000000,1552000,85306⟩,⟨3000000,1556000,85595⟩,⟨3000000,1564000,86013⟩,⟨3000000,1568000,86263⟩,⟨3000000,1576000,86739⟩,⟨3000000,1580000,86974⟩,⟨3000000,1584000,87223⟩,⟨3000000,1588000,87480⟩,⟨3000000,1596000,88047⟩,⟨3000000,1616000,89273⟩,⟨3000000,1628000,89894⟩,⟨3000000,1644000,90932⟩,⟨3000000,1672000,92528⟩]
theorem ok_r2x18 : part step3 2 (intermediate.drop 3) r2x18 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r2x19 : List Row := [⟨3000000,1688000,93370⟩,⟨3000000,1716000,94799⟩,⟨3000000,1748000,96350⟩,⟨3040000,1436000,78161⟩,⟨3040000,1444000,78716⟩,⟨3040000,1480000,80812⟩,⟨3040000,1484000,81180⟩,⟨3040000,1500000,82221⟩,⟨3040000,1516000,83361⟩,⟨3040000,1532000,84248⟩,⟨3040000,1536000,84601⟩,⟨3040000,1540000,84780⟩,⟨3040000,1544000,84953⟩,⟨3040000,1560000,85908⟩]
theorem ok_r2x19 : part step3 2 (intermediate.drop 3) r2x19 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r2x20 : List Row := [⟨3040000,1564000,86172⟩,⟨3040000,1576000,86876⟩,⟨3040000,1580000,87135⟩,⟨3040000,1584000,87436⟩,⟨3040000,1588000,87693⟩,⟨3040000,1600000,88415⟩,⟨3040000,1604000,88702⟩,⟨3040000,1608000,88978⟩,⟨3040000,1620000,89547⟩,⟨3040000,1632000,90290⟩,⟨3040000,1644000,91110⟩,⟨3040000,1664000,92210⟩,⟨3040000,1692000,93760⟩,⟨3040000,1724000,95240⟩]
theorem ok_r2x20 : part step3 2 (intermediate.drop 3) r2x20 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r2x21 : List Row := [⟨3040000,1764000,97181⟩,⟨3040000,1844000,100367⟩,⟨3040000,1848000,101203⟩,⟨3040000,1932000,104286⟩,⟨3080000,1424000,77574⟩,⟨3080000,1460000,79837⟩,⟨3080000,1480000,80977⟩,⟨3080000,1492000,81960⟩,⟨3080000,1516000,83504⟩,⟨3080000,1520000,83686⟩,⟨3080000,1524000,84022⟩,⟨3080000,1540000,84919⟩,⟨3080000,1548000,85393⟩,⟨3080000,1552000,85603⟩]
theorem ok_r2x21 : part step3 2 (intermediate.drop 3) r2x21 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r2x22 : List Row := [⟨3080000,1556000,85873⟩,⟨3080000,1560000,86050⟩,⟨3080000,1564000,86328⟩,⟨3080000,1568000,86473⟩,⟨3080000,1572000,86708⟩,⟨3080000,1580000,87297⟩,⟨3080000,1584000,87653⟩,⟨3080000,1592000,88084⟩,⟨3080000,1596000,88336⟩,⟨3080000,1604000,88856⟩,⟨3080000,1608000,89123⟩,⟨3080000,1612000,89264⟩,⟨3080000,1616000,89451⟩,⟨3080000,1620000,89725⟩]
theorem ok_r2x22 : part step3 2 (intermediate.drop 3) r2x22 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r2x23 : List Row := [⟨3080000,1624000,90035⟩,⟨3080000,1632000,90477⟩,⟨3080000,1636000,90703⟩,⟨3080000,1640000,90929⟩,⟨3080000,1652000,91715⟩,⟨3080000,1704000,94465⟩,⟨3080000,1708000,94673⟩,⟨3080000,1728000,95609⟩,⟨3080000,1776000,97882⟩,⟨3080000,1808000,99268⟩,⟨3080000,1908000,103730⟩,⟨3120000,1472000,80738⟩,⟨3120000,1484000,81526⟩,⟨3120000,1504000,82976⟩]
theorem ok_r2x23 : part step3 2 (intermediate.drop 3) r2x23 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r2x24 : List Row := [⟨3120000,1508000,83149⟩,⟨3120000,1544000,85238⟩,⟨3120000,1548000,85527⟩,⟨3120000,1556000,86015⟩,⟨3120000,1568000,86671⟩,⟨3120000,1572000,86911⟩,⟨3120000,1576000,87168⟩,⟨3120000,1580000,87462⟩,⟨3120000,1584000,87806⟩,⟨3120000,1588000,88011⟩,⟨3120000,1592000,88262⟩,⟨3120000,1600000,88747⟩,⟨3120000,1628000,90258⟩,⟨3120000,1648000,91535⟩]
theorem ok_r2x24 : part step3 2 (intermediate.drop 3) r2x24 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r2x25 : List Row := [⟨3120000,1656000,92031⟩,⟨3120000,1672000,92949⟩,⟨3120000,1696000,94261⟩,⟨3120000,1784000,98298⟩,⟨3120000,1820000,100037⟩,⟨3120000,1824000,100223⟩,⟨3160000,1524000,84332⟩,⟨3160000,1528000,84530⟩,⟨3160000,1536000,85023⟩,⟨3160000,1552000,85908⟩,⟨3160000,1560000,86342⟩,⟨3160000,1564000,86634⟩,⟨3160000,1568000,86806⟩,⟨3160000,1572000,87118⟩]
theorem ok_r2x25 : part step3 2 (intermediate.drop 3) r2x25 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r2x26 : List Row := [⟨3160000,1576000,87375⟩,⟨3160000,1584000,87945⟩,⟨3160000,1588000,88150⟩,⟨3160000,1592000,88445⟩,⟨3160000,1596000,88633⟩,⟨3160000,1604000,89170⟩,⟨3160000,1608000,89380⟩,⟨3160000,1612000,89584⟩,⟨3160000,1616000,89791⟩,⟨3160000,1620000,90054⟩,⟨3160000,1632000,90831⟩,⟨3160000,1640000,91294⟩,⟨3160000,1652000,91887⟩,⟨3160000,1656000,92161⟩]
theorem ok_r2x26 : part step3 2 (intermediate.drop 3) r2x26 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r2x27 : List Row := [⟨3160000,1660000,92429⟩,⟨3160000,1676000,93269⟩,⟨3160000,1736000,96260⟩,⟨3200000,1464000,80502⟩,⟨3200000,1492000,82528⟩,⟨3200000,1520000,84139⟩,⟨3200000,1532000,84846⟩,⟨3200000,1540000,85346⟩,⟨3200000,1552000,86064⟩,⟨3200000,1564000,86769⟩,⟨3200000,1568000,86989⟩,⟨3200000,1572000,87328⟩,⟨3200000,1576000,87586⟩,⟨3200000,1580000,87801⟩]
theorem ok_r2x27 : part step3 2 (intermediate.drop 3) r2x27 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r2x28 : List Row := [⟨3200000,1588000,88310⟩,⟨3200000,1596000,88785⟩,⟨3200000,1600000,89061⟩,⟨3200000,1604000,89299⟩,⟨3200000,1612000,89754⟩,⟨3200000,1616000,89965⟩,⟨3200000,1624000,90407⟩,⟨3200000,1628000,90633⟩,⟨3200000,1632000,91006⟩,⟨3200000,1644000,91646⟩,⟨3200000,1664000,92776⟩,⟨3200000,1680000,93646⟩,⟨3200000,1684000,93889⟩,⟨3200000,1712000,95212⟩]
theorem ok_r2x28 : part step3 2 (intermediate.drop 3) r2x28 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r2x29 : List Row := [⟨3200000,1732000,96063⟩,⟨3200000,1740000,96512⟩,⟨3200000,1744000,96725⟩,⟨3200000,1768000,97888⟩,⟨3200000,1788000,98764⟩,⟨3200000,1880000,102954⟩,⟨3200000,1944000,105130⟩,⟨3240000,1448000,79594⟩,⟨3240000,1512000,83760⟩,⟨3240000,1536000,85284⟩,⟨3240000,1544000,85680⟩,⟨3240000,1548000,85942⟩,⟨3240000,1552000,86216⟩,⟨3240000,1556000,86362⟩]
theorem ok_r2x29 : part step3 2 (intermediate.drop 3) r2x29 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r2x30 : List Row := [⟨3240000,1560000,86598⟩,⟨3240000,1568000,87175⟩,⟨3240000,1580000,87938⟩,⟨3240000,1584000,88229⟩,⟨3240000,1588000,88472⟩,⟨3240000,1592000,88749⟩,⟨3240000,1596000,88940⟩,⟨3240000,1600000,89156⟩,⟨3240000,1608000,89618⟩,⟨3240000,1616000,90143⟩,⟨3240000,1620000,90370⟩,⟨3240000,1624000,90596⟩,⟨3240000,1632000,91076⟩,⟨3240000,1636000,91335⟩]
theorem ok_r2x30 : part step3 2 (intermediate.drop 3) r2x30 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r2x31 : List Row := [⟨3240000,1640000,91585⟩,⟨3240000,1644000,91724⟩,⟨3240000,1648000,91961⟩,⟨3240000,1716000,95504⟩,⟨3240000,1772000,98192⟩,⟨3240000,1796000,99245⟩,⟨3280000,1472000,81409⟩,⟨3280000,1484000,82256⟩,⟨3280000,1516000,84256⟩,⟨3280000,1556000,86558⟩,⟨3280000,1564000,87055⟩,⟨3280000,1568000,87335⟩,⟨3280000,1572000,87696⟩,⟨3280000,1576000,87887⟩]
theorem ok_r2x31 : part step3 2 (intermediate.drop 3) r2x31 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r2x32 : List Row := [⟨3280000,1584000,88374⟩,⟨3280000,1592000,88902⟩,⟨3280000,1596000,89096⟩,⟨3280000,1600000,89306⟩,⟨3280000,1604000,89510⟩,⟨3280000,1608000,89772⟩,⟨3280000,1612000,89980⟩,⟨3280000,1620000,90549⟩,⟨3280000,1624000,90783⟩,⟨3280000,1628000,91004⟩,⟨3280000,1648000,92091⟩,⟨3280000,1652000,92359⟩,⟨3280000,1656000,92552⟩,⟨3280000,1668000,93199⟩]
theorem ok_r2x32 : part step3 2 (intermediate.drop 3) r2x32 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r2x33 : List Row := [⟨3280000,1672000,93417⟩,⟨3280000,1676000,93709⟩,⟨3280000,1688000,94291⟩,⟨3280000,1692000,94428⟩,⟨3280000,1696000,94630⟩,⟨3280000,1700000,94812⟩,⟨3280000,1704000,95095⟩,⟨3280000,1720000,95723⟩,⟨3280000,1748000,97124⟩,⟨3280000,1760000,97679⟩,⟨3280000,1804000,99781⟩,⟨3280000,1856000,102156⟩,⟨3280000,1872000,102810⟩,⟨3280000,1912000,104286⟩]
theorem ok_r2x33 : part step3 2 (intermediate.drop 3) r2x33 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r2x34 : List Row := [⟨3280000,1920000,104703⟩,⟨3320000,1496000,83173⟩,⟨3320000,1528000,85077⟩,⟨3320000,1536000,85550⟩,⟨3320000,1540000,85793⟩,⟨3320000,1548000,86177⟩,⟨3320000,1556000,86691⟩,⟨3320000,1560000,86951⟩,⟨3320000,1580000,88233⟩,⟨3320000,1584000,88521⟩,⟨3320000,1588000,88797⟩,⟨3320000,1596000,89256⟩,⟨3320000,1600000,89472⟩,⟨3320000,1604000,89679⟩]
theorem ok_r2x34 : part step3 2 (intermediate.drop 3) r2x34 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r2x35 : List Row := [⟨3320000,1608000,89942⟩,⟨3320000,1612000,90110⟩,⟨3320000,1616000,90332⟩,⟨3320000,1620000,90719⟩,⟨3320000,1624000,90954⟩,⟨3320000,1628000,91184⟩,⟨3320000,1632000,91389⟩,⟨3320000,1636000,91637⟩,⟨3320000,1656000,92712⟩,⟨3320000,1660000,92942⟩,⟨3320000,1664000,93160⟩,⟨3320000,1720000,95926⟩,⟨3320000,1828000,101043⟩,⟨3320000,1952000,106098⟩]
theorem ok_r2x35 : part step3 2 (intermediate.drop 3) r2x35 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r2x36 : List Row := [⟨3360000,1520000,84730⟩,⟨3360000,1532000,85414⟩,⟨3360000,1540000,85947⟩,⟨3360000,1560000,87109⟩,⟨3360000,1564000,87469⟩,⟨3360000,1568000,87684⟩,⟨3360000,1572000,87972⟩,⟨3360000,1576000,88194⟩,⟨3360000,1604000,89851⟩,⟨3360000,1612000,90293⟩,⟨3360000,1616000,90519⟩,⟨3360000,1624000,91127⟩,⟨3360000,1628000,91349⟩,⟨3360000,1640000,91947⟩]
theorem ok_r2x36 : part step3 2 (intermediate.drop 3) r2x36 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r2x37 : List Row := [⟨3360000,1648000,92441⟩,⟨3360000,1668000,93537⟩,⟨3360000,1680000,94142⟩,⟨3360000,1708000,95430⟩,⟨3360000,1724000,96269⟩,⟨3360000,1736000,96818⟩,⟨3360000,1740000,96990⟩,⟨3360000,1752000,97524⟩,⟨3360000,1776000,98659⟩,⟨3400000,1480000,82405⟩,⟨3400000,1524000,85167⟩,⟨3400000,1592000,89227⟩,⟨3400000,1600000,89706⟩,⟨3400000,1604000,90026⟩]
theorem ok_r2x37 : part step3 2 (intermediate.drop 3) r2x37 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r2x38 : List Row := [⟨3400000,1608000,90253⟩,⟨3400000,1612000,90470⟩,⟨3400000,1616000,90704⟩,⟨3400000,1632000,91609⟩,⟨3400000,1636000,91846⟩,⟨3400000,1644000,92329⟩,⟨3400000,1652000,92763⟩,⟨3400000,1660000,93122⟩,⟨3400000,1668000,93695⟩,⟨3400000,1676000,94075⟩,⟨3400000,1684000,94352⟩,⟨3400000,1688000,94576⟩,⟨3400000,1692000,94772⟩,⟨3400000,1696000,95019⟩]
theorem ok_r2x38 : part step3 2 (intermediate.drop 3) r2x38 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r2x39 : List Row := [⟨3400000,1708000,95528⟩,⟨3400000,1712000,95664⟩,⟨3400000,1728000,96529⟩,⟨3400000,1732000,96719⟩,⟨3400000,1760000,98087⟩,⟨3400000,1772000,98561⟩,⟨3400000,1788000,99307⟩,⟨3400000,1792000,99519⟩,⟨3400000,1816000,100641⟩,⟨3400000,1836000,101607⟩,⟨3400000,1884000,103538⟩,⟨3400000,1968000,106687⟩,⟨3440000,1504000,84132⟩,⟨3440000,1544000,86435⟩]
theorem ok_r2x39 : part step3 2 (intermediate.drop 3) r2x39 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r2x40 : List Row := [⟨3440000,1552000,86921⟩,⟨3440000,1580000,88722⟩,⟨3440000,1584000,88977⟩,⟨3440000,1588000,89187⟩,⟨3440000,1592000,89391⟩,⟨3440000,1596000,89598⟩,⟨3440000,1612000,90639⟩,⟨3440000,1616000,90874⟩,⟨3440000,1620000,91106⟩,⟨3440000,1640000,92243⟩,⟨3440000,1648000,92634⟩,⟨3440000,1656000,93083⟩,⟨3440000,1660000,93304⟩,⟨3440000,1664000,93597⟩]
theorem ok_r2x40 : part step3 2 (intermediate.drop 3) r2x40 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r2x41 : List Row := [⟨3440000,1672000,94006⟩,⟨3440000,1680000,94313⟩,⟨3440000,1684000,94516⟩,⟨3440000,1700000,95351⟩,⟨3440000,1704000,95489⟩,⟨3440000,1716000,96079⟩,⟨3440000,1744000,97220⟩,⟨3440000,1748000,97568⟩,⟨3440000,1764000,98377⟩,⟨3440000,1780000,99102⟩,⟨3440000,1792000,99673⟩,⟨3440000,1808000,100352⟩,⟨3440000,1812000,100476⟩,⟨3440000,1820000,100992⟩]
theorem ok_r2x41 : part step3 2 (intermediate.drop 3) r2x41 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r2x42 : List Row := [⟨3440000,1832000,101450⟩,⟨3440000,1876000,103377⟩,⟨3480000,1608000,90448⟩,⟨3480000,1624000,91516⟩,⟨3480000,1632000,91916⟩,⟨3480000,1636000,92202⟩,⟨3480000,1640000,92395⟩,⟨3480000,1652000,92862⟩,⟨3480000,1688000,94889⟩,⟨3480000,1712000,95877⟩,⟨3480000,1720000,96327⟩,⟨3480000,1748000,97721⟩,⟨3480000,1752000,97855⟩,⟨3480000,1796000,99894⟩]
theorem ok_r2x42 : part step3 2 (intermediate.drop 3) r2x42 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r2x43 : List Row := [⟨3480000,1852000,102343⟩,⟨3480000,1892000,104111⟩,⟨3480000,1916000,105085⟩,⟨3480000,1972000,107296⟩,⟨3520000,1548000,86983⟩,⟨3520000,1568000,88269⟩,⟨3520000,1572000,88547⟩,⟨3520000,1600000,90169⟩,⟨3520000,1620000,91407⟩,⟨3520000,1644000,92680⟩,⟨3520000,1656000,93420⟩,⟨3520000,1660000,93630⟩,⟨3520000,1664000,93770⟩,⟨3520000,1668000,94004⟩]
theorem ok_r2x43 : part step3 2 (intermediate.drop 3) r2x43 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r2x44 : List Row := [⟨3520000,1676000,94377⟩,⟨3520000,1680000,94539⟩,⟨3520000,1692000,95168⟩,⟨3520000,1700000,95448⟩,⟨3520000,1708000,95810⟩,⟨3520000,1724000,96702⟩,⟨3520000,1732000,97007⟩,⟨3520000,1736000,97140⟩,⟨3520000,1744000,97600⟩,⟨3520000,1772000,98895⟩,⟨3520000,1804000,100400⟩,⟨3520000,1824000,101373⟩,⟨3520000,1840000,102049⟩,⟨3520000,1856000,102698⟩]
theorem ok_r2x44 : part step3 2 (intermediate.drop 3) r2x44 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r2x45 : List Row := [⟨3520000,1860000,102909⟩,⟨3520000,1940000,106108⟩,⟨3560000,1612000,91023⟩,⟨3560000,1616000,91228⟩,⟨3560000,1624000,91722⟩,⟨3560000,1648000,93000⟩,⟨3560000,1652000,93224⟩,⟨3560000,1668000,94092⟩,⟨3560000,1684000,94899⟩,⟨3560000,1692000,95268⟩,⟨3560000,1696000,95407⟩,⟨3560000,1704000,95770⟩,⟨3560000,1708000,95999⟩,⟨3560000,1712000,96155⟩]
theorem ok_r2x45 : part step3 2 (intermediate.drop 3) r2x45 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r2x46 : List Row := [⟨3560000,1720000,96534⟩,⟨3560000,1728000,96939⟩,⟨3560000,1740000,97490⟩,⟨3560000,1756000,98306⟩,⟨3560000,1760000,98448⟩,⟨3560000,1764000,98646⟩,⟨3560000,1768000,98776⟩,⟨3560000,1772000,99028⟩,⟨3560000,1776000,99230⟩,⟨3560000,1784000,99596⟩,⟨3560000,1800000,100279⟩,⟨3560000,1844000,102266⟩,⟨3560000,1864000,103135⟩,⟨3560000,1924000,105531⟩]
theorem ok_r2x46 : part step3 2 (intermediate.drop 3) r2x46 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r2x47 : List Row := [⟨3560000,1928000,105741⟩,⟨3600000,1556000,87826⟩,⟨3600000,1604000,90747⟩,⟨3600000,1628000,92118⟩,⟨3600000,1632000,92310⟩,⟨3600000,1636000,92509⟩,⟨3600000,1640000,92738⟩,⟨3600000,1644000,92958⟩,⟨3600000,1656000,93651⟩,⟨3600000,1672000,94373⟩,⟨3600000,1676000,94512⟩,⟨3600000,1680000,94859⟩,⟨3600000,1688000,95190⟩,⟨3600000,1692000,95325⟩]
theorem ok_r2x47 : part step3 2 (intermediate.drop 3) r2x47 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r2x48 : List Row := [⟨3600000,1700000,95729⟩,⟨3600000,1716000,96484⟩,⟨3600000,1736000,97449⟩,⟨3600000,1740000,97639⟩,⟨3600000,1748000,97976⟩,⟨3600000,1752000,98181⟩,⟨3600000,1780000,99556⟩,⟨3600000,1788000,99823⟩,⟨3600000,1792000,100032⟩,⟨3600000,1804000,100632⟩,⟨3600000,1808000,100879⟩,⟨3600000,1848000,102591⟩,⟨3600000,1900000,104674⟩,⟨3600000,1960000,107161⟩]
theorem ok_r2x48 : part step3 2 (intermediate.drop 3) r2x48 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r2x49 : List Row := [⟨3600000,1976000,107676⟩,⟨3640000,1600000,90682⟩,⟨3640000,1648000,93337⟩,⟨3640000,1668000,94298⟩,⟨3640000,1672000,94454⟩,⟨3640000,1688000,95223⟩,⟨3640000,1704000,96066⟩,⟨3640000,1712000,96427⟩,⟨3640000,1720000,96790⟩,⟨3640000,1724000,96926⟩,⟨3640000,1732000,97331⟩,⟨3640000,1744000,97935⟩,⟨3640000,1756000,98465⟩,⟨3640000,1776000,99373⟩]
theorem ok_r2x49 : part step3 2 (intermediate.drop 3) r2x49 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r2x50 : List Row := [⟨3640000,1796000,100325⟩,⟨3640000,1812000,101167⟩,⟨3640000,1828000,101808⟩,⟨3640000,1872000,103720⟩,⟨3640000,1944000,106481⟩,⟨3680000,1540000,87204⟩,⟨3680000,1580000,89490⟩,⟨3680000,1588000,90037⟩,⟨3680000,1592000,90264⟩,⟨3680000,1620000,91805⟩,⟨3680000,1624000,92122⟩,⟨3680000,1660000,94004⟩,⟨3680000,1676000,94813⟩,⟨3680000,1680000,95037⟩]
theorem ok_r2x50 : part step3 2 (intermediate.drop 3) r2x50 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r2x51 : List Row := [⟨3680000,1692000,95460⟩,⟨3680000,1696000,95685⟩,⟨3680000,1700000,95937⟩,⟨3680000,1708000,96385⟩,⟨3680000,1716000,96731⟩,⟨3680000,1728000,97174⟩,⟨3680000,1740000,97893⟩,⟨3680000,1744000,98046⟩,⟨3680000,1748000,98227⟩,⟨3680000,1760000,98774⟩,⟨3680000,1764000,98950⟩,⟨3680000,1768000,99205⟩,⟨3680000,1784000,99867⟩,⟨3680000,1792000,100284⟩]
theorem ok_r2x51 : part step3 2 (intermediate.drop 3) r2x51 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r2x52 : List Row := [⟨3680000,1812000,101259⟩,⟨3680000,1816000,101421⟩,⟨3680000,1832000,102060⟩,⟨3680000,1884000,104232⟩,⟨3680000,1980000,108197⟩,⟨3720000,1564000,88756⟩,⟨3720000,1616000,91761⟩,⟨3720000,1636000,92869⟩,⟨3720000,1652000,93794⟩,⟨3720000,1656000,93961⟩,⟨3720000,1696000,95871⟩,⟨3720000,1700000,96026⟩,⟨3720000,1720000,96975⟩,⟨3720000,1728000,97364⟩]
theorem ok_r2x52 : part step3 2 (intermediate.drop 3) r2x52 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r2x53 : List Row := [⟨3720000,1732000,97568⟩,⟨3720000,1736000,97764⟩,⟨3720000,1748000,98326⟩,⟨3720000,1752000,98525⟩,⟨3720000,1768000,99239⟩,⟨3720000,1772000,99474⟩,⟨3720000,1776000,99621⟩,⟨3720000,1780000,99747⟩,⟨3720000,1784000,99953⟩,⟨3720000,1788000,100160⟩,⟨3720000,1800000,100800⟩,⟨3720000,1804000,100927⟩,⟨3720000,1808000,101137⟩,⟨3720000,1820000,101728⟩]
theorem ok_r2x53 : part step3 2 (intermediate.drop 3) r2x53 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r2x54 : List Row := [⟨3720000,1824000,101866⟩,⟨3720000,1836000,102274⟩,⟨3720000,1844000,102753⟩,⟨3720000,1856000,103187⟩,⟨3720000,1864000,103437⟩,⟨3720000,1888000,104471⟩,⟨3720000,1904000,105104⟩,⟨3720000,1912000,105473⟩,⟨3720000,1948000,106841⟩,⟨3760000,1608000,91438⟩,⟨3760000,1648000,93708⟩,⟨3760000,1660000,94241⟩,⟨3760000,1680000,95185⟩,⟨3760000,1688000,95599⟩]
theorem ok_r2x54 : part step3 2 (intermediate.drop 3) r2x54 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r2x55 : List Row := [⟨3760000,1692000,95828⟩,⟨3760000,1696000,95983⟩,⟨3760000,1704000,96356⟩,⟨3760000,1708000,96563⟩,⟨3760000,1724000,97322⟩,⟨3760000,1732000,97647⟩,⟨3760000,1740000,98056⟩,⟨3760000,1752000,98614⟩,⟨3760000,1756000,98820⟩,⟨3760000,1796000,100735⟩,⟨3760000,1840000,102611⟩,⟨3760000,1848000,102957⟩,⟨3760000,1868000,103775⟩,⟨3760000,1872000,103917⟩]
theorem ok_r2x55 : part step3 2 (intermediate.drop 3) r2x55 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r2x56 : List Row := [⟨3760000,1896000,104895⟩,⟨3760000,1924000,105989⟩,⟨3760000,1936000,106404⟩,⟨3760000,1952000,107228⟩,⟨3760000,1956000,107364⟩,⟨3800000,1568000,89285⟩,⟨3800000,1596000,91004⟩,⟨3800000,1640000,93408⟩,⟨3800000,1668000,94769⟩,⟨3800000,1672000,94943⟩,⟨3800000,1700000,96297⟩,⟨3800000,1712000,96796⟩,⟨3800000,1716000,96932⟩,⟨3800000,1720000,97204⟩]
theorem ok_r2x56 : part step3 2 (intermediate.drop 3) r2x56 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r2x57 : List Row := [⟨3800000,1724000,97451⟩,⟨3800000,1736000,97961⟩,⟨3800000,1744000,98337⟩,⟨3800000,1760000,99122⟩,⟨3800000,1764000,99251⟩,⟨3800000,1776000,99869⟩,⟨3800000,1788000,100368⟩,⟨3800000,1792000,100692⟩,⟨3800000,1800000,101043⟩,⟨3800000,1812000,101524⟩,⟨3800000,1828000,102106⟩,⟨3800000,1876000,104150⟩,⟨3800000,1948000,107061⟩,⟨3800000,1972000,108126⟩]
theorem ok_r2x57 : part step3 2 (intermediate.drop 3) r2x57 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r2x58 : List Row := [⟨3840000,1632000,93006⟩,⟨3840000,1684000,95551⟩,⟨3840000,1704000,96518⟩,⟨3840000,1708000,96737⟩,⟨3840000,1728000,97766⟩,⟨3840000,1744000,98443⟩,⟨3840000,1748000,98644⟩,⟨3840000,1752000,98823⟩,⟨3840000,1756000,99079⟩,⟨3840000,1768000,99581⟩,⟨3840000,1772000,99740⟩,⟨3840000,1780000,100161⟩,⟨3840000,1784000,100326⟩,⟨3840000,1788000,100503⟩]
theorem ok_r2x58 : part step3 2 (intermediate.drop 3) r2x58 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r2x59 : List Row := [⟨3840000,1804000,101298⟩,⟨3840000,1808000,101481⟩,⟨3840000,1832000,102424⟩,⟨3840000,1852000,103232⟩,⟨3840000,1860000,103603⟩,⟨3840000,1864000,103732⟩,⟨3840000,1876000,104236⟩,⟨3840000,1880000,104389⟩,⟨3840000,1884000,104515⟩,⟨3840000,1888000,104650⟩,⟨3840000,1892000,104853⟩,⟨3840000,1900000,105256⟩,⟨3840000,1912000,105698⟩,⟨3840000,1932000,106509⟩]
theorem ok_r2x59 : part step3 2 (intermediate.drop 3) r2x59 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r2x60 : List Row := [⟨3840000,1936000,106658⟩,⟨3840000,1960000,107654⟩,⟨3840000,1984000,108655⟩,⟨3880000,1664000,94780⟩,⟨3880000,1672000,95140⟩,⟨3880000,1688000,95889⟩,⟨3880000,1696000,96273⟩,⟨3880000,1700000,96469⟩,⟨3880000,1716000,97231⟩,⟨3880000,1720000,97418⟩,⟨3880000,1732000,98044⟩,⟨3880000,1740000,98395⟩,⟨3880000,1760000,99344⟩,⟨3880000,1796000,101012⟩]
theorem ok_r2x60 : part step3 2 (intermediate.drop 3) r2x60 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r2x61 : List Row := [⟨3880000,1816000,101868⟩,⟨3880000,1820000,102021⟩,⟨3880000,1828000,102383⟩,⟨3880000,1832000,102526⟩,⟨3880000,1836000,102756⟩,⟨3880000,1844000,103061⟩,⟨3880000,1848000,103189⟩,⟨3880000,1856000,103561⟩,⟨3880000,1872000,104107⟩,⟨3880000,1908000,105639⟩,⟨3880000,1920000,106108⟩,⟨3880000,1924000,106232⟩,⟨3880000,1940000,106978⟩,⟨3880000,1960000,107676⟩]
theorem ok_r2x61 : part step3 2 (intermediate.drop 3) r2x61 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r2x62 : List Row := [⟨3880000,1964000,108011⟩,⟨3880000,1972000,108360⟩,⟨3880000,1988000,109011⟩,⟨3920000,1692000,96219⟩,⟨3920000,1712000,97114⟩,⟨3920000,1752000,99067⟩,⟨3920000,1764000,99580⟩,⟨3920000,1768000,99783⟩,⟨3920000,1780000,100355⟩,⟨3920000,1784000,100604⟩,⟨3920000,1812000,101756⟩,⟨3920000,1836000,102831⟩,⟨3920000,1852000,103519⟩,⟨3920000,1860000,103789⟩]
theorem ok_r2x62 : part step3 2 (intermediate.drop 3) r2x62 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r2x63 : List Row := [⟨3920000,1864000,103918⟩,⟨3920000,1884000,104770⟩,⟨3920000,1892000,105047⟩,⟨3920000,1904000,105555⟩,⟨3920000,1912000,105865⟩,⟨3920000,1928000,106495⟩,⟨3920000,1952000,107574⟩,⟨3920000,1984000,108948⟩,⟨3960000,1688000,96158⟩,⟨3960000,1728000,98012⟩,⟨3960000,1732000,98152⟩,⟨3960000,1736000,98356⟩,⟨3960000,1772000,100074⟩,⟨3960000,1776000,100237⟩]
theorem ok_r2x63 : part step3 2 (intermediate.drop 3) r2x63 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r2x64 : List Row := [⟨3960000,1808000,101711⟩,⟨3960000,1824000,102376⟩,⟨3960000,1840000,103017⟩,⟨3960000,1868000,104150⟩,⟨3960000,1872000,104302⟩,⟨3960000,1876000,104430⟩,⟨3960000,1884000,104835⟩,⟨3960000,1892000,105202⟩,⟨3960000,1896000,105348⟩,⟨3960000,1908000,105801⟩,⟨4000000,1644000,94090⟩,⟨4000000,1672000,95409⟩,⟨4000000,1676000,95639⟩,⟨4000000,1696000,96591⟩]
theorem ok_r2x64 : part step3 2 (intermediate.drop 3) r2x64 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r2x65 : List Row := [⟨4000000,1724000,97966⟩,⟨4000000,1744000,98889⟩,⟨4000000,1768000,99944⟩,⟨4000000,1788000,100925⟩,⟨4000000,1800000,101511⟩,⟨4000000,1812000,101932⟩,⟨4000000,1816000,102062⟩,⟨4000000,1820000,102292⟩,⟨4000000,1824000,102534⟩,⟨4000000,1828000,102666⟩,⟨4000000,1840000,103103⟩,⟨4000000,1844000,103230⟩,⟨4000000,1848000,103472⟩,⟨4000000,1856000,103742⟩]
theorem ok_r2x65 : part step3 2 (intermediate.drop 3) r2x65 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r2x66 : List Row := [⟨4000000,1872000,104387⟩,⟨4000000,1880000,104725⟩,⟨4000000,1888000,105019⟩,⟨4000000,1900000,105568⟩,⟨4000000,1904000,105697⟩,⟨4000000,1916000,106147⟩,⟨4000000,1920000,106384⟩,⟨4000000,1932000,106901⟩,⟨4000000,1944000,107367⟩,⟨4000000,1956000,107943⟩,⟨4000000,1968000,108487⟩,⟨4000000,1972000,108737⟩,⟨4000000,1992000,109842⟩,⟨4040000,1656000,94825⟩]
theorem ok_r2x66 : part step3 2 (intermediate.drop 3) r2x66 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r2x67 : List Row := [⟨4040000,1684000,96121⟩,⟨4040000,1700000,96747⟩,⟨4040000,1708000,97276⟩,⟨4040000,1716000,97629⟩,⟨4040000,1740000,98731⟩,⟨4040000,1748000,99207⟩,⟨4040000,1752000,99363⟩,⟨4040000,1760000,99693⟩,⟨4040000,1776000,100539⟩,⟨4040000,1780000,100670⟩,⟨4040000,1792000,101167⟩,⟨4040000,1832000,102928⟩,⟨4040000,1844000,103428⟩,⟨4040000,1852000,103699⟩]
theorem ok_r2x67 : part step3 2 (intermediate.drop 3) r2x67 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r2x68 : List Row := [⟨4040000,1856000,103829⟩,⟨4040000,1860000,103975⟩,⟨4040000,1864000,104104⟩,⟨4040000,1868000,104344⟩,⟨4040000,1876000,104682⟩,⟨4040000,1896000,105509⟩,⟨4040000,1904000,105782⟩,⟨4040000,1908000,105979⟩,⟨4040000,1912000,106105⟩,⟨4040000,1928000,106844⟩,⟨4040000,1932000,107033⟩,⟨4040000,1964000,108366⟩,⟨4040000,1980000,109252⟩,⟨4080000,1704000,97214⟩]
theorem ok_r2x68 : part step3 2 (intermediate.drop 3) r2x68 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r2x69 : List Row := [⟨4080000,1772000,100466⟩,⟨4080000,1784000,100964⟩,⟨4080000,1800000,101616⟩,⟨4080000,1836000,103142⟩,⟨4080000,1856000,103930⟩,⟨4080000,1864000,104211⟩,⟨4080000,1880000,104916⟩,⟨4080000,1884000,105112⟩,⟨4080000,1888000,105268⟩,⟨4080000,1892000,105402⟩,⟨4080000,1916000,106371⟩,⟨4080000,1920000,106507⟩,⟨4080000,1924000,106694⟩,⟨4080000,1940000,107450⟩]
theorem ok_r2x69 : part step3 2 (intermediate.drop 3) r2x69 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r2x70 : List Row := [⟨4080000,1948000,107804⟩,⟨4080000,1988000,110108⟩,⟨4120000,1796000,101569⟩,⟨4120000,1804000,101839⟩,⟨4120000,1812000,102242⟩,⟨4120000,1816000,102438⟩,⟨4120000,1820000,102572⟩,⟨4120000,1824000,102706⟩,⟨4120000,1828000,102881⟩,⟨4120000,1840000,103378⟩,⟨4120000,1860000,104167⟩,⟨4120000,1868000,104430⟩,⟨4120000,1872000,104703⟩,⟨4120000,1876000,104872⟩]
theorem ok_r2x70 : part step3 2 (intermediate.drop 3) r2x70 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r2x71 : List Row := [⟨4120000,1880000,105037⟩,⟨4120000,1892000,105475⟩,⟨4120000,1900000,105734⟩,⟨4120000,1912000,106303⟩,⟨4120000,1916000,106454⟩,⟨4120000,1936000,107329⟩,⟨4120000,1956000,108231⟩,⟨4120000,1976000,109259⟩,⟨4160000,1728000,98548⟩,⟨4160000,1732000,98747⟩,⟨4160000,1764000,100233⟩,⟨4160000,1772000,100578⟩,⟨4160000,1784000,101125⟩,⟨4160000,1808000,102153⟩]
theorem ok_r2x71 : part step3 2 (intermediate.drop 3) r2x71 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r2x72 : List Row := [⟨4160000,1840000,103465⟩,⟨4160000,1848000,103736⟩,⟨4160000,1852000,103972⟩,⟨4160000,1856000,104122⟩,⟨4160000,1860000,104252⟩,⟨4160000,1864000,104386⟩,⟨4160000,1868000,104590⟩,⟨4160000,1888000,105416⟩,⟨4160000,1896000,105690⟩,⟨4160000,1900000,105887⟩,⟨4160000,1904000,106015⟩,⟨4160000,1908000,106166⟩,⟨4160000,1912000,106381⟩,⟨4160000,1920000,106774⟩]
theorem ok_r2x72 : part step3 2 (intermediate.drop 3) r2x72 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r2x73 : List Row := [⟨4160000,1924000,106978⟩,⟨4160000,1928000,107103⟩,⟨4160000,1936000,107407⟩,⟨4160000,1944000,107815⟩,⟨4160000,1948000,107934⟩,⟨4160000,1960000,108609⟩,⟨4160000,1968000,108833⟩,⟨4160000,1972000,109194⟩,⟨4160000,1980000,109726⟩,⟨4200000,1720000,98248⟩,⟨4200000,1736000,99018⟩,⟨4200000,1756000,99889⟩,⟨4200000,1832000,103287⟩,⟨4200000,1844000,103691⟩]
theorem ok_r2x73 : part step3 2 (intermediate.drop 3) r2x73 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r2x74 : List Row := [⟨4200000,1864000,104545⟩,⟨4200000,1868000,104693⟩,⟨4200000,1872000,104823⟩,⟨4200000,1876000,105034⟩,⟨4200000,1880000,105175⟩,⟨4200000,1884000,105348⟩,⟨4200000,1896000,105769⟩,⟨4200000,1916000,106702⟩,⟨4200000,1928000,107156⟩,⟨4200000,1932000,107363⟩,⟨4200000,1940000,107718⟩,⟨4240000,1744000,99504⟩,⟨4240000,1788000,101469⟩,⟨4240000,1812000,102474⟩]
theorem ok_r2x74 : part step3 2 (intermediate.drop 3) r2x74 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r2x75 : List Row := [⟨4240000,1848000,103921⟩,⟨4240000,1856000,104202⟩,⟨4240000,1860000,104384⟩,⟨4240000,1872000,104973⟩,⟨4240000,1892000,105704⟩,⟨4240000,1900000,105965⟩,⟨4240000,1904000,106239⟩,⟨4240000,1908000,106368⟩,⟨4240000,1920000,106949⟩,⟨4240000,1952000,108361⟩,⟨4280000,1712000,98070⟩,⟨4280000,1844000,103875⟩,⟨4280000,1848000,104022⟩,⟨4280000,1880000,105333⟩]
theorem ok_r2x75 : part step3 2 (intermediate.drop 3) r2x75 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r2x76 : List Row := [⟨4280000,1888000,105595⟩,⟨4280000,1892000,105791⟩,⟨4280000,1896000,105920⟩,⟨4280000,1900000,106158⟩,⟨4280000,1904000,106307⟩,⟨4280000,1912000,106685⟩,⟨4280000,1916000,106889⟩,⟨4280000,1920000,107015⟩,⟨4280000,1924000,107194⟩,⟨4280000,1928000,107318⟩,⟨4280000,1936000,107732⟩,⟨4280000,1944000,108096⟩,⟨4280000,1964000,109133⟩,⟨4280000,1968000,109562⟩]
theorem ok_r2x76 : part step3 2 (intermediate.drop 3) r2x76 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r2x77 : List Row := [⟨4280000,1976000,110043⟩,⟨4320000,1776000,101139⟩,⟨4320000,1816000,102822⟩,⟨4320000,1820000,102954⟩,⟨4320000,1860000,104595⟩,⟨4320000,1876000,105274⟩,⟨4320000,1884000,105550⟩,⟨4320000,1888000,105745⟩,⟨4320000,1908000,106628⟩,⟨4320000,1912000,106817⟩,⟨4320000,1932000,107674⟩,⟨4320000,1940000,108031⟩,⟨4320000,1956000,108703⟩,⟨4360000,1696000,97480⟩]
theorem ok_r2x77 : part step3 2 (intermediate.drop 3) r2x77 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r2x78 : List Row := [⟨4360000,1824000,103274⟩,⟨4360000,1864000,104891⟩,⟨4360000,1884000,105627⟩,⟨4360000,1896000,106146⟩,⟨4360000,1916000,107014⟩,⟨4360000,1936000,107978⟩,⟨4360000,1948000,108520⟩,⟨4360000,1976000,110667⟩,⟨4400000,1760000,100535⟩,⟨4400000,1800000,102323⟩,⟨4400000,1832000,103641⟩,⟨4400000,1836000,103775⟩,⟨4400000,1868000,105119⟩,⟨4400000,1872000,105270⟩]
theorem ok_r2x78 : part step3 2 (intermediate.drop 3) r2x78 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r2x79 : List Row := [⟨4400000,1892000,106070⟩,⟨4400000,1900000,106357⟩,⟨4400000,1904000,106591⟩,⟨4400000,1908000,106808⟩,⟨4400000,1920000,107225⟩,⟨4400000,1928000,107666⟩,⟨4400000,1948000,108587⟩,⟨4400000,1956000,109125⟩,⟨4400000,1996000,111554⟩,⟨4440000,1796000,102274⟩,⟨4440000,1856000,104640⟩,⟨4440000,1876000,105449⟩,⟨4440000,1888000,106014⟩,⟨4440000,1896000,106282⟩]
theorem ok_r2x79 : part step3 2 (intermediate.drop 3) r2x79 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r2x80 : List Row := [⟨4440000,1924000,107596⟩,⟨4440000,1932000,107953⟩,⟨4440000,1940000,108406⟩,⟨4440000,1952000,109001⟩,⟨4440000,1956000,109434⟩,⟨4440000,1964000,109931⟩,⟨4480000,1740000,99858⟩,⟨4480000,1788000,101998⟩,⟨4480000,1836000,103958⟩,⟨4480000,1852000,104578⟩,⟨4480000,1880000,105729⟩,⟨4480000,1900000,106668⟩,⟨4520000,1808000,102965⟩,⟨4520000,1924000,107830⟩]
theorem ok_r2x80 : part step3 2 (intermediate.drop 3) r2x80 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r2x81 : List Row := [⟨4520000,1936000,108384⟩,⟨4560000,1776000,101571⟩,⟨4560000,1884000,106069⟩,⟨4560000,1912000,107207⟩,⟨4560000,1960000,110556⟩,⟨4560000,1984000,111554⟩,⟨4600000,1840000,104350⟩,⟨4600000,1916000,107571⟩,⟨4640000,1756000,100810⟩,⟨4640000,1908000,107344⟩,⟨4640000,1944000,109338⟩,⟨4680000,1948000,110077⟩,⟨4720000,1816000,103596⟩,⟨4720000,1896000,106930⟩]
theorem ok_r2x81 : part step3 2 (intermediate.drop 3) r2x81 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r2x82 : List Row := [⟨4720000,1928000,108420⟩,⟨4720000,1940000,109339⟩,⟨4760000,1852000,105137⟩,⟨4760000,1932000,109094⟩,⟨4960000,1860000,105899⟩]
theorem ok_r2x82 : part step3 2 (intermediate.drop 3) r2x82 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r3x0 : List Row := [⟨2760000,2212000,87336⟩,⟨2840000,2212000,87681⟩,⟨2880000,2340000,92922⟩,⟨2880000,2364000,94002⟩,⟨2920000,2312000,91840⟩,⟨2920000,2408000,96350⟩,⟨3000000,2264000,89001⟩,⟨3000000,2372000,95240⟩,⟨3000000,2464000,99194⟩,⟨3040000,2444000,98779⟩,⟨3080000,2212000,88777⟩,⟨3120000,2552000,103004⟩,⟨3120000,2584000,104286⟩,⟨3200000,2416000,97766⟩]
theorem ok_r3x0 : part step3 3 (intermediate.drop 4) r3x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r3x1 : List Row := [⟨3200000,2496000,100904⟩,⟨3200000,2632000,106586⟩,⟨3240000,2268000,90257⟩,⟨3240000,2328000,93764⟩,⟨3240000,2708000,108655⟩,⟨3320000,2280000,91461⟩,⟨3320000,2456000,100044⟩,⟨3320000,2668000,107676⟩,⟨3360000,2768000,111409⟩,⟨3360000,2848000,113670⟩,⟨3400000,2296000,92833⟩,⟨3400000,2312000,93455⟩,⟨3400000,2612000,106405⟩,⟨3440000,2380000,97128⟩]
theorem ok_r3x1 : part step3 3 (intermediate.drop 4) r3x1 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r3x2 : List Row := [⟨3440000,2436000,99215⟩,⟨3440000,2448000,99987⟩,⟨3440000,2524000,103004⟩,⟨3480000,2552000,104286⟩,⟨3480000,2564000,104941⟩,⟨3480000,2688000,109320⟩,⟨3480000,2896000,115920⟩,⟨3520000,2352000,95850⟩,⟨3520000,2464000,100904⟩,⟨3520000,2504000,102488⟩,⟨3520000,2608000,106577⟩,⟨3520000,2980000,118980⟩,⟨3560000,2820000,113428⟩,⟨3600000,2508000,103004⟩]
theorem ok_r3x2 : part step3 3 (intermediate.drop 4) r3x2 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r3x3 : List Row := [⟨3640000,2400000,98466⟩,⟨3640000,2708000,110267⟩,⟨3680000,2488000,102354⟩,⟨3680000,2664000,108655⟩,⟨3680000,2728000,110667⟩,⟨3720000,2496000,102839⟩,⟨3720000,2528000,104142⟩,⟨3720000,2580000,106029⟩,⟨3720000,2628000,107676⟩,⟨3720000,2764000,112088⟩,⟨3720000,2784000,112575⟩,⟨3720000,2852000,114823⟩,⟨3720000,2928000,117948⟩,⟨3760000,2424000,99802⟩]
theorem ok_r3x3 : part step3 3 (intermediate.drop 4) r3x3 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r3x4 : List Row := [⟨3760000,2484000,102323⟩,⟨3760000,2692000,110057⟩,⟨3760000,2732000,111409⟩,⟨3800000,2480000,102291⟩,⟨3800000,2524000,104112⟩,⟨3840000,2364000,96802⟩,⟨3840000,2476000,102191⟩,⟨3840000,2572000,106025⟩,⟨3840000,2656000,109320⟩,⟨3880000,2344000,95012⟩,⟨3880000,2348000,95213⟩,⟨3880000,2352000,96456⟩,⟨3880000,2536000,104781⟩,⟨3880000,2588000,106586⟩]
theorem ok_r3x4 : part step3 3 (intermediate.drop 4) r3x4 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r3x5 : List Row := [⟨3880000,2616000,107676⟩,⟨3880000,2648000,108655⟩,⟨3880000,2792000,113428⟩,⟨3880000,2812000,114124⟩,⟨3880000,2848000,115272⟩,⟨3880000,2876000,116312⟩,⟨3880000,2916000,117948⟩,⟨3920000,2468000,102124⟩,⟨3920000,2512000,103953⟩,⟨3920000,2612000,107663⟩,⟨3960000,2316000,94233⟩,⟨3960000,2368000,97723⟩,⟨3960000,2560000,105878⟩,⟨3960000,2640000,108655⟩]
theorem ok_r3x5 : part step3 3 (intermediate.drop 4) r3x5 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r3x6 : List Row := [⟨3960000,2704000,110667⟩,⟨4000000,2396000,99032⟩,⟨4000000,2452000,101778⟩,⟨4000000,2492000,103537⟩,⟨4000000,2544000,105341⟩,⟨4000000,2596000,107319⟩,⟨4000000,2624000,108619⟩,⟨4000000,2640000,109215⟩,⟨4000000,2656000,109708⟩,⟨4000000,2664000,110145⟩,⟨4000000,2688000,110667⟩,⟨4000000,2724000,112088⟩,⟨4000000,2744000,112511⟩,⟨4000000,2776000,113670⟩]
theorem ok_r3x6 : part step3 3 (intermediate.drop 4) r3x6 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r3x7 : List Row := [⟨4000000,2788000,114029⟩,⟨4000000,2796000,114241⟩,⟨4000000,2836000,115920⟩,⟨4000000,2888000,117652⟩,⟨4000000,2924000,118980⟩,⟨4040000,2332000,94892⟩,⟨4040000,2488000,103484⟩,⟨4040000,2620000,108586⟩,⟨4040000,2692000,111338⟩,⟨4040000,2720000,112088⟩,⟨4040000,2752000,112982⟩,⟨4040000,2804000,114617⟩,⟨4040000,2828000,115417⟩,⟨4040000,2980000,120573⟩]
theorem ok_r3x7 : part step3 3 (intermediate.drop 4) r3x7 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r3x8 : List Row := [⟨4080000,2532000,104946⟩,⟨4080000,2584000,106975⟩,⟨4080000,2708000,111554⟩,⟨4120000,2380000,98458⟩,⟨4120000,2436000,100528⟩,⟨4120000,2516000,104557⟩,⟨4120000,2572000,106580⟩,⟨4120000,2592000,107465⟩,⟨4120000,2612000,108455⟩,⟨4120000,2760000,113428⟩,⟨4120000,2768000,113670⟩,⟨4120000,2816000,115272⟩,⟨4120000,2856000,116806⟩,⟨4120000,2960000,120132⟩]
theorem ok_r3x8 : part step3 3 (intermediate.drop 4) r3x8 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r3x9 : List Row := [⟨4160000,2508000,104263⟩,⟨4200000,2556000,106021⟩,⟨4200000,2568000,106586⟩,⟨4200000,2600000,107903⟩,⟨4200000,2624000,109017⟩,⟨4200000,2644000,109796⟩,⟨4200000,2680000,111338⟩,⟨4200000,2728000,112511⟩,⟨4200000,2864000,117355⟩,⟨4200000,2892000,118389⟩,⟨4240000,2444000,101032⟩,⟨4240000,2532000,105531⟩,⟨4240000,2572000,106884⟩,⟨4240000,2576000,107122⟩]
theorem ok_r3x9 : part step3 3 (intermediate.drop 4) r3x9 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r3x10 : List Row := [⟨4240000,2668000,110667⟩,⟨4240000,2676000,111338⟩,⟨4240000,2696000,111554⟩,⟨4240000,2736000,112982⟩,⟨4240000,2772000,114241⟩,⟨4240000,2792000,114823⟩,⟨4240000,2804000,115272⟩,⟨4240000,2832000,116312⟩,⟨4240000,2916000,119149⟩,⟨4240000,2924000,119354⟩,⟨4240000,2992000,121522⟩,⟨4280000,2392000,99266⟩,⟨4280000,2416000,100080⟩,⟨4280000,2472000,102711⟩]
theorem ok_r3x10 : part step3 3 (intermediate.drop 4) r3x10 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r3x11 : List Row := [⟨4280000,2528000,105346⟩,⟨4280000,2540000,105774⟩,⟨4280000,2560000,106485⟩,⟨4280000,2604000,108447⟩,⟨4280000,2616000,108845⟩,⟨4280000,2628000,109235⟩,⟨4280000,2652000,110242⟩,⟨4280000,2700000,112088⟩,⟨4280000,2720000,112511⟩,⟨4280000,2744000,113428⟩,⟨4280000,2812000,115920⟩,⟨4320000,2524000,105017⟩,⟨4320000,2556000,106451⟩,⟨4320000,2588000,107802⟩]
theorem ok_r3x11 : part step3 3 (intermediate.drop 4) r3x11 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r3x12 : List Row := [⟨4320000,2648000,110208⟩,⟨4320000,2760000,114029⟩,⟨4320000,2780000,114617⟩,⟨4320000,2808000,115920⟩,⟨4320000,2836000,116806⟩,⟨4320000,2868000,117948⟩,⟨4320000,2896000,118980⟩,⟨4320000,2928000,119764⟩,⟨4360000,2456000,102196⟩,⟨4360000,2492000,104040⟩,⟨4360000,2520000,104914⟩,⟨4360000,2592000,108278⟩,⟨4360000,2636000,109856⟩,⟨4360000,2656000,110667⟩]
theorem ok_r3x12 : part step3 3 (intermediate.drop 4) r3x12 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r3x13 : List Row := [⟨4360000,2664000,111233⟩,⟨4360000,2712000,112511⟩,⟨4360000,2724000,112982⟩,⟨4360000,2736000,113428⟩,⟨4360000,2744000,113670⟩,⟨4360000,2776000,114617⟩,⟨4360000,2800000,115474⟩,⟨4360000,2840000,117010⟩,⟨4360000,2972000,121212⟩,⟨4400000,2544000,106072⟩,⟨4400000,2564000,107026⟩,⟨4400000,2572000,107312⟩,⟨4400000,2584000,107776⟩,⟨4400000,2608000,108873⟩]
theorem ok_r3x13 : part step3 3 (intermediate.drop 4) r3x13 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r3x14 : List Row := [⟨4400000,2680000,111554⟩,⟨4400000,2688000,112088⟩,⟨4400000,2708000,112511⟩,⟨4400000,2788000,115272⟩,⟨4400000,2816000,116312⟩,⟨4400000,2824000,116552⟩,⟨4400000,2844000,117355⟩,⟨4400000,2860000,117948⟩,⟨4400000,2872000,118389⟩,⟨4400000,2936000,120250⟩,⟨4440000,2432000,100999⟩,⟨4440000,2444000,101493⟩,⟨4440000,2476000,103127⟩,⟨4440000,2616000,109129⟩]
theorem ok_r3x14 : part step3 3 (intermediate.drop 4) r3x14 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r3x15 : List Row := [⟨4440000,2628000,109658⟩,⟨4440000,2684000,112088⟩,⟨4440000,2716000,112982⟩,⟨4440000,2748000,114029⟩,⟨4440000,2768000,114617⟩,⟨4440000,2784000,115272⟩,⟨4440000,2812000,116312⟩,⟨4440000,2848000,117652⟩,⟨4440000,2884000,118980⟩,⟨4440000,2944000,120573⟩,⟨4480000,2464000,102439⟩,⟨4480000,2548000,106248⟩,⟨4480000,2576000,107709⟩,⟨4480000,2580000,108011⟩]
theorem ok_r3x15 : part step3 3 (intermediate.drop 4) r3x15 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r3x16 : List Row := [⟨4480000,2596000,108497⟩,⟨4480000,2620000,109404⟩,⟨4480000,2636000,110104⟩,⟨4480000,2652000,110836⟩,⟨4480000,2704000,112575⟩,⟨4480000,2724000,113428⟩,⟨4480000,2764000,114617⟩,⟨4480000,2780000,115272⟩,⟨4480000,2792000,115920⟩,⟨4480000,2908000,119620⟩,⟨4520000,2552000,106723⟩,⟨4520000,2600000,108796⟩,⟨4520000,2628000,109843⟩,⟨4520000,2644000,110565⟩]
theorem ok_r3x16 : part step3 3 (intermediate.drop 4) r3x16 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r3x17 : List Row := [⟨4520000,2676000,111973⟩,⟨4520000,2696000,112511⟩,⟨4520000,2708000,112982⟩,⟨4520000,2720000,113428⟩,⟨4520000,2740000,114029⟩,⟨4520000,2748000,114241⟩,⟨4520000,2760000,114617⟩,⟨4520000,2776000,115272⟩,⟨4520000,2784000,115417⟩,⟨4520000,2788000,115920⟩,⟨4520000,2824000,117010⟩,⟨4520000,2836000,117355⟩,⟨4520000,2852000,117948⟩,⟨4520000,2888000,119149⟩]
theorem ok_r3x17 : part step3 3 (intermediate.drop 4) r3x17 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r3x18 : List Row := [⟨4520000,2936000,120573⟩,⟨4520000,2952000,120948⟩,⟨4520000,2988000,121982⟩,⟨4560000,2512000,104835⟩,⟨4560000,2532000,105825⟩,⟨4560000,2560000,107185⟩,⟨4560000,2604000,108957⟩,⟨4560000,2608000,109054⟩,⟨4560000,2616000,109366⟩,⟨4560000,2620000,109713⟩,⟨4560000,2636000,110238⟩,⟨4560000,2660000,111406⟩,⟨4560000,2724000,113670⟩,⟨4560000,2744000,114241⟩]
theorem ok_r3x18 : part step3 3 (intermediate.drop 4) r3x18 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r3x19 : List Row := [⟨4560000,2756000,114617⟩,⟨4560000,2772000,115272⟩,⟨4560000,2792000,116025⟩,⟨4560000,2808000,116552⟩,⟨4560000,2816000,116806⟩,⟨4560000,2856000,118389⟩,⟨4560000,2872000,118980⟩,⟨4560000,2896000,119460⟩,⟨4560000,2912000,119934⟩,⟨4560000,2924000,120250⟩,⟨4560000,2964000,121522⟩,⟨4560000,2984000,121982⟩,⟨4600000,2544000,106207⟩,⟨4600000,2548000,106420⟩]
theorem ok_r3x19 : part step3 3 (intermediate.drop 4) r3x19 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r3x20 : List Row := [⟨4600000,2568000,107546⟩,⟨4600000,2576000,108080⟩,⟨4600000,2588000,108420⟩,⟨4600000,2648000,111150⟩,⟨4600000,2664000,111554⟩,⟨4600000,2688000,112453⟩,⟨4600000,2700000,112982⟩,⟨4600000,2712000,113428⟩,⟨4600000,2720000,113670⟩,⟨4600000,2732000,114029⟩,⟨4600000,2752000,114617⟩,⟨4600000,2760000,114823⟩,⟨4600000,2768000,115272⟩,⟨4600000,2776000,115417⟩]
theorem ok_r3x20 : part step3 3 (intermediate.drop 4) r3x20 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r3x21 : List Row := [⟨4600000,2780000,115920⟩,⟨4600000,2796000,116312⟩,⟨4600000,2832000,117652⟩,⟨4600000,2868000,118980⟩,⟨4600000,2940000,120830⟩,⟨4600000,2948000,121212⟩,⟨4640000,2404000,100366⟩,⟨4640000,2480000,103384⟩,⟨4640000,2536000,105992⟩,⟨4640000,2592000,108717⟩,⟨4640000,2624000,109995⟩,⟨4640000,2640000,110730⟩,⟨4640000,2668000,111904⟩,⟨4640000,2840000,117948⟩]
theorem ok_r3x21 : part step3 3 (intermediate.drop 4) r3x21 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r3x22 : List Row := [⟨4640000,2876000,119149⟩,⟨4640000,2956000,121522⟩,⟨4640000,2972000,121810⟩,⟨4680000,2504000,104755⟩,⟨4680000,2564000,107460⟩,⟨4680000,2592000,108779⟩,⟨4680000,2608000,109290⟩,⟨4680000,2612000,109637⟩,⟨4680000,2628000,110223⟩,⟨4680000,2640000,110936⟩,⟨4680000,2684000,112543⟩,⟨4680000,2696000,112982⟩,⟨4680000,2708000,113414⟩,⟨4680000,2728000,114029⟩]
theorem ok_r3x22 : part step3 3 (intermediate.drop 4) r3x22 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r3x23 : List Row := [⟨4680000,2732000,114241⟩,⟨4680000,2748000,114617⟩,⟨4680000,2752000,114823⟩,⟨4680000,2764000,115272⟩,⟨4680000,2772000,115701⟩,⟨4680000,2800000,116552⟩,⟨4680000,2804000,116806⟩,⟨4680000,2820000,117355⟩,⟨4680000,2844000,118389⟩,⟨4680000,2860000,118980⟩,⟨4680000,2884000,119460⟩,⟨4680000,2892000,119764⟩,⟨4680000,2908000,120132⟩,⟨4680000,2920000,120573⟩]
theorem ok_r3x23 : part step3 3 (intermediate.drop 4) r3x23 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r3x24 : List Row := [⟨4680000,2980000,122347⟩,⟨4720000,2524000,105532⟩,⟨4720000,2572000,107877⟩,⟨4720000,2632000,110658⟩,⟨4720000,2652000,111389⟩,⟨4720000,2680000,112386⟩,⟨4720000,2724000,114029⟩,⟨4720000,2744000,114617⟩,⟨4720000,2760000,115272⟩,⟨4720000,2784000,116053⟩,⟨4720000,2816000,117355⟩,⟨4720000,2880000,119354⟩,⟨4720000,2932000,120948⟩,⟨4720000,2960000,121639⟩]
theorem ok_r3x24 : part step3 3 (intermediate.drop 4) r3x24 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r3x25 : List Row := [⟨4720000,2976000,122226⟩,⟨4720000,2992000,122749⟩,⟨4760000,2484000,104142⟩,⟨4760000,2492000,104305⟩,⟨4760000,2516000,105224⟩,⟨4760000,2552000,106903⟩,⟨4760000,2556000,107031⟩,⟨4760000,2584000,108610⟩,⟨4760000,2600000,109215⟩,⟨4760000,2604000,109435⟩,⟨4760000,2644000,111262⟩,⟨4760000,2660000,111832⟩,⟨4760000,2676000,112351⟩,⟨4760000,2680000,112575⟩]
theorem ok_r3x25 : part step3 3 (intermediate.drop 4) r3x25 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r3x26 : List Row := [⟨4760000,2688000,112947⟩,⟨4760000,2700000,113345⟩,⟨4760000,2708000,113670⟩,⟨4760000,2720000,114029⟩,⟨4760000,2740000,114617⟩,⟨4760000,2744000,114823⟩,⟨4760000,2756000,115272⟩,⟨4760000,2768000,115920⟩,⟨4760000,2792000,116552⟩,⟨4760000,2812000,117355⟩,⟨4760000,2820000,117652⟩,⟨4760000,2828000,117948⟩,⟨4760000,2840000,118389⟩,⟨4760000,2856000,118980⟩]
theorem ok_r3x26 : part step3 3 (intermediate.drop 4) r3x26 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r3x27 : List Row := [⟨4760000,2904000,120250⟩,⟨4760000,2944000,121522⟩,⟨4760000,2968000,121982⟩,⟨4760000,2988000,122749⟩,⟨4800000,2472000,103337⟩,⟨4800000,2568000,107703⟩,⟨4800000,2580000,108389⟩,⟨4800000,2616000,109916⟩,⟨4800000,2624000,110382⟩,⟨4800000,2636000,111039⟩,⟨4800000,2648000,111508⟩,⟨4800000,2672000,112316⟩,⟨4800000,2684000,112911⟩,⟨4800000,2696000,113264⟩]
theorem ok_r3x27 : part step3 3 (intermediate.drop 4) r3x27 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r3x28 : List Row := [⟨4800000,2716000,114029⟩,⟨4800000,2736000,114617⟩,⟨4800000,2740000,114823⟩,⟨4800000,2752000,115272⟩,⟨4800000,2764000,115879⟩,⟨4800000,2780000,116312⟩,⟨4800000,2800000,117010⟩,⟨4800000,2808000,117355⟩,⟨4800000,2836000,118389⟩,⟨4800000,2852000,118980⟩,⟨4800000,2872000,119354⟩,⟨4800000,2884000,119764⟩,⟨4800000,2900000,120250⟩,⟨4800000,2912000,120573⟩]
theorem ok_r3x28 : part step3 3 (intermediate.drop 4) r3x28 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r3x29 : List Row := [⟨4800000,2924000,120948⟩,⟨4800000,2932000,121212⟩,⟨4800000,2940000,121522⟩,⟨4800000,2964000,121982⟩,⟨4800000,2972000,122347⟩,⟨4800000,2984000,122749⟩,⟨4840000,2528000,105905⟩,⟨4840000,2576000,108251⟩,⟨4840000,2608000,109747⟩,⟨4840000,2624000,110520⟩,⟨4840000,2652000,111759⟩,⟨4840000,2660000,112052⟩,⟨4840000,2668000,112280⟩,⟨4840000,2672000,112438⟩]
theorem ok_r3x29 : part step3 3 (intermediate.drop 4) r3x29 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r3x30 : List Row := [⟨4840000,2704000,113670⟩,⟨4840000,2712000,114029⟩,⟨4840000,2716000,114241⟩,⟨4840000,2736000,114823⟩,⟨4840000,2748000,115272⟩,⟨4840000,2760000,115730⟩,⟨4840000,2768000,116025⟩,⟨4840000,2784000,116552⟩,⟨4840000,2788000,116806⟩,⟨4840000,2804000,117355⟩,⟨4840000,2812000,117652⟩,⟨4840000,2848000,118980⟩,⟨4840000,2860000,119149⟩,⟨4840000,2876000,119620⟩]
theorem ok_r3x30 : part step3 3 (intermediate.drop 4) r3x30 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r3x31 : List Row := [⟨4840000,2896000,120250⟩,⟨4840000,2908000,120573⟩,⟨4840000,2920000,120948⟩,⟨4840000,2952000,121810⟩,⟨4840000,2960000,121982⟩,⟨4840000,2968000,122347⟩,⟨4840000,2980000,122749⟩,⟨4840000,2988000,122884⟩,⟨4880000,2548000,106606⟩,⟨4880000,2572000,108085⟩,⟨4880000,2592000,109120⟩,⟨4880000,2604000,109617⟩,⟨4880000,2612000,110011⟩,⟨4880000,2616000,110106⟩]
theorem ok_r3x31 : part step3 3 (intermediate.drop 4) r3x31 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r3x32 : List Row := [⟨4880000,2620000,110341⟩,⟨4880000,2688000,113192⟩,⟨4880000,2708000,113965⟩,⟨4880000,2728000,114617⟩,⟨4880000,2744000,115272⟩,⟨4880000,2752000,115474⟩,⟨4880000,2772000,116312⟩,⟨4880000,2816000,117948⟩,⟨4880000,2828000,118389⟩,⟨4880000,2844000,118980⟩,⟨4880000,2864000,119354⟩,⟨4880000,2884000,119934⟩,⟨4880000,2892000,120250⟩,⟨4880000,2904000,120573⟩]
theorem ok_r3x32 : part step3 3 (intermediate.drop 4) r3x32 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r3x33 : List Row := [⟨4880000,2916000,120948⟩,⟨4880000,2924000,121212⟩,⟨4880000,2932000,121522⟩,⟨4880000,2944000,121639⟩,⟨4880000,2956000,121982⟩,⟨4880000,2964000,122347⟩,⟨4880000,2976000,122749⟩,⟨4880000,2992000,123157⟩,⟨4920000,2512000,105519⟩,⟨4920000,2560000,107435⟩,⟨4920000,2580000,108462⟩,⟨4920000,2608000,109808⟩,⟨4920000,2656000,112068⟩,⟨4920000,2676000,112840⟩]
theorem ok_r3x33 : part step3 3 (intermediate.drop 4) r3x33 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r3x34 : List Row := [⟨4920000,2688000,113241⟩,⟨4920000,2696000,113606⟩,⟨4920000,2724000,114617⟩,⟨4920000,2740000,115244⟩,⟨4920000,2756000,115819⟩,⟨4920000,2776000,116552⟩,⟨4920000,2796000,117355⟩,⟨4920000,2824000,118389⟩,⟨4920000,2840000,118980⟩,⟨4920000,2868000,119620⟩,⟨4920000,2888000,120250⟩,⟨4920000,2900000,120573⟩,⟨4920000,2912000,120948⟩,⟨4920000,2920000,121212⟩]
theorem ok_r3x34 : part step3 3 (intermediate.drop 4) r3x34 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r3x35 : List Row := [⟨4920000,2944000,121810⟩,⟨4920000,2952000,121982⟩,⟨4920000,2956000,122226⟩,⟨4920000,2972000,122749⟩,⟨4920000,2980000,122884⟩,⟨4960000,2500000,105050⟩,⟨4960000,2544000,106557⟩,⟨4960000,2564000,107647⟩,⟨4960000,2584000,108755⟩,⟨4960000,2600000,109374⟩,⟨4960000,2628000,110795⟩,⟨4960000,2640000,111486⟩,⟨4960000,2664000,112478⟩,⟨4960000,2668000,112631⟩]
theorem ok_r3x35 : part step3 3 (intermediate.drop 4) r3x35 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r3x36 : List Row := [⟨4960000,2672000,112803⟩,⟨4960000,2700000,113895⟩,⟨4960000,2704000,114080⟩,⟨4960000,2720000,114617⟩,⟨4960000,2724000,114818⟩,⟨4960000,2736000,115200⟩,⟨4960000,2748000,115561⟩,⟨4960000,2760000,116053⟩,⟨4960000,2772000,116552⟩,⟨4960000,2776000,116639⟩,⟨4960000,2780000,116806⟩,⟨4960000,2792000,117319⟩,⟨4960000,2800000,117487⟩,⟨4960000,2836000,118980⟩]
theorem ok_r3x36 : part step3 3 (intermediate.drop 4) r3x36 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r3x37 : List Row := [⟨4960000,2860000,119460⟩,⟨4960000,2876000,119934⟩,⟨4960000,2884000,120250⟩,⟨4960000,2896000,120573⟩,⟨4960000,2908000,120948⟩,⟨4960000,2916000,121212⟩,⟨4960000,2924000,121522⟩,⟨4960000,2936000,121639⟩,⟨4960000,2948000,121982⟩,⟨4960000,2968000,122749⟩,⟨4960000,2976000,122884⟩,⟨4960000,2984000,123157⟩,⟨4960000,2992000,123318⟩,⟨4960000,2996000,123544⟩]
theorem ok_r3x37 : part step3 3 (intermediate.drop 4) r3x37 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r3x38 : List Row := [⟨5000000,2524000,106019⟩,⟨5000000,2536000,106360⟩,⟨5000000,2592000,109198⟩,⟨5000000,2660000,112328⟩,⟨5000000,2680000,113121⟩,⟨5000000,2692000,113573⟩,⟨5000000,2716000,114620⟩,⟨5000000,2728000,115048⟩,⟨5000000,2752000,115795⟩,⟨5000000,2756000,116001⟩,⟨5000000,2764000,116297⟩,⟨5000000,2784000,117109⟩,⟨5000000,2804000,117753⟩,⟨5000000,2808000,117995⟩]
theorem ok_r3x38 : part step3 3 (intermediate.drop 4) r3x38 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r3x39 : List Row := [⟨5000000,2816000,118302⟩,⟨5000000,2828000,118980⟩,⟨5000000,2840000,119149⟩,⟨5000000,2856000,119764⟩,⟨5000000,2872000,120132⟩,⟨5000000,2884000,120573⟩,⟨5000000,2900000,120948⟩,⟨5000000,2904000,121029⟩,⟨5000000,2916000,121522⟩,⟨5000000,2932000,121810⟩,⟨5000000,2936000,121982⟩,⟨5000000,2944000,122347⟩,⟨5000000,2956000,122586⟩,⟨5000000,2960000,122749⟩]
theorem ok_r3x39 : part step3 3 (intermediate.drop 4) r3x39 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r3x40 : List Row := [⟨5000000,2968000,122952⟩,⟨5000000,2976000,123157⟩,⟨5000000,2984000,123366⟩,⟨5000000,2988000,123544⟩,⟨5040000,2548000,107061⟩,⟨5040000,2576000,108384⟩,⟨5040000,2588000,109077⟩,⟨5040000,2624000,110669⟩,⟨5040000,2628000,110843⟩,⟨5040000,2648000,111992⟩,⟨5040000,2676000,113083⟩,⟨5040000,2704000,114235⟩,⟨5040000,2708000,114458⟩,⟨5040000,2740000,115464⟩]
theorem ok_r3x40 : part step3 3 (intermediate.drop 4) r3x40 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r3x41 : List Row := [⟨5040000,2820000,118613⟩,⟨5040000,2844000,119460⟩,⟨5040000,2868000,120132⟩,⟨5040000,2880000,120573⟩,⟨5040000,2892000,120830⟩,⟨5040000,2904000,121212⟩,⟨5040000,2912000,121522⟩,⟨5040000,2928000,121810⟩,⟨5040000,2932000,121982⟩,⟨5040000,2940000,122347⟩,⟨5040000,2964000,122952⟩,⟨5040000,2972000,123157⟩,⟨5040000,2980000,123366⟩,⟨5040000,2992000,123758⟩]
theorem ok_r3x41 : part step3 3 (intermediate.drop 4) r3x41 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r3x42 : List Row := [⟨5080000,2512000,105728⟩,⟨5080000,2568000,107888⟩,⟨5080000,2592000,109258⟩,⟨5080000,2600000,109449⟩,⟨5080000,2620000,110509⟩,⟨5080000,2632000,111058⟩,⟨5080000,2656000,112405⟩,⟨5080000,2680000,113219⟩,⟨5080000,2684000,113501⟩,⟨5080000,2716000,114745⟩,⟨5080000,2744000,115699⟩,⟨5080000,2764000,116491⟩,⟨5080000,2908000,121522⟩,⟨5080000,2936000,122226⟩]
theorem ok_r3x42 : part step3 3 (intermediate.drop 4) r3x42 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r3x43 : List Row := [⟨5080000,2952000,122749⟩,⟨5080000,2968000,123157⟩,⟨5080000,2980000,123544⟩,⟨5120000,2544000,107053⟩,⟨5120000,2572000,108135⟩,⟨5120000,2596000,109406⟩,⟨5120000,2636000,111278⟩,⟨5120000,2644000,111824⟩,⟨5120000,2688000,113790⟩,⟨5120000,2700000,114204⟩,⟨5120000,2708000,114547⟩,⟨5120000,2720000,114981⟩,⟨5120000,2732000,115261⟩,⟨5120000,2748000,115938⟩]
theorem ok_r3x43 : part step3 3 (intermediate.drop 4) r3x43 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r3x44 : List Row := [⟨5120000,2756000,116221⟩,⟨5120000,2768000,116743⟩,⟨5120000,2776000,117036⟩,⟨5120000,2780000,117141⟩,⟨5120000,2784000,117290⟩,⟨5120000,2792000,117612⟩,⟨5120000,2796000,117696⟩,⟨5120000,2800000,117927⟩,⟨5120000,2812000,118389⟩,⟨5120000,2864000,120250⟩,⟨5120000,2876000,120573⟩,⟨5120000,2888000,120948⟩,⟨5120000,2896000,121212⟩,⟨5120000,2904000,121522⟩]
theorem ok_r3x44 : part step3 3 (intermediate.drop 4) r3x44 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r3x45 : List Row := [⟨5120000,2920000,121810⟩,⟨5120000,2928000,121982⟩,⟨5120000,2932000,122226⟩,⟨5120000,2936000,122347⟩,⟨5120000,2948000,122749⟩,⟨5120000,2956000,122884⟩,⟨5120000,2964000,123157⟩,⟨5120000,2972000,123318⟩,⟨5120000,2976000,123544⟩,⟨5120000,2984000,123758⟩,⟨5120000,2992000,123970⟩,⟨5160000,2536000,106847⟩,⟨5160000,2552000,107487⟩,⟨5160000,2556000,107625⟩]
theorem ok_r3x45 : part step3 3 (intermediate.drop 4) r3x45 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r3x46 : List Row := [⟨5160000,2568000,108009⟩,⟨5160000,2640000,111781⟩,⟨5160000,2664000,112829⟩,⟨5160000,2676000,113183⟩,⟨5160000,2688000,113915⟩,⟨5160000,2744000,115879⟩,⟨5160000,2788000,117425⟩,⟨5160000,2804000,118199⟩,⟨5160000,2816000,118855⟩,⟨5160000,2832000,119354⟩,⟨5160000,2852000,119934⟩,⟨5160000,2872000,120573⟩,⟨5160000,2884000,120948⟩,⟨5160000,2900000,121522⟩]
theorem ok_r3x46 : part step3 3 (intermediate.drop 4) r3x46 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r3x47 : List Row := [⟨5160000,2912000,121639⟩,⟨5160000,2916000,121810⟩,⟨5160000,2924000,121982⟩,⟨5160000,2928000,122226⟩,⟨5160000,2944000,122749⟩,⟨5160000,2960000,123157⟩,⟨5160000,2968000,123318⟩,⟨5160000,2972000,123544⟩,⟨5160000,2980000,123758⟩,⟨5160000,2988000,123970⟩,⟨5200000,2548000,107432⟩,⟨5200000,2604000,109833⟩,⟨5200000,2612000,110198⟩,⟨5200000,2616000,110280⟩]
theorem ok_r3x47 : part step3 3 (intermediate.drop 4) r3x47 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r3x48 : List Row := [⟨5200000,2656000,112621⟩,⟨5200000,2680000,113671⟩,⟨5200000,2692000,114114⟩,⟨5200000,2712000,114859⟩,⟨5200000,2736000,115633⟩,⟨5200000,2748000,116122⟩,⟨5200000,2768000,116943⟩,⟨5200000,2840000,119764⟩,⟨5200000,2856000,120250⟩,⟨5200000,2880000,120948⟩,⟨5200000,2888000,121212⟩,⟨5200000,2920000,121982⟩,⟨5200000,2924000,122226⟩,⟨5200000,2940000,122749⟩]
theorem ok_r3x48 : part step3 3 (intermediate.drop 4) r3x48 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r3x49 : List Row := [⟨5200000,2948000,122884⟩,⟨5200000,2956000,123157⟩,⟨5200000,2968000,123544⟩,⟨5200000,2984000,123970⟩,⟨5200000,2992000,124153⟩,⟨5240000,2600000,109558⟩,⟨5240000,2632000,111167⟩,⟨5240000,2636000,111363⟩,⟨5240000,2648000,112273⟩,⟨5240000,2752000,116370⟩,⟨5240000,2760000,116672⟩,⟨5240000,2764000,116768⟩,⟨5240000,2864000,120573⟩,⟨5240000,2892000,121522⟩]
theorem ok_r3x49 : part step3 3 (intermediate.drop 4) r3x49 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r3x50 : List Row := [⟨5240000,2904000,121639⟩,⟨5240000,2908000,121810⟩,⟨5240000,2916000,121982⟩,⟨5240000,2920000,122226⟩,⟨5240000,2936000,122749⟩,⟨5240000,2944000,122884⟩,⟨5240000,2952000,123157⟩,⟨5240000,2964000,123544⟩,⟨5240000,2972000,123758⟩,⟨5240000,2980000,123970⟩,⟨5240000,2988000,124153⟩,⟨5240000,2996000,124399⟩,⟨5280000,2608000,110047⟩,⟨5280000,2644000,111937⟩]
theorem ok_r3x50 : part step3 3 (intermediate.drop 4) r3x50 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r3x51 : List Row := [⟨5280000,2672000,113392⟩,⟨5280000,2696000,114433⟩,⟨5280000,2716000,115041⟩,⟨5280000,2724000,115325⟩,⟨5280000,2732000,115607⟩,⟨5280000,2736000,115813⟩,⟨5280000,2780000,117496⟩,⟨5280000,2788000,117819⟩,⟨5280000,2796000,118134⟩,⟨5280000,2800000,118405⟩,⟨5280000,2808000,118863⟩,⟨5280000,2812000,119103⟩,⟨5280000,2828000,119620⟩,⟨5280000,2840000,119934⟩]
theorem ok_r3x51 : part step3 3 (intermediate.drop 4) r3x51 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r3x52 : List Row := [⟨5280000,2848000,120250⟩,⟨5280000,2876000,120948⟩,⟨5280000,2912000,121982⟩,⟨5280000,2916000,122226⟩,⟨5280000,2932000,122749⟩,⟨5280000,2960000,123544⟩,⟨5280000,2968000,123758⟩,⟨5280000,2976000,123970⟩,⟨5280000,2984000,124153⟩,⟨5280000,2992000,124399⟩,⟨5320000,2584000,109082⟩,⟨5320000,2604000,109915⟩,⟨5320000,2620000,110678⟩,⟨5320000,2624000,110859⟩]
theorem ok_r3x52 : part step3 3 (intermediate.drop 4) r3x52 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r3x53 : List Row := [⟨5320000,2628000,111036⟩,⟨5320000,2700000,114643⟩,⟨5320000,2720000,115271⟩,⟨5320000,2740000,116056⟩,⟨5320000,2772000,117216⟩,⟨5320000,2780000,117524⟩,⟨5320000,2856000,120573⟩,⟨5320000,2868000,120948⟩,⟨5320000,2876000,121212⟩,⟨5320000,2884000,121522⟩,⟨5320000,2900000,121810⟩,⟨5320000,2908000,121982⟩,⟨5320000,2912000,122226⟩,⟨5320000,2928000,122749⟩]
theorem ok_r3x53 : part step3 3 (intermediate.drop 4) r3x53 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r3x54 : List Row := [⟨5320000,2936000,122884⟩,⟨5320000,2948000,123157⟩,⟨5320000,2952000,123318⟩,⟨5320000,2956000,123544⟩,⟨5320000,2964000,123758⟩,⟨5320000,2980000,124153⟩,⟨5320000,2988000,124399⟩,⟨5320000,2992000,124478⟩,⟨5360000,2668000,113283⟩,⟨5360000,2728000,115598⟩,⟨5360000,2744000,116304⟩,⟨5360000,2756000,116821⟩,⟨5360000,2776000,117478⟩,⟨5360000,2784000,117796⟩]
theorem ok_r3x54 : part step3 3 (intermediate.drop 4) r3x54 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r3x55 : List Row := [⟨5360000,2788000,118047⟩,⟨5360000,2816000,119374⟩,⟨5360000,2864000,120830⟩,⟨5360000,2904000,121982⟩,⟨5360000,2924000,122586⟩,⟨5360000,2944000,123157⟩,⟨5360000,2972000,123970⟩,⟨5400000,2616000,110431⟩,⟨5400000,2664000,113066⟩,⟨5400000,2676000,113779⟩,⟨5400000,2724000,115538⟩,⟨5400000,2748000,116555⟩,⟨5400000,2760000,117019⟩,⟨5400000,2796000,118638⟩]
theorem ok_r3x55 : part step3 3 (intermediate.drop 4) r3x55 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r3x56 : List Row := [⟨5400000,2820000,119736⟩,⟨5400000,2836000,120132⟩,⟨5400000,2848000,120573⟩,⟨5400000,2888000,121639⟩,⟨5400000,2908000,122347⟩,⟨5400000,2920000,122586⟩,⟨5400000,2924000,122749⟩,⟨5400000,2932000,122952⟩,⟨5400000,2940000,123157⟩,⟨5400000,2948000,123366⟩,⟨5400000,2952000,123544⟩,⟨5400000,2960000,123758⟩,⟨5400000,2968000,123970⟩,⟨5400000,2976000,124184⟩]
theorem ok_r3x56 : part step3 3 (intermediate.drop 4) r3x56 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r3x57 : List Row := [⟨5400000,2984000,124399⟩,⟨5400000,2992000,124652⟩,⟨5440000,2612000,110390⟩,⟨5440000,2684000,114314⟩,⟨5440000,2708000,115003⟩,⟨5440000,2732000,115984⟩,⟨5440000,2768000,117245⟩,⟨5440000,2788000,118296⟩,⟨5440000,2796000,118752⟩,⟨5440000,2856000,120830⟩,⟨5440000,2864000,121212⟩,⟨5440000,2892000,121810⟩,⟨5440000,2896000,121982⟩,⟨5440000,2904000,122347⟩]
theorem ok_r3x57 : part step3 3 (intermediate.drop 4) r3x57 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r3x58 : List Row := [⟨5440000,2916000,122586⟩,⟨5440000,2928000,122952⟩,⟨5440000,2936000,123157⟩,⟨5440000,2944000,123366⟩,⟨5440000,2948000,123544⟩,⟨5440000,2956000,123758⟩,⟨5440000,2964000,123970⟩,⟨5440000,2972000,124184⟩,⟨5440000,2980000,124399⟩,⟨5440000,2984000,124478⟩,⟨5440000,2988000,124652⟩,⟨5440000,2996000,124874⟩,⟨5480000,2596000,109730⟩,⟨5480000,2636000,111529⟩]
theorem ok_r3x58 : part step3 3 (intermediate.drop 4) r3x58 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r3x59 : List Row := [⟨5480000,2660000,112894⟩,⟨5480000,2680000,114086⟩,⟨5480000,2736000,116226⟩,⟨5480000,2752000,116843⟩,⟨5480000,2832000,120250⟩,⟨5480000,2872000,121522⟩,⟨5480000,2900000,122347⟩,⟨5480000,2924000,122952⟩,⟨5480000,2932000,123157⟩,⟨5480000,2940000,123366⟩,⟨5480000,2960000,123970⟩,⟨5480000,2968000,124184⟩,⟨5480000,2976000,124399⟩,⟨5480000,2992000,124874⟩]
theorem ok_r3x59 : part step3 3 (intermediate.drop 4) r3x59 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r3x60 : List Row := [⟨5480000,2996000,125069⟩,⟨5520000,2624000,110990⟩,⟨5520000,2632000,111355⟩,⟨5520000,2652000,112668⟩,⟨5520000,2700000,114889⟩,⟨5520000,2712000,115373⟩,⟨5520000,2740000,116473⟩,⟨5520000,2756000,117041⟩,⟨5520000,2772000,117676⟩,⟨5520000,2780000,118011⟩,⟨5520000,2784000,118276⟩,⟨5520000,2836000,120573⟩,⟨5520000,2884000,121810⟩,⟨5520000,2920000,122952⟩]
theorem ok_r3x60 : part step3 3 (intermediate.drop 4) r3x60 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r3x61 : List Row := [⟨5520000,2936000,123366⟩,⟨5520000,2940000,123544⟩,⟨5520000,2948000,123758⟩,⟨5520000,2964000,124184⟩,⟨5520000,2972000,124399⟩,⟨5520000,2980000,124652⟩,⟨5520000,2988000,124874⟩,⟨5560000,2628000,111200⟩,⟨5560000,2672000,113653⟩,⟨5560000,2692000,114736⟩,⟨5560000,2716000,115612⟩,⟨5560000,2792000,118937⟩,⟨5560000,2808000,119635⟩,⟨5560000,2844000,120794⟩]
theorem ok_r3x61 : part step3 3 (intermediate.drop 4) r3x61 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r3x62 : List Row := [⟨5560000,2852000,121029⟩,⟨5560000,2892000,122347⟩,⟨5560000,2908000,122749⟩,⟨5560000,2924000,123157⟩,⟨5560000,2932000,123366⟩,⟨5560000,2944000,123758⟩,⟨5560000,2956000,123970⟩,⟨5560000,2960000,124184⟩,⟨5560000,2968000,124399⟩,⟨5560000,2976000,124652⟩,⟨5560000,2984000,124874⟩,⟨5560000,2988000,125069⟩,⟨5600000,2724000,115948⟩,⟨5600000,2764000,117582⟩]
theorem ok_r3x62 : part step3 3 (intermediate.drop 4) r3x62 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r3x63 : List Row := [⟨5600000,2772000,117903⟩,⟨5600000,2816000,120132⟩,⟨5600000,2880000,121982⟩,⟨5600000,2900000,122586⟩,⟨5600000,2952000,123970⟩,⟨5600000,2956000,124184⟩,⟨5600000,2980000,124874⟩,⟨5600000,2984000,125069⟩,⟨5600000,2996000,125326⟩,⟨5640000,2744000,116882⟩,⟨5640000,2804000,119634⟩,⟨5640000,2912000,122952⟩,⟨5640000,2936000,123758⟩,⟨5640000,2944000,123970⟩]
theorem ok_r3x63 : part step3 3 (intermediate.drop 4) r3x63 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r3x64 : List Row := [⟨5640000,2968000,124652⟩,⟨5640000,2976000,124874⟩,⟨5640000,2980000,125069⟩,⟨5640000,2992000,125326⟩,⟨5680000,2724000,116134⟩,⟨5680000,2780000,118630⟩,⟨5680000,2868000,121810⟩,⟨5680000,2884000,122347⟩,⟨5680000,2920000,123318⟩,⟨5680000,2924000,123544⟩,⟨5680000,2932000,123758⟩,⟨5680000,2948000,124153⟩,⟨5680000,2960000,124478⟩,⟨5680000,2972000,124874⟩]
theorem ok_r3x64 : part step3 3 (intermediate.drop 4) r3x64 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r3x65 : List Row := [⟨5680000,2988000,125326⟩,⟨5680000,2992000,125519⟩,⟨5720000,2704000,115474⟩,⟨5720000,2720000,116072⟩,⟨5720000,2752000,117269⟩,⟨5720000,2768000,118104⟩,⟨5720000,2848000,121522⟩,⟨5720000,2860000,121639⟩,⟨5720000,2936000,123970⟩,⟨5720000,2968000,124874⟩,⟨5720000,2972000,125069⟩,⟨5760000,2732000,116644⟩,⟨5760000,2888000,122749⟩,⟨5760000,2940000,124153⟩]
theorem ok_r3x65 : part step3 3 (intermediate.drop 4) r3x65 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r3x66 : List Row := [⟨5760000,2948000,124399⟩,⟨5760000,2956000,124652⟩,⟨5760000,2984000,125519⟩,⟨5760000,2992000,125713⟩,⟨5800000,2792000,119528⟩,⟨5800000,2900000,123157⟩,⟨5800000,2960000,124874⟩,⟨5800000,2980000,125519⟩,⟨5800000,2988000,125713⟩,⟨5840000,2768000,118508⟩,⟨5840000,2776000,118840⟩,⟨5840000,2808000,120573⟩,⟨5840000,2828000,121212⟩,⟨5840000,2864000,122226⟩]
theorem ok_r3x66 : part step3 3 (intermediate.drop 4) r3x66 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r3x67 : List Row := [⟨5840000,2924000,123970⟩,⟨5840000,2940000,124399⟩,⟨5880000,2736000,116919⟩,⟨5880000,2756000,117983⟩,⟨5880000,2904000,123544⟩,⟨5880000,2952000,124874⟩,⟨5880000,2968000,125326⟩,⟨5880000,2972000,125519⟩,⟨5920000,2644000,112525⟩,⟨5960000,2744000,117602⟩,⟨6000000,2708000,116068⟩,⟨6000000,2780000,119776⟩,⟨6000000,2788000,120459⟩,⟨6000000,2880000,123157⟩]
theorem ok_r3x67 : part step3 3 (intermediate.drop 4) r3x67 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r3x68 : List Row := [⟨6000000,2916000,124184⟩,⟨6000000,2932000,124652⟩,⟨6000000,2940000,125069⟩,⟨6000000,2956000,125519⟩,⟨6040000,2836000,121982⟩,⟨6040000,2860000,122749⟩,⟨6040000,2868000,122952⟩,⟨6080000,2892000,123758⟩,⟨6160000,2820000,121810⟩,⟨6160000,2924000,124874⟩,⟨6400000,2884000,124399⟩]
theorem ok_r3x68 : part step3 3 (intermediate.drop 4) r3x68 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r4x0 : List Row := [⟨3560000,3024000,92412⟩,⟨3600000,3056000,96196⟩,⟨3600000,3088000,97389⟩,⟨3680000,3140000,99154⟩,⟨3680000,3160000,99732⟩,⟨3720000,3188000,100566⟩,⟨3720000,3204000,101423⟩,⟨3760000,3220000,102204⟩,⟨3800000,3200000,101204⟩,⟨3800000,3216000,102038⟩,⟨3880000,3264000,104477⟩,⟨3880000,3364000,108268⟩,⟨3920000,3184000,100381⟩,⟨3920000,3260000,104320⟩]
theorem ok_r4x0 : part step3 4 (intermediate.drop 5) r4x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r4x1 : List Row := [⟨4000000,3460000,110822⟩,⟨4040000,3236000,103145⟩,⟨4040000,3248000,103626⟩,⟨4040000,3252000,104091⟩,⟨4040000,3356000,108268⟩,⟨4040000,3528000,113091⟩,⟨4080000,3240000,103456⟩,⟨4080000,3280000,105296⟩,⟨4120000,3276000,105214⟩,⟨4160000,3512000,113091⟩,⟨4200000,3272000,104990⟩,⟨4200000,3588000,116025⟩,⟨4200000,3672000,117885⟩,⟨4240000,3268000,104754⟩]
theorem ok_r4x1 : part step3 4 (intermediate.drop 5) r4x1 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r4x2 : List Row := [⟨4280000,3744000,119803⟩,⟨4320000,3716000,119257⟩,⟨4360000,3332000,108499⟩,⟨4360000,3784000,121234⟩,⟨4400000,3228000,102843⟩,⟨4400000,3320000,108130⟩,⟨4400000,3420000,110822⟩,⟨4440000,3828000,123286⟩,⟨4480000,3316000,107851⟩,⟨4480000,3948000,124781⟩,⟨4480000,3952000,125615⟩,⟨4520000,3496000,113641⟩,⟨4560000,3308000,107336⟩,⟨4560000,3876000,124271⟩]
theorem ok_r4x2 : part step3 4 (intermediate.drop 5) r4x2 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r4x3 : List Row := [⟨4600000,3404000,110822⟩,⟨4600000,3488000,113607⟩,⟨4640000,3300000,106833⟩,⟨4680000,3296000,106596⟩,⟨4680000,3468000,113091⟩,⟨4680000,3544000,116025⟩,⟨4680000,3764000,121717⟩,⟨4680000,3860000,124252⟩,⟨4720000,3392000,110822⟩,⟨4720000,3620000,117885⟩,⟨4760000,3288000,106110⟩,⟨4760000,3388000,110822⟩,⟨4760000,3456000,112884⟩,⟨4760000,3616000,117885⟩]
theorem ok_r4x3 : part step3 4 (intermediate.drop 5) r4x3 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r4x4 : List Row := [⟨4760000,3700000,119803⟩,⟨4800000,3788000,122749⟩,⟨4840000,3280000,105635⟩,⟨4840000,3380000,110822⟩,⟨4840000,3668000,119257⟩,⟨4840000,3692000,119803⟩,⟨4840000,3736000,121234⟩,⟨4880000,3376000,110822⟩,⟨4880000,3444000,112674⟩,⟨4880000,3524000,115825⟩,⟨4880000,3744000,121717⟩,⟨4880000,3896000,125615⟩,⟨4920000,3372000,110822⟩,⟨4920000,3440000,112643⟩]
theorem ok_r4x4 : part step3 4 (intermediate.drop 5) r4x4 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r4x5 : List Row := [⟨4960000,3368000,110822⟩,⟨4960000,3520000,115804⟩,⟨4960000,3964000,127029⟩,⟨4960000,3980000,127990⟩,⟨5000000,3364000,110797⟩,⟨5000000,3528000,116156⟩,⟨5000000,3716000,121234⟩,⟨5000000,3924000,126852⟩,⟨5040000,3356000,110340⟩,⟨5040000,3424000,112375⟩,⟨5040000,3508000,115295⟩,⟨5040000,3584000,117885⟩,⟨5040000,3644000,119257⟩,⟨5040000,3824000,124650⟩]
theorem ok_r4x5 : part step3 4 (intermediate.drop 5) r4x5 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r4x6 : List Row := [⟨5040000,3928000,127719⟩,⟨5080000,3708000,121234⟩,⟨5080000,3756000,123286⟩,⟨5120000,3576000,117885⟩,⟨5120000,3868000,125713⟩,⟨5120000,3912000,126852⟩,⟨5160000,3344000,109486⟩,⟨5160000,3492000,114974⟩,⟨5160000,3988000,129210⟩,⟨5200000,3696000,121234⟩,⟨5200000,3796000,123700⟩,⟨5200000,3844000,125364⟩,⟨5200000,3960000,128784⟩,⟨5240000,3336000,109193⟩]
theorem ok_r4x6 : part step3 4 (intermediate.drop 5) r4x6 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r4x7 : List Row := [⟨5240000,3404000,112155⟩,⟨5240000,3452000,113641⟩,⟨5240000,3484000,114766⟩,⟨5240000,3740000,123286⟩,⟨5240000,3892000,126699⟩,⟨5280000,3620000,119257⟩,⟨5280000,3688000,121234⟩,⟨5280000,3736000,123286⟩,⟨5280000,3800000,124252⟩,⟨5280000,3836000,125364⟩,⟨5280000,3904000,127719⟩,⟨5320000,3396000,112091⟩,⟨5320000,3556000,117885⟩,⟨5320000,3684000,121234⟩]
theorem ok_r4x7 : part step3 4 (intermediate.drop 5) r4x7 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r4x8 : List Row := [⟨5320000,3696000,121717⟩,⟨5320000,3732000,123286⟩,⟨5320000,3932000,127914⟩,⟨5320000,3936000,128233⟩,⟨5360000,3876000,126015⟩,⟨5400000,3780000,123700⟩,⟨5400000,3792000,124650⟩,⟨5440000,3472000,114821⟩,⟨5440000,3504000,116156⟩,⟨5440000,3676000,121234⟩,⟨5440000,3724000,123286⟩,⟨5440000,3876000,126699⟩,⟨5440000,3964000,129210⟩,⟨5480000,3672000,121234⟩]
theorem ok_r4x8 : part step3 4 (intermediate.drop 5) r4x8 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r4x9 : List Row := [⟨5480000,3720000,123286⟩,⟨5480000,3772000,123700⟩,⟨5480000,3832000,125713⟩,⟨5480000,3864000,126015⟩,⟨5480000,3872000,126699⟩,⟨5480000,3888000,127719⟩,⟨5520000,3432000,113508⟩,⟨5520000,3460000,114409⟩,⟨5520000,3540000,117885⟩,⟨5520000,3600000,119257⟩,⟨5520000,3668000,121234⟩,⟨5520000,3716000,123286⟩,⟨5520000,3816000,125364⟩,⟨5520000,3956000,129210⟩]
theorem ok_r4x9 : part step3 4 (intermediate.drop 5) r4x9 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r4x10 : List Row := [⟨5520000,3972000,129829⟩,⟨5560000,3376000,111892⟩,⟨5560000,3536000,117885⟩,⟨5560000,3596000,119257⟩,⟨5560000,3664000,121234⟩,⟨5560000,3712000,123286⟩,⟨5560000,3776000,124650⟩,⟨5560000,3812000,125364⟩,⟨5560000,3868000,126852⟩,⟨5560000,3928000,128784⟩,⟨5600000,3660000,121234⟩,⟨5600000,3708000,123286⟩,⟨5600000,3768000,124252⟩,⟨5600000,3860000,126699⟩]
theorem ok_r4x10 : part step3 4 (intermediate.drop 5) r4x10 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r4x11 : List Row := [⟨5640000,3612000,119803⟩,⟨5640000,3704000,123286⟩,⟨5640000,3856000,126699⟩,⟨5640000,3872000,127719⟩,⟨5640000,3908000,128233⟩,⟨5640000,3920000,128784⟩,⟨5640000,3988000,130352⟩,⟨5680000,3524000,117885⟩,⟨5680000,3584000,119257⟩,⟨5680000,3652000,121234⟩,⟨5680000,3700000,123286⟩,⟨5680000,3752000,123700⟩,⟨5680000,3800000,125364⟩,⟨5680000,3896000,127894⟩]
theorem ok_r4x11 : part step3 4 (intermediate.drop 5) r4x11 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r4x12 : List Row := [⟨5680000,3952000,129625⟩,⟨5720000,3604000,119803⟩,⟨5720000,3648000,121234⟩,⟨5720000,3796000,125364⟩,⟨5720000,3848000,126699⟩,⟨5720000,3856000,126852⟩,⟨5720000,3936000,129210⟩,⟨5760000,3408000,113132⟩,⟨5760000,3644000,121234⟩,⟨5760000,3692000,123286⟩,⟨5760000,3760000,124650⟩,⟨5760000,3840000,126699⟩,⟨5760000,3860000,127719⟩,⟨5760000,3984000,130489⟩]
theorem ok_r4x12 : part step3 4 (intermediate.drop 5) r4x12 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r4x13 : List Row := [⟨5800000,3804000,125713⟩,⟨5800000,3836000,126699⟩,⟨5800000,3904000,128784⟩,⟨5800000,3948000,129829⟩,⟨5800000,3972000,130352⟩,⟨5840000,3452000,115045⟩,⟨5840000,3508000,117584⟩,⟨5840000,3568000,119257⟩,⟨5840000,3640000,121234⟩,⟨5840000,3648000,121717⟩,⟨5840000,3684000,123286⟩,⟨5840000,3748000,124650⟩,⟨5840000,3784000,125364⟩,⟨5840000,3832000,126699⟩]
theorem ok_r4x13 : part step3 4 (intermediate.drop 5) r4x13 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r4x14 : List Row := [⟨5840000,3852000,127719⟩,⟨5880000,3424000,113893⟩,⟨5880000,3732000,123700⟩,⟨5880000,3780000,125364⟩,⟨5880000,3828000,126699⟩,⟨5880000,3848000,127719⟩,⟨5880000,3884000,128405⟩,⟨5880000,3896000,128784⟩,⟨5880000,3912000,129048⟩,⟨5880000,3920000,129575⟩,⟨5880000,3952000,130210⟩,⟨5920000,3632000,121234⟩,⟨5920000,3824000,126699⟩,⟨5920000,3964000,130489⟩]
theorem ok_r4x14 : part step3 4 (intermediate.drop 5) r4x14 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r4x15 : List Row := [⟨5960000,3468000,115915⟩,⟨5960000,3820000,126559⟩,⟨5960000,3844000,127719⟩,⟨5960000,3856000,127894⟩,⟨5960000,3932000,129924⟩,⟨6000000,3664000,123286⟩,⟨6000000,3716000,123700⟩,⟨6000000,3728000,124650⟩,⟨6000000,3812000,126699⟩,⟨6000000,3832000,127719⟩,⟨6000000,3868000,128405⟩,⟨6000000,3904000,129575⟩,⟨6000000,3940000,130352⟩,⟨6040000,3616000,121234⟩]
theorem ok_r4x15 : part step3 4 (intermediate.drop 5) r4x15 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r4x16 : List Row := [⟨6040000,3764000,125364⟩,⟨6040000,3808000,126699⟩,⟨6040000,3884000,128992⟩,⟨6040000,3888000,129048⟩,⟨6040000,3948000,130489⟩,⟨6080000,3440000,115187⟩,⟨6080000,3804000,126559⟩,⟨6080000,3816000,126852⟩,⟨6080000,3864000,128405⟩,⟨6080000,3872000,128784⟩,⟨6080000,3916000,129924⟩,⟨6120000,3540000,118858⟩,⟨6120000,3716000,124650⟩,⟨6120000,3800000,126559⟩]
theorem ok_r4x16 : part step3 4 (intermediate.drop 5) r4x16 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r4x17 : List Row := [⟨6120000,3824000,127719⟩,⟨6120000,3840000,127894⟩,⟨6120000,3924000,130210⟩,⟨6160000,3476000,116730⟩,⟨6160000,3796000,126559⟩,⟨6160000,3892000,129575⟩,⟨6200000,3612000,121717⟩,⟨6200000,3748000,125364⟩,⟨6200000,3792000,126559⟩,⟨6200000,3852000,128405⟩,⟨6200000,3860000,128784⟩,⟨6240000,3392000,113592⟩,⟨6240000,3536000,119257⟩,⟨6240000,3552000,119803⟩]
theorem ok_r4x17 : part step3 4 (intermediate.drop 5) r4x17 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r4x18 : List Row := [⟨6240000,3596000,121234⟩,⟨6240000,3696000,123700⟩,⟨6240000,3900000,129924⟩,⟨6240000,3928000,130489⟩,⟨6280000,3812000,127727⟩,⟨6280000,3844000,128405⟩,⟨6280000,3864000,129048⟩,⟨6320000,3784000,126699⟩,⟨6320000,3804000,127719⟩,⟨6320000,3876000,129575⟩,⟨6320000,3920000,130489⟩,⟨6320000,3936000,130802⟩,⟨6360000,3636000,123286⟩,⟨6360000,3780000,126699⟩]
theorem ok_r4x18 : part step3 4 (intermediate.drop 5) r4x18 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r4x19 : List Row := [⟨6360000,3892000,129924⟩,⟨6360000,3904000,130210⟩,⟨6360000,3908000,130352⟩,⟨6400000,3580000,121234⟩,⟨6400000,3932000,130802⟩,⟨6440000,3740000,125713⟩,⟨6440000,3772000,126699⟩,⟨6440000,3792000,127719⟩,⟨6480000,3836000,128784⟩,⟨6480000,3928000,130802⟩,⟨6520000,3924000,130802⟩,⟨6560000,3712000,125364⟩,⟨6560000,3816000,128233⟩,⟨6560000,3832000,128784⟩]
theorem ok_r4x19 : part step3 4 (intermediate.drop 5) r4x19 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r4x20 : List Row := [⟨6560000,3872000,129924⟩,⟨6560000,3900000,130352⟩,⟨6560000,3904000,130489⟩,⟨6600000,3756000,126116⟩,⟨6600000,3864000,129625⟩,⟨6600000,3896000,130352⟩,⟨6640000,3492000,118464⟩,⟨6640000,3764000,126852⟩,⟨6640000,3848000,129210⟩,⟨6640000,3892000,130352⟩,⟨6680000,3424000,115735⟩,⟨6720000,3884000,130232⟩,⟨6800000,3652000,124650⟩,⟨6800000,3844000,129840⟩]
theorem ok_r4x20 : part step3 4 (intermediate.drop 5) r4x20 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r4x21 : List Row := [⟨6800000,3856000,129924⟩,⟨6800000,3876000,130352⟩,⟨6800000,3888000,130489⟩,⟨6840000,3756000,127029⟩,⟨6840000,3768000,127894⟩,⟨6880000,3800000,128901⟩,⟨6880000,3836000,129676⟩,⟨6880000,3868000,130233⟩,⟨6960000,3680000,125364⟩,⟨6960000,3816000,129210⟩,⟨6960000,3828000,129336⟩,⟨6960000,3860000,130102⟩,⟨7000000,3716000,126368⟩,⟨7000000,3788000,128467⟩]
theorem ok_r4x21 : part step3 4 (intermediate.drop 5) r4x21 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r4x22 : List Row := [⟨7560000,3696000,126368⟩,⟨7560000,3812000,129336⟩,⟨7600000,3740000,127894⟩,⟨7600000,3776000,128730⟩,⟨7640000,3772000,128730⟩,⟨7680000,3736000,127894⟩]
theorem ok_r4x22 : part step3 4 (intermediate.drop 5) r4x22 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r5x0 : List Row := [⟨4360000,3832000,101829⟩,⟨4480000,3944000,104026⟩,⟨4480000,3952000,104222⟩,⟨4680000,4064000,107221⟩,⟨4680000,4140000,108499⟩,⟨4720000,4172000,110822⟩,⟨4760000,4160000,110483⟩,⟨4840000,4300000,115709⟩,⟨4920000,4212000,112483⟩,⟨5000000,4276000,115709⟩,⟨5040000,4368000,117724⟩,⟨5120000,4020000,106278⟩,⟨5120000,4488000,120456⟩,⟨5120000,4584000,122764⟩]
theorem ok_r5x0 : part step3 5 (intermediate.drop 6) r5x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r5x1 : List Row := [⟨5240000,4348000,117724⟩,⟨5280000,4104000,109144⟩,⟨5280000,4728000,126368⟩,⟨5320000,4100000,108596⟩,⟨5320000,4644000,124890⟩,⟨5400000,4240000,114696⟩,⟨5400000,4784000,128784⟩,⟨5400000,4888000,130802⟩,⟨5480000,4404000,119299⟩,⟨5520000,4548000,122764⟩,⟨5560000,4720000,126441⟩,⟨5680000,4612000,124890⟩,⟨5720000,4176000,111382⟩,⟨5760000,4428000,120456⟩]
theorem ok_r5x1 : part step3 5 (intermediate.drop 6) r5x1 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r5x2 : List Row := [⟨5800000,4580000,124304⟩,⟨5840000,4464000,121493⟩,⟨5840000,4732000,128405⟩,⟨5880000,4080000,108499⟩,⟨5880000,4792000,130587⟩,⟨5960000,4284000,117724⟩,⟨5960000,4724000,128831⟩,⟨6000000,4480000,122230⟩,⟨6000000,4620000,126368⟩,⟨6000000,4908000,131051⟩,⟨6040000,4348000,119299⟩,⟨6080000,4060000,107888⟩,⟨6080000,4124000,109818⟩,⟨6080000,4492000,122764⟩]
theorem ok_r5x2 : part step3 5 (intermediate.drop 6) r5x2 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r5x3 : List Row := [⟨6080000,4928000,132547⟩,⟨6120000,4192000,112741⟩,⟨6120000,4436000,121493⟩,⟨6200000,4540000,124304⟩,⟨6200000,4696000,128831⟩,⟨6240000,4196000,113402⟩,⟨6280000,4908000,132547⟩,⟨6320000,4144000,110952⟩,⟨6320000,4684000,128479⟩,⟨6320000,4748000,130587⟩,⟨6360000,4500000,123706⟩,⟨6360000,4628000,126441⟩,⟨6360000,4900000,132547⟩,⟨6400000,4152000,111402⟩]
theorem ok_r5x3 : part step3 5 (intermediate.drop 6) r5x3 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r5x4 : List Row := [⟨6400000,4232000,115154⟩,⟨6400000,4364000,120456⟩,⟨6400000,4676000,128479⟩,⟨6440000,4164000,112444⟩,⟨6440000,4560000,125526⟩,⟨6480000,4156000,112016⟩,⟨6480000,4304000,119299⟩,⟨6480000,4672000,128831⟩,⟨6520000,4668000,128831⟩,⟨6520000,4776000,130802⟩,⟨6560000,4660000,128479⟩,⟨6600000,4892000,132547⟩,⟨6640000,4220000,115361⟩,⟨6640000,4388000,121493⟩]
theorem ok_r5x4 : part step3 5 (intermediate.drop 6) r5x4 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r5x5 : List Row := [⟨6640000,4420000,122230⟩,⟨6640000,4656000,128784⟩,⟨6640000,4876000,132547⟩,⟨6680000,4116000,110682⟩,⟨6680000,4652000,128784⟩,⟨6680000,4872000,132547⟩,⟨6720000,4648000,128730⟩,⟨6720000,4868000,132547⟩,⟨6760000,4248000,116731⟩,⟨6760000,4456000,123506⟩,⟨6800000,4184000,114305⟩,⟨6800000,4424000,122764⟩,⟨6800000,4528000,125526⟩,⟨6800000,4640000,128784⟩]
theorem ok_r5x5 : part step3 5 (intermediate.drop 6) r5x5 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r5x6 : List Row := [⟨6800000,4708000,130503⟩,⟨6800000,4804000,131351⟩,⟨6800000,4860000,132547⟩,⟨6840000,4636000,128784⟩,⟨6840000,4856000,132547⟩,⟨6880000,4536000,126368⟩,⟨6880000,4852000,132547⟩,⟨6920000,4848000,132547⟩,⟨6960000,4688000,129985⟩,⟨6960000,4844000,132547⟩,⟨7040000,4476000,124890⟩,⟨7040000,4612000,128479⟩,⟨7040000,4836000,132072⟩,⟨7080000,4520000,126283⟩]
theorem ok_r5x6 : part step3 5 (intermediate.drop 6) r5x6 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r5x7 : List Row := [⟨7120000,4608000,128479⟩,⟨7200000,4820000,132072⟩,⟨7240000,4236000,117622⟩,⟨7320000,4808000,132072⟩,⟨7480000,4800000,132072⟩,⟨7560000,4600000,128479⟩,⟨7600000,4788000,132072⟩,⟨7640000,4592000,128479⟩,⟨7640000,4660000,129985⟩,⟨7680000,4276000,120456⟩,⟨7680000,4588000,128479⟩,⟨7720000,4784000,132339⟩,⟨7760000,4644000,129985⟩,⟨7760000,4776000,132339⟩]
theorem ok_r5x7 : part step3 5 (intermediate.drop 6) r5x7 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r5x8 : List Row := [⟨7800000,4772000,132339⟩,⟨7840000,4576000,128479⟩,⟨7840000,4768000,132072⟩,⟨7880000,4416000,124304⟩,⟨7880000,4572000,128479⟩,⟨7880000,4764000,132072⟩,⟨7920000,4760000,132072⟩,⟨7960000,4736000,130993⟩,⟨7960000,4756000,132072⟩,⟨8040000,4556000,128479⟩,⟨8040000,4748000,132339⟩,⟨8120000,4740000,132072⟩,⟨8160000,4656000,130802⟩,⟨8160000,4736000,132072⟩]
theorem ok_r5x8 : part step3 5 (intermediate.drop 6) r5x8 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r5x9 : List Row := [⟨8200000,4732000,132072⟩,⟨8280000,4724000,132072⟩,⟨8320000,4608000,130499⟩,⟨8320000,4616000,130610⟩,⟨8320000,4720000,132072⟩,⟨8360000,4524000,128479⟩,⟨8360000,4720000,132339⟩,⟨8400000,4712000,132072⟩,⟨8480000,4704000,132072⟩,⟨8520000,4700000,132072⟩,⟨8600000,4692000,132072⟩,⟨8600000,4696000,132547⟩,⟨8640000,4688000,132072⟩,⟨8760000,4552000,129985⟩]
theorem ok_r5x9 : part step3 5 (intermediate.drop 6) r5x9 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r5x10 : List Row := [⟨8760000,4680000,132072⟩,⟨8760000,4684000,132547⟩,⟨8800000,4676000,132072⟩,⟨8840000,4672000,132072⟩,⟨8880000,4668000,132072⟩,⟨8960000,4664000,132547⟩,⟨9000000,4660000,132547⟩,⟨9040000,4656000,132547⟩,⟨9080000,4636000,131077⟩,⟨9080000,4648000,132072⟩]
theorem ok_r5x10 : part step3 5 (intermediate.drop 6) r5x10 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r6x0 : List Row := [⟨5400000,4860000,110019⟩,⟨5440000,4924000,112120⟩,⟨5560000,4988000,113999⟩,⟨5560000,5020000,114831⟩,⟨5600000,5076000,115709⟩,⟨5760000,5160000,119092⟩,⟨5760000,5244000,121034⟩,⟨5800000,5056000,115709⟩,⟨5880000,5064000,116231⟩,⟨5880000,5344000,123700⟩,⟨5960000,5412000,125364⟩,⟨6000000,5304000,123193⟩,⟨6000000,5464000,126441⟩,⟨6120000,5596000,130802⟩]
theorem ok_r6x0 : part step3 6 (intermediate.drop 7) r6x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r6x1 : List Row := [⟨6160000,5480000,127894⟩,⟨6480000,5532000,130430⟩,⟨6520000,5084000,117683⟩,⟨6560000,5204000,122160⟩,⟨6560000,5344000,125364⟩,⟨6560000,5432000,126699⟩,⟨6640000,5340000,125364⟩,⟨6720000,5684000,132547⟩,⟨6800000,5376000,126015⟩,⟨6800000,5552000,130820⟩,⟨6800000,5724000,133124⟩,⟨6880000,5124000,120242⟩,⟨6960000,5236000,123700⟩,⟨6960000,5476000,129880⟩]
theorem ok_r6x1 : part step3 6 (intermediate.drop 7) r6x1 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r6x2 : List Row := [⟨6960000,5760000,133856⟩,⟨7040000,5392000,127894⟩,⟨7040000,5432000,128784⟩,⟨7040000,5648000,132339⟩,⟨7040000,5772000,134384⟩,⟨7120000,5440000,129118⟩,⟨7280000,5108000,120739⟩,⟨7320000,5796000,134789⟩,⟨7360000,5720000,133613⟩,⟨7560000,5644000,132339⟩,⟨7560000,5712000,133613⟩,⟨7560000,5768000,134384⟩,⟨7600000,5280000,125364⟩,⟨7600000,5628000,131570⟩]
theorem ok_r6x2 : part step3 6 (intermediate.drop 7) r6x2 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r6x3 : List Row := [⟨7600000,5632000,132547⟩,⟨7600000,5696000,133124⟩,⟨7600000,5744000,134384⟩,⟨7600000,5796000,135199⟩,⟨7640000,5328000,126015⟩,⟨7640000,5620000,131570⟩,⟨7640000,5696000,133683⟩,⟨7640000,5788000,135199⟩,⟨7680000,5616000,131570⟩,⟨7680000,5736000,134384⟩,⟨7680000,5768000,134789⟩,⟨7720000,5688000,133683⟩,⟨7720000,5732000,134384⟩,⟨7760000,5612000,131570⟩]
theorem ok_r6x3 : part step3 6 (intermediate.drop 7) r6x3 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r6x4 : List Row := [⟨7760000,5616000,132547⟩,⟨7760000,5776000,135199⟩,⟨7800000,5604000,131570⟩,⟨7800000,5684000,133683⟩,⟨7800000,5724000,134384⟩,⟨7800000,5756000,134789⟩,⟨7800000,5768000,134832⟩,⟨7800000,5796000,135565⟩,⟨7840000,5480000,130802⟩,⟨7840000,5676000,133683⟩,⟨7880000,5596000,131570⟩,⟨7880000,5608000,132547⟩,⟨7880000,5672000,133683⟩,⟨7880000,5720000,134384⟩]
theorem ok_r6x4 : part step3 6 (intermediate.drop 7) r6x4 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r6x5 : List Row := [⟨7880000,5752000,134789⟩,⟨7880000,5772000,135199⟩,⟨7920000,5716000,134384⟩,⟨7920000,5788000,135565⟩,⟨7960000,5348000,127894⟩,⟨7960000,5592000,131570⟩,⟨7960000,5668000,133683⟩,⟨7960000,5712000,134384⟩,⟨7960000,5748000,134832⟩,⟨7960000,5760000,135199⟩,⟨7960000,5784000,135565⟩,⟨8000000,5664000,133683⟩,⟨8000000,5708000,134384⟩,⟨8040000,5584000,131570⟩]
theorem ok_r6x5 : part step3 6 (intermediate.drop 7) r6x5 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r6x6 : List Row := [⟨8040000,5656000,133683⟩,⟨8040000,5740000,134832⟩,⟨8040000,5772000,135565⟩,⟨8080000,5588000,132547⟩,⟨8080000,5652000,133683⟩,⟨8080000,5696000,134384⟩,⟨8080000,5744000,135199⟩,⟨8120000,5408000,129985⟩,⟨8120000,5648000,133683⟩,⟨8120000,5724000,134789⟩,⟨8120000,5768000,135565⟩,⟨8160000,5572000,131570⟩,⟨8160000,5692000,134384⟩,⟨8160000,5740000,135199⟩]
theorem ok_r6x6 : part step3 6 (intermediate.drop 7) r6x6 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r6x7 : List Row := [⟨8200000,5640000,133683⟩,⟨8200000,5720000,134789⟩,⟨8200000,5724000,134832⟩,⟨8200000,5760000,135565⟩,⟨8240000,5560000,131570⟩,⟨8240000,5636000,133683⟩,⟨8240000,5684000,134384⟩,⟨8240000,5756000,135565⟩,⟨8280000,5680000,134384⟩,⟨8280000,5712000,134789⟩,⟨8280000,5728000,135199⟩,⟨8280000,5752000,135565⟩,⟨8320000,5268000,126015⟩,⟨8320000,5628000,133683⟩]
theorem ok_r6x7 : part step3 6 (intermediate.drop 7) r6x7 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r6x8 : List Row := [⟨8360000,5676000,134384⟩,⟨8360000,5704000,134789⟩,⟨8360000,5720000,135199⟩,⟨8360000,5744000,135565⟩,⟨8400000,5620000,133683⟩,⟨8400000,5672000,134384⟩,⟨8400000,5740000,135565⟩,⟨8440000,5552000,132547⟩,⟨8440000,5664000,134384⟩,⟨8440000,5696000,134789⟩,⟨8480000,5616000,133683⟩,⟨8480000,5708000,135199⟩,⟨8520000,5580000,132679⟩,⟨8520000,5612000,133683⟩]
theorem ok_r6x8 : part step3 6 (intermediate.drop 7) r6x8 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r6x9 : List Row := [⟨8520000,5640000,133863⟩,⟨8520000,5704000,135565⟩,⟨8560000,5532000,131570⟩,⟨8560000,5656000,134789⟩,⟨8600000,5696000,135565⟩,⟨8640000,5684000,134832⟩,⟨8680000,5596000,133856⟩,⟨8720000,5312000,129118⟩,⟨8720000,5516000,131570⟩,⟨8720000,5644000,134789⟩,⟨8720000,5688000,135565⟩,⟨8840000,5676000,135565⟩,⟨8920000,5572000,133856⟩,⟨9200000,5476000,131570⟩]
theorem ok_r6x9 : part step3 6 (intermediate.drop 7) r6x9 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r6x10 : List Row := [⟨9280000,5388000,130820⟩,⟨9280000,5492000,132679⟩,⟨9280000,5580000,134458⟩,⟨9760000,5500000,133856⟩,⟨9880000,5424000,132547⟩]
theorem ok_r6x10 : part step3 6 (intermediate.drop 7) r6x10 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r7x0 : List Row := [⟨6240000,5696000,113098⟩,⟨6320000,5792000,115709⟩,⟨6480000,5944000,120124⟩,⟨6560000,5912000,119221⟩,⟨6560000,6032000,123076⟩,⟨6600000,6024000,123025⟩,⟨6840000,6140000,126015⟩,⟨6880000,6336000,130587⟩,⟨7040000,6204000,128479⟩,⟨7120000,6524000,132679⟩,⟨7160000,6648000,135199⟩,⟨7600000,6556000,134384⟩,⟨7880000,6484000,132679⟩,⟨8080000,6464000,132679⟩]
theorem ok_r7x0 : part step3 7 (intermediate.drop 8) r7x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r7x1 : List Row := [⟨8160000,6104000,127740⟩,⟨8360000,6476000,134384⟩,⟨8440000,6540000,135565⟩,⟨8480000,6428000,132679⟩,⟨8640000,6500000,135199⟩,⟨8840000,6688000,135600⟩,⟨8960000,6384000,132679⟩,⟨9120000,6456000,135199⟩,⟨9160000,6252000,131077⟩,⟨9880000,6300000,132679⟩,⟨9880000,6336000,134384⟩]
theorem ok_r7x1 : part step3 7 (intermediate.drop 8) r7x1 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r8x0 : List Row := [⟨7160000,6628000,117498⟩,⟨7360000,6840000,124329⟩,⟨7440000,6816000,123688⟩,⟨7800000,7088000,130802⟩,⟨7800000,7260000,132679⟩,⟨7960000,7404000,135565⟩,⟨8120000,7344000,134832⟩,⟨9200000,6988000,130994⟩]
theorem ok_r8x0 : part step3 8 (intermediate.drop 9) r8x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r9x0 : List Row := [⟨8040000,7496000,120577⟩,⟨8200000,7648000,125965⟩,⟨8240000,7692000,127583⟩,⟨8640000,8052000,133683⟩,⟨8640000,8096000,134384⟩,⟨10200000,7988000,134958⟩]
theorem ok_r9x0 : part step3 9 (intermediate.drop 10) r9x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r10x0 : List Row := [⟨8960000,8416000,126116⟩,⟨9320000,8772000,134338⟩,⟨9320000,8804000,134958⟩]
theorem ok_r10x0 : part step3 10 (intermediate.drop 11) r10x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r11x0 : List Row := [⟨9720000,9172000,125834⟩,⟨10120000,9596000,135565⟩,⟨10160000,9528000,134338⟩]
theorem ok_r11x0 : part step3 11 (intermediate.drop 12) r11x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r12x0 : List Row := [⟨10520000,10004000,127825⟩,⟨10800000,10288000,135490⟩,⟨10840000,10268000,134767⟩]
theorem ok_r12x0 : part step3 12 (intermediate.drop 13) r12x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r13x0 : List Row := [⟨11480000,10936000,132619⟩,⟨11600000,11048000,135565⟩]
theorem ok_r13x0 : part step3 13 (intermediate.drop 14) r13x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r14x0 : List Row := [⟨12320000,11796000,135321⟩]
theorem ok_r14x0 : part step3 14 (intermediate.drop 15) r14x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r15x0 : List Row := [⟨13240000,12716000,135600⟩]
theorem ok_r15x0 : part step3 15 (intermediate.drop 16) r15x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r16x0 : List Row := [⟨14320000,13804000,135600⟩]
theorem ok_r16x0 : part step3 16 (intermediate.drop 17) r16x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r17x0 : List Row := [⟨15440000,14908000,135600⟩]
theorem ok_r17x0 : part step3 17 (intermediate.drop 18) r17x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r18x0 : List Row := [⟨16560000,16012000,135600⟩]
theorem ok_r18x0 : part step3 18 (intermediate.drop 19) r18x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r19x0 : List Row := [⟨17640000,17116000,135600⟩]
theorem ok_r19x0 : part step3 19 (intermediate.drop 20) r19x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r20x0 : List Row := [⟨18760000,18220000,135600⟩]
theorem ok_r20x0 : part step3 20 (intermediate.drop 21) r20x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r21x0 : List Row := [⟨19840000,19320000,135600⟩]
theorem ok_r21x0 : part step3 21 (intermediate.drop 22) r21x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r22x0 : List Row := [⟨20960000,20424000,135600⟩]
theorem ok_r22x0 : part step3 22 (intermediate.drop 23) r22x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
#print axioms ok_r22x0
end Skips3
