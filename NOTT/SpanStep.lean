import NOTT.Skips3

/- Appendix E.1, including the second outside point. The finite array of
   lower bounds is used only on the indices for which it was verified.
   Elsewhere its default 0 is justified by monotonicity. -/
namespace SpanStep
open Skips3
set_option autoImplicit false
set_option maxHeartbeats 3000000
set_option maxRecDepth 12000

def mul (a : Nat) (N : Int) := (a:Int)*N
def B (n : Nat) := hard[n]?.getD 0

theorem add (a b : Nat) (N : Int) : mul (a+b) N = mul a N + mul b N := by
  simp [mul,Int.add_mul]

theorem mono {a b : Nat} {N : Int} (hn : 0 ≤ N) (h : a ≤ b) : mul a N ≤ mul b N :=
  Int.mul_le_mul_of_nonneg_right (Int.ofNat_le.mpr h) hn

theorem both {a b : Nat} {N t : Int} (p : mul a N ≤ t) (q : mul b N ≤ t) :
    mul (max a b) N ≤ t := by
  by_cases h : a ≤ b
  · rw [Nat.max_eq_right h]; exact q
  · rw [Nat.max_eq_left (by omega : b ≤ a)]; exact p

theorem folds (f : Nat → Nat) (xs : List Nat) {N t : Int} {start : Nat}
    (s : mul start N ≤ t) (h : ∀ i ∈ xs, mul (f i) N ≤ t) :
    mul (xs.foldl (fun y i => max y (f i)) start) N ≤ t := by
  induction xs generalizing start with
  | nil => exact s
  | cons x tail ih =>
    apply ih (both s (h _ List.mem_cons_self))
    exact fun i m => h _ (List.mem_cons_of_mem _ m)

theorem recur {n : Nat} (h : n < 24) :
    B (n+1) = buildSpan hard (n+1) := by
  have g := List.all_eq_true.mp hard_ok.2.2 n (List.mem_range.mpr h)
  exact eq_of_beq g

/-- Here the last positive label is k+1, outside the entire block.
    The simple span hypotheses are exactly for blocks of at most nine
    gaps. The extra term is needed only when the first point's mean
    wait is larger than the total distance to the other endpoint. -/
structure Outside (N : Int) (k : Nat) (T U : Nat → Int) : Prop where
  ordered : ∀ r s, r ≤ s → s ≤ k → T r ≤ T s
  one : ∀ r i, 1 ≤ i → i ≤ 9 → r+i ≤ k →
    mul (basic i) N ≤ T (r+i) - T r
  two : ∀ r i, 2 ≤ i → i ≤ 9 → r+i+1 ≤ k → T (r+i+1) - T r < U r →
    mul (basic i + if U r ≤ 7500000*N then 2*bonus i else bonus i) N ≤
      T (r+i+1) - T (r+1)
  high : ∀ r, r+1 ≤ k → 7500000*N < U r → 1164300*N ≤ T (r+1)-T r

/-- Derive the concatenation bound B from all short one-point bounds. -/
theorem blocks {N : Int} {k : Nat} {T U : Nat → Int} (h : Outside N k T U)
    (n r : Nat) (inside : r+n ≤ k) : mul (B n) N ≤ T (r+n)-T r := by
  induction n using Nat.strongRecOn generalizing r with
  | ind n ih =>
    have zero : mul 0 N ≤ T (r+n)-T r := by
      have g := h.ordered r (r+n) (by omega) inside
      simpa [mul] using (show 0 ≤ T (r+n)-T r by omega)
    by_cases small : n < 25
    · cases n with
      | zero => exact zero
      | succ j =>
        rw [recur (by omega : j < 24)]
        unfold buildSpan
        apply folds (fun i => basic (i+1) + (hard[j+1-1-i]?.getD 0)) _ zero
        intro i hi
        have q := List.mem_range.mp hi
        have f := h.one r (i+1) (by omega) (by omega) (by omega)
        have c := ih (j+1-1-i) (by omega) (r+(i+1)) (by omega)
        rw [show r+(i+1)+(j+1-1-i) = r+(j+1) by omega] at c
        rw [add]
        unfold B at c
        omega
    · have out : hard.length ≤ n := by rw [hard_ok.1]; omega
      unfold B
      rw [List.getElem?_eq_none out]
      exact zero
#print axioms blocks

def head (u g i : Nat) := min u
  (basic i + min (g+2*bonus i) (max g 1164300+bonus i))

theorem second {N : Int} {k : Nat} {T U : Nat → Int} (h : Outside N k T U)
    (hn : 0 ≤ N) {r u g i : Nat} (hu : mul u N ≤ U r)
    (hg : mul g N ≤ T (r+1)-T r)
    (hi : 2 ≤ i) (hi' : i ≤ 9) (inside : r+i+1 ≤ k) :
    mul (head u g i) N ≤ T (r+i+1)-T r := by
  unfold head
  by_cases wide : U r ≤ T (r+i+1)-T r
  · exact Int.le_trans (mono hn (Nat.min_le_left _ _)) (Int.le_trans hu wide)
  apply Int.le_trans (mono hn (Nat.min_le_right _ _))
  have y := h.two r i hi hi' inside (by omega)
  rw [add] at y ⊢
  by_cases small : U r ≤ 7500000*N
  · rw [if_pos small] at y
    have m := mono hn (Nat.min_le_left (g+2*bonus i) (max g 1164300+bonus i))
    rw [add] at m
    omega
  · rw [if_neg small] at y
    have v : mul 1164300 N ≤ T (r+1)-T r := h.high r (by omega) (by omega)
    have b := both hg v
    have m := mono hn (Nat.min_le_right (g+2*bonus i) (max g 1164300+bonus i))
    rw [add] at m
    omega

/-- The whole improved jump formula, derived before any table lookup. -/
theorem skip {N : Int} {k : Nat} {T U : Nat → Int} (h : Outside N k T U)
    (hn : 0 ≤ N) {r u g : Nat} (hr : r < k) (hu : mul u N ≤ U r)
    (hg : mul g N ≤ T (r+1)-T r) :
    mul (improved u g (k-r)) N ≤ T k - T r := by
  have a := blocks h (k-r) r (by omega)
  have b := blocks h (k-r-1) (r+1) (by omega)
  rw [show r+(k-r)=k by omega] at a
  rw [show r+1+(k-r-1)=k by omega] at b
  have init : mul (max (B (k-r)) (g+B (k-r-1))) N ≤ T k-T r := by
    apply both a
    rw [add]
    omega
  apply folds (fun d => head u g (d+2) + B (k-r-d-3))
    (List.range (min 8 (k-r-2))) init
  intro d hd
  have x := List.mem_range.mp hd
  have c := second h hn hu hg (i:=d+2) (by omega) (by omega) (by omega)
  have e := blocks h (k-r-d-3) (r+(d+2)+1) (by omega)
  rw [show r+(d+2)+1+(k-r-d-3)=k by omega] at e
  rw [add]
  omega
#print axioms second
#print axioms skip
end SpanStep
