module

public import AFEquality.OrdinaryInequality
public import Mathlib.Data.List.Count

@[expose] public section

noncomputable section

namespace AFEquality

open MeasureTheory Set
open scoped Pointwise

section BoolPerm

lemma bool_perm_replicate (l : List Bool) :
    l.Perm (List.replicate (l.countP id) true ++
      List.replicate (l.countP (fun b => !b)) false) := by
  rw [List.perm_iff_count]
  intro b
  cases b
  · simp [List.count_eq_countP, List.countP_append, List.countP_replicate]
  · simp [List.count_eq_countP, List.countP_append, List.countP_replicate]; rfl

lemma countP_id_add_not (l : List Bool) :
    l.countP id + l.countP (fun b => !b) = l.length := by
  induction l with
  | nil => simp
  | cons a l ih =>
    cases a <;> simp <;> omega

lemma bool_perm_of_count {l₁ l₂ : List Bool}
    (h : l₁.countP id = l₂.countP id) (hl : l₁.length = l₂.length) : l₁.Perm l₂ := by
  have hnot : l₁.countP (fun b => !b) = l₂.countP (fun b => !b) := by
    have h1 := countP_id_add_not l₁
    have h2 := countP_id_add_not l₂
    omega
  refine (bool_perm_replicate l₁).trans ?_
  rw [h, hnot]
  exact (bool_perm_replicate l₂).symm

lemma countP_ofFn {d : ℕ} {α : Type*} (f : Fin d → α) (p : α → Bool) :
    (List.ofFn f).countP p = (Finset.univ.filter fun i : Fin d => p (f i) = true).card := by
  induction d with
  | zero => simp
  | succ d ih =>
    rw [List.ofFn_succ]
    simp only [List.countP_cons]
    rw [ih (fun i => f i.succ)]
    have hR : (Finset.univ.filter fun i : Fin (d + 1) => p (f i) = true).card =
        (Finset.univ.filter fun i : Fin d => p (f i.succ) = true).card +
          (if p (f 0) = true then 1 else 0) := by
      rw [Finset.card_filter, Finset.card_filter]
      rw [Fin.sum_univ_succ]
      simp
      omega
    rw [hR, add_comm]

end BoolPerm

variable {d : ℕ}

/-- The body tuple indexed by a Bool function: `true ↦ K`, `false ↦ L`. -/
def btuple {k n : ℕ} (K L : Body n) (f : Fin k → Bool) : Fin k → Body n :=
  fun i => if f i then K else L

/-- The canonical mixed volume with the first `j` entries `K` and the rest `L`. -/
def mv (K L : Body d) (j : ℕ) : ℝ :=
  mixedVolume (btuple K L (fun i : Fin d => decide ((i : ℕ) < j)))

lemma mixedVolume_btuple_eq (K L : Body d) {f g : Fin d → Bool}
    (hcard : (Finset.univ.filter fun i : Fin d => f i = true).card =
      (Finset.univ.filter fun i : Fin d => g i = true).card) :
    mixedVolume (btuple K L f) = mixedVolume (btuple K L g) := by
  unfold mixedVolume
  congr 1
  have hf : List.ofFn (btuple K L f) =
      List.map (fun b : Bool => if b then K else L) (List.ofFn f) :=
    List.ofFn_comp' f (fun b : Bool => if b then K else L)
  have hg : List.ofFn (btuple K L g) =
      List.map (fun b : Bool => if b then K else L) (List.ofFn g) :=
    List.ofFn_comp' g (fun b : Bool => if b then K else L)
  rw [hf, hg]
  exact congrFun (volumeDifferences_perm (by
    apply List.Perm.map
    apply bool_perm_of_count
    · rw [countP_ofFn, countP_ofFn]; exact hcard
    · simp)) 0

lemma card_true_fin_cons {n : ℕ} (a : Bool) (c : Fin n → Bool) :
    (Finset.univ.filter fun i : Fin (n + 1) =>
      (Fin.cons (α := fun _ => Bool) a c) i = true).card =
      (if a = true then 1 else 0) +
        (Finset.univ.filter fun i : Fin n => c i = true).card := by
  rw [Finset.card_filter, Finset.card_filter]
  rw [Fin.sum_univ_succ]
  simp

