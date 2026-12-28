module

public import NOTT.KProof.IndexedBoard
public import NOTT.KProof.NaturalStart

@[expose] public section

/- Check the graph used by the gate recurrence. The checks below imply the
   original OrderData and Link, and the specialized charges agree with fees. -/
noncomputable section
namespace NOTTKernel.FastBoard
open Insertion Insertion.Tree Insertion.Rows Insertion.Rows.Graph Insertion.Rows.Replay
open Insertion.Gate (Image Choice Site)
open Insertion.Certificate
open NOTTKernel.SiteCache
open NOTTKernel.Natural (filt every ex f_eq e_eq ex_eq)
set_option autoImplicit false
set_option maxRecDepth 32000
set_option maxHeartbeats 10000000

theorem rank_bit (y i : Nat) : y &&& 2^i = 2^i ↔ y.testBit i = true := by
  rw [contained]
  simp [Nat.testBit_two_pow]

theorem add_zero (a b : Charges) : Charges.add 0 a b = b := by
  cases b
  simp [Charges.add]

/-- The contribution involving ranks and last predecessors can be recovered
    exactly from the decrease of the price along an edge. Only inversion
    fees still depend specifically on the column being opened. -/
structure Grouped where
  invs : Nat → Nat → Int
  price : Nat → Int
  bonus : Nat → Int

def test (y i : Nat) := Nat.beq (Nat.land y (2^i)) (2^i)

def includeWeight (d : List Nat) (w : Int) (h : Grouped) : Field → Grouped
  | .rank i => ⟨h.invs,fun y => bif test y i then h.price y else w + h.price y,h.bonus⟩
  | .last i => ⟨h.invs,fun y =>
      let z := d.getD i 0
      bif Nat.beq (Nat.land y z) z then h.price y else w + h.price y,h.bonus⟩
  | .inv i j => ⟨fun k => bif Nat.beq k j then
      (fun y => bif test y i then h.invs k y else w + h.invs k y)
      else h.invs k,h.price,h.bonus⟩
  | .run z => ⟨h.invs,h.price,fun y =>
      bif Nat.beq z y then w + h.bonus y else h.bonus y⟩

def group (d : List Nat) (u : Row Field) : List Field → Grouped :=
  List.rec (motive := fun _ => Grouped) ⟨fun _ _ => 0,fun _ => 0,fun _ => 0⟩ fun x _ rest =>
    bif u.coeff x == 0 then rest else includeWeight d (u.coeff x) rest x

def Grouped.asCharges (d : List Nat) (a : Int) (h : Grouped) : Charges :=
  ⟨a,fun y i =>
    (h.price y - h.price (Nat.lor y (2^i))) * (Int.ofNat (digits d.length y).length + 1)
      + h.invs i y, h.price, h.bonus⟩

def together (d : List Nat) (u : Row Field) (xs : List Field) : Charges :=
  (group d u xs).asCharges d u.term

theorem test_eq (y i : Nat) : test y i = y.testBit i := by
  apply Bool.eq_iff_iff.mpr
  rw [test,Nat.beq_eq]
  exact rank_bit y i

def plusPrice (z : Nat) (w : Int) (h : Grouped) : Grouped :=
  ⟨h.invs,fun y => bif Nat.beq (Nat.land y z) z then h.price y else w + h.price y,h.bonus⟩

theorem price_time (d : List Nat) (a : Int) (z : Nat) (w : Int) (h : Grouped) :
    (plusPrice z w h).asCharges d a =
    Charges.add w (timeFee d.length z) (h.asCharges d a) := by
  simp only [plusPrice,Grouped.asCharges,Charges.add,timeFee,Int.mul_zero,Int.zero_add,
    Bool.cond_eq_ite,Nat.beq_eq]
  congr 1
  · funext y i
    have sub : y &&& z = z → (y ||| 2^i) &&& z = z := by
      intro e
      exact contained.mpr fun j b => by simp [contained.mp e _ b]
    change ((if y &&& z = z then h.price y else w + h.price y) -
       (if (y ||| 2^i) &&& z = z then h.price (y ||| 2^i) else w + h.price (y ||| 2^i))) *
       (Int.ofNat (digits d.length y).length + 1) + h.invs i y = _
    by_cases e : y &&& z = z
    · simp [e,sub e]
    by_cases q : (y ||| 2^i) &&& z = z
    · simp only [e,q,ite_true,ite_false,ne_eq,not_false_eq_true,and_self]
      rw [Int.add_sub_assoc,Int.add_mul,Int.add_assoc]
      rfl
    · simp [e,q]
      congr 1
      omega
  · funext y
    change (if y &&& z = z then h.price y else w + h.price y) = _
    split <;> simp_all

theorem grouped_eq (d : List Nat) (a w : Int) (h : Grouped) (x : Field) :
    (includeWeight d w h x).asCharges d a =
    Charges.add w (x.fee d) (h.asCharges d a) := by
  cases x with
  | rank i => exact price_time d a (2^i) w h
  | last i => exact price_time d a (d.getD i 0) w h
  | inv i j =>
    simp only [includeWeight,Grouped.asCharges,Charges.add,Field.fee,Int.mul_zero,Int.zero_add,
      Bool.cond_eq_ite,Nat.beq_eq,test_eq]
    congr 1
    funext y k
    by_cases e : k = j <;> cases b : y.testBit i <;>
      simp [e,b,Int.add_left_comm]
  | run z =>
    simp only [includeWeight,Grouped.asCharges,Charges.add,Field.fee,Int.mul_zero,Int.zero_add,
      Bool.cond_eq_ite,Nat.beq_eq]
    congr 1
    funext y
    by_cases e : z = y <;> simp [e]

