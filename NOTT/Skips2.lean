module

public import Lean

@[expose] public section

/- Appendix E. Tests on the actual row table with unbounded natural numbers.
   Wait and span are in millionths. Scores are in units of 1/100000.
   The output of a jump can use a row with lower wait one. -/
namespace Skips2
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
def a1 : Arrivals := (.node 744000 59781 (.node 664000 49167 .empty .empty) (.node 752000 60362 .empty .empty))
def a2 : Arrivals := (.node 1520000 78435 (.node 1444000 72158 (.node 1380000 66856 (.node 1328000 63053 .empty .empty) (.node 1420000 70075 .empty .empty)) (.node 1484000 75373 (.node 1476000 74993 .empty .empty) .empty)) (.node 1596000 83424 (.node 1588000 82929 (.node 1540000 79861 .empty .empty) .empty) (.node 1660000 87219 (.node 1656000 87031 .empty .empty) .empty)))
def a3 : Arrivals := (.node 2460000 96237 (.node 2296000 87335 (.node 2252000 84325 (.node 2232000 83044 (.node 2216000 82052 (.node 2212000 81817 .empty .empty) (.node 2224000 82541 .empty .empty)) (.node 2248000 84063 (.node 2240000 83550 .empty .empty) .empty)) (.node 2272000 85722 (.node 2264000 85233 (.node 2256000 84757 .empty .empty) .empty) (.node 2288000 86744 (.node 2280000 86225 .empty .empty) .empty))) (.node 2364000 91885 (.node 2328000 89456 (.node 2316000 88665 (.node 2308000 88156 .empty .empty) .empty) (.node 2348000 90855 (.node 2336000 90071 .empty .empty) .empty)) (.node 2392000 93499 (.node 2384000 93279 (.node 2368000 92152 .empty .empty) .empty) (.node 2440000 95394 (.node 2416000 94457 .empty .empty) .empty)))) (.node 2632000 103701 (.node 2544000 99869 (.node 2504000 98029 (.node 2484000 96983 (.node 2476000 96830 .empty .empty) (.node 2500000 97758 .empty .empty)) (.node 2536000 99550 (.node 2520000 98863 .empty .empty) .empty)) (.node 2584000 101540 (.node 2580000 101385 (.node 2560000 100632 .empty .empty) .empty) (.node 2612000 102910 (.node 2600000 102459 .empty .empty) .empty))) (.node 2744000 108037 (.node 2680000 105675 (.node 2660000 104800 (.node 2656000 104676 .empty .empty) .empty) (.node 2720000 106990 (.node 2708000 106694 .empty .empty) .empty)) (.node 2796000 110262 (.node 2788000 109983 (.node 2768000 109033 .empty .empty) .empty) (.node 2856000 112563 (.node 2832000 111607 .empty .empty) .empty)))))
def a4 : Arrivals := (.node 3556000 112588 (.node 3156000 98117 (.node 3020000 91654 (.node 2944000 87607 (.node 2900000 85009 (.node 2876000 83656 .empty .empty) (.node 2920000 86227 .empty .empty)) (.node 2988000 89989 (.node 2964000 88765 .empty .empty) (.node 3008000 90910 .empty .empty))) (.node 3096000 95503 (.node 3064000 94009 (.node 3040000 92667 .empty .empty) (.node 3080000 94493 .empty .empty)) (.node 3140000 96962 (.node 3120000 96270 .empty .empty) .empty))) (.node 3336000 106434 (.node 3236000 102308 (.node 3208000 100465 (.node 3184000 99326 .empty .empty) (.node 3232000 101999 .empty .empty)) (.node 3296000 104785 (.node 3264000 103914 .empty .empty) .empty)) (.node 3496000 110594 (.node 3416000 108768 (.node 3384000 107736 .empty .empty) (.node 3448000 109799 .empty .empty)) (.node 3528000 111948 (.node 3512000 111058 .empty .empty) .empty)))) (.node 3736000 118360 (.node 3664000 115943 (.node 3616000 114366 (.node 3580000 113268 (.node 3576000 113209 .empty .empty) (.node 3600000 113879 .empty .empty)) (.node 3632000 114986 (.node 3620000 114542 .empty .empty) (.node 3648000 115471 .empty .empty))) (.node 3704000 117277 (.node 3688000 116732 (.node 3676000 116443 .empty .empty) (.node 3696000 116994 .empty .empty)) (.node 3728000 118083 (.node 3716000 117747 .empty .empty) .empty))) (.node 3816000 121320 (.node 3768000 119500 (.node 3752000 118923 (.node 3744000 118640 .empty .empty) (.node 3760000 119210 .empty .empty)) (.node 3796000 120664 (.node 3780000 120058 .empty .empty) .empty)) (.node 3872000 123900 (.node 3836000 122250 (.node 3824000 121640 .empty .empty) (.node 3848000 122876 .empty .empty)) (.node 3952000 126688 (.node 3900000 125295 .empty .empty) .empty)))))
def a5 : Arrivals := (.node 4376000 117768 (.node 4124000 109246 (.node 3812000 97910 (.node 3676000 90836 (.node 3592000 86744 (.node 3540000 83666 .empty .empty) (.node 3600000 87261 .empty .empty)) (.node 3760000 95289 (.node 3704000 91996 .empty .empty) .empty)) (.node 4008000 105389 (.node 3928000 102768 (.node 3864000 100813 .empty .empty) (.node 3976000 104428 .empty .empty)) (.node 4100000 108723 (.node 4048000 107494 .empty .empty) .empty))) (.node 4276000 114946 (.node 4216000 112775 (.node 4176000 111479 (.node 4144000 110418 .empty .empty) (.node 4204000 112362 .empty .empty)) (.node 4244000 114016 (.node 4236000 113901 .empty .empty) .empty)) (.node 4328000 116414 (.node 4308000 115711 (.node 4304000 115546 .empty .empty) .empty) (.node 4360000 117380 (.node 4344000 116712 .empty .empty) .empty)))) (.node 4528000 122335 (.node 4448000 120124 (.node 4420000 119061 (.node 4396000 118303 (.node 4384000 117958 .empty .empty) (.node 4412000 118711 .empty .empty)) (.node 4444000 119958 (.node 4428000 119474 .empty .empty) .empty)) (.node 4496000 121421 (.node 4472000 120769 (.node 4464000 120553 .empty .empty) (.node 4488000 121097 .empty .empty)) (.node 4524000 122290 (.node 4508000 121831 .empty .empty) .empty))) (.node 4604000 124704 (.node 4576000 123874 (.node 4552000 123190 (.node 4540000 122752 .empty .empty) (.node 4560000 123434 .empty .empty)) (.node 4596000 124452 (.node 4588000 124202 .empty .empty) .empty)) (.node 4640000 125976 (.node 4632000 125695 (.node 4616000 125188 .empty .empty) .empty) (.node 4868000 148700 (.node 4832000 129240 .empty .empty) .empty)))))
def a6 : Arrivals := (.node 5104000 119333 (.node 4996000 116022 (.node 4820000 110711 (.node 4652000 105182 (.node 4568000 100907 (.node 4504000 97363 (.node 4424000 93732 .empty .empty) .empty) (.node 4584000 101679 .empty .empty)) (.node 4760000 108723 (.node 4712000 107066 .empty .empty) (.node 4800000 110082 .empty .empty))) (.node 4940000 114236 (.node 4904000 113140 (.node 4884000 112565 (.node 4852000 111770 .empty .empty) .empty) (.node 4924000 113724 .empty .empty)) (.node 4972000 115249 (.node 4956000 114761 .empty .empty) (.node 4984000 115651 .empty .empty)))) (.node 5064000 118047 (.node 5044000 117460 (.node 5028000 116957 (.node 5016000 116690 (.node 5008000 116364 .empty .empty) .empty) (.node 5036000 117235 .empty .empty)) (.node 5056000 117742 (.node 5048000 117570 .empty .empty) (.node 5060000 117864 .empty .empty))) (.node 5084000 118618 (.node 5076000 118370 (.node 5072000 118250 (.node 5068000 118131 .empty .empty) .empty) (.node 5080000 118501 .empty .empty)) (.node 5092000 118940 (.node 5088000 118819 .empty .empty) (.node 5096000 119055 .empty .empty))))) (.node 5232000 123446 (.node 5144000 120721 (.node 5124000 119986 (.node 5116000 119742 (.node 5112000 119604 (.node 5108000 119541 .empty .empty) .empty) (.node 5120000 119842 .empty .empty)) (.node 5136000 120340 (.node 5132000 120150 .empty .empty) (.node 5140000 120485 .empty .empty))) (.node 5188000 122310 (.node 5164000 121528 (.node 5160000 121362 (.node 5152000 121036 .empty .empty) .empty) (.node 5172000 121887 .empty .empty)) (.node 5216000 122958 (.node 5204000 122734 .empty .empty) (.node 5224000 123193 .empty .empty)))) (.node 5292000 124978 (.node 5268000 124359 (.node 5256000 124045 (.node 5248000 123935 (.node 5240000 123648 .empty .empty) .empty) (.node 5264000 124234 .empty .empty)) (.node 5280000 124700 (.node 5272000 124507 .empty .empty) (.node 5288000 124815 .empty .empty))) (.node 5504000 129480 (.node 5316000 125582 (.node 5308000 125372 (.node 5304000 125194 .empty .empty) .empty) (.node 5496000 129424 .empty .empty)) (.node 5576000 132297 (.node 5568000 132023 .empty .empty) (.node 5952000 148700 .empty .empty))))))
def a7 : Arrivals := (.node 5980000 121709 (.node 5612000 111978 (.node 5260000 101820 (.node 5100000 95741 (.node 5088000 93446 .empty .empty) (.node 5104000 95876 .empty .empty)) (.node 5500000 109360 (.node 5388000 105649 .empty .empty) .empty)) (.node 5872000 118321 (.node 5792000 115339 (.node 5724000 113894 .empty .empty) (.node 5832000 116770 .empty .empty)) (.node 5916000 120249 (.node 5876000 118470 .empty .empty) .empty))) (.node 6208000 128461 (.node 6096000 125215 (.node 6040000 123134 (.node 6028000 122801 .empty .empty) (.node 6072000 124232 .empty .empty)) (.node 6168000 127611 (.node 6124000 126495 .empty .empty) .empty)) (.node 6292000 130912 (.node 6256000 129850 (.node 6228000 129036 .empty .empty) (.node 6264000 130063 .empty .empty)) (.node 6616000 148700 (.node 6304000 131165 .empty .empty) .empty))))
def a8 : Arrivals := (.node 6744000 122792 (.node 6528000 117607 (.node 6208000 109497 (.node 5932000 99497 (.node 5752000 94315 .empty .empty) (.node 6064000 105473 .empty .empty)) (.node 6368000 113709 (.node 6324000 112431 .empty .empty) (.node 6444000 116186 .empty .empty))) (.node 6664000 121019 (.node 6596000 119300 (.node 6584000 118937 .empty .empty) (.node 6632000 120431 .empty .empty)) (.node 6708000 122018 (.node 6700000 121787 .empty .empty) (.node 6736000 122568 .empty .empty)))) (.node 6840000 125325 (.node 6788000 123829 (.node 6768000 123316 (.node 6764000 123209 .empty .empty) (.node 6784000 123697 .empty .empty)) (.node 6808000 124485 (.node 6800000 124175 .empty .empty) (.node 6820000 124912 .empty .empty))) (.node 7064000 129893 (.node 6860000 125736 (.node 6852000 125535 .empty .empty) (.node 7044000 129134 .empty .empty)) (.node 7284000 136236 (.node 7136000 132158 .empty .empty) (.node 7536000 148700 .empty .empty)))))
def a9 : Arrivals := (.node 7460000 123928 (.node 7276000 119563 (.node 7144000 115926 (.node 6956000 111627 (.node 6824000 107939 (.node 6636000 102073 .empty .empty) .empty) (.node 7052000 114275 .empty .empty)) (.node 7232000 118267 (.node 7196000 117256 .empty .empty) (.node 7268000 119338 .empty .empty))) (.node 7388000 122445 (.node 7332000 121025 (.node 7308000 120409 .empty .empty) (.node 7360000 121896 .empty .empty)) (.node 7428000 123337 (.node 7416000 122934 .empty .empty) (.node 7444000 123612 .empty .empty)))) (.node 7520000 125360 (.node 7496000 124734 (.node 7484000 124443 (.node 7476000 124265 (.node 7472000 124141 .empty .empty) .empty) (.node 7488000 124570 .empty .empty)) (.node 7508000 125045 (.node 7504000 124914 .empty .empty) (.node 7516000 125226 .empty .empty))) (.node 7788000 131305 (.node 7708000 129109 (.node 7528000 125529 .empty .empty) (.node 7728000 129395 .empty .empty)) (.node 8136000 137470 (.node 7840000 132267 .empty .empty) (.node 8176000 148700 .empty .empty)))))
def a10 : Arrivals := (.node 8208000 124051 (.node 7984000 117649 (.node 7516000 109750 (.node 7300000 101973 .empty .empty) (.node 7792000 114749 .empty .empty)) (.node 8096000 120629 (.node 8084000 120306 .empty .empty) (.node 8176000 123141 .empty .empty))) (.node 8464000 130379 (.node 8364000 128168 (.node 8276000 126600 .empty .empty) (.node 8412000 129022 .empty .empty)) (.node 8828000 135753 (.node 8508000 131163 .empty .empty) (.node 9044000 148700 .empty .empty))))
def a11 : Arrivals := (.node 8916000 124506 (.node 8640000 117319 (.node 8264000 109346 (.node 7964000 101086 .empty .empty) (.node 8500000 113931 .empty .empty)) (.node 8836000 122333 (.node 8748000 120215 .empty .empty) .empty)) (.node 9392000 134728 (.node 9032000 126431 (.node 8992000 125840 .empty .empty) (.node 9256000 132142 .empty .empty)) (.node 9832000 148700 (.node 9748000 141985 .empty .empty) .empty)))
def a12 : Arrivals := (.node 9672000 125573 (.node 9352000 120853 (.node 9132000 116642 (.node 8848000 109244 .empty .empty) .empty) (.node 9620000 124339 (.node 9528000 122867 .empty .empty) .empty)) (.node 10000000 131658 (.node 9920000 130359 (.node 9704000 126405 .empty .empty) .empty) (.node 10720000 148700 (.node 10348000 138062 .empty .empty) .empty)))
def a13 : Arrivals := (.node 10608000 129135 (.node 10324000 123525 (.node 9976000 116058 (.node 9512000 109729 .empty .empty) (.node 10200000 120481 .empty .empty)) (.node 10576000 128718 (.node 10444000 126885 .empty .empty) .empty)) (.node 11284000 140795 (.node 10708000 131459 (.node 10676000 130575 .empty .empty) (.node 11044000 136061 .empty .empty)) (.node 11492000 145517 (.node 11296000 140982 .empty .empty) .empty)))
def a14 : Arrivals := (.node 11468000 130252 (.node 10796000 119124 (.node 10600000 114346 (.node 10176000 106918 .empty .empty) .empty) (.node 11176000 126575 (.node 10960000 124186 .empty .empty) .empty)) (.node 11960000 137919 (.node 11708000 133655 (.node 11560000 131506 .empty .empty) .empty) (.node 12320000 148700 (.node 12268000 144296 .empty .empty) .empty)))
def a15 : Arrivals := (.node 12136000 130946 (.node 11676000 123746 (.node 11412000 119668 (.node 11060000 112669 .empty .empty) (.node 11668000 123608 .empty .empty)) (.node 11840000 127027 (.node 11820000 126621 .empty .empty) .empty)) (.node 12596000 137166 (.node 12560000 136677 (.node 12192000 131652 .empty .empty) .empty) (.node 13468000 148700 (.node 12932000 142573 .empty .empty) .empty)))
def a16 : Arrivals := (.node 12912000 131040 (.node 12780000 129581 (.node 12512000 126903 (.node 12000000 120810 .empty .empty) .empty) (.node 12896000 130868 .empty .empty)) (.node 13608000 140554 (.node 13468000 138399 (.node 13256000 135302 .empty .empty) .empty) (.node 14320000 148700 .empty .empty)))
def a17 : Arrivals := (.node 13920000 133762 (.node 13688000 131127 (.node 13384000 128061 (.node 13000000 124782 .empty .empty) .empty) (.node 13824000 132627 .empty .empty)) (.node 14480000 141592 (.node 14172000 137015 .empty .empty) (.node 15016000 148700 .empty .empty)))
def a18 : Arrivals := (.node 14884000 135934 (.node 14448000 131043 (.node 14348000 130027 (.node 14000000 126952 .empty .empty) .empty) (.node 14772000 134576 .empty .empty)) (.node 15184000 139956 (.node 15148000 139500 .empty .empty) (.node 15680000 148700 .empty .empty)))
def a19 : Arrivals := (.node 15680000 136660 (.node 15128000 130842 (.node 15000000 129765 .empty .empty) (.node 15468000 134229 .empty .empty)) (.node 15888000 139270 (.node 15820000 138399 .empty .empty) (.node 16532000 148700 .empty .empty)))
def a20 : Arrivals := (.node 16696000 139335 (.node 16384000 135673 (.node 16132000 133062 (.node 16000000 131935 .empty .empty) .empty) (.node 16412000 135996 .empty .empty)) (.node 17228000 146949 (.node 16732000 139805 (.node 16708000 139516 .empty .empty) .empty) (.node 17256000 147437 .empty .empty)))
def a21 : Arrivals := (.node 17444000 138706 (.node 17144000 135425 (.node 17104000 134987 (.node 17000000 134125 .empty .empty) .empty) (.node 17360000 137757 .empty .empty)) (.node 17892000 144531 (.node 17464000 138963 .empty .empty) (.node 18160000 148700 .empty .empty)))
def a22 : Arrivals := (.node 18168000 138480 (.node 18116000 137919 (.node 18076000 137519 (.node 18000000 136897 .empty .empty) .empty) (.node 18160000 138398 (.node 18144000 138234 .empty .empty) .empty)) (.node 18904000 147964 (.node 18744000 145579 (.node 18176000 138563 .empty .empty) .empty) (.node 18912000 148079 .empty .empty)))
def a23 : Arrivals := (.node 19440000 143933 (.node 19000000 139068 .empty .empty) (.node 19744000 148098 .empty .empty))
def a24 : Arrivals := (.node 20372000 145403 (.node 20000000 141236 .empty .empty) (.node 20808000 148700 .empty .empty))
def a25 : Arrivals := (.node 21028000 143451 (.node 21000000 143390 .empty .empty) (.node 21472000 148700 .empty .empty))
def a26 : Arrivals := (.node 22788000 148700 (.node 22000000 145543 .empty .empty) .empty)
def a27 : Arrivals := (.node 23464000 148700 (.node 23000000 147697 .empty .empty) .empty)
def a28 : Arrivals := (.node 24000000 148700 .empty .empty)
def a29 : Arrivals := (.node 25000000 148700 .empty .empty)
def a30 : Arrivals := (.node 26000000 148700 .empty .empty)
def allArrivals : List Arrivals := [a0,a1,a2,a3,a4,a5,a6,a7,a8,a9,a10,a11,a12,a13,a14,a15,a16,a17,a18,a19,a20,a21,a22,a23,a24,a25,a26,a27,a28,a29,a30]
def intermediate : List Arrivals := allArrivals.dropLast
theorem levels :
    allArrivals.length = 31 ∧ low step2 31 ≥ cutoff step2 ∧
    (List.range 31).all (fun j => (entries (allArrivals[j]?.getD .empty)).all (chargeReady step2 j)) = true := by
  decide +kernel
#print axioms levels