lemma card_true_lt (d j : ℕ) (hj : j ≤ d) :
    (Finset.univ.filter fun i : Fin d => decide ((i : ℕ) < j) = true).card = j := by
  have h : (Finset.univ.filter fun i : Fin d => decide ((i : ℕ) < j) = true) =
      (Finset.univ.filter fun i : Fin d => (i : ℕ) < j) := by
    ext i; simp
  rw [h, Finset.card_filter]
  rw [← Finset.sum_range (fun i => if i < j then (1:ℕ) else 0)]
  have hsplit : (Finset.range d) = (Finset.range j) ∪ (Finset.Ico j d) := by
    ext x
    simp only [Finset.mem_range, Finset.mem_union, Finset.mem_Ico]
    omega
  rw [hsplit, Finset.sum_union (by
    simp only [Finset.disjoint_left, Finset.mem_range, Finset.mem_Ico]
    omega)]
  have h1 : ∑ i ∈ Finset.range j, (if i < j then (1:ℕ) else 0) = j := by
    rw [← Finset.card_filter]
    have : (Finset.range j).filter (fun i => i < j) = Finset.range j := by ext x; simp
    rw [this, Finset.card_range]
  have h2 : ∑ i ∈ Finset.Ico j d, (if i < j then (1:ℕ) else 0) = 0 := by
    apply Finset.sum_eq_zero
    intro x hx; simp only [Finset.mem_Ico] at hx; simp [not_lt.mpr hx.1]
  rw [h1, h2, add_zero]

/-- `mv K L j` only depends on the number `j` of `K`'s: any Bool tuple with `j` trues agrees. -/
lemma mixedVolume_btuple_eq_mv (K L : Body d) {f : Fin d → Bool} {j : ℕ}
    (hf : (Finset.univ.filter fun i : Fin d => f i = true).card = j) (hj : j ≤ d) :
    mixedVolume (btuple K L f) = mv K L j := by
  apply mixedVolume_btuple_eq
  rw [hf]
  exact (card_true_lt d j hj).symm


lemma btuple_fin_cons {k n : ℕ} (K L : Body n) (a : Bool) (f : Fin k → Bool) :
    btuple K L (Fin.cons (α := fun _ => Bool) a f) =
      Fin.cons (α := fun _ => Body n) (if a then K else L) (btuple K L f) := by
  funext i
  refine Fin.cases ?_ ?_ i <;> simp [btuple]

/-- **Alexandrov–Fenchel for mixed volumes of two bodies.** For `1 ≤ j ≤ m+1`,
the mixed volumes `mv K L j` (with `j` copies of `K` and `m+2-j` copies of `L`)
satisfy `mv K L (j-1) * mv K L (j+1) ≤ (mv K L j)^2`. -/
theorem mv_af {m : ℕ} (K L : Body (m+2)) (j : ℕ) (hj1 : 1 ≤ j) (hj2 : j ≤ m+1) :
    mv K L (j-1) * mv K L (j+1) ≤ (mv K L j)^2 := by
  let c : Fin m → Bool := fun i => decide ((i : ℕ) < j - 1)
  let C : Fin m → Body (m+2) := btuple K L c
  have hc : (Finset.univ.filter fun i : Fin m => c i = true).card = j - 1 := by
    have := card_true_lt m (j - 1) (by omega)
    simpa [c] using this
  have hKL : afVolume K L C = mv K L j := by
    unfold afVolume
    have htuple : Fin.cons K (Fin.cons L C) =
        btuple K L (Fin.cons (α := fun _ => Bool) true
          (Fin.cons (α := fun _ => Bool) false c)) := by
      rw [btuple_fin_cons, btuple_fin_cons]
      rfl
    rw [htuple]
    apply mixedVolume_btuple_eq_mv
    · rw [card_true_fin_cons, card_true_fin_cons]
      simp [hc]
      omega
    · omega
  have hKK : afVolume K K C = mv K L (j + 1) := by
    unfold afVolume
    have htuple : Fin.cons K (Fin.cons K C) =
        btuple K L (Fin.cons (α := fun _ => Bool) true
          (Fin.cons (α := fun _ => Bool) true c)) := by
      rw [btuple_fin_cons, btuple_fin_cons]
      rfl
    rw [htuple]
    apply mixedVolume_btuple_eq_mv
    · rw [card_true_fin_cons, card_true_fin_cons]
      simp [hc]
      omega
    · omega
  have hLL : afVolume L L C = mv K L (j - 1) := by
    unfold afVolume
    have htuple : Fin.cons L (Fin.cons L C) =
        btuple K L (Fin.cons (α := fun _ => Bool) false
          (Fin.cons (α := fun _ => Bool) false c)) := by
      rw [btuple_fin_cons, btuple_fin_cons]
      rfl
    rw [htuple]
    apply mixedVolume_btuple_eq_mv
    · rw [card_true_fin_cons, card_true_fin_cons]
      simp [hc]
    · omega
  have h := alexandrov_fenchel m K L C
  rw [hKK, hLL, hKL] at h
  calc mv K L (j - 1) * mv K L (j + 1)
      = mv K L (j + 1) * mv K L (j - 1) := by ring
    _ ≤ (mv K L j)^2 := h