theorem together_eq (d : List Nat) (u : Row Field) (xs : List Field) :
    together d u xs = fees d u xs := by
  induction xs with
  | nil =>
    change (Grouped.mk (fun _ _ => 0) (fun _ => 0) (fun _ => 0)).asCharges d u.term = _
    simp [Grouped.asCharges,fees,Charges.fixed]
  | cons x xs ih =>
    change (bif u.coeff x == 0 then group d u xs
      else includeWeight d (u.coeff x) (group d u xs) x).asCharges d u.term = _
    rw [Bool.cond_eq_ite,fees]
    by_cases he : u.coeff x = 0
    · simp only [he,BEq.rfl,ite_true,add_zero]
      exact ih
    · rw [ite_eq_right (by simpa using he),grouped_eq,← ih]
      rfl

/-- Strict increase on neighboring entries suffices for all later entries. -/
def sortedFrom : List Nat → Nat → Bool :=
  List.rec (motive := fun _ => Nat → Bool) (fun _ => true)
    fun x _ rest lo => Nat.ble lo x && rest x.succ

theorem sortedFrom_ok (xs : List Nat) (lo : Nat) (ok : sortedFrom xs lo = true) :
    (∀ x ∈ xs, lo ≤ x) ∧ xs.Pairwise (· < ·) := by
  induction xs generalizing lo with
  | nil => simp
  | cons x xs ih =>
    change (Nat.ble lo x && sortedFrom xs x.succ) = true at ok
    rw [Bool.and_eq_true,Nat.ble_eq] at ok
    have h := ih _ ok.2
    exact ⟨fun y m => (List.mem_cons.mp m).elim (fun e => e ▸ ok.1)
      (fun n => Nat.le_trans ok.1 (Nat.le_of_lt (h.1 y n))),
      List.pairwise_cons.mpr ⟨h.1,h.2⟩⟩

def bits (d : List Nat) (y : Nat) := filt (test y) (List.range d.length)
def needed (d : List Nat) : List Nat → Nat :=
  List.rec (motive := fun _ => Nat) 0 (fun j _ m => Nat.lor (d.getD j 0) m)

theorem needed_eq (d ds : List Nat) (i : Nat) :
    (needed d ds).testBit i ≠ true ↔ ∀ j ∈ ds, (d.getD j 0).testBit i ≠ true := by
  induction ds with
  | nil => simp [needed]
  | cons x xs ih =>
    change ((d.getD x 0 ||| needed d xs).testBit i ≠ true) ↔ _
    rw [Nat.testBit_or, List.forall_mem_cons,←ih]
    cases (d.getD x 0).testBit i <;> simp

def predBits (d : List Nat) (y : Nat) : List Nat :=
  let ds := bits d y
  let m := needed d ds
  filt (fun i => !test m i) ds

theorem bits_eq (d : List Nat) (y : Nat) : bits d y = digits d.length y :=
  by rw [bits,funext (test_eq y),f_eq]; rfl