def r0x0 : List Row := [⟨1000000,0,22425⟩,⟨1680000,0,25596⟩,⟨1840000,0,27160⟩,⟨1960000,0,28561⟩,⟨2080000,0,29908⟩,⟨2160000,0,30655⟩,⟨2240000,0,31358⟩,⟨2320000,0,32158⟩,⟨2400000,0,32969⟩,⟨2480000,0,33511⟩,⟨2520000,0,33855⟩,⟨2600000,0,34434⟩,⟨2640000,0,34774⟩,⟨2680000,0,35038⟩,⟨2720000,0,35397⟩,⟨2800000,0,35904⟩,⟨2880000,0,36355⟩,⟨2920000,0,36623⟩,⟨2960000,0,36845⟩,⟨3000000,0,37184⟩,⟨3080000,0,37577⟩,⟨3120000,0,37729⟩,⟨3160000,0,38002⟩,⟨3200000,0,38224⟩,⟨3240000,0,38430⟩,⟨3280000,0,38654⟩,⟨3360000,0,38999⟩,⟨3400000,0,39202⟩,⟨3480000,0,39504⟩,⟨3520000,0,39756⟩,⟨3600000,0,40073⟩,⟨3680000,0,40534⟩,⟨3800000,0,41066⟩,⟨3920000,0,41766⟩,⟨4120000,0,42521⟩,⟨4400000,0,44211⟩,⟨5080000,0,47585⟩,⟨7400000,0,87219⟩]
theorem ok_r0x0 : part step2 0 (intermediate.drop 1) r0x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
theorem first : opening step2 r0x0 H = true := by decide +kernel
#print axioms first
def r1x0 : List Row := [⟨1200000,664000,49468⟩,⟨1240000,692000,54657⟩,⟨1320000,704000,55732⟩,⟨1360000,680000,52296⟩,⟨1480000,664000,50362⟩,⟨1480000,740000,60056⟩,⟨1520000,668000,51372⟩,⟨1520000,716000,57920⟩,⟨1560000,676000,53377⟩,⟨1560000,688000,55135⟩,⟨1560000,792000,64734⟩,⟨1600000,664000,51794⟩,⟨1600000,668000,52360⟩,⟨1640000,672000,53304⟩,⟨1640000,676000,53918⟩,⟨1640000,696000,56325⟩,⟨1640000,764000,62709⟩,⟨1680000,664000,52793⟩,⟨1680000,680000,54657⟩,⟨1680000,700000,56938⟩,⟨1680000,704000,57422⟩,⟨1680000,720000,59088⟩,⟨1680000,772000,63348⟩,⟨1680000,800000,65559⟩,⟨1680000,868000,70987⟩,⟨1720000,668000,53483⟩,⟨1720000,680000,54998⟩,⟨1720000,692000,56406⟩,⟨1720000,716000,58794⟩,⟨1720000,740000,60900⟩,⟨1720000,808000,66673⟩,⟨1760000,668000,53788⟩,⟨1760000,672000,54418⟩,⟨1760000,676000,54745⟩,⟨1760000,684000,55783⟩,⟨1760000,708000,58418⟩,⟨1760000,732000,60453⟩,⟨1760000,744000,61487⟩,⟨1760000,832000,68715⟩,⟨1800000,680000,55710⟩,⟨1800000,688000,56333⟩,⟨1800000,692000,57043⟩,⟨1800000,696000,57559⟩,⟨1800000,700000,57859⟩,⟨1800000,704000,58160⟩,⟨1800000,724000,60082⟩,⟨1800000,760000,63058⟩,⟨1800000,840000,69675⟩,⟨1840000,708000,58874⟩,⟨1840000,712000,59255⟩,⟨1840000,716000,59632⟩,⟨1840000,736000,61129⟩,⟨1840000,748000,62176⟩,⟨1840000,760000,63285⟩]
theorem ok_r1x0 : part step2 1 (intermediate.drop 2) r1x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r1x1 : List Row := [⟨1840000,772000,64372⟩,⟨1840000,776000,64654⟩,⟨1880000,684000,56433⟩,⟨1880000,688000,57120⟩,⟨1880000,728000,60751⟩,⟨1880000,740000,61855⟩,⟨1880000,748000,62514⟩,⟨1880000,764000,63961⟩,⟨1920000,692000,57852⟩,⟨1920000,696000,58157⟩,⟨1920000,700000,58615⟩,⟨1920000,720000,60454⟩,⟨1920000,732000,61460⟩,⟨1920000,736000,61837⟩,⟨1920000,740000,62102⟩,⟨1920000,752000,63030⟩,⟨1920000,788000,66086⟩,⟨1920000,816000,68340⟩,⟨1920000,872000,72426⟩,⟨1960000,704000,59257⟩,⟨1960000,708000,59641⟩,⟨1960000,712000,60011⟩,⟨1960000,744000,62665⟩,⟨1960000,748000,63008⟩,⟨1960000,752000,63299⟩,⟨1960000,756000,63608⟩,⟨1960000,760000,64012⟩,⟨1960000,764000,64394⟩,⟨1960000,768000,64667⟩,⟨1960000,780000,65486⟩,⟨1960000,796000,66980⟩,⟨1960000,896000,74286⟩,⟨1960000,952000,77672⟩,⟨2000000,724000,61121⟩,⟨2000000,728000,61486⟩,⟨2000000,732000,61913⟩,⟨2000000,748000,63202⟩,⟨2000000,756000,63990⟩,⟨2000000,760000,64315⟩,⟨2000000,772000,65174⟩,⟨2000000,780000,65867⟩,⟨2000000,788000,66590⟩,⟨2000000,812000,68512⟩,⟨2000000,844000,70942⟩,⟨2000000,924000,76064⟩,⟨2040000,712000,60456⟩,⟨2040000,716000,60734⟩,⟨2040000,736000,62435⟩,⟨2040000,740000,62689⟩,⟨2040000,744000,63032⟩,⟨2040000,752000,63841⟩,⟨2040000,756000,64088⟩,⟨2040000,760000,64600⟩,⟨2040000,764000,64867⟩]
theorem ok_r1x1 : part step2 1 (intermediate.drop 2) r1x1 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r1x2 : List Row := [⟨2040000,768000,65151⟩,⟨2040000,772000,65432⟩,⟨2040000,776000,65688⟩,⟨2040000,784000,66409⟩,⟨2040000,796000,67323⟩,⟨2040000,800000,67621⟩,⟨2040000,804000,68139⟩,⟨2040000,828000,69974⟩,⟨2040000,872000,73008⟩,⟨2080000,720000,61277⟩,⟨2080000,728000,62076⟩,⟨2080000,748000,63603⟩,⟨2080000,776000,66061⟩,⟨2080000,780000,66369⟩,⟨2080000,784000,66704⟩,⟨2080000,788000,66991⟩,⟨2080000,816000,69337⟩,⟨2080000,840000,70960⟩,⟨2120000,720000,61589⟩,⟨2120000,724000,61957⟩,⟨2120000,728000,62329⟩,⟨2120000,736000,62974⟩,⟨2120000,744000,63574⟩,⟨2120000,756000,64618⟩,⟨2120000,768000,65452⟩,⟨2120000,772000,65921⟩,⟨2120000,776000,66294⟩,⟨2120000,780000,66582⟩,⟨2120000,784000,66947⟩,⟨2120000,788000,67261⟩,⟨2120000,792000,67572⟩,⟨2120000,796000,67848⟩,⟨2120000,800000,68153⟩,⟨2120000,804000,68501⟩,⟨2120000,812000,69110⟩,⟨2120000,828000,70370⟩,⟨2120000,860000,72631⟩,⟨2160000,748000,64273⟩,⟨2160000,760000,65134⟩,⟨2160000,792000,67793⟩,⟨2160000,796000,68123⟩,⟨2160000,800000,68472⟩,⟨2160000,808000,69054⟩,⟨2160000,816000,69678⟩,⟨2160000,832000,70903⟩,⟨2160000,844000,71711⟩,⟨2160000,856000,72411⟩,⟨2160000,876000,73863⟩,⟨2160000,936000,77524⟩,⟨2200000,732000,62982⟩,⟨2200000,736000,63270⟩,⟨2200000,740000,63622⟩,⟨2200000,744000,64040⟩,⟨2200000,748000,64515⟩]
theorem ok_r1x2 : part step2 1 (intermediate.drop 2) r1x2 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r1x3 : List Row := [⟨2200000,784000,67277⟩,⟨2200000,788000,67575⟩,⟨2200000,792000,68073⟩,⟨2200000,796000,68357⟩,⟨2200000,800000,68660⟩,⟨2200000,804000,68899⟩,⟨2200000,808000,69315⟩,⟨2200000,812000,69649⟩,⟨2200000,820000,70183⟩,⟨2200000,900000,75541⟩,⟨2240000,772000,66649⟩,⟨2240000,776000,66925⟩,⟨2240000,804000,69246⟩,⟨2240000,808000,69618⟩,⟨2240000,812000,69896⟩,⟨2240000,824000,70649⟩,⟨2240000,832000,71251⟩,⟨2240000,840000,71817⟩,⟨2240000,848000,72336⟩,⟨2280000,760000,65854⟩,⟨2280000,764000,66100⟩,⟨2280000,792000,68439⟩,⟨2280000,796000,68678⟩,⟨2280000,800000,69023⟩,⟨2280000,816000,70309⟩,⟨2280000,820000,70543⟩,⟨2280000,824000,70873⟩,⟨2280000,828000,71195⟩,⟨2280000,860000,73359⟩,⟨2280000,864000,73609⟩,⟨2280000,880000,74644⟩,⟨2320000,752000,65349⟩,⟨2320000,764000,66389⟩,⟨2320000,784000,68055⟩,⟨2320000,788000,68402⟩,⟨2320000,820000,70837⟩,⟨2320000,824000,71149⟩,⟨2320000,828000,71405⟩,⟨2320000,832000,71646⟩,⟨2320000,840000,72119⟩,⟨2320000,852000,72928⟩,⟨2320000,868000,74051⟩,⟨2320000,904000,76233⟩,⟨2320000,956000,79320⟩,⟨2360000,768000,66895⟩,⟨2360000,780000,67804⟩,⟨2360000,812000,70341⟩,⟨2360000,816000,70622⟩,⟨2360000,832000,71776⟩,⟨2360000,836000,72003⟩,⟨2360000,840000,72312⟩,⟨2360000,844000,72566⟩,⟨2360000,848000,72894⟩,⟨2360000,852000,73189⟩]
theorem ok_r1x3 : part step2 1 (intermediate.drop 2) r1x3 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r1x4 : List Row := [⟨2360000,856000,73417⟩,⟨2360000,876000,74693⟩,⟨2360000,888000,75397⟩,⟨2360000,916000,77163⟩,⟨2400000,836000,72260⟩,⟨2400000,840000,72529⟩,⟨2400000,844000,72858⟩,⟨2400000,848000,73098⟩,⟨2400000,860000,73863⟩,⟨2400000,872000,74600⟩,⟨2400000,880000,75072⟩,⟨2440000,792000,69228⟩,⟨2440000,832000,72069⟩,⟨2440000,848000,73278⟩,⟨2440000,852000,73526⟩,⟨2440000,856000,73752⟩,⟨2440000,864000,74278⟩,⟨2440000,892000,75922⟩,⟨2440000,932000,78348⟩,⟨2440000,948000,79275⟩,⟨2440000,976000,80855⟩,⟨2480000,844000,73137⟩,⟨2480000,848000,73487⟩,⟨2480000,852000,73713⟩,⟨2480000,856000,73963⟩,⟨2480000,860000,74228⟩,⟨2480000,864000,74453⟩,⟨2480000,868000,74717⟩,⟨2480000,876000,75199⟩,⟨2480000,880000,75446⟩,⟨2480000,884000,75663⟩,⟨2480000,900000,76671⟩,⟨2480000,920000,77801⟩,⟨2520000,840000,73040⟩,⟨2520000,860000,74341⟩,⟨2520000,864000,74591⟩,⟨2520000,872000,75078⟩,⟨2520000,884000,75760⟩,⟨2520000,888000,75994⟩,⟨2520000,904000,77040⟩,⟨2520000,952000,79771⟩,⟨2520000,956000,80022⟩,⟨2560000,828000,72428⟩,⟨2560000,836000,72895⟩,⟨2560000,864000,74722⟩,⟨2560000,868000,74971⟩,⟨2560000,872000,75201⟩,⟨2560000,876000,75426⟩,⟨2560000,880000,75646⟩,⟨2560000,892000,76389⟩,⟨2560000,896000,76649⟩,⟨2560000,908000,77405⟩,⟨2560000,912000,77642⟩,⟨2560000,928000,78541⟩]
theorem ok_r1x4 : part step2 1 (intermediate.drop 2) r1x4 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r1x5 : List Row := [⟨2600000,856000,74409⟩,⟨2600000,880000,75823⟩,⟨2600000,884000,76088⟩,⟨2600000,888000,76337⟩,⟨2600000,892000,76594⟩,⟨2600000,900000,77022⟩,⟨2600000,916000,77980⟩,⟨2600000,936000,79171⟩,⟨2640000,820000,72148⟩,⟨2640000,876000,75755⟩,⟨2640000,880000,76023⟩,⟨2640000,884000,76288⟩,⟨2640000,888000,76509⟩,⟨2640000,892000,76704⟩,⟨2640000,896000,76960⟩,⟨2640000,900000,77228⟩,⟨2640000,904000,77433⟩,⟨2640000,920000,78386⟩,⟨2640000,960000,80599⟩,⟨2640000,984000,81956⟩,⟨2680000,808000,71563⟩,⟨2680000,892000,76908⟩,⟨2680000,896000,77125⟩,⟨2680000,908000,77743⟩,⟨2680000,932000,79153⟩,⟨2680000,944000,79862⟩,⟨2720000,884000,76486⟩,⟨2720000,888000,76749⟩,⟨2720000,896000,77201⟩,⟨2720000,900000,77417⟩,⟨2720000,904000,77678⟩,⟨2720000,908000,77931⟩,⟨2720000,912000,78145⟩,⟨2720000,916000,78397⟩,⟨2720000,924000,78799⟩,⟨2720000,936000,79464⟩,⟨2760000,876000,76128⟩,⟨2760000,904000,77801⟩,⟨2760000,908000,78072⟩,⟨2760000,912000,78296⟩,⟨2760000,920000,78715⟩,⟨2760000,924000,78915⟩,⟨2760000,928000,79145⟩,⟨2760000,948000,80257⟩,⟨2760000,968000,81408⟩,⟨2800000,868000,75741⟩,⟨2800000,900000,77692⟩,⟨2800000,904000,77958⟩,⟨2800000,908000,78203⟩,⟨2800000,912000,78445⟩,⟨2800000,916000,78630⟩,⟨2800000,932000,79488⟩,⟨2800000,936000,79674⟩,⟨2800000,940000,79923⟩]
theorem ok_r1x5 : part step2 1 (intermediate.drop 2) r1x5 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r1x6 : List Row := [⟨2800000,944000,80173⟩,⟨2800000,948000,80386⟩,⟨2800000,952000,80646⟩,⟨2800000,956000,80859⟩,⟨2800000,972000,81664⟩,⟨2800000,984000,82361⟩,⟨2840000,864000,75629⟩,⟨2840000,896000,77548⟩,⟨2840000,920000,78937⟩,⟨2840000,924000,79191⟩,⟨2840000,932000,79589⟩,⟨2840000,960000,81135⟩,⟨2880000,920000,78989⟩,⟨2880000,924000,79266⟩,⟨2880000,928000,79475⟩,⟨2880000,936000,79878⟩,⟨2880000,940000,80063⟩,⟨2880000,960000,81233⟩,⟨2880000,964000,81468⟩,⟨2880000,976000,82151⟩,⟨2880000,988000,82757⟩,⟨2920000,916000,78890⟩,⟨2920000,932000,79792⟩,⟨2920000,936000,79995⟩,⟨2920000,940000,80270⟩,⟨2920000,944000,80484⟩,⟨2920000,948000,80742⟩,⟨2920000,964000,81595⟩,⟨2920000,980000,82441⟩,⟨2960000,928000,79705⟩,⟨2960000,932000,79933⟩,⟨2960000,936000,80189⟩,⟨2960000,940000,80398⟩,⟨2960000,944000,80586⟩,⟨2960000,952000,81006⟩,⟨2960000,956000,81218⟩,⟨2960000,968000,81899⟩,⟨3000000,924000,79488⟩,⟨3000000,952000,81101⟩,⟨3040000,912000,78899⟩,⟨3040000,920000,79399⟩,⟨3040000,948000,81005⟩,⟨3040000,956000,81435⟩,⟨3040000,960000,81691⟩,⟨3040000,972000,82297⟩,⟨3040000,984000,83007⟩,⟨3040000,988000,83251⟩,⟨3080000,964000,81974⟩,⟨3080000,968000,82193⟩,⟨3080000,972000,82449⟩,⟨3080000,976000,82721⟩,⟨3080000,992000,83674⟩,⟨3120000,900000,78477⟩,⟨3120000,944000,80935⟩]
theorem ok_r1x6 : part step2 1 (intermediate.drop 2) r1x6 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r1x7 : List Row := [⟨3160000,976000,82904⟩,⟨3160000,980000,83113⟩,⟨3160000,992000,83891⟩,⟨3200000,984000,83529⟩,⟨3240000,968000,82654⟩,⟨3280000,960000,82227⟩,⟨3320000,952000,81867⟩]
theorem ok_r1x7 : part step2 1 (intermediate.drop 2) r1x7 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r2x0 : List Row := [⟨1840000,1328000,64232⟩,⟨1880000,1332000,64587⟩,⟨1880000,1336000,64830⟩,⟨1920000,1372000,67582⟩,⟨1960000,1408000,70857⟩,⟨2000000,1420000,72266⟩,⟨2000000,1464000,75852⟩,⟨2000000,1476000,76653⟩,⟨2040000,1360000,67087⟩,⟨2080000,1396000,70295⟩,⟨2080000,1532000,81070⟩,⟨2080000,1568000,83044⟩,⟨2120000,1344000,66045⟩,⟨2120000,1428000,73327⟩,⟨2120000,1432000,73800⟩,⟨2120000,1588000,84325⟩,⟨2120000,1592000,84757⟩,⟨2120000,1600000,85233⟩,⟨2160000,1372000,68345⟩,⟨2160000,1492000,78571⟩,⟨2160000,1632000,87311⟩,⟨2200000,1376000,69118⟩,⟨2200000,1520000,80603⟩,⟨2240000,1672000,89891⟩,⟨2240000,1700000,91361⟩,⟨2280000,1348000,67078⟩,⟨2280000,1380000,69971⟩,⟨2280000,1404000,72199⟩,⟨2280000,1456000,76210⟩,⟨2320000,1356000,68030⟩,⟨2320000,1360000,68299⟩,⟨2320000,1388000,71176⟩,⟨2320000,1392000,71429⟩,⟨2320000,1408000,72901⟩,⟨2320000,1436000,74813⟩,⟨2320000,1492000,79022⟩,⟨2320000,1504000,79893⟩,⟨2320000,1684000,90699⟩,⟨2360000,1468000,77701⟩,⟨2400000,1364000,69335⟩,⟨2400000,1396000,72169⟩,⟨2400000,1440000,75639⟩,⟨2400000,1524000,81644⟩,⟨2440000,1412000,73705⟩,⟨2440000,1416000,73936⟩,⟨2440000,1444000,76080⟩,⟨2440000,1640000,88156⟩,⟨2480000,1376000,71115⟩,⟨2480000,1420000,74526⟩,⟨2480000,1464000,77952⟩,⟨2480000,1476000,78747⟩,⟨2480000,1552000,82541⟩,⟨2480000,1576000,84063⟩,⟨2480000,1608000,86225⟩]
theorem ok_r2x0 : part step2 2 (intermediate.drop 3) r2x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r2x1 : List Row := [⟨2480000,1744000,94457⟩,⟨2520000,1368000,70490⟩,⟨2520000,1456000,77568⟩,⟨2520000,1500000,80533⟩,⟨2520000,1804000,96830⟩,⟨2560000,1388000,72609⟩,⟨2560000,1420000,74929⟩,⟨2560000,1432000,75809⟩,⟨2560000,1448000,77144⟩,⟨2560000,1540000,82052⟩,⟨2560000,1564000,83550⟩,⟨2560000,1596000,85722⟩,⟨2600000,1396000,73407⟩,⟨2600000,1476000,79286⟩,⟨2600000,1484000,79747⟩,⟨2600000,1516000,81817⟩,⟨2600000,1544000,82541⟩,⟨2600000,1560000,83550⟩,⟨2600000,1568000,84063⟩,⟨2600000,1584000,85233⟩,⟨2600000,1616000,87335⟩,⟨2600000,1648000,89456⟩,⟨2600000,1692000,92152⟩,⟨2640000,1376000,72036⟩,⟨2640000,1424000,75591⟩,⟨2640000,1464000,78674⟩,⟨2640000,1504000,81317⟩,⟨2640000,1548000,83044⟩,⟨2640000,1572000,84757⟩,⟨2640000,1604000,86744⟩,⟨2640000,1680000,91654⟩,⟨2640000,1868000,99869⟩,⟨2680000,1408000,74647⟩,⟨2680000,1436000,76819⟩,⟨2680000,1440000,77118⟩,⟨2680000,1492000,80643⟩,⟨2680000,1496000,80949⟩,⟨2680000,1536000,82541⟩,⟨2680000,1544000,83044⟩,⟨2680000,1552000,83550⟩,⟨2680000,1560000,84063⟩,⟨2680000,1564000,84325⟩,⟨2680000,1592000,86225⟩,⟨2680000,1620000,88156⟩,⟨2720000,1384000,73028⟩,⟨2720000,1428000,76293⟩,⟨2720000,1452000,78061⟩,⟨2720000,1532000,82541⟩,⟨2720000,1540000,83044⟩,⟨2720000,1548000,83550⟩,⟨2720000,1556000,84063⟩,⟨2720000,1572000,85233⟩,⟨2720000,1580000,85722⟩,⟨2720000,1588000,86225⟩]
theorem ok_r2x1 : part step2 2 (intermediate.drop 3) r2x1 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r2x2 : List Row := [⟨2720000,1624000,88665⟩,⟨2720000,1644000,89989⟩,⟨2720000,1708000,93418⟩,⟨2760000,1396000,74173⟩,⟨2760000,1412000,75291⟩,⟨2760000,1444000,77826⟩,⟨2760000,1468000,79470⟩,⟨2760000,1484000,80444⟩,⟨2760000,1520000,82052⟩,⟨2760000,1528000,82541⟩,⟨2760000,1536000,83044⟩,⟨2760000,1544000,83550⟩,⟨2760000,1552000,84063⟩,⟨2760000,1560000,84757⟩,⟨2760000,1568000,85233⟩,⟨2760000,1600000,87335⟩,⟨2760000,1612000,88156⟩,⟨2760000,1668000,91535⟩,⟨2760000,1720000,94263⟩,⟨2760000,1764000,96237⟩,⟨2800000,1416000,75753⟩,⟨2800000,1448000,78204⟩,⟨2800000,1472000,79833⟩,⟨2800000,1476000,80100⟩,⟨2800000,1504000,81817⟩,⟨2800000,1524000,82541⟩,⟨2800000,1532000,83044⟩,⟨2800000,1540000,83550⟩,⟨2800000,1548000,84063⟩,⟨2800000,1556000,84757⟩,⟨2800000,1564000,85233⟩,⟨2800000,1572000,85722⟩,⟨2800000,1580000,86225⟩,⟨2800000,1588000,86744⟩,⟨2800000,1596000,87335⟩,⟨2800000,1608000,88156⟩,⟨2800000,1616000,88665⟩,⟨2800000,1628000,89429⟩,⟨2800000,1652000,90751⟩,⟨2800000,1820000,98863⟩,⟨2840000,1424000,76728⟩,⟨2840000,1428000,77007⟩,⟨2840000,1456000,78994⟩,⟨2840000,1500000,81771⟩,⟨2840000,1520000,82541⟩,⟨2840000,1528000,83044⟩,⟨2840000,1536000,83550⟩,⟨2840000,1544000,84063⟩,⟨2840000,1552000,84757⟩,⟨2840000,1560000,85233⟩,⟨2840000,1568000,85722⟩,⟨2840000,1576000,86225⟩,⟨2840000,1604000,88151⟩,⟨2840000,1632000,89796⟩]
theorem ok_r2x2 : part step2 2 (intermediate.drop 3) r2x2 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r2x3 : List Row := [⟨2880000,1488000,81207⟩,⟨2880000,1508000,82052⟩,⟨2880000,1516000,82541⟩,⟨2880000,1524000,83044⟩,⟨2880000,1532000,83550⟩,⟨2880000,1540000,84063⟩,⟨2880000,1548000,84757⟩,⟨2880000,1556000,85233⟩,⟨2880000,1564000,85722⟩,⟨2880000,1572000,86225⟩,⟨2880000,1580000,86731⟩,⟨2880000,1588000,87221⟩,⟨2880000,1600000,88019⟩,⟨2880000,1620000,89247⟩,⟨2880000,1692000,93199⟩,⟨2880000,1732000,95261⟩,⟨2880000,1768000,96830⟩,⟨2880000,1892000,102459⟩,⟨2920000,1396000,74951⟩,⟨2920000,1432000,77731⟩,⟨2920000,1460000,79572⟩,⟨2920000,1480000,80846⟩,⟨2920000,1492000,81550⟩,⟨2920000,1512000,82541⟩,⟨2920000,1520000,83044⟩,⟨2920000,1528000,83550⟩,⟨2920000,1536000,84063⟩,⟨2920000,1540000,84325⟩,⟨2920000,1544000,84757⟩,⟨2920000,1552000,85233⟩,⟨2920000,1560000,85714⟩,⟨2920000,1568000,86195⟩,⟨2920000,1576000,86652⟩,⟨2920000,1596000,87944⟩,⟨2920000,1600000,88156⟩,⟨2920000,1636000,90231⟩,⟨2920000,1664000,91756⟩,⟨2920000,1676000,92561⟩,⟨2960000,1444000,78708⟩,⟨2960000,1500000,82052⟩,⟨2960000,1508000,82541⟩,⟨2960000,1516000,83044⟩,⟨2960000,1524000,83550⟩,⟨2960000,1532000,84063⟩,⟨2960000,1540000,84749⟩,⟨2960000,1548000,85206⟩,⟨2960000,1556000,85621⟩,⟨2960000,1572000,86560⟩,⟨2960000,1580000,87030⟩,⟨2960000,1584000,87254⟩,⟨2960000,1592000,87787⟩,⟨2960000,1604000,88628⟩,⟨2960000,1616000,89338⟩,⟨2960000,1632000,90197⟩]
theorem ok_r2x3 : part step2 2 (intermediate.drop 3) r2x3 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r2x4 : List Row := [⟨2960000,1640000,90662⟩,⟨2960000,1652000,91395⟩,⟨2960000,1700000,93839⟩,⟨2960000,1744000,96132⟩,⟨2960000,1788000,98029⟩,⟨2960000,1804000,98779⟩,⟨3000000,1416000,76904⟩,⟨3000000,1436000,78279⟩,⟨3000000,1468000,80461⟩,⟨3000000,1504000,82541⟩,⟨3000000,1512000,83044⟩,⟨3000000,1520000,83550⟩,⟨3000000,1528000,84063⟩,⟨3000000,1532000,84325⟩,⟨3000000,1536000,84709⟩,⟨3000000,1560000,85990⟩,⟨3000000,1564000,86225⟩,⟨3000000,1568000,86486⟩,⟨3000000,1572000,86717⟩,⟨3000000,1576000,86965⟩,⟨3000000,1588000,87723⟩,⟨3000000,1608000,89000⟩,⟨3000000,1612000,89274⟩,⟨3000000,1620000,89700⟩,⟨3000000,1624000,89927⟩,⟨3000000,1684000,93141⟩,⟨3000000,1704000,94258⟩,⟨3000000,1824000,99869⟩,⟨3000000,1936000,104671⟩,⟨3040000,1484000,81638⟩,⟨3040000,1508000,83044⟩,⟨3040000,1516000,83550⟩,⟨3040000,1524000,84063⟩,⟨3040000,1540000,85008⟩,⟨3040000,1548000,85480⟩,⟨3040000,1552000,85654⟩,⟨3040000,1576000,87125⟩,⟨3040000,1580000,87335⟩,⟨3040000,1584000,87644⟩,⟨3040000,1596000,88418⟩,⟨3040000,1604000,88929⟩,⟨3040000,1644000,91142⟩,⟨3040000,1664000,92260⟩,⟨3040000,1716000,94908⟩,⟨3040000,1752000,96715⟩,⟨3040000,1856000,101385⟩,⟨3040000,1912000,103701⟩,⟨3080000,1452000,79666⟩,⟨3080000,1460000,80245⟩,⟨3080000,1488000,81996⟩,⟨3080000,1496000,82541⟩,⟨3080000,1504000,83044⟩,⟨3080000,1520000,84011⟩,⟨3080000,1524000,84325⟩]
theorem ok_r2x4 : part step2 2 (intermediate.drop 3) r2x4 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r2x5 : List Row := [⟨3080000,1536000,84971⟩,⟨3080000,1544000,85376⟩,⟨3080000,1556000,86042⟩,⟨3080000,1564000,86553⟩,⟨3080000,1588000,88072⟩,⟨3080000,1592000,88307⟩,⟨3080000,1624000,90134⟩,⟨3080000,1628000,90352⟩,⟨3080000,1636000,90809⟩,⟨3080000,1640000,91025⟩,⟨3080000,1656000,91797⟩,⟨3080000,1660000,92158⟩,⟨3080000,1688000,93712⟩,⟨3080000,1772000,97758⟩,⟨3120000,1464000,80690⟩,⟨3120000,1472000,81220⟩,⟨3120000,1548000,85722⟩,⟨3120000,1560000,86418⟩,⟨3120000,1568000,86928⟩,⟨3120000,1580000,87685⟩,⟨3120000,1584000,88000⟩,⟨3120000,1600000,88933⟩,⟨3120000,1604000,89239⟩,⟨3120000,1612000,89639⟩,⟨3120000,1620000,90079⟩,⟨3120000,1632000,90774⟩,⟨3120000,1644000,91482⟩,⟨3120000,1648000,91623⟩,⟨3120000,1672000,92940⟩,⟨3120000,1732000,96037⟩,⟨3160000,1448000,79792⟩,⟨3160000,1508000,83550⟩,⟨3160000,1516000,84063⟩,⟨3160000,1528000,84757⟩,⟨3160000,1552000,86086⟩,⟨3160000,1568000,87093⟩,⟨3160000,1572000,87335⟩,⟨3160000,1576000,87619⟩,⟨3160000,1588000,88394⟩,⟨3160000,1592000,88665⟩,⟨3160000,1600000,89083⟩,⟨3160000,1608000,89599⟩,⟨3160000,1612000,89824⟩,⟨3160000,1652000,91953⟩,⟨3160000,1668000,92851⟩,⟨3160000,1688000,93907⟩,⟨3160000,1696000,94304⟩,⟨3160000,1700000,94457⟩,⟨3160000,1708000,94850⟩,⟨3160000,1728000,95867⟩,⟨3160000,1828000,100465⟩,⟨3160000,1948000,105565⟩,⟨3200000,1540000,85547⟩,⟨3200000,1556000,86481⟩]
theorem ok_r2x5 : part step2 2 (intermediate.drop 3) r2x5 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r2x6 : List Row := [⟨3200000,1560000,86713⟩,⟨3200000,1580000,88024⟩,⟨3200000,1588000,88535⟩,⟨3200000,1592000,88824⟩,⟨3200000,1616000,90066⟩,⟨3200000,1624000,90528⟩,⟨3200000,1628000,90740⟩,⟨3200000,1636000,91289⟩,⟨3200000,1656000,92397⟩,⟨3200000,1660000,92542⟩,⟨3200000,1664000,92681⟩,⟨3200000,1676000,93345⟩,⟨3200000,1680000,93659⟩,⟨3200000,1712000,95269⟩,⟨3200000,1740000,96616⟩,⟨3200000,1748000,96941⟩,⟨3200000,1768000,97964⟩,⟨3200000,1784000,98588⟩,⟨3200000,1788000,98819⟩,⟨3200000,1920000,104553⟩,⟨3240000,1472000,81683⟩,⟨3240000,1500000,83452⟩,⟨3240000,1512000,84159⟩,⟨3240000,1532000,85267⟩,⟨3240000,1544000,85933⟩,⟨3240000,1552000,86384⟩,⟨3240000,1564000,87078⟩,⟨3240000,1568000,87411⟩,⟨3240000,1584000,88456⟩,⟨3240000,1592000,88976⟩,⟨3240000,1596000,89167⟩,⟨3240000,1600000,89390⟩,⟨3240000,1620000,90491⟩,⟨3240000,1632000,91230⟩,⟨3240000,1640000,91552⟩,⟨3240000,1648000,91924⟩,⟨3240000,1720000,95716⟩,⟨3240000,1760000,97699⟩,⟨3240000,1804000,99658⟩,⟨3240000,1848000,101540⟩,⟨3280000,1480000,82251⟩,⟨3280000,1488000,82809⟩,⟨3280000,1556000,86785⟩,⟨3280000,1572000,87879⟩,⟨3280000,1576000,88139⟩,⟨3280000,1604000,89751⟩,⟨3280000,1608000,89966⟩,⟨3280000,1612000,90109⟩,⟨3280000,1624000,90866⟩,⟨3280000,1644000,91884⟩,⟨3280000,1652000,92375⟩,⟨3280000,1668000,93110⟩,⟨3280000,1684000,94092⟩,⟨3280000,1688000,94244⟩]
theorem ok_r2x6 : part step2 2 (intermediate.drop 3) r2x6 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r2x7 : List Row := [⟨3280000,1704000,95095⟩,⟨3280000,1736000,96582⟩,⟨3280000,1800000,99514⟩,⟨3280000,1836000,101194⟩,⟨3280000,1856000,101963⟩,⟨3280000,1876000,102866⟩,⟨3280000,1888000,103307⟩,⟨3320000,1492000,83258⟩,⟨3320000,1528000,85296⟩,⟨3320000,1536000,85773⟩,⟨3320000,1544000,86219⟩,⟨3320000,1560000,87174⟩,⟨3320000,1580000,88539⟩,⟨3320000,1588000,88971⟩,⟨3320000,1596000,89483⟩,⟨3320000,1604000,89906⟩,⟨3320000,1616000,90453⟩,⟨3320000,1620000,90826⟩,⟨3320000,1628000,91237⟩,⟨3320000,1636000,91529⟩,⟨3320000,1640000,91823⟩,⟨3320000,1648000,92324⟩,⟨3320000,1656000,92741⟩,⟨3320000,1660000,92932⟩,⟨3320000,1672000,93598⟩,⟨3320000,1692000,94486⟩,⟨3320000,1696000,94743⟩,⟨3320000,1708000,95361⟩,⟨3320000,1728000,96342⟩,⟨3320000,1752000,97434⟩,⟨3320000,1772000,98423⟩,⟨3320000,1812000,100210⟩,⟨3320000,1908000,104345⟩,⟨3320000,1960000,106394⟩,⟨3360000,1520000,84953⟩,⟨3360000,1532000,85677⟩,⟨3360000,1564000,87656⟩,⟨3360000,1612000,90414⟩,⟨3360000,1624000,91177⟩,⟨3360000,1628000,91332⟩,⟨3360000,1640000,92044⟩,⟨3360000,1644000,92285⟩,⟨3360000,1664000,93233⟩,⟨3360000,1668000,93541⟩,⟨3360000,1676000,93915⟩,⟨3360000,1700000,95162⟩,⟨3360000,1712000,95697⟩,⟨3360000,1720000,96032⟩,⟨3360000,1740000,96983⟩,⟨3360000,1756000,97855⟩,⟨3360000,1788000,99297⟩,⟨3360000,1820000,100562⟩,⟨3360000,1892000,103678⟩,⟨3360000,1968000,106867⟩]
theorem ok_r2x7 : part step2 2 (intermediate.drop 3) r2x7 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r2x8 : List Row := [⟨3400000,1572000,88339⟩,⟨3400000,1576000,88562⟩,⟨3400000,1592000,89450⟩,⟨3400000,1600000,89910⟩,⟨3400000,1604000,90129⟩,⟨3400000,1608000,90374⟩,⟨3400000,1612000,90586⟩,⟨3400000,1616000,90802⟩,⟨3400000,1632000,91576⟩,⟨3400000,1636000,91809⟩,⟨3400000,1648000,92466⟩,⟨3400000,1652000,92754⟩,⟨3400000,1656000,92894⟩,⟨3400000,1676000,94034⟩,⟨3400000,1684000,94314⟩,⟨3400000,1732000,96797⟩,⟨3400000,1744000,97294⟩,⟨3400000,1748000,97555⟩,⟨3400000,1780000,98853⟩,⟨3400000,1792000,99550⟩,⟨3400000,1856000,102205⟩,⟨3400000,1860000,102460⟩,⟨3440000,1504000,84410⟩,⟨3440000,1544000,86664⟩,⟨3440000,1552000,87145⟩,⟨3440000,1584000,89155⟩,⟨3440000,1592000,89631⟩,⟨3440000,1620000,91174⟩,⟨3440000,1640000,92258⟩,⟨3440000,1660000,93251⟩,⟨3440000,1664000,93522⟩,⟨3440000,1668000,93724⟩,⟨3440000,1672000,93978⟩,⟨3440000,1680000,94273⟩,⟨3440000,1688000,94668⟩,⟨3440000,1692000,94927⟩,⟨3440000,1704000,95426⟩,⟨3440000,1712000,95954⟩,⟨3440000,1724000,96470⟩,⟨3440000,1756000,98029⟩,⟨3440000,1764000,98350⟩,⟨3440000,1784000,99263⟩,⟨3440000,1796000,99869⟩,⟨3440000,1808000,100352⟩,⟨3440000,1824000,101068⟩,⟨3480000,1540000,86568⟩,⟨3480000,1616000,91118⟩,⟨3480000,1624000,91412⟩,⟨3480000,1628000,91707⟩,⟨3480000,1632000,91964⟩,⟨3480000,1636000,92205⟩,⟨3480000,1640000,92384⟩,⟨3480000,1644000,92591⟩,⟨3480000,1660000,93471⟩]
theorem ok_r2x8 : part step2 2 (intermediate.drop 3) r2x8 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r2x9 : List Row := [⟨3480000,1664000,93683⟩,⟨3480000,1684000,94619⟩,⟨3480000,1688000,94887⟩,⟨3480000,1696000,95246⟩,⟨3480000,1700000,95386⟩,⟨3480000,1704000,95622⟩,⟨3480000,1708000,95823⟩,⟨3480000,1716000,96230⟩,⟨3480000,1728000,96761⟩,⟨3480000,1736000,97188⟩,⟨3480000,1744000,97573⟩,⟨3480000,1748000,97786⟩,⟨3480000,1752000,97968⟩,⟨3480000,1768000,98637⟩,⟨3480000,1840000,101738⟩,⟨3480000,1848000,102131⟩,⟨3480000,1868000,103047⟩,⟨3480000,1916000,105095⟩,⟨3480000,1988000,108037⟩,⟨3520000,1568000,88477⟩,⟨3520000,1572000,88774⟩,⟨3520000,1580000,89222⟩,⟨3520000,1584000,89367⟩,⟨3520000,1600000,90291⟩,⟨3520000,1620000,91351⟩,⟨3520000,1644000,92689⟩,⟨3520000,1648000,92865⟩,⟨3520000,1652000,93085⟩,⟨3520000,1656000,93425⟩,⟨3520000,1664000,93741⟩,⟨3520000,1668000,93955⟩,⟨3520000,1676000,94329⟩,⟨3520000,1680000,94550⟩,⟨3520000,1688000,95045⟩,⟨3520000,1720000,96559⟩,⟨3520000,1740000,97534⟩,⟨3520000,1760000,98372⟩,⟨3520000,1776000,99183⟩,⟨3520000,1800000,100167⟩,⟨3520000,1812000,100689⟩,⟨3520000,1844000,102010⟩,⟨3520000,1900000,104498⟩,⟨3520000,1928000,105646⟩,⟨3520000,1940000,106045⟩,⟨3520000,1952000,106584⟩,⟨3560000,1612000,91163⟩,⟨3560000,1624000,91685⟩,⟨3560000,1652000,93201⟩,⟨3560000,1672000,94192⟩,⟨3560000,1684000,94902⟩,⟨3560000,1692000,95210⟩,⟨3560000,1700000,95740⟩,⟨3560000,1712000,96192⟩,⟨3560000,1716000,96390⟩]
theorem ok_r2x9 : part step2 2 (intermediate.drop 3) r2x9 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r2x10 : List Row := [⟨3560000,1724000,96847⟩,⟨3560000,1728000,96998⟩,⟨3560000,1764000,98608⟩,⟨3560000,1772000,99004⟩,⟨3560000,1788000,99797⟩,⟨3560000,1792000,99963⟩,⟨3560000,1812000,100778⟩,⟨3560000,1816000,101014⟩,⟨3560000,1828000,101474⟩,⟨3560000,1832000,101600⟩,⟨3560000,1872000,103413⟩,⟨3560000,1972000,107500⟩,⟨3600000,1556000,88073⟩,⟨3600000,1564000,88539⟩,⟨3600000,1604000,90761⟩,⟨3600000,1628000,92132⟩,⟨3600000,1632000,92300⟩,⟨3600000,1636000,92538⟩,⟨3600000,1640000,92729⟩,⟨3600000,1644000,92870⟩,⟨3600000,1648000,93127⟩,⟨3600000,1656000,93602⟩,⟨3600000,1676000,94545⟩,⟨3600000,1680000,94806⟩,⟨3600000,1696000,95567⟩,⟨3600000,1704000,96016⟩,⟨3600000,1732000,97242⟩,⟨3600000,1736000,97569⟩,⟨3600000,1744000,97925⟩,⟨3600000,1752000,98232⟩,⟨3600000,1764000,98698⟩,⟨3600000,1768000,98963⟩,⟨3600000,1780000,99526⟩,⟨3600000,1784000,99756⟩,⟨3600000,1796000,100239⟩,⟨3600000,1804000,100591⟩,⟨3600000,1820000,101294⟩,⟨3600000,1852000,102651⟩,⟨3600000,1888000,104202⟩,⟨3600000,1900000,104652⟩,⟨3640000,1600000,90667⟩,⟨3640000,1648000,93346⟩,⟨3640000,1668000,94245⟩,⟨3640000,1672000,94494⟩,⟨3640000,1688000,95262⟩,⟨3640000,1692000,95499⟩,⟨3640000,1708000,96308⟩,⟨3640000,1712000,96479⟩,⟨3640000,1716000,96640⟩,⟨3640000,1720000,96809⟩,⟨3640000,1724000,97014⟩,⟨3640000,1740000,97846⟩,⟨3640000,1748000,98162⟩,⟨3640000,1756000,98515⟩]
theorem ok_r2x10 : part step2 2 (intermediate.drop 3) r2x10 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r2x11 : List Row := [⟨3640000,1760000,98649⟩,⟨3640000,1836000,102018⟩,⟨3640000,1844000,102314⟩,⟨3640000,1848000,102471⟩,⟨3640000,1856000,102934⟩,⟨3640000,1880000,103900⟩,⟨3640000,1912000,105233⟩,⟨3640000,1944000,106525⟩,⟨3640000,1948000,106690⟩,⟨3680000,1588000,90159⟩,⟨3680000,1592000,90371⟩,⟨3680000,1620000,91863⟩,⟨3680000,1624000,92111⟩,⟨3680000,1660000,93966⟩,⟨3680000,1676000,94836⟩,⟨3680000,1680000,95056⟩,⟨3680000,1684000,95220⟩,⟨3680000,1696000,95793⟩,⟨3680000,1728000,97402⟩,⟨3680000,1764000,99063⟩,⟨3680000,1772000,99351⟩,⟨3680000,1780000,99717⟩,⟨3680000,1784000,99915⟩,⟨3680000,1792000,100204⟩,⟨3680000,1808000,100960⟩,⟨3680000,1828000,101710⟩,⟨3680000,1832000,101894⟩,⟨3680000,1860000,103212⟩,⟨3680000,1892000,104519⟩,⟨3680000,1904000,105069⟩,⟨3680000,1952000,106935⟩,⟨3720000,1616000,91789⟩,⟨3720000,1652000,93770⟩,⟨3720000,1656000,93919⟩,⟨3720000,1676000,94938⟩,⟨3720000,1700000,96067⟩,⟨3720000,1704000,96263⟩,⟨3720000,1716000,96874⟩,⟨3720000,1720000,97021⟩,⟨3720000,1732000,97626⟩,⟨3720000,1736000,97841⟩,⟨3720000,1744000,98148⟩,⟨3720000,1752000,98484⟩,⟨3720000,1760000,98882⟩,⟨3720000,1776000,99675⟩,⟨3720000,1788000,100162⟩,⟨3720000,1796000,100529⟩,⟨3720000,1804000,100894⟩,⟨3720000,1812000,101225⟩,⟨3720000,1816000,101354⟩,⟨3720000,1820000,101482⟩,⟨3720000,1824000,101669⟩,⟨3720000,1836000,102209⟩,⟨3720000,1840000,102391⟩]
theorem ok_r2x11 : part step2 2 (intermediate.drop 3) r2x11 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r2x12 : List Row := [⟨3720000,1868000,103615⟩,⟨3720000,1924000,105865⟩,⟨3720000,1932000,106141⟩,⟨3720000,1936000,106362⟩,⟨3720000,1968000,107803⟩,⟨3760000,1608000,91493⟩,⟨3760000,1660000,94157⟩,⟨3760000,1664000,94415⟩,⟨3760000,1688000,95706⟩,⟨3760000,1692000,95887⟩,⟨3760000,1708000,96591⟩,⟨3760000,1724000,97368⟩,⟨3760000,1740000,98105⟩,⟨3760000,1748000,98441⟩,⟨3760000,1756000,98840⟩,⟨3760000,1768000,99401⟩,⟨3760000,1772000,99580⟩,⟨3760000,1776000,99758⟩,⟨3760000,1816000,101412⟩,⟨3760000,1828000,101938⟩,⟨3760000,1844000,102659⟩,⟨3760000,1848000,102856⟩,⟨3760000,1876000,104055⟩,⟨3760000,1884000,104347⟩,⟨3760000,1916000,105657⟩,⟨3760000,1928000,106102⟩,⟨3760000,1956000,107328⟩,⟨3760000,1980000,108507⟩,⟨3800000,1568000,89360⟩,⟨3800000,1640000,93355⟩,⟨3800000,1644000,93582⟩,⟨3800000,1668000,94831⟩,⟨3800000,1696000,96177⟩,⟨3800000,1712000,96886⟩,⟨3800000,1716000,97020⟩,⟨3800000,1720000,97324⟩,⟨3800000,1724000,97520⟩,⟨3800000,1728000,97659⟩,⟨3800000,1756000,98979⟩,⟨3800000,1764000,99264⟩,⟨3800000,1772000,99711⟩,⟨3800000,1792000,100486⟩,⟨3800000,1800000,100876⟩,⟨3800000,1808000,101183⟩,⟨3800000,1820000,101628⟩,⟨3800000,1824000,101812⟩,⟨3800000,1832000,102194⟩,⟨3800000,1852000,103131⟩,⟨3800000,1860000,103382⟩,⟨3800000,1864000,103576⟩,⟨3800000,1868000,103768⟩,⟨3800000,1872000,103892⟩,⟨3800000,1896000,104987⟩,⟨3800000,1960000,107650⟩]
theorem ok_r2x12 : part step2 2 (intermediate.drop 3) r2x12 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r2x13 : List Row := [⟨3800000,1992000,109033⟩,⟨3840000,1632000,92978⟩,⟨3840000,1680000,95522⟩,⟨3840000,1704000,96637⟩,⟨3840000,1708000,96787⟩,⟨3840000,1744000,98396⟩,⟨3840000,1752000,98796⟩,⟨3840000,1760000,99221⟩,⟨3840000,1768000,99587⟩,⟨3840000,1780000,100076⟩,⟨3840000,1784000,100208⟩,⟨3840000,1788000,100443⟩,⟨3840000,1796000,100810⟩,⟨3840000,1804000,101140⟩,⟨3840000,1808000,101271⟩,⟨3840000,1812000,101400⟩,⟨3840000,1828000,102152⟩,⟨3840000,1836000,102493⟩,⟨3840000,1844000,102815⟩,⟨3840000,1856000,103341⟩,⟨3840000,1876000,104173⟩,⟨3840000,1880000,104380⟩,⟨3840000,1884000,104524⟩,⟨3840000,1888000,104700⟩,⟨3840000,1900000,105214⟩,⟨3840000,1904000,105375⟩,⟨3840000,1908000,105502⟩,⟨3840000,1940000,106808⟩,⟨3840000,1948000,107175⟩,⟨3840000,1972000,108228⟩,⟨3880000,1648000,93922⟩,⟨3880000,1664000,94800⟩,⟨3880000,1700000,96592⟩,⟨3880000,1712000,97025⟩,⟨3880000,1716000,97357⟩,⟨3880000,1732000,98016⟩,⟨3880000,1740000,98351⟩,⟨3880000,1748000,98753⟩,⟨3880000,1760000,99313⟩,⟨3880000,1776000,100032⟩,⟨3880000,1784000,100386⟩,⟨3880000,1792000,100751⟩,⟨3880000,1800000,101085⟩,⟨3880000,1812000,101476⟩,⟨3880000,1816000,101673⟩,⟨3880000,1820000,101855⟩,⟨3880000,1824000,101996⟩,⟨3880000,1828000,102211⟩,⟨3880000,1832000,102450⟩,⟨3880000,1840000,102773⟩,⟨3880000,1848000,103100⟩,⟨3880000,1856000,103494⟩,⟨3880000,1860000,103684⟩,⟨3880000,1868000,104006⟩]
theorem ok_r2x13 : part step2 2 (intermediate.drop 3) r2x13 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r2x14 : List Row := [⟨3880000,1880000,104460⟩,⟨3880000,1892000,104954⟩,⟨3880000,1912000,105742⟩,⟨3880000,1920000,106020⟩,⟨3880000,1924000,106241⟩,⟨3880000,1932000,106589⟩,⟨3880000,1980000,108742⟩,⟨3920000,1672000,95276⟩,⟨3920000,1692000,96260⟩,⟨3920000,1752000,99023⟩,⟨3920000,1764000,99620⟩,⟨3920000,1804000,101281⟩,⟨3920000,1816000,101812⟩,⟨3920000,1820000,101946⟩,⟨3920000,1832000,102534⟩,⟨3920000,1836000,102730⟩,⟨3920000,1844000,103057⟩,⟨3920000,1848000,103182⟩,⟨3920000,1852000,103367⟩,⟨3920000,1864000,103932⟩,⟨3920000,1868000,104087⟩,⟨3920000,1872000,104219⟩,⟨3920000,1884000,104771⟩,⟨3920000,1912000,105827⟩,⟨3920000,1928000,106491⟩,⟨3920000,1944000,107200⟩,⟨3920000,1952000,107607⟩,⟨3920000,1956000,107759⟩,⟨3920000,1968000,108386⟩,⟨3960000,1688000,96214⟩,⟨3960000,1692000,96375⟩,⟨3960000,1728000,98026⟩,⟨3960000,1732000,98166⟩,⟨3960000,1768000,99829⟩,⟨3960000,1776000,100119⟩,⟨3960000,1780000,100354⟩,⟨3960000,1788000,100744⟩,⟨3960000,1808000,101500⟩,⟨3960000,1812000,101682⟩,⟨3960000,1820000,102066⟩,⟨3960000,1824000,102223⟩,⟨3960000,1828000,102409⟩,⟨3960000,1840000,103001⟩,⟨3960000,1856000,103642⟩,⟨3960000,1872000,104308⟩,⟨3960000,1876000,104437⟩,⟨3960000,1884000,104859⟩,⟨3960000,1896000,105319⟩,⟨3960000,1900000,105448⟩,⟨3960000,1904000,105575⟩,⟨3960000,1908000,105720⟩,⟨3960000,1960000,107981⟩,⟨3960000,1972000,108601⟩,⟨3960000,1988000,109459⟩]
theorem ok_r2x14 : part step2 2 (intermediate.drop 3) r2x14 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r2x15 : List Row := [⟨4000000,1652000,94540⟩,⟨4000000,1720000,97751⟩,⟨4000000,1724000,97922⟩,⟨4000000,1744000,98866⟩,⟨4000000,1772000,100075⟩,⟨4000000,1784000,100677⟩,⟨4000000,1788000,100808⟩,⟨4000000,1792000,101005⟩,⟨4000000,1796000,101138⟩,⟨4000000,1804000,101456⟩,⟨4000000,1816000,101994⟩,⟨4000000,1820000,102180⟩,⟨4000000,1824000,102363⟩,⟨4000000,1832000,102686⟩,⟨4000000,1836000,102814⟩,⟨4000000,1840000,103087⟩,⟨4000000,1844000,103214⟩,⟨4000000,1848000,103408⟩,⟨4000000,1852000,103598⟩,⟨4000000,1856000,103725⟩,⟨4000000,1860000,103923⟩,⟨4000000,1880000,104757⟩,⟨4000000,1888000,105063⟩,⟨4000000,1892000,105246⟩,⟨4000000,1916000,106155⟩,⟨4000000,1920000,106376⟩,⟨4000000,1936000,107051⟩,⟨4000000,1944000,107325⟩,⟨4000000,1948000,107608⟩,⟨4000000,1964000,108368⟩,⟨4000000,1976000,108944⟩,⟨4000000,1980000,109052⟩,⟨4040000,1656000,94797⟩,⟨4040000,1676000,95792⟩,⟨4040000,1684000,96166⟩,⟨4040000,1700000,96883⟩,⟨4040000,1708000,97354⟩,⟨4040000,1712000,97566⟩,⟨4040000,1716000,97704⟩,⟨4040000,1736000,98615⟩,⟨4040000,1748000,99174⟩,⟨4040000,1752000,99396⟩,⟨4040000,1756000,99535⟩,⟨4040000,1764000,99895⟩,⟨4040000,1776000,100397⟩,⟨4040000,1780000,100618⟩,⟨4040000,1792000,101082⟩,⟨4040000,1800000,101345⟩,⟨4040000,1808000,101723⟩,⟨4040000,1812000,101865⟩,⟨4040000,1820000,102318⟩,⟨4040000,1828000,102641⟩,⟨4040000,1836000,102970⟩,⟨4040000,1844000,103364⟩]
theorem ok_r2x15 : part step2 2 (intermediate.drop 3) r2x15 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r2x16 : List Row := [⟨4040000,1848000,103554⟩,⟨4040000,1856000,103878⟩,⟨4040000,1864000,104147⟩,⟨4040000,1868000,104335⟩,⟨4040000,1872000,104529⟩,⟨4040000,1876000,104688⟩,⟨4040000,1896000,105474⟩,⟨4040000,1900000,105602⟩,⟨4040000,1904000,105739⟩,⟨4040000,1908000,105891⟩,⟨4040000,1912000,106090⟩,⟨4040000,1924000,106607⟩,⟨4040000,1928000,106743⟩,⟨4040000,1984000,109468⟩,⟨4080000,1704000,97307⟩,⟨4080000,1772000,100260⟩,⟨4080000,1824000,102597⟩,⟨4080000,1832000,102925⟩,⟨4080000,1852000,103802⟩,⟨4080000,1860000,104083⟩,⟨4080000,1864000,104215⟩,⟨4080000,1880000,104896⟩,⟨4080000,1884000,105038⟩,⟨4080000,1888000,105230⟩,⟨4080000,1892000,105365⟩,⟨4080000,1912000,106197⟩,⟨4080000,1916000,106362⟩,⟨4080000,1928000,106799⟩,⟨4080000,1932000,107064⟩,⟨4080000,1940000,107474⟩,⟨4080000,1948000,107800⟩,⟨4080000,1956000,108257⟩,⟨4080000,1976000,109037⟩,⟨4120000,1740000,98984⟩,⟨4120000,1784000,100909⟩,⟨4120000,1796000,101363⟩,⟨4120000,1804000,101676⟩,⟨4120000,1808000,101930⟩,⟨4120000,1816000,102273⟩,⟨4120000,1828000,102865⟩,⟨4120000,1836000,103125⟩,⟨4120000,1840000,103318⟩,⟨4120000,1844000,103508⟩,⟨4120000,1860000,104172⟩,⟨4120000,1868000,104480⟩,⟨4120000,1872000,104724⟩,⟨4120000,1880000,104995⟩,⟨4120000,1884000,105183⟩,⟨4120000,1888000,105314⟩,⟨4120000,1896000,105585⟩,⟨4120000,1900000,105715⟩,⟨4120000,1908000,106066⟩,⟨4120000,1916000,106476⟩,⟨4120000,1920000,106603⟩]
theorem ok_r2x16 : part step2 2 (intermediate.drop 3) r2x16 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r2x17 : List Row := [⟨4120000,1936000,107403⟩,⟨4120000,1960000,108483⟩,⟨4120000,1980000,109575⟩,⟨4160000,1728000,98518⟩,⟨4160000,1732000,98724⟩,⟨4160000,1760000,99934⟩,⟨4160000,1764000,100166⟩,⟨4160000,1772000,100536⟩,⟨4160000,1784000,100998⟩,⟨4160000,1800000,101631⟩,⟨4160000,1804000,101855⟩,⟨4160000,1808000,102043⟩,⟨4160000,1812000,102225⟩,⟨4160000,1820000,102549⟩,⟨4160000,1848000,103788⟩,⟨4160000,1856000,104123⟩,⟨4160000,1864000,104436⟩,⟨4160000,1868000,104620⟩,⟨4160000,1872000,104750⟩,⟨4160000,1876000,104928⟩,⟨4160000,1888000,105388⟩,⟨4160000,1892000,105518⟩,⟨4160000,1900000,105800⟩,⟨4160000,1904000,106022⟩,⟨4160000,1908000,106214⟩,⟨4160000,1912000,106372⟩,⟨4160000,1924000,106921⟩,⟨4160000,1928000,107061⟩,⟨4160000,1936000,107481⟩,⟨4160000,1940000,107601⟩,⟨4160000,1944000,107780⟩,⟨4160000,1952000,108237⟩,⟨4160000,1964000,108824⟩,⟨4160000,1996000,110594⟩,⟨4200000,1720000,98203⟩,⟨4200000,1832000,103141⟩,⟨4200000,1844000,103711⟩,⟨4200000,1864000,104539⟩,⟨4200000,1868000,104671⟩,⟨4200000,1880000,105169⟩,⟨4200000,1884000,105306⟩,⟨4200000,1896000,105756⟩,⟨4200000,1916000,106604⟩,⟨4200000,1920000,106729⟩,⟨4200000,1932000,107406⟩,⟨4200000,1948000,108192⟩,⟨4200000,1992000,110594⟩,⟨4240000,1744000,99465⟩,⟨4240000,1748000,99606⟩,⟨4240000,1788000,101267⟩,⟨4240000,1792000,101448⟩,⟨4240000,1848000,103941⟩,⟨4240000,1852000,104074⟩,⟨4240000,1860000,104401⟩]
theorem ok_r2x17 : part step2 2 (intermediate.drop 3) r2x17 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r2x18 : List Row := [⟨4240000,1872000,104899⟩,⟨4240000,1876000,105084⟩,⟨4240000,1892000,105620⟩,⟨4240000,1900000,106046⟩,⟨4240000,1904000,106226⟩,⟨4240000,1908000,106397⟩,⟨4240000,1920000,106921⟩,⟨4240000,1928000,107314⟩,⟨4240000,1940000,107782⟩,⟨4240000,1952000,108403⟩,⟨4240000,1968000,109281⟩,⟨4240000,1988000,110594⟩,⟨4280000,1796000,101788⟩,⟨4280000,1836000,103497⟩,⟨4280000,1840000,103694⟩,⟨4280000,1844000,103823⟩,⟨4280000,1856000,104339⟩,⟨4280000,1880000,105303⟩,⟨4280000,1888000,105575⟩,⟨4280000,1892000,105705⟩,⟨4280000,1896000,105927⟩,⟨4280000,1900000,106150⟩,⟨4280000,1904000,106279⟩,⟨4280000,1908000,106456⟩,⟨4280000,1912000,106584⟩,⟨4280000,1916000,106830⟩,⟨4280000,1920000,106973⟩,⟨4280000,1924000,107262⟩,⟨4280000,1932000,107514⟩,⟨4280000,1936000,107711⟩,⟨4280000,1944000,108170⟩,⟨4280000,1956000,108747⟩,⟨4280000,1972000,109799⟩,⟨4280000,1984000,110594⟩,⟨4320000,1736000,99283⟩,⟨4320000,1776000,100974⟩,⟨4320000,1816000,102736⟩,⟨4320000,1860000,104580⟩,⟨4320000,1876000,105243⟩,⟨4320000,1884000,105507⟩,⟨4320000,1888000,105660⟩,⟨4320000,1892000,105882⟩,⟨4320000,1916000,106920⟩,⟨4320000,1940000,108105⟩,⟨4320000,1960000,108915⟩,⟨4320000,1980000,110594⟩,⟨4360000,1696000,97547⟩,⟨4360000,1812000,102687⟩,⟨4360000,1824000,103127⟩,⟨4360000,1864000,104800⟩,⟨4360000,1884000,105614⟩,⟨4360000,1896000,106130⟩,⟨4360000,1912000,106845⟩,⟨4360000,1936000,108052⟩]
theorem ok_r2x18 : part step2 2 (intermediate.drop 3) r2x18 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r2x19 : List Row := [⟨4360000,1948000,108622⟩,⟨4360000,1964000,109597⟩,⟨4360000,1976000,110269⟩,⟨4400000,1760000,100471⟩,⟨4400000,1764000,100656⟩,⟨4400000,1800000,102162⟩,⟨4400000,1804000,102441⟩,⟨4400000,1808000,102619⟩,⟨4400000,1832000,103607⟩,⟨4400000,1836000,103791⟩,⟨4400000,1868000,105069⟩,⟨4400000,1872000,105203⟩,⟨4400000,1892000,106083⟩,⟨4400000,1900000,106379⟩,⟨4400000,1904000,106507⟩,⟨4400000,1908000,106735⟩,⟨4400000,1916000,107174⟩,⟨4400000,1928000,107639⟩,⟨4400000,1992000,111058⟩,⟨4440000,1756000,100399⟩,⟨4440000,1796000,102112⟩,⟨4440000,1820000,103219⟩,⟨4440000,1856000,104684⟩,⟨4440000,1888000,106004⟩,⟨4440000,1896000,106302⟩,⟨4440000,1900000,106432⟩,⟨4440000,1904000,106688⟩,⟨4440000,1920000,107377⟩,⟨4440000,1932000,108027⟩,⟨4440000,1940000,108345⟩,⟨4440000,1956000,109340⟩,⟨4480000,1788000,101928⟩,⟨4480000,1852000,104563⟩,⟨4480000,1880000,105717⟩,⟨4480000,1928000,107969⟩,⟨4520000,1812000,102977⟩,⟨4520000,1924000,107904⟩,⟨4520000,1936000,108302⟩,⟨4520000,1952000,109466⟩,⟨4560000,1776000,101531⟩,⟨4560000,1876000,105679⟩,⟨4560000,1884000,106087⟩,⟨4560000,1912000,107281⟩,⟨4560000,1960000,110119⟩,⟨4560000,1972000,111058⟩,⟨4600000,1840000,104352⟩,⟨4600000,1916000,107607⟩,⟨4640000,1908000,107342⟩,⟨4640000,1944000,109398⟩,⟨4680000,1948000,110013⟩,⟨4720000,1816000,103609⟩,⟨4720000,1896000,107004⟩,⟨4720000,1928000,108508⟩,⟨4720000,1940000,109503⟩]
theorem ok_r2x19 : part step2 2 (intermediate.drop 3) r2x19 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r2x20 : List Row := [⟨4760000,1932000,108943⟩,⟨4800000,1856000,105385⟩,⟨4840000,1964000,111479⟩,⟨4960000,1860000,105867⟩]
theorem ok_r2x20 : part step2 2 (intermediate.drop 3) r2x20 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r3x0 : List Row := [⟨2760000,2212000,83666⟩,⟨2800000,2248000,87261⟩,⟨2840000,2224000,86019⟩,⟨2880000,2304000,90836⟩,⟨2880000,2332000,91996⟩,⟨2920000,2384000,95289⟩,⟨3000000,2292000,90836⟩,⟨3000000,2376000,95289⟩,⟨3040000,2432000,97910⟩,⟨3080000,2484000,100465⟩,⟨3080000,2536000,102768⟩,⟨3160000,2276000,90804⟩,⟨3160000,2360000,94493⟩,⟨3160000,2608000,105389⟩,⟨3240000,2216000,87201⟩,⟨3240000,2272000,90836⟩,⟨3240000,2356000,95289⟩,⟨3240000,2644000,107494⟩,⟨3240000,2724000,109246⟩,⟨3280000,2268000,90749⟩,⟨3280000,2464000,100242⟩,⟨3320000,2212000,87195⟩,⟨3320000,2264000,90702⟩,⟨3320000,2348000,95289⟩,⟨3320000,2408000,97843⟩,⟨3360000,2260000,90532⟩,⟨3360000,2344000,95213⟩,⟨3360000,2760000,111058⟩,⟨3400000,2256000,90501⟩,⟨3400000,2340000,95128⟩,⟨3400000,2400000,97716⟩,⟨3400000,2556000,104428⟩,⟨3440000,2252000,90430⟩,⟨3440000,2280000,91996⟩,⟨3440000,2336000,95044⟩,⟨3440000,2448000,100013⟩,⟨3440000,2504000,102427⟩,⟨3440000,2856000,114366⟩,⟨3480000,2248000,90278⟩,⟨3480000,2392000,97656⟩,⟨3480000,2580000,105389⟩,⟨3480000,2672000,108723⟩,⟨3480000,2940000,117277⟩,⟨3520000,2464000,100813⟩,⟨3520000,2744000,111058⟩,⟨3520000,2788000,112588⟩,⟨3560000,2240000,90157⟩,⟨3560000,2324000,94228⟩,⟨3560000,2376000,96962⟩,⟨3560000,2500000,102602⟩,⟨3560000,2868000,114986⟩,⟨3600000,2236000,90019⟩,⟨3600000,2320000,94195⟩,⟨3600000,2432000,99675⟩]
theorem ok_r3x0 : part step2 3 (intermediate.drop 4) r3x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r3x1 : List Row := [⟨3600000,2608000,107160⟩,⟨3640000,2420000,99326⟩,⟨3640000,2716000,110418⟩,⟨3640000,2796000,113209⟩,⟨3640000,2908000,116712⟩,⟨3680000,2480000,101968⟩,⟨3680000,2528000,104084⟩,⟨3680000,2652000,108723⟩,⟨3720000,2308000,94013⟩,⟨3720000,2360000,96948⟩,⟨3720000,2412000,99138⟩,⟨3720000,2596000,106434⟩,⟨3760000,2692000,109799⟩,⟨3760000,2876000,115943⟩,⟨3800000,2472000,101927⟩,⟨3800000,2520000,104030⟩,⟨3800000,2668000,109246⟩,⟨3800000,2688000,109799⟩,⟨3800000,2704000,110418⟩,⟨3800000,2748000,111948⟩,⟨3800000,2840000,114946⟩,⟨3840000,2356000,96268⟩,⟨3840000,2436000,100598⟩,⟨3840000,2468000,101879⟩,⟨3840000,2488000,102768⟩,⟨3840000,2548000,105232⟩,⟨3840000,2588000,106815⟩,⟨3840000,2604000,107494⟩,⟨3840000,2804000,113879⟩,⟨3840000,2936000,118083⟩,⟨3880000,2512000,103893⟩,⟨3880000,2584000,106784⟩,⟨3880000,2600000,107486⟩,⟨3880000,2636000,108618⟩,⟨3880000,2712000,111058⟩,⟨3920000,2292000,93129⟩,⟨3920000,2404000,99395⟩,⟨3920000,2580000,106752⟩,⟨3920000,2584000,106985⟩,⟨3920000,2772000,113209⟩,⟨3960000,2344000,96072⟩,⟨3960000,2516000,104308⟩,⟨3960000,2576000,106662⟩,⟨3960000,2628000,108503⟩,⟨3960000,2768000,113209⟩,⟨3960000,2992000,120553⟩,⟨4000000,2328000,95136⟩,⟨4000000,2452000,101693⟩,⟨4000000,2492000,103264⟩,⟨4000000,2528000,104853⟩,⟨4000000,2564000,106332⟩,⟨4000000,2656000,109774⟩,⟨4000000,2672000,110418⟩,⟨4000000,2688000,111058⟩]
theorem ok_r3x1 : part step2 3 (intermediate.drop 4) r3x1 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r3x2 : List Row := [⟨4000000,2732000,112588⟩,⟨4000000,2792000,114366⟩,⟨4000000,2808000,114946⟩,⟨4000000,2852000,116414⟩,⟨4000000,2872000,116994⟩,⟨4000000,2932000,118923⟩,⟨4000000,2944000,119474⟩,⟨4040000,2384000,98835⟩,⟨4040000,2488000,103160⟩,⟨4040000,2608000,107969⟩,⟨4040000,2652000,109694⟩,⟨4040000,2700000,111479⟩,⟨4040000,2728000,112588⟩,⟨4040000,2772000,113879⟩,⟨4040000,2820000,115471⟩,⟨4040000,2888000,117747⟩,⟨4080000,2368000,97871⟩,⟨4080000,2500000,103882⟩,⟨4080000,2528000,105065⟩,⟨4080000,2552000,106084⟩,⟨4080000,2632000,108917⟩,⟨4120000,2424000,100758⟩,⟨4120000,2444000,101628⟩,⟨4120000,2476000,102895⟩,⟨4120000,2548000,106017⟩,⟨4120000,2560000,106452⟩,⟨4120000,2644000,109595⟩,⟨4120000,2844000,116443⟩,⟨4120000,2904000,118303⟩,⟨4120000,2912000,118640⟩,⟨4120000,2948000,120058⟩,⟨4160000,2464000,102650⟩,⟨4160000,2572000,107040⟩,⟨4160000,2620000,108552⟩,⟨4160000,2704000,111948⟩,⟨4160000,2740000,113209⟩,⟨4160000,2828000,115943⟩,⟨4200000,2412000,100408⟩,⟨4200000,2520000,104994⟩,⟨4200000,2532000,105389⟩,⟨4200000,2576000,107278⟩,⟨4200000,2656000,110418⟩,⟨4200000,2672000,110966⟩,⟨4200000,2780000,114542⟩,⟨4200000,2876000,117747⟩,⟨4240000,2432000,101399⟩,⟨4240000,2564000,106964⟩,⟨4240000,2596000,107935⟩,⟨4240000,2604000,108235⟩,⟨4240000,2636000,109528⟩,⟨4240000,2696000,111948⟩,⟨4240000,2756000,113879⟩,⟨4240000,2788000,114946⟩,⟨4240000,2860000,117277⟩]
theorem ok_r3x2 : part step2 3 (intermediate.drop 4) r3x2 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r3x3 : List Row := [⟨4280000,2512000,104855⟩,⟨4280000,2536000,105894⟩,⟨4280000,2616000,108696⟩,⟨4280000,2620000,108904⟩,⟨4280000,2664000,110901⟩,⟨4280000,2680000,111391⟩,⟨4280000,2712000,112585⟩,⟨4280000,2728000,113209⟩,⟨4280000,2752000,113879⟩,⟨4280000,2800000,115471⟩,⟨4280000,2920000,119474⟩,⟨4280000,2952000,120553⟩,⟨4280000,2984000,121421⟩,⟨4280000,2996000,121831⟩,⟨4320000,2584000,107601⟩,⟨4320000,2624000,109243⟩,⟨4320000,2648000,110373⟩,⟨4320000,2676000,111358⟩,⟨4320000,2704000,112469⟩,⟨4320000,2764000,114366⟩,⟨4320000,2796000,115471⟩,⟨4320000,2824000,116414⟩,⟨4320000,2844000,116994⟩,⟨4320000,2880000,118083⟩,⟨4320000,2912000,119210⟩,⟨4360000,2504000,104782⟩,⟨4360000,2544000,106305⟩,⟨4360000,2640000,110114⟩,⟨4360000,2656000,110751⟩,⟨4360000,2744000,113879⟩,⟨4360000,2808000,115943⟩,⟨4360000,2820000,116414⟩,⟨4360000,2848000,117277⟩,⟨4400000,2448000,102460⟩,⟨4400000,2484000,104024⟩,⟨4400000,2552000,106847⟩,⟨4400000,2584000,107756⟩,⟨4400000,2608000,108722⟩,⟨4400000,2660000,110997⟩,⟨4400000,2684000,111856⟩,⟨4400000,2696000,112230⟩,⟨4400000,2716000,113087⟩,⟨4400000,2760000,114542⟩,⟨4400000,2772000,114946⟩,⟨4400000,2828000,116712⟩,⟨4400000,2868000,117958⟩,⟨4400000,2896000,118923⟩,⟨4400000,2924000,120058⟩,⟨4400000,2964000,121097⟩,⟨4440000,2380000,99506⟩,⟨4440000,2524000,105789⟩,⟨4440000,2600000,108383⟩,⟨4440000,2604000,108589⟩,⟨4440000,2616000,109177⟩]
theorem ok_r3x3 : part step2 3 (intermediate.drop 4) r3x3 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r3x4 : List Row := [⟨4440000,2628000,109790⟩,⟨4440000,2692000,112197⟩,⟨4440000,2736000,113879⟩,⟨4440000,2752000,114366⟩,⟨4440000,2784000,115471⟩,⟨4440000,2832000,116994⟩,⟨4440000,2852000,117747⟩,⟨4440000,2884000,118640⟩,⟨4480000,2468000,103494⟩,⟨4480000,2540000,106414⟩,⟨4480000,2568000,107391⟩,⟨4480000,2576000,107685⟩,⟨4480000,2588000,108113⟩,⟨4480000,2612000,109142⟩,⟨4480000,2628000,109950⟩,⟨4480000,2664000,111257⟩,⟨4480000,2708000,112976⟩,⟨4480000,2732000,113879⟩,⟨4480000,2780000,115471⟩,⟨4480000,2796000,115943⟩,⟨4480000,2808000,116414⟩,⟨4480000,2912000,119958⟩,⟨4480000,2928000,120124⟩,⟨4480000,2932000,120553⟩,⟨4480000,2940000,120664⟩,⟨4480000,2956000,121097⟩,⟨4520000,2560000,107183⟩,⟨4520000,2644000,110656⟩,⟨4520000,2648000,110764⟩,⟨4520000,2672000,111592⟩,⟨4520000,2676000,111789⟩,⟨4520000,2728000,113879⟩,⟨4520000,2744000,114366⟩,⟨4520000,2748000,114542⟩,⟨4520000,2760000,114946⟩,⟨4520000,2768000,114986⟩,⟨4520000,2792000,115943⟩,⟨4520000,2808000,116443⟩,⟨4520000,2816000,116712⟩,⟨4520000,2832000,117277⟩,⟨4520000,2844000,117742⟩,⟨4520000,2864000,118303⟩,⟨4520000,2888000,119055⟩,⟨4520000,2896000,119474⟩,⟨4520000,2908000,119842⟩,⟨4520000,2972000,121831⟩,⟨4560000,2492000,104729⟩,⟨4560000,2580000,107998⟩,⟨4560000,2604000,108905⟩,⟨4560000,2620000,109724⟩,⟨4560000,2636000,110403⟩,⟨4560000,2668000,111504⟩,⟨4560000,2680000,112045⟩,⟨4560000,2688000,112340⟩]
theorem ok_r3x4 : part step2 3 (intermediate.drop 4) r3x4 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r3x5 : List Row := [⟨4560000,2700000,112909⟩,⟨4560000,2708000,113140⟩,⟨4560000,2724000,113724⟩,⟨4560000,2772000,115471⟩,⟨4560000,2788000,115943⟩,⟨4560000,2820000,116957⟩,⟨4560000,2856000,118083⟩,⟨4560000,2872000,118618⟩,⟨4560000,2876000,118711⟩,⟨4560000,2880000,118923⟩,⟨4600000,2508000,105488⟩,⟨4600000,2548000,107004⟩,⟨4600000,2592000,108370⟩,⟨4600000,2596000,108622⟩,⟨4600000,2612000,109423⟩,⟨4600000,2628000,110196⟩,⟨4600000,2652000,111096⟩,⟨4600000,2684000,112306⟩,⟨4600000,2720000,113724⟩,⟨4600000,2736000,114236⟩,⟨4600000,2752000,114761⟩,⟨4600000,2784000,115943⟩,⟨4600000,2796000,116364⟩,⟨4600000,2836000,117570⟩,⟨4600000,2952000,121421⟩,⟨4640000,2536000,106719⟩,⟨4640000,2564000,107569⟩,⟨4640000,2608000,109275⟩,⟨4640000,2616000,109839⟩,⟨4640000,2660000,111433⟩,⟨4640000,2688000,112565⟩,⟨4640000,2992000,122734⟩,⟨4680000,2588000,108545⟩,⟨4680000,2600000,109074⟩,⟨4680000,2620000,110064⟩,⟨4680000,2632000,110558⟩,⟨4680000,2664000,111684⟩,⟨4680000,2672000,111976⟩,⟨4680000,2692000,112844⟩,⟨4680000,2716000,113724⟩,⟨4680000,2732000,114236⟩,⟨4680000,2740000,114542⟩,⟨4680000,2764000,115249⟩,⟨4680000,2780000,115943⟩,⟨4680000,2792000,116364⟩,⟨4680000,2804000,116690⟩,⟨4680000,2828000,117277⟩,⟨4680000,2832000,117570⟩,⟨4680000,2848000,118047⟩,⟨4680000,2860000,118370⟩,⟨4680000,2864000,118501⟩,⟨4680000,2892000,119500⟩,⟨4680000,2920000,120340⟩,⟨4680000,2936000,121036⟩]
theorem ok_r3x5 : part step2 3 (intermediate.drop 4) r3x5 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r3x6 : List Row := [⟨4680000,2944000,121362⟩,⟨4680000,2956000,121831⟩,⟨4680000,2972000,122290⟩,⟨4720000,2568000,107885⟩,⟨4720000,2624000,110292⟩,⟨4720000,2640000,110886⟩,⟨4720000,2656000,111397⟩,⟨4720000,2676000,112237⟩,⟨4720000,2696000,113093⟩,⟨4720000,2712000,113724⟩,⟨4720000,2728000,114236⟩,⟨4720000,2736000,114542⟩,⟨4720000,2752000,114986⟩,⟨4720000,2760000,115249⟩,⟨4720000,2776000,115943⟩,⟨4720000,2788000,116364⟩,⟨4720000,2796000,116443⟩,⟨4720000,2800000,116690⟩,⟨4720000,2808000,116957⟩,⟨4720000,2816000,117235⟩,⟨4720000,2840000,117864⟩,⟨4720000,2852000,118250⟩,⟨4720000,2868000,118819⟩,⟨4720000,2872000,118940⟩,⟨4720000,2884000,119333⟩,⟨4720000,2900000,119842⟩,⟨4720000,2920000,120485⟩,⟨4760000,2520000,106116⟩,⟨4760000,2556000,107487⟩,⟨4760000,2580000,108259⟩,⟨4760000,2592000,108964⟩,⟨4760000,2600000,109264⟩,⟨4760000,2608000,109762⟩,⟨4760000,2628000,110525⟩,⟨4760000,2644000,111078⟩,⟨4760000,2648000,111169⟩,⟨4760000,2668000,111993⟩,⟨4760000,2676000,112289⟩,⟨4760000,2680000,112504⟩,⟨4760000,2708000,113724⟩,⟨4760000,2724000,114236⟩,⟨4760000,2740000,114761⟩,⟨4760000,2756000,115249⟩,⟨4760000,2760000,115471⟩,⟨4760000,2772000,115943⟩,⟨4760000,2784000,116364⟩,⟨4760000,2804000,116957⟩,⟨4760000,2812000,117235⟩,⟨4760000,2824000,117570⟩,⟨4760000,2832000,117742⟩,⟨4760000,2844000,118131⟩,⟨4760000,2856000,118501⟩,⟨4760000,2864000,118819⟩,⟨4760000,2880000,119333⟩]
theorem ok_r3x6 : part step2 3 (intermediate.drop 4) r3x6 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r3x7 : List Row := [⟨4760000,2884000,119474⟩,⟨4760000,2896000,119842⟩,⟨4760000,2900000,119986⟩,⟨4760000,2912000,120340⟩,⟨4760000,2924000,120721⟩,⟨4760000,2952000,121831⟩,⟨4760000,2968000,122290⟩,⟨4760000,2984000,122734⟩,⟨4800000,2456000,103545⟩,⟨4800000,2604000,109584⟩,⟨4800000,2652000,111415⟩,⟨4800000,2656000,111612⟩,⟨4800000,2672000,112253⟩,⟨4800000,2684000,112776⟩,⟨4800000,2704000,113692⟩,⟨4800000,2720000,114236⟩,⟨4800000,2728000,114542⟩,⟨4800000,2736000,114761⟩,⟨4800000,2744000,114986⟩,⟨4800000,2768000,115943⟩,⟨4800000,2780000,116364⟩,⟨4800000,2788000,116443⟩,⟨4800000,2792000,116690⟩,⟨4800000,2800000,116957⟩,⟨4800000,2808000,117235⟩,⟨4800000,2820000,117570⟩,⟨4800000,2836000,118047⟩,⟨4800000,2840000,118131⟩,⟨4800000,2848000,118303⟩,⟨4800000,2852000,118501⟩,⟨4800000,2856000,118618⟩,⟨4800000,2860000,118819⟩,⟨4800000,2868000,119055⟩,⟨4800000,2876000,119333⟩,⟨4800000,2888000,119742⟩,⟨4800000,2904000,120150⟩,⟨4800000,2908000,120340⟩,⟨4800000,2912000,120485⟩,⟨4800000,2916000,120664⟩,⟨4800000,2928000,121036⟩,⟨4800000,2932000,121097⟩,⟨4800000,2936000,121421⟩,⟨4800000,2948000,121831⟩,⟨4800000,2964000,122290⟩,⟨4800000,2980000,122734⟩,⟨4800000,2992000,122958⟩,⟨4840000,2556000,107626⟩,⟨4840000,2576000,108428⟩,⟨4840000,2592000,109121⟩,⟨4840000,2632000,110818⟩,⟨4840000,2660000,111868⟩,⟨4840000,2688000,113027⟩,⟨4840000,2700000,113454⟩,⟨4840000,2716000,114236⟩]
theorem ok_r3x7 : part step2 3 (intermediate.drop 4) r3x7 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r3x8 : List Row := [⟨4840000,2748000,115249⟩,⟨4840000,2764000,115651⟩,⟨4840000,2816000,117460⟩,⟨4840000,2828000,117742⟩,⟨4840000,2880000,119541⟩,⟨4840000,2924000,121036⟩,⟨4840000,2944000,121831⟩,⟨4840000,2960000,122290⟩,⟨4840000,2976000,122734⟩,⟨4880000,2516000,106177⟩,⟨4880000,2572000,108278⟩,⟨4880000,2576000,108489⟩,⟨4880000,2580000,108685⟩,⟨4880000,2612000,110136⟩,⟨4880000,2628000,110780⟩,⟨4880000,2636000,111002⟩,⟨4880000,2664000,112130⟩,⟨4880000,2712000,114236⟩,⟨4880000,2724000,114542⟩,⟨4880000,2740000,114986⟩,⟨4880000,2752000,115471⟩,⟨4880000,2776000,116364⟩,⟨4880000,2784000,116690⟩,⟨4880000,2796000,116957⟩,⟨4880000,2804000,117235⟩,⟨4880000,2812000,117460⟩,⟨4880000,2816000,117570⟩,⟨4880000,2824000,117742⟩,⟨4880000,2828000,117864⟩,⟨4880000,2832000,118047⟩,⟨4880000,2844000,118370⟩,⟨4880000,2848000,118501⟩,⟨4880000,2852000,118618⟩,⟨4880000,2856000,118819⟩,⟨4880000,2864000,119055⟩,⟨4880000,2872000,119333⟩,⟨4880000,2876000,119541⟩,⟨4880000,2880000,119604⟩,⟨4880000,2884000,119742⟩,⟨4880000,2888000,119842⟩,⟨4880000,2892000,119986⟩,⟨4880000,2900000,120150⟩,⟨4880000,2904000,120340⟩,⟨4880000,2908000,120485⟩,⟨4880000,2912000,120721⟩,⟨4880000,2920000,121036⟩,⟨4880000,2928000,121362⟩,⟨4880000,2940000,121831⟩,⟨4880000,2956000,122290⟩,⟨4880000,2972000,122734⟩,⟨4880000,2984000,122958⟩,⟨4880000,2992000,123193⟩,⟨4920000,2560000,107929⟩,⟨4920000,2568000,108143⟩]
theorem ok_r3x8 : part step2 3 (intermediate.drop 4) r3x8 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r3x9 : List Row := [⟨4920000,2596000,109643⟩,⟨4920000,2616000,110409⟩,⟨4920000,2644000,111340⟩,⟨4920000,2648000,111537⟩,⟨4920000,2656000,111884⟩,⟨4920000,2660000,112093⟩,⟨4920000,2668000,112396⟩,⟨4920000,2676000,112705⟩,⟨4920000,2688000,113268⟩,⟨4920000,2696000,113626⟩,⟨4920000,2704000,113879⟩,⟨4920000,2708000,114037⟩,⟨4920000,2720000,114542⟩,⟨4920000,2724000,114761⟩,⟨4920000,2736000,114986⟩,⟨4920000,2740000,115249⟩,⟨4920000,2748000,115471⟩,⟨4920000,2760000,115943⟩,⟨4920000,2780000,116690⟩,⟨4920000,2792000,116957⟩,⟨4920000,2800000,117235⟩,⟨4920000,2808000,117460⟩,⟨4920000,2820000,117742⟩,⟨4920000,2824000,117864⟩,⟨4920000,2828000,118047⟩,⟨4920000,2832000,118131⟩,⟨4920000,2840000,118370⟩,⟨4920000,2844000,118501⟩,⟨4920000,2852000,118819⟩,⟨4920000,2856000,118940⟩,⟨4920000,2860000,119055⟩,⟨4920000,2868000,119333⟩,⟨4920000,2872000,119541⟩,⟨4920000,2884000,119842⟩,⟨4920000,2888000,119986⟩,⟨4920000,2896000,120150⟩,⟨4920000,2900000,120340⟩,⟨4920000,2904000,120485⟩,⟨4920000,2908000,120721⟩,⟨4920000,2916000,121036⟩,⟨4920000,2924000,121362⟩,⟨4920000,2936000,121831⟩,⟨4920000,2952000,122290⟩,⟨4920000,2968000,122734⟩,⟨4920000,2980000,122958⟩,⟨4960000,2532000,106775⟩,⟨4960000,2584000,109038⟩,⟨4960000,2600000,109864⟩,⟨4960000,2620000,110646⟩,⟨4960000,2640000,111302⟩,⟨4960000,2652000,111794⟩,⟨4960000,2664000,112360⟩,⟨4960000,2672000,112669⟩,⟨4960000,2680000,112983⟩]
theorem ok_r3x9 : part step2 3 (intermediate.drop 4) r3x9 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r3x10 : List Row := [⟨4960000,2692000,113590⟩,⟨4960000,2716000,114542⟩,⟨4960000,2752000,115651⟩,⟨4960000,2768000,116364⟩,⟨4960000,2776000,116690⟩,⟨4960000,2788000,116957⟩,⟨4960000,2796000,117235⟩,⟨4960000,2804000,117460⟩,⟨4960000,2816000,117742⟩,⟨4960000,2824000,118047⟩,⟨4960000,2832000,118250⟩,⟨4960000,2836000,118370⟩,⟨4960000,2840000,118501⟩,⟨4960000,2848000,118819⟩,⟨4960000,2864000,119333⟩,⟨4960000,2868000,119541⟩,⟨4960000,2876000,119742⟩,⟨4960000,2880000,119842⟩,⟨4960000,2884000,119986⟩,⟨4960000,2892000,120150⟩,⟨4960000,2896000,120340⟩,⟨4960000,2900000,120485⟩,⟨4960000,2904000,120721⟩,⟨4960000,2912000,121036⟩,⟨4960000,2920000,121362⟩,⟨4960000,2932000,121831⟩,⟨4960000,2948000,122290⟩,⟨4960000,2964000,122734⟩,⟨4960000,2976000,122958⟩,⟨4960000,2984000,123193⟩,⟨4960000,2992000,123316⟩,⟨5000000,2584000,109167⟩,⟨5000000,2588000,109435⟩,⟨5000000,2668000,112632⟩,⟨5000000,2672000,112719⟩,⟨5000000,2676000,112923⟩,⟨5000000,2680000,113032⟩,⟨5000000,2704000,114262⟩,⟨5000000,2720000,114948⟩,⟨5000000,2728000,115224⟩,⟨5000000,2748000,115943⟩,⟨5000000,2756000,116202⟩,⟨5000000,2772000,116690⟩,⟨5000000,2776000,116957⟩,⟨5000000,2784000,117235⟩,⟨5000000,2796000,117570⟩,⟨5000000,2804000,117742⟩,⟨5000000,2812000,118047⟩,⟨5000000,2824000,118370⟩,⟨5000000,2828000,118501⟩,⟨5000000,2840000,118940⟩,⟨5000000,2844000,119055⟩,⟨5000000,2852000,119333⟩,⟨5000000,2860000,119604⟩]
theorem ok_r3x10 : part step2 3 (intermediate.drop 4) r3x10 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r3x11 : List Row := [⟨5000000,2864000,119742⟩,⟨5000000,2872000,119986⟩,⟨5000000,2884000,120340⟩,⟨5000000,2888000,120485⟩,⟨5000000,2900000,121036⟩,⟨5000000,2908000,121362⟩,⟨5000000,2920000,121831⟩,⟨5000000,2936000,122290⟩,⟨5000000,2952000,122734⟩,⟨5000000,2964000,122958⟩,⟨5000000,2976000,123193⟩,⟨5000000,2980000,123316⟩,⟨5000000,2984000,123434⟩,⟨5000000,2988000,123612⟩,⟨5040000,2500000,105646⟩,⟨5040000,2596000,109834⟩,⟨5040000,2604000,110079⟩,⟨5040000,2616000,110658⟩,⟨5040000,2640000,111460⟩,⟨5040000,2700000,114127⟩,⟨5040000,2708000,114536⟩,⟨5040000,2732000,115446⟩,⟨5040000,2740000,115817⟩,⟨5040000,2792000,117570⟩,⟨5040000,2812000,118131⟩,⟨5040000,2828000,118618⟩,⟨5040000,2836000,118940⟩,⟨5040000,2852000,119500⟩,⟨5040000,2868000,119986⟩,⟨5040000,2876000,120150⟩,⟨5040000,2888000,120664⟩,⟨5040000,2896000,121036⟩,⟨5040000,2904000,121362⟩,⟨5040000,2916000,121831⟩,⟨5040000,2932000,122290⟩,⟨5040000,2948000,122734⟩,⟨5040000,2968000,123193⟩,⟨5040000,2984000,123612⟩,⟨5040000,2992000,123829⟩,⟨5080000,2608000,110270⟩,⟨5080000,2620000,110845⟩,⟨5080000,2624000,110939⟩,⟨5080000,2644000,111716⟩,⟨5080000,2656000,112285⟩,⟨5080000,2676000,113194⟩,⟨5080000,2684000,113520⟩,⟨5080000,2748000,116065⟩,⟨5080000,2756000,116304⟩,⟨5080000,2764000,116649⟩,⟨5080000,2804000,118047⟩,⟨5080000,2848000,119474⟩,⟨5080000,2880000,120485⟩,⟨5080000,2972000,123316⟩,⟨5120000,2544000,107448⟩]
theorem ok_r3x11 : part step2 3 (intermediate.drop 4) r3x11 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r3x12 : List Row := [⟨5120000,2632000,111382⟩,⟨5120000,2648000,111978⟩,⟨5120000,2660000,112557⟩,⟨5120000,2668000,112873⟩,⟨5120000,2684000,113567⟩,⟨5120000,2688000,113817⟩,⟨5120000,2700000,114275⟩,⟨5120000,2716000,115036⟩,⟨5120000,2772000,117183⟩,⟨5120000,2784000,117570⟩,⟨5120000,2796000,117864⟩,⟨5120000,2808000,118250⟩,⟨5120000,2816000,118501⟩,⟨5120000,2824000,118819⟩,⟨5120000,2832000,119055⟩,⟨5120000,2840000,119333⟩,⟨5120000,2856000,119842⟩,⟨5120000,2872000,120340⟩,⟨5120000,2880000,120664⟩,⟨5120000,2892000,121036⟩,⟨5120000,2900000,121421⟩,⟨5120000,2912000,121831⟩,⟨5120000,2928000,122290⟩,⟨5120000,2944000,122734⟩,⟨5120000,2956000,122958⟩,⟨5120000,2960000,123190⟩,⟨5120000,2968000,123316⟩,⟨5120000,2980000,123612⟩,⟨5120000,2984000,123829⟩,⟨5120000,2992000,123928⟩,⟨5160000,2664000,112814⟩,⟨5160000,2680000,113531⟩,⟨5160000,2692000,114141⟩,⟨5160000,2760000,116612⟩,⟨5160000,2764000,116897⟩,⟨5160000,2888000,121036⟩,⟨5160000,2896000,121362⟩,⟨5160000,2908000,121831⟩,⟨5160000,2924000,122290⟩,⟨5160000,2940000,122734⟩,⟨5160000,2952000,122958⟩,⟨5160000,2976000,123612⟩,⟨5200000,2612000,110603⟩,⟨5200000,2636000,111692⟩,⟨5200000,2640000,111877⟩,⟨5200000,2712000,115040⟩,⟨5200000,2720000,115321⟩,⟨5200000,2736000,115953⟩,⟨5200000,2800000,118131⟩,⟨5200000,2836000,119333⟩,⟨5200000,2844000,119604⟩,⟨5200000,2864000,120150⟩,⟨5200000,2876000,120721⟩,⟨5200000,2884000,121036⟩]
theorem ok_r3x12 : part step2 3 (intermediate.drop 4) r3x12 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r3x13 : List Row := [⟨5200000,2892000,121362⟩,⟨5200000,2904000,121831⟩,⟨5200000,2920000,122290⟩,⟨5200000,2936000,122734⟩,⟨5200000,2948000,122958⟩,⟨5200000,2956000,123193⟩,⟨5200000,2972000,123612⟩,⟨5200000,2980000,123829⟩,⟨5200000,2984000,123928⟩,⟨5200000,2988000,124045⟩,⟨5200000,2996000,124234⟩,⟨5240000,2632000,111520⟩,⟨5240000,2652000,112480⟩,⟨5240000,2740000,116101⟩,⟨5240000,2752000,116538⟩,⟨5240000,2768000,117235⟩,⟨5240000,2776000,117570⟩,⟨5240000,2816000,118819⟩,⟨5240000,2836000,119541⟩,⟨5240000,2852000,119986⟩,⟨5240000,2868000,120485⟩,⟨5240000,2880000,121036⟩,⟨5240000,2888000,121362⟩,⟨5240000,2900000,121831⟩,⟨5240000,2916000,122290⟩,⟨5240000,2944000,122958⟩,⟨5240000,2952000,123193⟩,⟨5240000,2960000,123316⟩,⟨5240000,2968000,123612⟩,⟨5240000,2976000,123829⟩,⟨5240000,2992000,124234⟩,⟨5280000,2644000,112140⟩,⟨5280000,2668000,113169⟩,⟨5280000,2676000,113708⟩,⟨5280000,2692000,114464⟩,⟨5280000,2704000,114920⟩,⟨5280000,2724000,115678⟩,⟨5280000,2784000,117864⟩,⟨5280000,2788000,118047⟩,⟨5280000,2804000,118501⟩,⟨5280000,2828000,119333⟩,⟨5280000,2840000,119742⟩,⟨5280000,2844000,119842⟩,⟨5280000,2856000,120150⟩,⟨5280000,2860000,120340⟩,⟨5280000,2876000,121036⟩,⟨5280000,2896000,121831⟩,⟨5280000,2912000,122290⟩,⟨5280000,2932000,122734⟩,⟨5280000,2940000,122958⟩,⟨5280000,2956000,123316⟩,⟨5280000,2964000,123612⟩,⟨5280000,2972000,123829⟩,⟨5280000,2976000,123928⟩]
theorem ok_r3x13 : part step2 3 (intermediate.drop 4) r3x13 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r3x14 : List Row := [⟨5280000,2984000,124045⟩,⟨5280000,2988000,124234⟩,⟨5320000,2624000,111212⟩,⟨5320000,2628000,111389⟩,⟨5320000,2648000,112367⟩,⟨5320000,2660000,113013⟩,⟨5320000,2680000,113928⟩,⟨5320000,2808000,118819⟩,⟨5320000,2824000,119333⟩,⟨5320000,2864000,120721⟩,⟨5320000,2872000,121036⟩,⟨5320000,2880000,121362⟩,⟨5320000,2892000,121831⟩,⟨5320000,2908000,122290⟩,⟨5320000,2928000,122734⟩,⟨5320000,2936000,122958⟩,⟨5320000,2948000,123193⟩,⟨5320000,2960000,123612⟩,⟨5320000,2968000,123829⟩,⟨5320000,2980000,124045⟩,⟨5320000,2984000,124234⟩,⟨5320000,2992000,124443⟩,⟨5360000,2744000,116461⟩,⟨5360000,2748000,116726⟩,⟨5360000,2756000,117098⟩,⟨5360000,2788000,118250⟩,⟨5360000,2856000,120485⟩,⟨5360000,2904000,122290⟩,⟨5360000,2920000,122734⟩,⟨5360000,2944000,123193⟩,⟨5360000,2948000,123316⟩,⟨5360000,2956000,123612⟩,⟨5360000,2964000,123829⟩,⟨5360000,2968000,123928⟩,⟨5360000,2980000,124234⟩,⟨5360000,2988000,124443⟩,⟨5360000,2992000,124507⟩,⟨5400000,2656000,112834⟩,⟨5400000,2664000,113383⟩,⟨5400000,2696000,114838⟩,⟨5400000,2804000,118940⟩,⟨5400000,2820000,119541⟩,⟨5400000,2828000,119742⟩,⟨5400000,2848000,120340⟩,⟨5400000,2884000,121831⟩,⟨5400000,2900000,122290⟩,⟨5400000,2928000,122958⟩,⟨5400000,2936000,123193⟩,⟨5400000,2952000,123612⟩,⟨5400000,2960000,123829⟩,⟨5400000,2976000,124234⟩,⟨5400000,2984000,124443⟩,⟨5400000,2992000,124570⟩,⟨5400000,2996000,124700⟩]
theorem ok_r3x14 : part step2 3 (intermediate.drop 4) r3x14 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r3x15 : List Row := [⟨5440000,2684000,114434⟩,⟨5440000,2716000,115647⟩,⟨5440000,2732000,116070⟩,⟨5440000,2764000,117491⟩,⟨5440000,2780000,118144⟩,⟨5440000,2792000,118618⟩,⟨5440000,2812000,119333⟩,⟨5440000,2832000,119986⟩,⟨5440000,2840000,120150⟩,⟨5440000,2844000,120340⟩,⟨5440000,2852000,120721⟩,⟨5440000,2860000,121036⟩,⟨5440000,2872000,121421⟩,⟨5440000,2896000,122290⟩,⟨5440000,2912000,122734⟩,⟨5440000,2932000,123193⟩,⟨5440000,2940000,123316⟩,⟨5440000,2944000,123434⟩,⟨5440000,2948000,123612⟩,⟨5440000,2956000,123829⟩,⟨5440000,2972000,124234⟩,⟨5440000,2980000,124443⟩,⟨5440000,2984000,124507⟩,⟨5440000,2988000,124570⟩,⟨5440000,2992000,124700⟩,⟨5440000,2996000,124734⟩,⟨5480000,2708000,115491⟩,⟨5480000,2736000,116382⟩,⟨5480000,2876000,121831⟩,⟨5480000,2892000,122290⟩,⟨5480000,2908000,122734⟩,⟨5480000,2920000,122958⟩,⟨5480000,2928000,123193⟩,⟨5480000,2936000,123316⟩,⟨5480000,2956000,123928⟩,⟨5480000,2964000,124045⟩,⟨5480000,2968000,124234⟩,⟨5480000,2976000,124443⟩,⟨5480000,2992000,124734⟩,⟨5480000,2996000,124914⟩,⟨5520000,2748000,117104⟩,⟨5520000,2772000,117946⟩,⟨5520000,2904000,122734⟩,⟨5520000,2916000,122958⟩,⟨5520000,2940000,123612⟩,⟨5520000,2948000,123829⟩,⟨5520000,2964000,124234⟩,⟨5520000,2972000,124443⟩,⟨5520000,2976000,124507⟩,⟨5520000,2984000,124700⟩,⟨5560000,2672000,114006⟩,⟨5560000,2732000,116476⟩,⟨5560000,2740000,116871⟩,⟨5560000,2752000,117334⟩]
theorem ok_r3x15 : part step2 3 (intermediate.drop 4) r3x15 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r3x16 : List Row := [⟨5560000,2792000,119031⟩,⟨5560000,2804000,119500⟩,⟨5560000,2840000,120664⟩,⟨5560000,2848000,121036⟩,⟨5560000,2932000,123434⟩,⟨5560000,2960000,124234⟩,⟨5560000,2968000,124443⟩,⟨5560000,2980000,124700⟩,⟨5560000,2988000,124914⟩,⟨5560000,2992000,124978⟩,⟨5600000,2724000,116037⟩,⟨5600000,2764000,117871⟩,⟨5600000,2784000,118663⟩,⟨5600000,2824000,120150⟩,⟨5600000,2852000,121362⟩,⟨5600000,2880000,122290⟩,⟨5600000,2900000,122734⟩,⟨5600000,2924000,123316⟩,⟨5600000,2932000,123612⟩,⟨5600000,2952000,124045⟩,⟨5600000,2956000,124234⟩,⟨5600000,2976000,124700⟩,⟨5600000,2984000,124914⟩,⟨5600000,2996000,125194⟩,⟨5640000,2804000,119742⟩,⟨5640000,2912000,123190⟩,⟨5640000,2936000,123829⟩,⟨5640000,2968000,124570⟩,⟨5640000,2972000,124700⟩,⟨5640000,2980000,124914⟩,⟨5640000,2988000,124978⟩,⟨5640000,2992000,125194⟩,⟨5640000,2996000,125360⟩,⟨5680000,2688000,115081⟩,⟨5680000,2756000,117682⟩,⟨5680000,2836000,120769⟩,⟨5680000,2892000,122734⟩,⟨5680000,2948000,124234⟩,⟨5680000,2956000,124443⟩,⟨5680000,2976000,124914⟩,⟨5680000,2980000,124978⟩,⟨5680000,2988000,125194⟩,⟨5680000,2992000,125360⟩,⟨5720000,2704000,115671⟩,⟨5720000,2720000,116359⟩,⟨5720000,2768000,118433⟩,⟨5720000,2816000,120340⟩,⟨5720000,2820000,120485⟩,⟨5720000,2856000,121831⟩,⟨5720000,2928000,123829⟩,⟨5720000,2940000,124045⟩,⟨5720000,2948000,124265⟩,⟨5720000,2972000,124912⟩,⟨5720000,2988000,125360⟩]
theorem ok_r3x16 : part step2 3 (intermediate.drop 4) r3x16 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r3x17 : List Row := [⟨5720000,2996000,125529⟩,⟨5760000,2852000,121831⟩,⟨5760000,2868000,122290⟩,⟨5760000,2896000,122958⟩,⟨5760000,2920000,123612⟩,⟨5760000,2952000,124507⟩,⟨5760000,2960000,124700⟩,⟨5760000,2984000,125194⟩,⟨5800000,2780000,119317⟩,⟨5800000,2900000,123193⟩,⟨5800000,2980000,125194⟩,⟨5800000,2984000,125360⟩,⟨5800000,2992000,125529⟩,⟨5840000,2736000,117221⟩,⟨5840000,2876000,122734⟩,⟨5840000,2936000,124234⟩,⟨5840000,2960000,124734⟩,⟨5840000,2964000,124914⟩,⟨5840000,2980000,125360⟩,⟨5880000,2828000,121362⟩,⟨5880000,2908000,123612⟩,⟨5880000,2972000,125194⟩,⟨5880000,2984000,125529⟩,⟨5920000,2644000,112680⟩,⟨5920000,2940000,124507⟩,⟨5920000,2948000,124700⟩,⟨5960000,2804000,120721⟩,⟨5960000,2908000,123829⟩,⟨5960000,2968000,125360⟩,⟨6000000,2708000,116421⟩,⟨6000000,2748000,118235⟩,⟨6000000,2792000,120470⟩,⟨6000000,2856000,122734⟩,⟨6000000,2916000,124234⟩,⟨6000000,2944000,124914⟩,⟨6000000,2956000,125194⟩,⟨6040000,2872000,123193⟩,⟨6040000,2888000,123612⟩,⟨6080000,2776000,120150⟩,⟨6080000,2928000,124700⟩,⟨6120000,2812000,121831⟩,⟨6280000,2896000,124443⟩]
theorem ok_r3x17 : part step2 3 (intermediate.drop 4) r3x17 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r4x0 : List Row := [⟨3520000,2980000,91891⟩,⟨3520000,2996000,92277⟩,⟨3600000,3072000,97210⟩,⟨3680000,3120000,98553⟩,⟨3680000,3164000,100101⟩,⟨3760000,3148000,99742⟩,⟨3760000,3184000,100787⟩,⟨3760000,3216000,102456⟩,⟨3760000,3244000,104188⟩,⟨3800000,3048000,96479⟩,⟨3800000,3196000,101211⟩,⟨3800000,3204000,101813⟩,⟨3800000,3236000,103555⟩,⟨3800000,3256000,104742⟩,⟨3800000,3268000,105477⟩,⟨3840000,3304000,107820⟩,⟨3880000,3228000,103118⟩,⟨3880000,3320000,108721⟩,⟨3960000,3424000,111075⟩,⟨4040000,3288000,106831⟩,⟨4040000,3444000,111978⟩,⟨4120000,3584000,115339⟩,⟨4160000,3512000,113894⟩,⟨4160000,3620000,116770⟩,⟨4200000,3660000,118321⟩,⟨4240000,3336000,109360⟩,⟨4240000,3704000,120249⟩,⟨4280000,3404000,110947⟩,⟨4360000,3816000,122801⟩,⟨4400000,3884000,125215⟩,⟨4440000,3916000,125529⟩,⟨4520000,3996000,128461⟩,⟨4680000,3764000,121709⟩,⟨4720000,3280000,106259⟩,⟨4720000,3656000,118470⟩,⟨4720000,3852000,124232⟩,⟨4720000,3948000,127611⟩,⟨4760000,3500000,113894⟩,⟨4760000,3568000,115339⟩,⟨4760000,3808000,122801⟩,⟨4800000,3752000,121709⟩,⟨4800000,3936000,126495⟩,⟨4880000,3388000,111018⟩,⟨4880000,3492000,113894⟩,⟨4920000,3488000,113894⟩,⟨4920000,3556000,115339⟩,⟨4920000,3596000,116770⟩,⟨4920000,3636000,118321⟩,⟨4920000,3680000,120249⟩,⟨4920000,3888000,125529⟩,⟨4960000,3484000,113894⟩,⟨5000000,3480000,113894⟩,⟨5000000,3540000,115339⟩,⟨5000000,3624000,118470⟩]
theorem ok_r4x0 : part step2 4 (intermediate.drop 5) r4x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r4x1 : List Row := [⟨5000000,3728000,121709⟩,⟨5000000,3788000,123134⟩,⟨5000000,3820000,124232⟩,⟨5000000,3872000,125529⟩,⟨5000000,3908000,125976⟩,⟨5000000,3916000,127611⟩,⟨5040000,3472000,113894⟩,⟨5080000,3352000,110581⟩,⟨5080000,3464000,113894⟩,⟨5080000,3572000,116770⟩,⟨5080000,3612000,118321⟩,⟨5080000,3656000,120249⟩,⟨5080000,3768000,122801⟩,⟨5080000,3812000,124232⟩,⟨5120000,3460000,113894⟩,⟨5120000,3528000,115339⟩,⟨5120000,3716000,121709⟩,⟨5120000,3832000,125215⟩,⟨5120000,3900000,126495⟩,⟨5120000,3944000,128461⟩,⟨5160000,3348000,110544⟩,⟨5200000,3524000,115339⟩,⟨5200000,3564000,116770⟩,⟨5200000,3648000,120249⟩,⟨5200000,3712000,121709⟩,⟨5200000,3760000,122801⟩,⟨5240000,3452000,113872⟩,⟨5240000,3600000,118321⟩,⟨5240000,3824000,125215⟩,⟨5240000,3888000,126495⟩,⟨5280000,3448000,113841⟩,⟨5280000,3516000,115339⟩,⟨5280000,3556000,116770⟩,⟨5280000,3596000,118321⟩,⟨5280000,3704000,121709⟩,⟨5280000,3796000,124232⟩,⟨5280000,3892000,127611⟩,⟨5280000,3952000,129022⟩,⟨5320000,3380000,111977⟩,⟨5320000,3444000,113678⟩,⟨5320000,3512000,115339⟩,⟨5320000,3552000,116770⟩,⟨5320000,3636000,120249⟩,⟨5320000,3700000,121709⟩,⟨5320000,3748000,122801⟩,⟨5320000,3792000,124232⟩,⟨5360000,3508000,115339⟩,⟨5360000,3548000,116770⟩,⟨5360000,3588000,118321⟩,⟨5360000,3696000,121709⟩,⟨5360000,3744000,122801⟩,⟨5360000,3840000,125529⟩,⟨5360000,3876000,126495⟩,⟨5360000,3884000,127611⟩]
theorem ok_r4x1 : part step2 4 (intermediate.drop 5) r4x1 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r4x2 : List Row := [⟨5360000,3924000,128461⟩,⟨5360000,3972000,129765⟩,⟨5400000,3364000,111381⟩,⟨5400000,3436000,113615⟩,⟨5400000,3504000,115339⟩,⟨5400000,3692000,121709⟩,⟨5400000,3784000,124232⟩,⟨5400000,3872000,126495⟩,⟨5440000,3432000,113584⟩,⟨5440000,3500000,115339⟩,⟨5440000,3540000,116770⟩,⟨5440000,3624000,120249⟩,⟨5440000,3688000,121709⟩,⟨5440000,3736000,122801⟩,⟨5440000,3780000,124232⟩,⟨5440000,3804000,125215⟩,⟨5440000,3868000,126495⟩,⟨5480000,3580000,118470⟩,⟨5480000,3684000,121709⟩,⟨5480000,3732000,122801⟩,⟨5480000,3776000,124232⟩,⟨5480000,3864000,126495⟩,⟨5520000,3492000,115339⟩,⟨5520000,3532000,116770⟩,⟨5520000,3572000,118321⟩,⟨5520000,3616000,120249⟩,⟨5520000,3680000,121709⟩,⟨5520000,3728000,122801⟩,⟨5520000,3860000,126495⟩,⟨5520000,3868000,127611⟩,⟨5560000,3420000,113459⟩,⟨5560000,3488000,115339⟩,⟨5560000,3528000,116770⟩,⟨5560000,3568000,118321⟩,⟨5560000,3676000,121709⟩,⟨5560000,3724000,122801⟩,⟨5560000,3768000,124232⟩,⟨5560000,3976000,130063⟩,⟨5560000,3988000,130379⟩,⟨5600000,3484000,115339⟩,⟨5600000,3524000,116770⟩,⟨5600000,3564000,118321⟩,⟨5600000,3608000,120249⟩,⟨5600000,3672000,121709⟩,⟨5600000,3720000,122801⟩,⟨5600000,3764000,124232⟩,⟨5600000,3788000,125215⟩,⟨5600000,3856000,126495⟩,⟨5600000,3900000,128461⟩,⟨5640000,3480000,115339⟩,⟨5640000,3520000,116770⟩,⟨5640000,3604000,120249⟩,⟨5640000,3668000,121709⟩,⟨5640000,3716000,122801⟩]
theorem ok_r4x2 : part step2 4 (intermediate.drop 5) r4x2 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r4x3 : List Row := [⟨5640000,3760000,124232⟩,⟨5640000,3852000,126495⟩,⟨5640000,3856000,127611⟩,⟨5640000,3944000,129581⟩,⟨5680000,3408000,113331⟩,⟨5680000,3476000,115339⟩,⟨5680000,3516000,116770⟩,⟨5680000,3556000,118321⟩,⟨5680000,3664000,121709⟩,⟨5680000,3712000,122801⟩,⟨5680000,3756000,124232⟩,⟨5680000,3808000,125529⟩,⟨5680000,3848000,126495⟩,⟨5680000,3940000,129581⟩,⟨5720000,3472000,115339⟩,⟨5720000,3512000,116770⟩,⟨5720000,3552000,118321⟩,⟨5720000,3596000,120249⟩,⟨5720000,3660000,121709⟩,⟨5720000,3708000,122801⟩,⟨5720000,3776000,125215⟩,⟨5720000,3844000,126495⟩,⟨5720000,3848000,127611⟩,⟨5720000,3888000,128461⟩,⟨5720000,3908000,129022⟩,⟨5760000,3752000,124232⟩,⟨5760000,3840000,126495⟩,⟨5760000,3956000,130063⟩,⟨5760000,3972000,130842⟩,⟨5800000,3508000,116770⟩,⟨5800000,3548000,118321⟩,⟨5800000,3592000,120249⟩,⟨5800000,3656000,121709⟩,⟨5800000,3704000,122801⟩,⟨5800000,3748000,124232⟩,⟨5800000,3772000,125215⟩,⟨5800000,3836000,126495⟩,⟨5800000,3844000,127611⟩,⟨5840000,3464000,115339⟩,⟨5840000,3504000,116770⟩,⟨5840000,3700000,122801⟩,⟨5840000,3744000,124232⟩,⟨5840000,3832000,126495⟩,⟨5840000,3840000,127611⟩,⟨5840000,3884000,128461⟩,⟨5840000,3928000,129765⟩,⟨5840000,3964000,130379⟩,⟨5880000,3392000,113100⟩,⟨5880000,3544000,118470⟩,⟨5880000,3584000,120249⟩,⟨5880000,3648000,121709⟩,⟨5880000,3696000,122801⟩,⟨5880000,3828000,126495⟩,⟨5880000,3876000,128461⟩]
theorem ok_r4x3 : part step2 4 (intermediate.drop 5) r4x3 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r4x4 : List Row := [⟨5880000,3896000,129022⟩,⟨5920000,3456000,115339⟩,⟨5920000,3536000,118321⟩,⟨5920000,3580000,120249⟩,⟨5920000,3644000,121709⟩,⟨5920000,3692000,122801⟩,⟨5920000,3736000,124232⟩,⟨5920000,3760000,125215⟩,⟨5920000,3824000,126495⟩,⟨5920000,3832000,127611⟩,⟨5920000,3872000,128461⟩,⟨5920000,3920000,129765⟩,⟨5960000,3492000,116747⟩,⟨5960000,3732000,124232⟩,⟨5960000,3784000,125529⟩,⟨5960000,3820000,126495⟩,⟨5960000,3828000,127611⟩,⟨5960000,3868000,128461⟩,⟨5960000,3916000,129581⟩,⟨5960000,3956000,130842⟩,⟨6000000,3680000,122801⟩,⟨6000000,3692000,123134⟩,⟨6000000,3728000,124232⟩,⟨6000000,3752000,125215⟩,⟨6000000,3812000,126495⟩,⟨6000000,3820000,127611⟩,⟨6000000,3944000,130379⟩,⟨6040000,3564000,120044⟩,⟨6040000,3628000,121709⟩,⟨6040000,3676000,122801⟩,⟨6040000,3808000,126495⟩,⟨6040000,3816000,127611⟩,⟨6040000,3856000,128461⟩,⟨6040000,3904000,129765⟩,⟨6040000,3924000,130063⟩,⟨6080000,3440000,115169⟩,⟨6080000,3528000,118470⟩,⟨6080000,3716000,124232⟩,⟨6080000,3804000,126495⟩,⟨6080000,3812000,127611⟩,⟨6080000,3852000,128461⟩,⟨6080000,3872000,129022⟩,⟨6080000,3940000,130842⟩,⟨6120000,3800000,126495⟩,⟨6120000,3932000,130379⟩,⟨6160000,3796000,126495⟩,⟨6160000,3892000,129581⟩,⟨6160000,3932000,130842⟩,⟨6200000,3424000,114856⟩,⟨6200000,3504000,117901⟩,⟨6200000,3548000,119682⟩,⟨6200000,3704000,124232⟩,⟨6200000,3728000,125215⟩,⟨6200000,3792000,126495⟩]
theorem ok_r4x4 : part step2 4 (intermediate.drop 5) r4x4 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r4x5 : List Row := [⟨6200000,3800000,127611⟩,⟨6200000,3860000,129022⟩,⟨6200000,3888000,129581⟩,⟨6200000,3928000,130842⟩,⟨6240000,3464000,116301⟩,⟨6240000,3656000,122801⟩,⟨6240000,3836000,128461⟩,⟨6240000,3908000,130063⟩,⟨6240000,3920000,130379⟩,⟨6320000,3600000,121709⟩,⟨6320000,3784000,126495⟩,⟨6320000,3828000,128461⟩,⟨6320000,3880000,129765⟩,⟨6320000,3900000,130063⟩,⟨6320000,3912000,130379⟩,⟨6360000,3780000,126495⟩,⟨6360000,3784000,127611⟩,⟨6400000,3592000,121709⟩,⟨6400000,3684000,124232⟩,⟨6400000,3780000,127611⟩,⟨6400000,3872000,129765⟩,⟨6440000,3772000,126495⟩,⟨6440000,3904000,130842⟩,⟨6520000,3480000,117516⟩,⟨6520000,3768000,126495⟩,⟨6520000,3896000,130379⟩,⟨6560000,3856000,129765⟩,⟨6560000,3876000,130063⟩,⟨6560000,3892000,130379⟩,⟨6600000,3756000,126495⟩,⟨6600000,3824000,129022⟩,⟨6640000,3620000,122801⟩,⟨6640000,3716000,125529⟩,⟨6640000,3888000,130842⟩,⟨6680000,3660000,124232⟩,⟨6680000,3796000,128461⟩,⟨6680000,3820000,129022⟩,⟨6680000,3880000,130379⟩,⟨6760000,3748000,127611⟩,⟨6760000,3860000,130063⟩,⟨6800000,3832000,129581⟩,⟨6800000,3872000,130842⟩,⟨6840000,3864000,130379⟩,⟨6840000,3868000,130842⟩,⟨6880000,3664000,125215⟩,⟨6880000,3736000,127611⟩,⟨6920000,3728000,126495⟩,⟨6960000,3852000,130379⟩,⟨7040000,3780000,129022⟩,⟨7080000,3824000,130063⟩,⟨7080000,3840000,130379⟩,⟨7160000,3748000,128461⟩,⟨7160000,3820000,130063⟩,⟨7240000,3792000,129765⟩]
theorem ok_r4x5 : part step2 4 (intermediate.drop 5) r4x5 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r4x6 : List Row := [⟨7280000,3696000,127611⟩,⟨7320000,3644000,125215⟩,⟨7520000,3764000,129765⟩,⟨7600000,3684000,127611⟩]
theorem ok_r4x6 : part step2 4 (intermediate.drop 5) r4x6 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r5x0 : List Row := [⟨4240000,3720000,94876⟩,⟨4280000,3756000,97732⟩,⟨4400000,3868000,101117⟩,⟨4440000,3896000,101883⟩,⟨4560000,4048000,107493⟩,⟨4600000,3964000,104307⟩,⟨4600000,4012000,105495⟩,⟨4640000,4100000,108724⟩,⟨4680000,4144000,110591⟩,⟨4680000,4164000,111121⟩,⟨4720000,4192000,111971⟩,⟨4720000,4204000,112359⟩,⟨4760000,4236000,114308⟩,⟨4880000,4352000,118937⟩,⟨4960000,4256000,115584⟩,⟨5000000,4284000,117607⟩,⟨5040000,4452000,122018⟩,⟨5120000,4596000,125736⟩,⟨5320000,4528000,124485⟩,⟨5320000,4768000,129134⟩,⟨5440000,4304000,119223⟩,⟨5440000,4752000,128061⟩,⟨5440000,4844000,130842⟩,⟨5560000,4036000,106536⟩,⟨5600000,4356000,121019⟩,⟨5600000,4756000,129893⟩,⟨5720000,4724000,128061⟩,⟨5800000,4720000,128061⟩,⟨5800000,4956000,131459⟩,⟨5880000,4712000,128061⟩,⟨5880000,4948000,131040⟩,⟨5920000,4108000,109824⟩,⟨6000000,4396000,122792⟩,⟨6000000,4696000,128061⟩,⟨6080000,4928000,133062⟩,⟨6120000,4076000,108610⟩,⟨6120000,4212000,113100⟩,⟨6160000,4680000,128061⟩,⟨6160000,4920000,133062⟩,⟨6200000,4340000,122018⟩,⟨6200000,4916000,133062⟩,⟨6240000,4488000,125736⟩,⟨6240000,4672000,128061⟩,⟨6240000,4912000,133062⟩,⟨6280000,4676000,129134⟩,⟨6280000,4908000,133062⟩,⟨6360000,4660000,128061⟩,⟨6360000,4900000,133062⟩,⟨6400000,4072000,108958⟩,⟨6400000,4204000,113535⟩,⟨6400000,4216000,114270⟩,⟨6400000,4432000,124912⟩,⟨6400000,4656000,128061⟩,⟨6400000,4896000,133062⟩]
theorem ok_r5x0 : part step2 5 (intermediate.drop 6) r5x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r5x1 : List Row := [⟨6440000,4156000,111829⟩,⟨6480000,4652000,128061⟩,⟨6480000,4892000,133062⟩,⟨6520000,4124000,110887⟩,⟨6520000,4648000,128061⟩,⟨6560000,4180000,113009⟩,⟨6560000,4200000,114169⟩,⟨6560000,4644000,128061⟩,⟨6560000,4888000,133062⟩,⟨6600000,4640000,128061⟩,⟨6600000,4732000,130842⟩,⟨6600000,4880000,133062⟩,⟨6640000,4220000,115221⟩,⟨6640000,4636000,128061⟩,⟨6640000,4876000,133062⟩,⟨6680000,4160000,112509⟩,⟨6680000,4872000,133062⟩,⟨6720000,4628000,128061⟩,⟨6720000,4720000,130842⟩,⟨6720000,4868000,133062⟩,⟨6760000,4240000,116301⟩,⟨6760000,4624000,128061⟩,⟨6800000,4860000,133062⟩,⟨6840000,4172000,113444⟩,⟨6840000,4620000,128061⟩,⟨6840000,4856000,133062⟩,⟨6880000,4616000,128061⟩,⟨6880000,4852000,133062⟩,⟨6920000,4608000,128061⟩,⟨6920000,4848000,133062⟩,⟨6960000,4604000,128061⟩,⟨6960000,4844000,133062⟩,⟨7040000,4600000,129134⟩,⟨7040000,4836000,133062⟩,⟨7080000,4592000,128061⟩,⟨7080000,4832000,133062⟩,⟨7120000,4608000,129893⟩,⟨7160000,4260000,118262⟩,⟨7160000,4584000,128061⟩,⟨7160000,4828000,133062⟩,⟨7200000,4820000,133062⟩,⟨7240000,4816000,133062⟩,⟨7280000,4572000,128061⟩,⟨7320000,4292000,120383⟩,⟨7320000,4808000,133062⟩,⟨7360000,4564000,128061⟩,⟨7360000,4804000,133062⟩,⟨7400000,4560000,128061⟩,⟨7400000,4800000,133062⟩,⟨7440000,4796000,133062⟩,⟨7480000,4792000,132158⟩,⟨7520000,4552000,128061⟩,⟨7560000,4788000,133062⟩,⟨7600000,4548000,129134⟩]
theorem ok_r5x1 : part step2 5 (intermediate.drop 6) r5x1 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r5x2 : List Row := [⟨7640000,4544000,129134⟩,⟨7640000,4784000,133062⟩,⟨7680000,4780000,133062⟩,⟨7720000,4532000,128061⟩,⟨7720000,4772000,133062⟩,⟨7760000,4528000,128061⟩,⟨7800000,4768000,133062⟩,⟨7840000,4760000,133062⟩,⟨7920000,4756000,133062⟩,⟨7960000,4752000,133062⟩,⟨8000000,4744000,133062⟩,⟨8040000,4740000,133062⟩,⟨8080000,4596000,130842⟩,⟨8080000,4736000,133062⟩,⟨8160000,4508000,129893⟩,⟨8160000,4728000,133062⟩,⟨8200000,4724000,133062⟩,⟨8240000,4720000,133062⟩,⟨8280000,4716000,133062⟩,⟨8320000,4712000,132158⟩,⟨8360000,4708000,132158⟩,⟨8440000,4704000,133062⟩,⟨8480000,4700000,133062⟩,⟨8520000,4696000,133062⟩,⟨8600000,4688000,133062⟩,⟨8640000,4684000,133062⟩,⟨8680000,4680000,133062⟩,⟨8720000,4676000,133062⟩,⟨8760000,4672000,133062⟩,⟨8840000,4668000,133062⟩,⟨8880000,4660000,133062⟩,⟨8920000,4656000,132158⟩,⟨8960000,4652000,131459⟩,⟨9040000,4648000,133062⟩,⟨9120000,4640000,133062⟩,⟨9200000,4632000,133062⟩,⟨9240000,4628000,133062⟩]
theorem ok_r5x2 : part step2 5 (intermediate.drop 6) r5x2 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r6x0 : List Row := [⟨5000000,4464000,97939⟩,⟨5000000,4484000,98847⟩,⟨5040000,4488000,99070⟩,⟨5240000,4680000,107132⟩,⟨5280000,4740000,109023⟩,⟨5480000,4900000,114348⟩,⟨5600000,5064000,118936⟩,⟨5640000,5040000,118319⟩,⟨5760000,5132000,121114⟩,⟨5760000,5244000,125529⟩,⟨5920000,5372000,127027⟩,⟨6080000,5356000,128061⟩,⟨6120000,5592000,131043⟩,⟨6160000,5364000,129395⟩,⟨6560000,5200000,123908⟩,⟨6600000,5404000,130842⟩,⟨6760000,5716000,133062⟩,⟨6800000,5012000,118553⟩,⟨6800000,5712000,133062⟩,⟨6880000,5704000,133062⟩,⟨6920000,5700000,133062⟩,⟨6960000,5696000,133062⟩,⟨7000000,5692000,133062⟩,⟨7040000,5756000,134125⟩,⟨7080000,5680000,131652⟩,⟨7120000,5112000,123143⟩,⟨7160000,5328000,129893⟩,⟨7160000,5676000,133062⟩,⟨7240000,5672000,133062⟩,⟨7240000,5792000,134987⟩,⟨7280000,5664000,133062⟩,⟨7320000,5660000,133062⟩,⟨7320000,5724000,134125⟩,⟨7360000,5656000,133062⟩,⟨7440000,5224000,127928⟩,⟨7440000,5648000,133062⟩,⟨7480000,5644000,132267⟩,⟨7480000,5764000,134987⟩,⟨7480000,5804000,135425⟩,⟨7520000,5640000,131658⟩,⟨7520000,5704000,133655⟩,⟨7560000,5700000,133655⟩,⟨7560000,5756000,134987⟩,⟨7600000,5636000,133062⟩,⟨7640000,5444000,131043⟩,⟨7680000,5628000,133062⟩,⟨7680000,5784000,135425⟩,⟨7720000,5688000,134125⟩,⟨7720000,5740000,134987⟩,⟨7760000,5620000,133062⟩,⟨7800000,5616000,133062⟩,⟨7800000,5684000,134125⟩,⟨7800000,5736000,134987⟩,⟨7800000,5776000,135425⟩]
theorem ok_r6x0 : part step2 6 (intermediate.drop 7) r6x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r6x1 : List Row := [⟨7840000,5612000,133062⟩,⟨7840000,5676000,134125⟩,⟨7880000,5608000,133062⟩,⟨7880000,5672000,134125⟩,⟨7880000,5728000,134987⟩,⟨7920000,5724000,134987⟩,⟨7960000,5604000,133062⟩,⟨7960000,5668000,134125⟩,⟨7960000,5720000,134987⟩,⟨7960000,5760000,135425⟩,⟨8000000,5664000,134125⟩,⟨8000000,5712000,134987⟩,⟨8040000,5596000,133062⟩,⟨8040000,5656000,134125⟩,⟨8080000,5588000,133062⟩,⟨8120000,5584000,133062⟩,⟨8120000,5648000,134125⟩,⟨8160000,5580000,133062⟩,⟨8160000,5700000,134987⟩,⟨8160000,5740000,135425⟩,⟨8200000,5736000,135425⟩,⟨8240000,5572000,133062⟩,⟨8240000,5636000,134125⟩,⟨8240000,5692000,134987⟩,⟨8320000,5568000,133062⟩,⟨8320000,5684000,134987⟩,⟨8400000,5560000,133062⟩,⟨8400000,5676000,134987⟩,⟨8440000,5552000,131658⟩,⟨8440000,5620000,134125⟩,⟨8440000,5712000,135425⟩,⟨8520000,5612000,134125⟩,⟨8520000,5704000,135425⟩,⟨8560000,5548000,133062⟩,⟨8600000,5544000,133062⟩,⟨8600000,5656000,134987⟩,⟨8640000,5540000,133062⟩,⟨8680000,5532000,133062⟩,⟨8720000,5528000,133062⟩,⟨8800000,5520000,133062⟩,⟨8840000,5516000,133062⟩,⟨9040000,5564000,134125⟩,⟨9080000,5612000,134987⟩,⟨9720000,5448000,133062⟩,⟨9760000,5500000,134125⟩]
theorem ok_r6x1 : part step2 6 (intermediate.drop 7) r6x1 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r7x0 : List Row := [⟨5960000,5436000,108517⟩,⟨6040000,5516000,110510⟩,⟨6120000,5572000,111484⟩,⟨6280000,5760000,117939⟩,⟨6320000,5780000,118409⟩,⟨6520000,5904000,121893⟩,⟨6560000,6004000,125246⟩,⟨6560000,6032000,126074⟩,⟨6840000,6120000,130842⟩,⟨7040000,6380000,131040⟩,⟨7240000,6396000,134125⟩,⟨7360000,6704000,136897⟩,⟨7560000,5976000,126742⟩,⟨7840000,6308000,133062⟩,⟨7920000,6512000,135425⟩,⟨7960000,6296000,133062⟩,⟨8080000,6316000,134125⟩,⟨8440000,6460000,135425⟩,⟨8520000,6692000,137919⟩,⟨8600000,6580000,136660⟩,⟨8640000,6584000,136897⟩,⟨8680000,6228000,133062⟩,⟨8720000,6224000,133062⟩,⟨8720000,6572000,136660⟩,⟨8760000,6564000,136660⟩,⟨8800000,6428000,135425⟩,⟨8800000,6560000,136660⟩,⟨8800000,6664000,137919⟩,⟨8840000,6556000,136660⟩,⟨8880000,6604000,137519⟩,⟨8920000,6548000,136660⟩,⟨8960000,6544000,136660⟩,⟨9000000,6592000,137519⟩,⟨9040000,6536000,135934⟩,⟨9040000,6656000,138234⟩,⟨9080000,6540000,136897⟩,⟨9080000,6584000,137519⟩,⟨9080000,6624000,137919⟩,⟨9120000,6532000,136660⟩,⟨9160000,6528000,136660⟩,⟨9160000,6616000,137919⟩,⟨9200000,6576000,137519⟩,⟨9200000,6648000,138234⟩,⟨9240000,6524000,136660⟩,⟨9240000,6612000,137919⟩,⟨9240000,6640000,138234⟩,⟨9280000,6516000,136660⟩,⟨9280000,6568000,137519⟩,⟨9280000,6608000,137919⟩,⟨9280000,6636000,138234⟩,⟨9320000,6512000,136660⟩,⟨9320000,6604000,137919⟩,⟨9320000,6648000,138398⟩,⟨9360000,6508000,136660⟩]
theorem ok_r7x0 : part step2 7 (intermediate.drop 8) r7x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r7x1 : List Row := [⟨9360000,6560000,137519⟩,⟨9360000,6600000,137919⟩,⟨9360000,6628000,138234⟩,⟨9400000,6504000,136660⟩,⟨9400000,6556000,137519⟩,⟨9400000,6596000,137919⟩,⟨9400000,6624000,138234⟩,⟨9440000,6500000,136660⟩,⟨9440000,6592000,137919⟩,⟨9440000,6620000,138234⟩,⟨9440000,6636000,138398⟩,⟨9480000,6364000,135425⟩,⟨9480000,6588000,137919⟩,⟨9480000,6616000,138234⟩,⟨9480000,6632000,138398⟩,⟨9520000,6492000,136660⟩,⟨9520000,6584000,137919⟩,⟨9560000,6608000,138234⟩,⟨9560000,6624000,138398⟩,⟨9560000,6632000,138480⟩,⟨9600000,6536000,137519⟩,⟨9600000,6580000,137919⟩,⟨9600000,6604000,138234⟩,⟨9640000,6480000,135934⟩,⟨9640000,6488000,136897⟩,⟨9640000,6616000,138398⟩,⟨9680000,6596000,138234⟩,⟨9720000,6564000,137919⟩,⟨9720000,6616000,138480⟩,⟨9800000,6468000,136660⟩,⟨9800000,6560000,137919⟩,⟨9800000,6588000,138234⟩,⟨9800000,6604000,138398⟩,⟨9840000,6516000,137519⟩,⟨9880000,6460000,136660⟩,⟨9880000,6580000,138234⟩,⟨9920000,6548000,137919⟩,⟨9920000,6576000,138234⟩,⟨9920000,6592000,138398⟩,⟨9960000,6452000,136660⟩,⟨9960000,6572000,138234⟩,⟨10000000,6536000,137919⟩,⟨10000000,6564000,138234⟩,⟨10000000,6580000,138398⟩,⟨10040000,6584000,138480⟩,⟨10080000,6436000,135934⟩,⟨10080000,6560000,138234⟩,⟨10120000,6300000,135302⟩,⟨10120000,6432000,135934⟩,⟨10120000,6440000,136897⟩,⟨10120000,6484000,137519⟩,⟨10120000,6524000,137919⟩,⟨10120000,6552000,138234⟩,⟨10120000,6576000,138480⟩]
theorem ok_r7x1 : part step2 7 (intermediate.drop 8) r7x1 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r7x2 : List Row := [⟨10160000,6580000,138563⟩,⟨10200000,6544000,138234⟩,⟨10200000,6560000,138398⟩,⟨10280000,6420000,136660⟩,⟨10280000,6564000,138480⟩,⟨10320000,6508000,137919⟩,⟨10320000,6536000,138234⟩,⟨10360000,6532000,138234⟩,⟨10360000,6548000,138398⟩,⟨10360000,6556000,138480⟩,⟨10400000,6528000,138234⟩,⟨10400000,6544000,138398⟩,⟨10440000,6404000,136660⟩,⟨10440000,6456000,137519⟩,⟨10440000,6524000,138234⟩,⟨10440000,6552000,138480⟩,⟨10480000,6492000,137919⟩,⟨10480000,6520000,138234⟩,⟨10480000,6536000,138398⟩,⟨10520000,6488000,137919⟩,⟨10520000,6532000,138398⟩,⟨10560000,6392000,136660⟩,⟨10560000,6512000,138234⟩,⟨10600000,6388000,136660⟩,⟨10600000,6532000,138480⟩,⟨10640000,6508000,138234⟩,⟨10640000,6520000,138398⟩,⟨10720000,6500000,138234⟩,⟨10720000,6516000,138398⟩,⟨10920000,6480000,138234⟩]
theorem ok_r7x2 : part step2 7 (intermediate.drop 8) r7x2 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r8x0 : List Row := [⟨6720000,6176000,109988⟩,⟨6840000,6292000,114147⟩,⟨7120000,6568000,120797⟩,⟨7360000,6728000,126077⟩,⟨7360000,6820000,127687⟩,⟨7760000,6980000,133062⟩,⟨7760000,7232000,135425⟩,⟨8040000,7520000,138563⟩,⟨8200000,7280000,135996⟩,⟨8960000,7428000,138563⟩,⟨9400000,7388000,138563⟩,⟨10560000,6964000,134728⟩]
theorem ok_r8x0 : part step2 8 (intermediate.drop 9) r8x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r9x0 : List Row := [⟨7440000,6912000,112772⟩,⟨7680000,7144000,119206⟩,⟨7680000,7152000,119572⟩,⟨8120000,7532000,130137⟩,⟨8520000,7876000,134987⟩,⟨9000000,8088000,137757⟩,⟨9040000,8172000,138563⟩,⟨10560000,8444000,138963⟩,⟨10920000,8448000,141236⟩,⟨11040000,8432000,141236⟩,⟨11160000,8428000,141236⟩,⟨11200000,8388000,138963⟩,⟨11200000,8416000,141236⟩,⟨11360000,8408000,141236⟩,⟨11400000,8364000,138963⟩,⟨11400000,8400000,141236⟩,⟨11440000,8360000,138963⟩,⟨11440000,8396000,141236⟩,⟨11480000,8388000,141236⟩,⟨11520000,8384000,141236⟩,⟨11600000,8380000,141236⟩,⟨11640000,8372000,141236⟩,⟨11680000,8368000,141236⟩,⟨11720000,8364000,141236⟩,⟨11800000,8356000,139805⟩,⟨11920000,8348000,141236⟩,⟨12040000,8336000,141236⟩,⟨12080000,8332000,141236⟩,⟨12200000,8324000,141236⟩,⟨12240000,8316000,141236⟩,⟨12480000,8296000,141236⟩,⟨12640000,8280000,141236⟩]
theorem ok_r9x0 : part step2 9 (intermediate.drop 10) r9x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r10x0 : List Row := [⟨8400000,7884000,118612⟩,⟨8560000,8020000,123831⟩,⟨8560000,8036000,124113⟩,⟨9040000,8440000,134125⟩,⟨9760000,8836000,138563⟩,⟨10440000,9336000,141236⟩,⟨11040000,9364000,143451⟩,⟨11120000,9272000,141236⟩,⟨11640000,9224000,141236⟩,⟨11840000,9212000,141236⟩,⟨11960000,9204000,141236⟩,⟨12000000,9196000,141236⟩,⟨12120000,9192000,141236⟩,⟨12160000,9184000,141236⟩,⟨12200000,9176000,141236⟩,⟨12240000,9172000,141236⟩,⟨12280000,9164000,141236⟩,⟨12320000,9160000,140554⟩,⟨12320000,9240000,143451⟩,⟨12360000,9156000,140554⟩,⟨12360000,9236000,143451⟩,⟨12400000,9152000,139270⟩,⟨12440000,9148000,139270⟩,⟨12480000,9152000,141236⟩,⟨12520000,9144000,141236⟩,⟨12600000,9140000,141236⟩,⟨12640000,9132000,141236⟩,⟨12640000,9228000,143451⟩,⟨12720000,9128000,141236⟩,⟨12720000,9224000,143451⟩,⟨12760000,9200000,143451⟩,⟨12800000,9120000,141236⟩,⟨12800000,9196000,143451⟩,⟨12840000,9192000,143451⟩,⟨12880000,9112000,141236⟩,⟨12920000,9104000,140554⟩,⟨12920000,9188000,143451⟩,⟨12960000,9184000,143451⟩,⟨13000000,9180000,143451⟩,⟨13080000,9176000,143451⟩,⟨13120000,9092000,141236⟩,⟨13160000,9172000,143451⟩,⟨13200000,9080000,141236⟩,⟨13200000,9160000,143451⟩,⟨13280000,9072000,141236⟩,⟨13320000,9148000,143451⟩,⟨13760000,9064000,141236⟩]
theorem ok_r10x0 : part step2 10 (intermediate.drop 11) r10x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r11x0 : List Row := [⟨9160000,8620000,120766⟩,⟨9600000,9084000,133053⟩,⟨10080000,9536000,138563⟩,⟨10760000,9972000,139068⟩,⟨11560000,9976000,143451⟩,⟨13160000,10264000,145517⟩,⟨13360000,10244000,145517⟩,⟨13680000,10216000,145517⟩]
theorem ok_r11x0 : part step2 11 (intermediate.drop 12) r11x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r12x0 : List Row := [⟨9880000,9352000,121827⟩,⟨10480000,9944000,135425⟩,⟨11400000,10608000,141236⟩,⟨11440000,10872000,143451⟩,⟨12200000,11020000,145403⟩]
theorem ok_r12x0 : part step2 12 (intermediate.drop 13) r12x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r13x0 : List Row := [⟨10880000,10332000,127936⟩,⟨11440000,10880000,138480⟩,⟨12080000,11544000,143451⟩,⟨12400000,11368000,141236⟩,⟨13360000,11792000,145543⟩]
theorem ok_r13x0 : part step2 13 (intermediate.drop 14) r13x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r14x0 : List Row := [⟨11600000,11064000,127010⟩,⟨12120000,11584000,138505⟩,⟨12560000,12016000,139068⟩,⟨13560000,12440000,145543⟩,⟨16480000,12816000,147437⟩]
theorem ok_r14x0 : part step2 14 (intermediate.drop 15) r14x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r15x0 : List Row := [⟨12320000,11796000,128858⟩,⟨12560000,12024000,132644⟩,⟨13480000,12892000,143451⟩,⟨13760000,13240000,145403⟩]
theorem ok_r15x0 : part step2 15 (intermediate.drop 16) r15x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r16x0 : List Row := [⟨13280000,12768000,132338⟩,⟨14040000,13504000,143451⟩,⟨15640000,14224000,147437⟩]
theorem ok_r16x0 : part step2 16 (intermediate.drop 17) r16x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r17x0 : List Row := [⟨14320000,13804000,137997⟩,⟨14680000,14108000,143451⟩,⟨15040000,14512000,145543⟩,⟨16800000,14996000,147437⟩]
theorem ok_r17x0 : part step2 17 (intermediate.drop 18) r17x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r18x0 : List Row := [⟨15440000,14908000,141236⟩,⟨15640000,15120000,145403⟩,⟨16240000,15716000,147437⟩]
theorem ok_r18x0 : part step2 18 (intermediate.drop 19) r18x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r19x0 : List Row := [⟨16560000,16012000,145543⟩,⟨16960000,16416000,147437⟩]
theorem ok_r19x0 : part step2 19 (intermediate.drop 20) r19x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r20x0 : List Row := [⟨17640000,17116000,145543⟩,⟨17680000,17128000,148079⟩]
theorem ok_r20x0 : part step2 20 (intermediate.drop 21) r20x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r21x0 : List Row := [⟨18760000,18220000,148079⟩]
theorem ok_r21x0 : part step2 21 (intermediate.drop 22) r21x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r22x0 : List Row := [⟨19840000,19320000,148098⟩]
theorem ok_r22x0 : part step2 22 (intermediate.drop 23) r22x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r23x0 : List Row := [⟨20960000,20424000,148700⟩]
theorem ok_r23x0 : part step2 23 (intermediate.drop 24) r23x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r24x0 : List Row := [⟨22040000,21524000,148700⟩]
theorem ok_r24x0 : part step2 24 (intermediate.drop 25) r24x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r25x0 : List Row := [⟨23160000,22628000,148700⟩]
theorem ok_r25x0 : part step2 25 (intermediate.drop 26) r25x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r26x0 : List Row := [⟨24280000,23732000,148700⟩]
theorem ok_r26x0 : part step2 26 (intermediate.drop 27) r26x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r27x0 : List Row := [⟨25360000,24832000,148700⟩]
theorem ok_r27x0 : part step2 27 (intermediate.drop 28) r27x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
def r28x0 : List Row := [⟨26480000,25936000,148700⟩]
theorem ok_r28x0 : part step2 28 (intermediate.drop 29) r28x0 = true := by
  rw [← Scan.partN_eq]
  decide +kernel
#print axioms ok_r28x0
end Skips2