section Scaling

lemma bodyVolume_smul {d : ℕ} {c : ℝ} (hc : 0 ≤ c) (K : Body d) :
    bodyVolume (c • K) = c ^ d * bodyVolume K := by
  change (volume (c • (K : Set (Space d)))).toReal = _
  rw [Measure.addHaar_smul_of_nonneg _ hc, ENNReal.toReal_mul,
    ENNReal.toReal_ofReal (by positivity)]
  simp [bodyVolume, measureReal_def, finrank_euclideanSpace]

end Scaling

section FiniteDiff

lemma volumeDifferences_replicate (K : Body d) (n : ℕ) :
    volumeDifferences (List.replicate n K) = (fwdDiff K)^[n] bodyVolume := by
  induction n with
  | zero => simp [volumeDifferences]
  | succ n ih =>
    rw [List.replicate_succ]
    change fwdDiff K (volumeDifferences (List.replicate n K)) = _
    rw [ih, Function.iterate_succ_apply']

lemma volumeDifferences_replicate_append_fun (K L : Body d) (a b : ℕ) :
    volumeDifferences (List.replicate a K ++ List.replicate b L) =
      (fwdDiff K)^[a] ((fwdDiff L)^[b] bodyVolume) := by
  induction a with
  | zero => simpa using volumeDifferences_replicate L b
  | succ a ih =>
    rw [List.replicate_succ, List.cons_append]
    change fwdDiff K (volumeDifferences (List.replicate a K ++ List.replicate b L)) = _
    rw [ih, Function.iterate_succ_apply']

lemma fwdDiff_iter_apply (K : Body d) (g : Body d → ℝ) (n : ℕ) (B : Body d) :
    (fwdDiff K)^[n] g B =
      ∑ p ∈ Finset.range (n + 1),
        ((-1 : ℝ) ^ (n - p) * (n.choose p : ℝ)) * g (B + p • K) := by
  have h := fwdDiff_iter_eq_sum_shift (h := K) (f := g) n B
  rw [h]
  apply Finset.sum_congr rfl
  intro p hp
  simp only [zsmul_eq_mul]
  push_cast
  ring_nf

lemma volumeDifferences_replicate_append_sum (K L : Body d) (a b : ℕ) :
    volumeDifferences (List.replicate a K ++ List.replicate b L) 0 =
      ∑ p ∈ Finset.range (a + 1), ∑ q ∈ Finset.range (b + 1),
        ((-1 : ℝ) ^ (a - p) * (a.choose p : ℝ)) *
          ((-1 : ℝ) ^ (b - q) * (b.choose q : ℝ)) *
            bodyVolume (p • K + q • L) := by
  rw [volumeDifferences_replicate_append_fun, fwdDiff_iter_apply]
  apply Finset.sum_congr rfl
  intro p hp
  rw [fwdDiff_iter_apply, Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro q hq
  simp only [zero_add]
  ring_nf

lemma ofFn_lt_eq_replicate (d j : ℕ) (hj : j ≤ d) :
    List.ofFn (fun i : Fin d => decide ((i:ℕ) < j)) =
      List.replicate j true ++ List.replicate (d-j) false := by
  apply List.ext_getElem
  · simp
    omega
  · intro n h1 h2
    rw [List.getElem_ofFn]
    rw [List.getElem_append]
    by_cases h : n < j
    · simp [h]
    · simp [h]

lemma mixedVolume_eq_volumeDifferences (K L : Body d) (j : ℕ) (hj : j ≤ d) :
    mv K L j = volumeDifferences (List.replicate j K ++ List.replicate (d-j) L) 0 /
      (d.factorial : ℝ) := by
  unfold mv mixedVolume
  congr 1
  have hf : List.ofFn (btuple K L (fun i : Fin d => decide ((i : ℕ) < j))) =
      List.map (fun b : Bool => if b then K else L)
        (List.ofFn (fun i : Fin d => decide ((i : ℕ) < j))) :=
    List.ofFn_comp' (f := fun i : Fin d => decide ((i : ℕ) < j))
      (g := fun b : Bool => if b then K else L)
  rw [hf, ofFn_lt_eq_replicate d j hj]
  simp [List.map_append, List.map_replicate]


lemma alt_sum_pow (a r : ℕ) (hr : r ≤ a) :
    (∑ p ∈ Finset.range (a + 1),
        (-1 : ℝ) ^ (a - p) * (a.choose p : ℝ) * (p : ℝ) ^ r) =
      if r = a then (a.factorial : ℝ) else 0 := by
  rcases lt_or_eq_of_le hr with h | h
  · rw [if_neg (ne_of_lt h)]
    have h0 := congrFun (fwdDiff_iter_pow_eq_zero_of_lt (R := ℝ) (j := r) (n := a) h) 0
    have hsum := fwdDiff_iter_eq_sum_shift (h := (1:ℝ)) (f := fun x : ℝ => x ^ r) a 0
    rw [hsum] at h0
    have h0' : (∑ p ∈ Finset.range (a + 1),
        (-1 : ℝ) ^ (a - p) * (a.choose p : ℝ) * (p : ℝ) ^ r) = 0 := by
      simpa [zsmul_eq_mul, mul_assoc] using h0
    exact h0'
  · subst h
    rw [if_pos rfl]
    have h1 := congrFun (fwdDiff_iter_eq_factorial (R := ℝ) (n := r)) 0
    have hsum := fwdDiff_iter_eq_sum_shift (h := (1:ℝ)) (f := fun x : ℝ => x ^ r) r 0
    rw [hsum] at h1
    have h1' : (∑ p ∈ Finset.range (r + 1),
        (-1 : ℝ) ^ (r - p) * (r.choose p : ℝ) * (p : ℝ) ^ r) = (r.factorial : ℝ) := by
      simpa [zsmul_eq_mul, mul_assoc] using h1
    exact h1'

lemma double_alt_sum (d j : ℕ) (hj : j ≤ d) (v : ℕ → ℝ) :
    (∑ p ∈ Finset.range (j + 1), ∑ q ∈ Finset.range (d - j + 1),
      ((-1 : ℝ) ^ (j - p) * (j.choose p : ℝ)) *
        ((-1 : ℝ) ^ ((d - j) - q) * ((d - j).choose q : ℝ)) *
          (∑ r ∈ Finset.range (d + 1),
            (d.choose r : ℝ) * (p : ℝ) ^ r * (q : ℝ) ^ (d - r) * v r)) =
      (d.factorial : ℝ) * v j := by
  set Pj := Finset.range (j + 1)
  set Q := Finset.range (d - j + 1)
  set R := Finset.range (d + 1)
  let c : ℕ → ℝ := fun p => (-1 : ℝ) ^ (j - p) * (j.choose p : ℝ)
  let e : ℕ → ℝ := fun q => (-1 : ℝ) ^ ((d - j) - q) * ((d - j).choose q : ℝ)
  let A : ℕ → ℝ := fun r => (d.choose r : ℝ)
  have hstep : (∑ p ∈ Pj, ∑ q ∈ Q,
      c p * e q * (∑ r ∈ R, (d.choose r : ℝ) * (p : ℝ) ^ r * (q : ℝ) ^ (d - r) * v r)) =
      ∑ p ∈ Pj, ∑ q ∈ Q, ∑ r ∈ R,
        (c p * (p : ℝ) ^ r) * (e q * (q : ℝ) ^ (d - r)) * (A r * v r) := by
    apply Finset.sum_congr rfl; intro p hp
    apply Finset.sum_congr rfl; intro q hq
    rw [Finset.mul_sum]
    apply Finset.sum_congr rfl; intro r hr
    simp only [c, e, A]
    ring_nf
  have hswap : (∑ p ∈ Pj, ∑ q ∈ Q, ∑ r ∈ R,
        (c p * (p : ℝ) ^ r) * (e q * (q : ℝ) ^ (d - r)) * (A r * v r)) =
      ∑ r ∈ R, ∑ p ∈ Pj, ∑ q ∈ Q,
        (c p * (p : ℝ) ^ r) * (e q * (q : ℝ) ^ (d - r)) * (A r * v r) := by
    have h1 : (∑ p ∈ Pj, ∑ q ∈ Q, ∑ r ∈ R,
        (c p * (p : ℝ) ^ r) * (e q * (q : ℝ) ^ (d - r)) * (A r * v r)) =
      ∑ p ∈ Pj, ∑ r ∈ R, ∑ q ∈ Q,
        (c p * (p : ℝ) ^ r) * (e q * (q : ℝ) ^ (d - r)) * (A r * v r) := by
      apply Finset.sum_congr rfl; intro p hp
      exact Finset.sum_comm
    rw [h1]
    exact Finset.sum_comm
  have hfacr (r : ℕ) :
      (∑ p ∈ Pj, ∑ q ∈ Q,
        (c p * (p : ℝ) ^ r) * (e q * (q : ℝ) ^ (d - r)) * (A r * v r)) =
      (∑ p ∈ Pj, c p * (p : ℝ) ^ r) *
        (∑ q ∈ Q, e q * (q : ℝ) ^ (d - r)) * (A r * v r) := by
    rw [Finset.sum_mul_sum, Finset.sum_mul]
    apply Finset.sum_congr rfl; intro p hp
    rw [Finset.sum_mul]
  have hmain : (∑ p ∈ Pj, ∑ q ∈ Q,
      c p * e q * (∑ r ∈ R, (d.choose r : ℝ) * (p : ℝ) ^ r * (q : ℝ) ^ (d - r) * v r)) =
      ∑ r ∈ R, ∑ p ∈ Pj, ∑ q ∈ Q,
        (c p * (p : ℝ) ^ r) * (e q * (q : ℝ) ^ (d - r)) * (A r * v r) := by
    rw [hstep, hswap]
  have horig : (∑ p ∈ Finset.range (j + 1), ∑ q ∈ Finset.range (d - j + 1),
      ((-1 : ℝ) ^ (j - p) * (j.choose p : ℝ)) *
        ((-1 : ℝ) ^ ((d - j) - q) * ((d - j).choose q : ℝ)) *
          (∑ r ∈ Finset.range (d + 1),
            (d.choose r : ℝ) * (p : ℝ) ^ r * (q : ℝ) ^ (d - r) * v r)) =
      ∑ p ∈ Pj, ∑ q ∈ Q,
        c p * e q * (∑ r ∈ R, (d.choose r : ℝ) * (p : ℝ) ^ r * (q : ℝ) ^ (d - r) * v r) := rfl
  rw [horig, hmain]
  rw [Finset.sum_eq_single j]
  · rw [hfacr j]
    have hP : (∑ p ∈ Pj, c p * (p : ℝ) ^ j) = (j.factorial : ℝ) := by
      have h := alt_sum_pow j j (le_refl j)
      simp only [c]
      simpa [Pj, mul_assoc] using h
    have hQ : (∑ q ∈ Q, e q * (q : ℝ) ^ (d - j)) = ((d - j).factorial : ℝ) := by
      have h := alt_sum_pow (d - j) (d - j) (le_refl (d - j))
      simp only [e]
      simpa [Q, mul_assoc] using h
    rw [hP, hQ]
    simp only [A]
    have hchoose : (d.choose j : ℝ) * (j.factorial : ℝ) * ((d - j).factorial : ℝ) =
        (d.factorial : ℝ) := by
      rw [← Nat.cast_mul, ← Nat.cast_mul]
      congr 1
      exact Nat.choose_mul_factorial_mul_factorial hj
    calc (j.factorial : ℝ) * ((d - j).factorial : ℝ) * ((d.choose j : ℝ) * v j)
        = ((d.choose j : ℝ) * (j.factorial : ℝ) * ((d - j).factorial : ℝ)) * v j := by ring
      _ = (d.factorial : ℝ) * v j := by rw [hchoose]
  · intro r hr hne
    rw [hfacr r]
    rcases lt_or_gt_of_ne hne with hlt | hgt
    · have hp0 : (∑ p ∈ Pj, c p * (p : ℝ) ^ r) = 0 := by
        have h := alt_sum_pow j r (le_of_lt hlt)
        rw [if_neg (ne_of_lt hlt)] at h
        simp only [c]
        simpa [Pj, mul_assoc] using h
      rw [hp0, zero_mul, zero_mul]
    · have hrleR : r ≤ d := by simpa [R] using Finset.mem_range.mp hr
      have hq0 : (∑ q ∈ Q, e q * (q : ℝ) ^ (d - r)) = 0 := by
        have hrle : d - r ≤ d - j := by omega
        have hne' : d - r ≠ d - j := by omega
        have h := alt_sum_pow (d - j) (d - r) hrle
        rw [if_neg hne'] at h
        simp only [e]
        simpa [Q, mul_assoc] using h
      rw [hq0]
      ring
  · intro hjmem
    simp only [R, Finset.mem_range] at hjmem
    omega

lemma mv_eq_of_bodyVolume_poly (K L : Body d) (j : ℕ) (hj : j ≤ d) (v : ℕ → ℝ)
    (h : ∀ a b : ℕ, bodyVolume (a • K + b • L) =
      ∑ r ∈ Finset.range (d + 1),
        (d.choose r : ℝ) * (a : ℝ) ^ r * (b : ℝ) ^ (d - r) * v r) :
    mv K L j = v j := by
  rw [mixedVolume_eq_volumeDifferences K L j hj, volumeDifferences_replicate_append_sum]
  have hS : (∑ p ∈ Finset.range (j + 1), ∑ q ∈ Finset.range (d - j + 1),
      ((-1 : ℝ) ^ (j - p) * (j.choose p : ℝ)) *
        ((-1 : ℝ) ^ ((d - j) - q) * ((d - j).choose q : ℝ)) *
          bodyVolume (p • K + q • L)) = (d.factorial : ℝ) * v j := by
    have hstep : (∑ p ∈ Finset.range (j + 1), ∑ q ∈ Finset.range (d - j + 1),
        ((-1 : ℝ) ^ (j - p) * (j.choose p : ℝ)) *
          ((-1 : ℝ) ^ ((d - j) - q) * ((d - j).choose q : ℝ)) *
            bodyVolume (p • K + q • L)) =
        ∑ p ∈ Finset.range (j + 1), ∑ q ∈ Finset.range (d - j + 1),
          ((-1 : ℝ) ^ (j - p) * (j.choose p : ℝ)) *
            ((-1 : ℝ) ^ ((d - j) - q) * ((d - j).choose q : ℝ)) *
              (∑ r ∈ Finset.range (d + 1),
                (d.choose r : ℝ) * (p : ℝ) ^ r * (q : ℝ) ^ (d - r) * v r) := by
      apply Finset.sum_congr rfl; intro p hp
      apply Finset.sum_congr rfl; intro q hq
      rw [h p q]
    rw [hstep]
    exact double_alt_sum d j hj v
  rw [hS, mul_div_cancel_left₀ _ (by positivity : (d.factorial : ℝ) ≠ 0)]

/-- **Coefficient extraction + Alexandrov–Fenchel.** If the volume of `a • K + b • L`
is given by the homogeneous polynomial `∑ C(d,r) a^r b^{d-r} v_r` at all natural `a,b`,
then the sequence `v` is log-concave. -/
theorem logConcave_of_bodyVolume_poly {m : ℕ} (K L : Body (m + 2)) (v : ℕ → ℝ)
    (h : ∀ a b : ℕ, bodyVolume (a • K + b • L) =
      ∑ r ∈ Finset.range (m + 3),
        ((m + 2).choose r : ℝ) * (a : ℝ) ^ r * (b : ℝ) ^ (m + 2 - r) * v r) :
    ∀ j, 1 ≤ j → j ≤ m + 1 → v (j - 1) * v (j + 1) ≤ v j ^ 2 := by
  intro j hj1 hj2
  have h1 := mv_eq_of_bodyVolume_poly K L (j - 1) (by omega) v h
  have h2 := mv_eq_of_bodyVolume_poly K L j (by omega) v h
  have h3 := mv_eq_of_bodyVolume_poly K L (j + 1) (by omega) v h
  rw [← h1, ← h2, ← h3]
  exact mv_af K L j hj1 hj2

end FiniteDiff

end AFEquality