theorem predBits_eq (d : List Nat) (y : Nat) : predBits d y = incoming d y := by
  simp only [predBits, incoming, f_eq, bits_eq,test_eq]
  apply congrArg (fun p => (digits d.length y).filter p)
  funext i
  apply Bool.eq_iff_iff.mpr
  rw [Bool.not_eq_true',Bool.eq_false_iff,needed_eq]
  simp [free]

/-- A candidate table of multiplicities. Soundness depends only on the
    checked recurrence, so the particular lookup convention is immaterial. -/
def entry (x : Nat) : List (Nat × Nat) → Nat :=
  List.rec (motive := fun _ => Nat) 0 fun a _ h => bif Nat.beq a.1 x then a.2 else h

def countAt (d : List Nat) (xs : List Nat) (x : Nat) : Nat :=
  entry x ((ideals d).zip xs)

def countSum (f : Nat → Nat) (y : Nat) : List Nat → Nat :=
  List.rec (motive := fun _ => Nat) 0 fun i _ h => Nat.add (f (prev y i)) h

theorem countSum_eq (d : List Nat) (f : Nat → Nat) (y : Nat) :
    Int.ofNat (countSum f y (predBits d y)) =
    backSum d 0 y (fun a _ => Int.ofNat (f a)) := by
  rw [predBits_eq, incoming, backSum]
  generalize digits d.length y = ds
  induction ds with
  | nil => rfl
  | cons i ds ih =>
    rw [List.filter_cons,Finite.cons]
    by_cases h : free d 0 y i
    · simp only [h,decide_true,ite_true]
      change Int.ofNat (f (prev y i)) + Int.ofNat (countSum f y _) = _
      rw [ih]
      rfl
    · simpa [h] using ih

def countsOK (d : List Nat) (f : Nat → Nat) : Bool :=
  Nat.beq (f 0) 1 && every (fun y =>
    Nat.beq y 0 || Nat.beq (f y) (countSum f y (predBits d y))) (ideals d)

theorem checkedCounts {d : List Nat} {f : Nat → Nat} (ok : countsOK d f = true) :
    Counts d (fun y => Int.ofNat (f y)) := by
  simp only [countsOK, Bool.and_eq_true, Nat.beq_eq, e_eq,
    Bool.or_eq_true,List.all_eq_true] at ok
  refine ⟨by simp [ok.1],?_⟩
  intro z m hz
  rw [(ok.2 z m).resolve_left hz]
  exact countSum_eq ..

def multiplicities (d xs : List Nat) : Option {f // Counts d f} :=
  let f := countAt d xs
  if a : countsOK d f = true then some ⟨_, checkedCounts a⟩ else none

def readParts (d : List Nat) (r : Nat) (p : Packet) : Option (Parts d r) :=
  let e := if p.multiplicities.isEmpty then none else multiplicities d p.multiplicities
  p.lines.mapM fun line => do
    let w::u := line | none
    let y ← decode d r e u
    some (w,y)

/-- A key is well formed if every dependency points to an earlier bit.
    Together with distinct keys, this implies the entire OrderData contract. -/
def orderCheck (d : List Nat) : Bool :=
  every (fun i => Nat.ble (d.getD i 0).succ (2^i)) (List.range d.length)

theorem orderCheck_small (d : List Nat) (ok : orderCheck d = true) :
    Small (fun i => d.getD i 0) := by
  simp only [orderCheck,e_eq,List.all_eq_true,List.mem_range,Nat.ble_eq] at ok
  intro i
  by_cases h : i < d.length
  · exact ok i h
  · simp [List.getD_eq_getElem?_getD,List.getElem?_eq_none (Nat.le_of_not_lt h),
      Nat.two_pow_pos]

theorem good_iff (d : List Nat) (s : Small (fun i => d.getD i 0)) (y : Nat) :
    y ∈ ideals d ↔ Good (fun i => d.getD i 0) d.length y := by
  have h : word (fun i => d.getD i 0) d.length = d := by
    apply List.ext_getElem (word_length ..)
    intro i _ hi
    have a := word_get (fun i => d.getD i 0) hi
    simpa [List.getD_eq_getElem?_getD,hi,List.getElem?_eq_getElem] using a
  have u := ideals_exact (a := y) (n := d.length) s
  rw [h] at u
  exact u

theorem below_length {n y i : Nat} (l : y < 2^n) (a : y.testBit i = true) : i < n := by
  apply Nat.lt_of_not_ge
  intro h
  have r := Nat.lt_of_lt_of_le l (Nat.pow_le_pow_right (by decide : 0 < 2) h)
  simp [Nat.testBit_lt_two_pow r] at a

theorem prev_bit {y i : Nat} (hi : y.testBit i = true) (j : Nat) :
    (prev y i).testBit j = true ↔ y.testBit j = true ∧ j ≠ i := by
  by_cases e : j = i
  · simp [prev,Nat.testBit_xor,e,hi]
  · simp [prev,Nat.testBit_xor,e,Ne.symm e]

theorem prev_height (d : List Nat) {y i : Nat} (h : i ∈ digits d.length y) :
    ht d (prev y i)+1 = ht d y := by
  have nod : (digits d.length y).Nodup := List.Pairwise.filter _ List.nodup_range
  have eq : digits d.length (prev y i) = (digits d.length y).erase i := by
    rw [nod.erase_eq_filter]
    unfold digits
    rw [List.filter_filter]
    apply congrArg (fun p => (List.range d.length).filter p)
    funext j
    apply Bool.eq_iff_iff.mpr
    simp [prev_bit (in_digits.mp h).2,and_comm]
  have p := List.length_pos_of_mem h
  rw [ht,ht,eq,List.length_erase_of_mem h]
  omega

theorem descent {d : List Nat} (s : Small (fun i => d.getD i 0))
    (y : Nat) (my : y ∈ ideals d) (i : Nat) (mi : i ∈ incoming d y) :
    prev y i ∈ ideals d ∧ prev y i < y ∧ sub (prev y i) y ∧
      ht d (prev y i)+1 = ht d y ∧ (prev y i).testBit i ≠ true := by
  obtain ⟨m,f⟩ := List.mem_filter.mp mi
  have a := (in_digits.mp m).2
  have u := of_decide_eq_true f
  have b := (good_iff d s y).mp my
  have sp : sub (prev y i) y := contained.mpr fun j hj => ((prev_bit a j).mp hj).1
  have p : (prev y i).testBit i ≠ true := by simp [prev_bit a]
  have lt : prev y i < y := by
    have le : prev y i ≤ y := (show y &&& prev y i = prev y i from sp) ▸
        (Nat.and_le_left (n := y) (m := prev y i))
    exact Nat.lt_of_le_of_ne le (fun eq => p ((congrArg (fun x : Nat => x.testBit i) eq).trans a))
  refine ⟨(good_iff d s _).mpr ⟨Nat.lt_trans lt b.1,?_⟩,lt,sp,prev_height d m,p⟩
  intro j lj hj k hk
  have aj := ((prev_bit a j).mp hj).1
  exact (prev_bit a k).mpr ⟨b.2 j lj aj k hk,fun e =>
    u.2 j (in_digits.mpr ⟨lj,aj⟩) (e ▸ hk)⟩

/-- Delete the largest bit in the difference. Every larger bit already belongs
    to the smaller ideal and cannot depend on the bit being removed. -/
theorem removal {d : List Nat} (s : Small (fun i => d.getD i 0))
    (y : Nat) (my : y ∈ ideals d) (x : Nat) (mx : x ∈ ideals d)
    (subxy : sub x y) (ne : x ≠ y) : ∃ i ∈ incoming d y, sub x (prev y i) := by
  have a := (good_iff d s y).mp my
  have b := (good_iff d s x).mp mx
  let rest := (digits d.length y).filter fun i => !x.testBit i
  cases h : rest.max? with
  | none =>
    have z := List.max?_eq_none_iff.mp h
    exfalso
    apply ne
    apply Tree.ext
    intro i
    refine ⟨contained.mp subxy i,fun hi => ?_⟩
    cases c : x.testBit i with
    | true => rfl
    | false =>
      have m : i ∈ rest := List.mem_filter.mpr
        ⟨in_digits.mpr ⟨below_length a.1 hi,hi⟩,by simp [c]⟩
      simp [z] at m
  | some i =>
    obtain ⟨m,largest⟩ := List.max?_eq_some_iff.mp h
    obtain ⟨mi,ax⟩ := List.mem_filter.mp m
    have ay := (in_digits.mp mi).2
    have nx : x.testBit i ≠ true := by simpa using ax
    refine ⟨i,List.mem_filter.mpr ⟨mi,decide_eq_true ?_⟩,contained.mpr ?_⟩
    · refine ⟨by simp,?_⟩
      intro j hj dep
      have small := small_bit s dep
      have off : (x.testBit j) ≠ true :=
        fun on => nx (b.2 j (in_digits.mp hj).1 on i dep)
      exact Nat.not_le_of_lt small (largest j (List.mem_filter.mpr ⟨hj,by simpa using off⟩))
    · intro j hj
      exact (prev_bit ay j).mpr ⟨contained.mp subxy j hj,fun eq => nx (eq ▸ hj)⟩

theorem orderCheck_ok {d : List Nat} (ord : (ideals d).Pairwise (· < ·))
    (ok : orderCheck d = true) : OrderData d := by
  have s := orderCheck_small d ok
  refine ⟨ord.imp (fun h => Nat.ne_of_lt h),?_,?_,?_,?_,descent s,removal s⟩
  · exact (good_iff d s 0).mpr ⟨Nat.two_pow_pos _,fun j _ h => by simp at h⟩
  · apply (good_iff d s _).mpr
    refine ⟨Nat.sub_lt (Nat.two_pow_pos _) (by decide),?_⟩
    intro j lj _ k hk
    simpa [top,Nat.testBit_two_pow_sub_one] using Nat.lt_trans (small_bit s hk) lj
  · have h : digits d.length (top d) = List.range d.length :=
      List.filter_eq_self.mpr fun i hi => by
        simpa [top,Nat.testBit_two_pow_sub_one] using List.mem_range.mp hi
    rw [ht,h,List.length_range]
  · intro y my
    apply contained.mpr
    intro i hi
    simpa [top,Nat.testBit_two_pow_sub_one] using below_length ((good_iff d s y).mp my).1 hi

def edges (d : List Nat) (h : Charges) (y : Nat) :=
  (predBits d y).map fun i => (prev y i,h.step (prev y i) i)

theorem edges_eq (d : List Nat) (h : Charges) (y : Nat) : edges d h y = incomingCost d h y := by
  rw [edges,predBits_eq,incomingCost]

def checkSubset (y : Nat) : List Nat → List Nat → Bool :=
  List.rec (motive := fun _ => List Nat → Bool) List.isEmpty fun x _ t =>
    bif Nat.beq (Nat.land x y) y then fun l => List.casesOn l false
      (fun k ks => Nat.beq x k && t ks)
    else t

def coneCheck (ks : List Nat) (f : Reader) (y : Nat) : Bool :=
  let s := f y
  match s.pred with
  | [] => checkSubset y ks s.above
  | (x,_)::_ => checkSubset y (f x).above s.above

def locations2 (n : Nat) (f : Reader) (ks : List Nat) : Nat → Bool :=
  List.rec (motive := fun _ => Nat → Bool) (fun _ => true) (fun y _ rest i =>
    let s := f y
    Nat.beq s.pos i && Nat.ble i.succ n &&
    coneCheck ks f y && rest i.succ) ks

def chargeEdges (h : Grouped) (y : Nat) (height : Int) : List Nat → List (Nat × Int) → Bool :=
  List.rec (motive := fun _ => List (Nat × Int) → Bool) List.isEmpty fun i _ rest es =>
    List.casesOn es false fun a tail =>
      Nat.beq (Nat.xor y (2^i)) a.1 &&
      (a.2 == (h.price a.1 - h.price y) * height + h.invs i a.1) && rest tail

def stepCosts (d : List Nat) (h : Grouped) (y : Nat) (es : List (Nat × Int)) :=
  chargeEdges h y (((bits d y).length : Int)) (predBits d y) es

/-- Each incoming edge increases the height by one. Its predecessor and
    final mask are already available as literal indices in the table. -/
theorem entry_eq (d : List Nat) (y i : Nat) (m : i ∈ incoming d y) :
    prev y i ||| 2^i = y := by
  have a := (in_digits.mp (List.mem_filter.mp m).1).2
  apply Tree.ext
  intro j
  by_cases e : j = i
  · simp [prev,Nat.testBit_xor,e,a]
  · simp [prev,Nat.testBit_xor,Ne.symm e]

theorem chargeEdges_ok (d : List Nat) (h : Grouped) (t : Int) (y : Nat)
    (is : List Nat) (es : List (Nat × Int)) (m : ∀ i ∈ is, i ∈ incoming d y) :
    chargeEdges h y (((bits d y).length : Int)) is es = true ↔
      es = is.map fun i => (prev y i,(h.asCharges d t).step (prev y i) i) := by
  induction is generalizing es with
  | nil => cases es <;> simp [chargeEdges]
  | cons i is ih =>
    have mi := m i (List.mem_cons_self ..)
    have tail := fun j (u : j ∈ is) => m j (List.mem_cons_of_mem _ u)
    have eq : (h.asCharges d t).step (prev y i) i =
        (h.price (prev y i) - h.price y) * ((bits d y).length : Int) + h.invs i (prev y i) := by
      have k := prev_height d (List.mem_filter.mp mi).1
      have e : ((bits d y).length : Int) =
          ((digits d.length (prev y i)).length : Int) + 1 := by
        rw [bits_eq]
        unfold ht at k
        omega
      rw [e]
      have u : Nat.lor (prev y i) (2^i) = y := entry_eq d y i mi
      simp only [Grouped.asCharges,u]; rfl
    change (List.casesOn es false (fun a rest =>
      Nat.beq (prev y i) a.1 &&
      (a.2 == (h.price a.1 - h.price y) * ((bits d y).length : Int) + h.invs i a.1) &&
        chargeEdges h y (((bits d y).length : Int)) is rest) = true) ↔ _
    cases es with
    | nil => simp
    | cons a es =>
      cases a with
      | mk z w =>
        by_cases zEq : z = prev y i
        · subst z; simp [ih es tail,eq]
        · simp [Ne.symm zEq,zEq]

theorem stepCosts_ok (d : List Nat) (h : Grouped) (t : Int) (y : Nat)
    (es : List (Nat × Int)) :
    stepCosts d h y es = true ↔ es = incomingCost d (h.asCharges d t) y := by
  rw [stepCosts,predBits_eq]
  exact chargeEdges_ok d h t y _ _ (fun _ m => m)

theorem checkSubset_ok (y : Nat) (xs ys : List Nat) :
    checkSubset y xs ys = true ↔ ys = xs.filter (Gate.below y) := by
  induction xs generalizing ys with
  | nil => cases ys <;> simp [checkSubset]
  | cons x xs ih =>
    change ((bif Nat.beq (Nat.land x y) y then fun l =>
       List.casesOn l false (fun k ks => Nat.beq x k && checkSubset y xs ks)
       else checkSubset y xs) ys = true) ↔ _
    change ((bif Nat.beq (x &&& y) y then fun l =>
       List.casesOn l false (fun k ks => Nat.beq x k && checkSubset y xs ks)
       else checkSubset y xs) ys = true) ↔ _
    rw [List.filter_cons]
    by_cases h : x &&& y = y
    · cases ys <;> simp [h,Gate.below,ih]
      rw [@eq_comm Nat x] <;> simp
    · simp [h,Gate.below,ih]


theorem locations2_ok {n : Nat} {f : Reader} (ks : List Nat)
    (xs : List Nat) (i : Nat)
    (ok : List.rec (motive := fun _ => Nat → Bool) (fun _ => true) (fun y _ rest j =>
      let s := f y
      Nat.beq s.pos j && Nat.ble j.succ n &&
      coneCheck ks f y && rest j.succ) xs i = true) :
    ∀ y ∈ xs, (f y).pos < n ∧ (∃ j, (f y).pos = i+j ∧ xs[j]? = some y) ∧
      coneCheck ks f y = true := by
  induction xs generalizing i with
  | nil => simp
  | cons x xs ih =>
    simp only [Bool.and_eq_true,Nat.beq_eq,Nat.ble_eq] at ok
    obtain ⟨⟨⟨hx,l⟩,a⟩,t⟩ := ok
    intro y m
    rcases List.mem_cons.mp m with rfl|mem
    · exact ⟨hx.symm ▸ l,⟨0,hx,rfl⟩,a⟩
    · obtain ⟨p,⟨j,hj,ind⟩,above⟩ := ih _ t y mem
      exact ⟨p,⟨j.succ,by rw [hj,Nat.succ_add,Nat.add_succ],ind⟩,above⟩

/-- A predecessor lies strictly below the current ideal, so its checked cone
    contains every possible member of the current cone. -/
theorem smallerCone {d : List Nat} {h : Charges} {ks : List Nat} {f : Reader}
    (ord : OrderData d) (eq : ks = ideals d)
    (pred : ∀ y ∈ ks, (f y).pred = incomingCost d h y)
    (ok : ∀ y ∈ ks, coneCheck ks f y = true) :
    ∀ y ∈ ks, (f y).above = ks.filter (Gate.below y) := by
  subst ks
  intro y
  induction y using Nat.strongRecOn with
  | ind y ih =>
    intro m
    have a := ok y m
    unfold coneCheck at a
    dsimp only at a
    cases he : (f y).pred with
    | nil =>
      rw [he] at a
      exact (checkSubset_ok ..).mp a
    | cons p ps =>
      rw [he] at a
      have mem : p ∈ incomingCost d h y := by
        rw [←pred y m,he]; exact List.mem_cons_self
      obtain ⟨i,u,rfl⟩ := List.mem_map.mp mem
      obtain ⟨subm,lt,sub,_⟩ := ord.edge y m i u
      rw [checkSubset_ok,ih _ lt subm,List.filter_filter] at a
      rw [a]
      apply congrArg (fun q => (ideals d).filter q)
      funext z
      apply Bool.eq_iff_iff.mpr
      simp only [Gate.below,Bool.and_eq_true,beq_iff_eq]
      exact ⟨And.left, fun b => ⟨b,Graph.trans sub b⟩⟩

def links (d : List Nat) (r : Nat) (t : Int) (h : Grouped) (v : Image) (f : Reader) : Bool :=
  (v.keys == Tree.ideals d) && sortedFrom v.keys 0 &&
  (v.gates == Graph.proper d r) && (v.last == top d) && (v.root == t) &&
  locations2 v.size f v.keys 0 &&
  every (fun y =>
    let s := f y
    (s.price == h.price y) && (s.bonus == h.bonus y) &&
    stepCosts d h y s.pred) v.keys

theorem links_ok {d : List Nat} {r : Nat} {t : Int} {h : Grouped} {v : Image} {idx : Index}
    (idxOK : refresh v idx = idx)
    (maskOK : orderCheck d = true)
    (ok : links d r t h v (fetch v idx) = true) : Link d r (h.asCharges d t) v := by
  rw [fetch_eq idxOK] at ok
  simp only [links, Bool.and_eq_true, beq_iff_eq,e_eq, stepCosts_ok d h t, List.all_eq_true] at ok
  obtain ⟨⟨⟨⟨⟨⟨hk,ho⟩,hg⟩,hl⟩,hr⟩,loc⟩,a⟩ := ok
  have ord := (sortedFrom_ok _ _ ho).2
  have pos := locations2_ok (n := v.size) (f := v.atKey) v.keys v.keys 0 loc
  have cover := smallerCone (f := v.atKey) (h := h.asCharges d t)
      (orderCheck_ok (hk ▸ ord) maskOK) hk
      (fun y m => (a y m).2) (fun y m => (pos y m).2.2)
  refine ⟨hk, ord, hg, hl, hr, fun y m => (pos y m).1, ?_,
    cover, fun y m => (a y m).1.1,
    fun y m => (a y m).1.2, fun y m => (a y m).2⟩
  intro y m
  obtain ⟨j,eq,hj⟩ := (pos y m).2.1
  rw [Gate.Image.loc,eq,Nat.zero_add]
  exact hj

/-- Compile a linear form directly into its seven independent coordinate
    types. Each query only walks contributions with the right type. -/
structure TableView where
  total : Int
  rank : Nat → Int
  last : Nat → Int
  inv : Nat → Nat → Int
  run : Nat → Int
  start : Nat → Int
  stop : Nat → Int

def insertAt (i : Nat) (w : Int) (f : Nat → Int) (x : Nat) :=
  bif Nat.beq x i then w + f x else f x

def put (h : TableView) (w : Int) : Var → TableView
  | .total => {h with total := w+h.total}
  | .field (.rank i) => {h with rank := insertAt i w h.rank}
  | .field (.last i) => {h with last := insertAt i w h.last}
  | .field (.inv i j) => {h with inv := fun y => bif Nat.beq y j then insertAt i w (h.inv y) else h.inv y}
  | .field (.run z) => {h with run := insertAt z w h.run}
  | .start z => {h with start := insertAt z w h.start}
  | .stop z => {h with stop := insertAt z w h.stop}

def makeTable : Form → TableView :=
  List.rec (motive := fun _ => TableView)
    ⟨0,fun _ => 0,fun _ => 0,fun _ _ => 0,fun _ => 0,fun _ => 0,fun _ => 0⟩
    (fun p _ h => put h p.2 p.1)

def TableView.get (h : TableView) : Var → Int
  | .total => h.total
  | .field (.rank i) => h.rank i
  | .field (.last i) => h.last i
  | .field (.inv i j) => h.inv j i
  | .field (.run z) => h.run z
  | .start z => h.start z
  | .stop z => h.stop z

theorem put_get (h : TableView) (w : Int) (a b : Var) :
    (put h w a).get b = (if b=a then w else 0) + h.get b := by
  cases a with
  | field f =>
    cases b with
    | field g =>
      cases f <;> cases g <;> simp [put,TableView.get,insertAt,Bool.cond_eq_ite]
      all_goals split <;> simp_all [insertAt,Bool.cond_eq_ite]
      all_goals split <;> simp_all
    | _ => cases f <;> simp [put,TableView.get]
  | _ =>
    cases b with
    | field g => cases g <;> simp [put,TableView.get]
    | _ => simp [put,TableView.get,insertAt,Bool.cond_eq_ite] <;> split <;> simp_all

theorem table_eq (g : Form) : (makeTable g).get = atVar g := by
  funext x
  unfold atVar
  induction g with
  | nil =>
    cases x with
    | field f => cases f <;> rfl
    | _ => rfl
  | cons p g ih =>
    change (put (makeTable g) p.2 p.1).get x = _
    rw [put_get,ih,Finite.cons]


/-- Check a coordinate is among the columns by inspecting the relevant
    range, the inversion condition, or the list of ideals. -/
def listed (d : List Nat) : Var → Bool
  | .total => true
  | .field (.rank i) | .field (.last i) => Nat.ble i.succ d.length
  | .field (.inv i j) =>
    Nat.ble i.succ j && Nat.ble j.succ d.length && !(d.getD j 0).testBit i
  | .field (.run z) => ex (Nat.beq z) (ideals d)
  | _ => false

def names (I : List Field) : List Var := .total :: I.map Var.field

theorem listed_ok (d : List Nat) (x : Var) (hx : listed d x = true) :
    x ∈ names (columns d) := by
  cases x with
  | total => exact List.mem_cons_self ..
  | field f =>
    apply List.mem_cons_of_mem _ (List.mem_map.mpr ⟨f,?_,rfl⟩)
    cases f with
    | rank i | last i =>
      simp only [listed,Nat.ble_eq] at hx
      have h : i < d.length := hx
      simp [columns,h]
    | inv i j =>
      simp only [listed,Nat.ble_eq,Bool.and_eq_true,Bool.not_eq_true'] at hx
      have h : i < j := hx.1.1
      have q : j < d.length := hx.1.2
      simp [columns]
      exact ⟨j,q,i,⟨h, by simpa using hx.2⟩,rfl,rfl⟩
    | run z =>
      simp only [listed,ex_eq,List.any_eq_true,Nat.beq_eq] at hx
      obtain ⟨_,h,rfl⟩ := hx
      simp [columns,h]
  | _ => contradiction

theorem legalColumns (d : List Nat) : ∀ f ∈ columns d, f.fits d := by
  simp only [columns,List.mem_append,List.mem_map,List.mem_flatMap,List.mem_filter,
    List.mem_range]
  rintro f (((⟨i,t,rfl⟩|⟨i,t,rfl⟩)|⟨j,u,i,⟨t,_⟩,rfl⟩)|⟨z,t,rfl⟩)
  · exact t
  · exact t
  · exact ⟨t,u⟩
  · exact t

theorem distinctColumns (d : List Nat) (ord : (ideals d).Nodup) :
    (names (columns d)).Nodup := by
  have invs : (List.flatMap (fun j => ((List.range j).filter
      (fun i => !(d.getD j 0).testBit i)).map (fun i => Field.inv i j))
      (List.range d.length)).Nodup := by
    refine Finite.distinct_flat List.nodup_range (fun j _ => ?_) ?_
    · exact List.Pairwise.map _ (fun _ _ h e => h (Field.inv.inj e).1)
        (List.Pairwise.filter _ List.nodup_range)
    · intro i _ j _ x a b
      obtain ⟨_,_,rfl⟩ := List.mem_map.mp a
      obtain ⟨_,_,e⟩ := List.mem_map.mp b
      exact (Field.inv.inj e).2.symm
  rw [names,List.nodup_cons]
  refine ⟨by simp, List.Pairwise.map (R := (· ≠ ·)) Var.field (fun _ _ h e => h (Var.field.inj e)) ?_⟩
  change (columns d).Nodup
  simp only [columns, List.nodup_append]
  exact ⟨⟨⟨List.Pairwise.map _ (fun _ _ h e => h (Field.rank.inj e)) List.nodup_range,
    List.Pairwise.map _ (fun _ _ h e => h (Field.last.inj e)) List.nodup_range,
    by simp⟩, invs, by
        simp only [List.mem_append,List.mem_map,List.mem_flatMap]
        rintro _ (⟨_,_,rfl⟩|⟨_,_,rfl⟩) _ ⟨_,_,_,_,rfl⟩ <;> simp⟩,
    List.Pairwise.map _ (fun _ _ h e => h (Field.run.inj e)) ord, by
      simp only [List.mem_append,List.mem_map,List.mem_flatMap]
      rintro _ ((⟨_,_,rfl⟩|⟨_,_,rfl⟩)|⟨_,_,_,_,rfl⟩) _ ⟨_,_,rfl⟩ <;> simp⟩

def prune (g : Form) : Form := filt (fun a => !(a.2 == 0)) g

theorem prune_eq (g : Form) : atVar (prune g) = atVar g := by
  funext x
  unfold prune atVar
  rw [f_eq]
  induction g with
  | nil => rfl
  | cons a g ih =>
    rw [List.filter_cons,Finite.cons]
    by_cases h : a.2 = 0
    · simp [h,ih]
    · simp [h,Finite.cons,ih]

def support (d : List Nat) (f : Form) : Bool :=
  let g := prune f
  every (fun a => listed d a.1 || (makeTable g).get a.1 == 0) g

theorem row_eq (I : List Field) (g : Form) :
    checkedRow I (Direct.simpleLine g) = (names I).map (fun v => (v,atVar g v)) := by
  simp [checkedRow,Direct.simpleLine,names,T,List.map_map,Function.comp_def]

theorem supported (d : List Nat) (g : Form) (ord : (ideals d).Nodup)
    (ok : support d g = true) : Same (checkedRow (columns d) (Direct.simpleLine g)) g := by
  simp only [support, e_eq, List.all_eq_true, table_eq, Bool.or_eq_true, beq_iff_eq] at ok
  rw [row_eq]
  intro i _
  unfold atVar
  rw [Finite.mapped]
  let f := fun x : Var => @ite Int (x=i) (Classical.propDecidable _) (atVar g i) 0
  have hx : (fun v : Var => if i=v then atVar g v else (0:Int)) = f := by
    funext v
    by_cases e : i = v <;> simp [e,f,eq_comm]
  change Finite.tally (names (columns d)) (fun v => if i=v then atVar g v else 0) = atVar g i
  rw [hx]
  unfold f
  rw [Finite.pick (distinctColumns d ord)]
  split
  · rfl
  rename_i absent
  rw [←prune_eq g]
  by_cases present : i ∈ (prune g).map Prod.fst
  · obtain ⟨a,h,rfl⟩ := List.mem_map.mp present
    exact ((ok a h).resolve_left (fun h => absent (listed_ok _ _ h))).symm
  · rw [←Finite.zero (prune g)]
    apply Finite.equal
    intro a ha
    have ne : i ≠ a.1 := fun e => present (List.mem_map.mpr ⟨a,ha,e.symm⟩)
    simp [ne]

def makeSheet (d : List Nat) (p : Packet) (g : Form) : Sheet :=
  let get := (makeTable (prune g)).get
  let line : Line := ⟨1,⟨get .total,fun i => get (.field i)⟩,0⟩
  ⟨columns d,[line],↑p.denom,↑p.slack⟩

theorem approve {d : List Nat} {r : Nat} (p : Packet) (b : Parts d r)
    (ord : OrderData d) (pos : 0 < (p.denom:Int)) (strict : 0 < (p.slack:Int))
    (ok : support d (mix (terms b)) = true) :
    ∃ a : Approved d r, a.sheet = makeSheet d p (mix (terms b)) := by
  let g := mix (terms b)
  let y := Direct.simpleLine g
  have acc : Supports (Rules d r) ⟨columns d,[y],↑p.denom,↑p.slack⟩ := by
    intro v m _
    have h := List.mem_singleton.mp m
    subst v
    exact ⟨terms b,licensed b,supported d g ord.distinct ok⟩
  refine ⟨⟨_,acc,pos,strict,?_,?_,legalColumns d⟩,?_⟩
  · intro v m
    have h := List.mem_singleton.mp m
    subst v
    exact Int.le_of_lt Int.zero_lt_one
  · exact ⟨y,List.mem_singleton_self _,Int.zero_lt_one⟩
  · simp only [makeSheet,table_eq,prune_eq]
    rfl

def rounded (p : Packet) (g : Form) : Row Field :=
  let get := (makeTable (prune g)).get
  ⟨(get .total - ↑p.slack) / ↑p.denom, fun i => let a := get (.field i); bif a == 0 then 0 else a / ↑p.denom⟩

theorem rounded_eq (d : List Nat) (p : Packet) (g : Form) :
    rounded p g = (makeSheet d p g).rounded := by
  simp [makeSheet,rounded,Sheet.rounded,floorRow,combine,Finite.cons,Finite.nil]
  funext i
  split <;> simp_all

def check (e : Evidence) (v : Image) (idx : Index) : Bool :=
  match readParts e.key.1 e.key.2 e.packet with
  | none => false
  | some b =>
    let g := mix (terms b)
    let u := rounded e.packet g
    let h := group e.key.1 u (columns e.key.1)
    decide (0 < (e.packet.denom:Int)) && decide (0 < (e.packet.slack:Int)) &&
    support e.key.1 g && orderCheck e.key.1 &&
    (h.price (top e.key.1) == 0) && links e.key.1 e.key.2 u.term h v (fetch v idx)

theorem gate_ok {v : Image} {qs : List Choice}
    (head : Sparse.header v qs = true)
    (runs : qs.all (Sparse.runOne v (Sparse.start v)) = true) :
    v.verify qs = true := by
  have re := funext (Sparse.run_ok v)
  have st : Sparse.read v (Sparse.start v) = v.get v.start := Sparse.start_ok v
  rw [re] at runs
  unfold Sparse.header at head
  rw [st] at head
  exact Bool.and_eq_true_iff.mpr ⟨head, runs⟩


/-- Apply the same link, numeric and closure theorems as Direct.impossible. -/
theorem impossible (e : Evidence) {v : Image} {idx : Index}
    (idxOK : refresh v idx = idx)
    (board : check e v idx = true)
    (signs : v.verify e.choices = true) : Impossible e.key := by
  unfold check at board
  cases hb : readParts e.key.1 e.key.2 e.packet with
  | none => simp [hb] at board
  | some b =>
    simp only [hb, Bool.and_eq_true, beq_iff_eq, decide_eq_true_eq] at board
    obtain ⟨⟨⟨⟨⟨pos,strict⟩,sup⟩,s⟩,ht⟩,hl⟩ := board
    have link := links_ok idxOK s hl
    have st := orderCheck_ok (link.keys ▸ link.order) s
    obtain ⟨a, eq⟩ := approve e.packet b st pos strict sup
    have bound : Link e.key.1 e.key.2 a.charges v := by
      rw [Approved.charges,eq]
      rw [←rounded_eq,←together_eq]
      exact link
    have ht' : a.charges.price (top e.key.1) = 0 := by
      rw [Approved.charges,eq]
      rw [←rounded_eq,←together_eq]
      exact ht
    have q := bound.tests st ht' e.choices signs
    have num := a.numeric (st.clear ht' q)
    intro α R A L g
    exact closed num (admits (rules _ _) a.accept)

#print axioms gate_ok
#print axioms impossible
end NOTTKernel.FastBoard
end

