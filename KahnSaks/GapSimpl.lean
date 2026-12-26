module

public import SimplexVolume
public import GapTest

@[expose] public section

open MeasureTheory Matrix Set
noncomputable section
namespace Gap

variable {n : ℕ}

def xK {fx fy : Fin n} (hxy : fx < fy) : K n fy := ⟨fx, ne_of_lt hxy⟩

def prevK {fy : Fin n} (r : K n fy) (hfy : r.1.val ≠ fy.val + 1) : K n fy :=
  ⟨⟨r.1.val - 1, by have := r.1.isLt; omega⟩, by
    intro h
    apply hfy
    have hv := congrArg Fin.val h
    simp only at hv
    omega⟩

@[simp] theorem prevK_val {fy : Fin n} (r : K n fy) (hfy : r.1.val ≠ fy.val + 1) :
    (prevK r hfy).1.val = r.1.val - 1 := rfl

theorem gapLinearEquiv_apply_expand {fx fy : Fin n} (hxy : fx < fy) (u : K n fy → ℝ) (r : K n fy) :
    gapLinearEquiv hxy u r = ∑ c, gapMatrix fx fy r c * u c := by
  rfl

theorem gapLinearEquiv_apply_zero {fx fy : Fin n} (hxy : fx < fy) (u : K n fy → ℝ) (r : K n fy)
    (hr0 : r.1.val = 0) :
    gapLinearEquiv hxy u r = u r := by
  rw [gapLinearEquiv_apply_expand]
  rw [Finset.sum_eq_single r]
  · simp [gapMatrix]
  · intro c _ hcr
    have hne : c ≠ r := hcr
    have h1 : c.1.val + 1 ≠ r.1.val := by omega
    have h2 : ¬ (r.1.val = fy.val + 1 ∧ c.1.val = fx.val) := by omega
    simp [gapMatrix, hne, h1, h2]
  · simp

theorem gapMatrix_xK {fx fy : Fin n} (hxy : fx < fy) (r : K n fy)
    (hr : r.1.val = fy.val + 1) :
    gapMatrix fx fy r (xK hxy) = -1 := by
  have hne : xK hxy ≠ r := by
    intro h
    have hv := congrArg (fun z : K n fy => z.1.val) h
    simp only [xK] at hv
    have := hxy
    simp only [Fin.lt_def] at this
    omega
  have h1 : (xK hxy).1.val + 1 ≠ r.1.val := by
    simp only [xK]; omega
  have h2 : r.1.val = fy.val + 1 ∧ (xK hxy).1.val = fx.val := ⟨hr, rfl⟩
  simp [gapMatrix, hne, h1, h2]

theorem gapLinearEquiv_apply_after_y {fx fy : Fin n} (hxy : fx < fy) (u : K n fy → ℝ)
    (r : K n fy) (hr : r.1.val = fy.val + 1) :
    gapLinearEquiv hxy u r = u r - u (xK hxy) := by
  rw [gapLinearEquiv_apply_expand]
  rw [← Finset.add_sum_erase Finset.univ _ (Finset.mem_univ r)]
  have hxmem : xK hxy ∈ Finset.univ.erase r := by
    simp only [Finset.mem_erase, Finset.mem_univ, and_true]
    intro h
    have hv := congrArg (fun z : K n fy => z.1.val) h
    simp only [xK] at hv
    have := hxy
    simp only [Fin.lt_def] at this
    omega
  rw [Finset.sum_eq_single_of_mem (xK hxy) hxmem]
  · have hrr : gapMatrix fx fy r r = 1 := by simp [gapMatrix]
    rw [hrr, gapMatrix_xK hxy r hr]
    ring
  · intro c hc hcx
    simp only [Finset.mem_erase, Finset.mem_univ, and_true] at hc
    have hcr : c ≠ r := hc
    have h1 : c.1.val + 1 ≠ r.1.val := by
      intro h
      apply hcx
      apply Subtype.ext
      apply Fin.ext
      simp only [xK]
      omega
    have h2 : ¬ (r.1.val = fy.val + 1 ∧ c.1.val = fx.val) := by
      intro hh
      apply hcx
      apply Subtype.ext
      apply Fin.ext
      simp only [xK]
      exact hh.2
    simp [gapMatrix, hcr, h1, h2]

theorem gapLinearEquiv_apply_other {fx fy : Fin n} (hxy : fx < fy) (u : K n fy → ℝ)
    (r : K n fy) (h0 : r.1.val ≠ 0) (hfy : r.1.val ≠ fy.val + 1) :
    gapLinearEquiv hxy u r = u r - u (prevK r hfy) := by
  rw [gapLinearEquiv_apply_expand]
  rw [← Finset.add_sum_erase Finset.univ _ (Finset.mem_univ r)]
  have hpmem : prevK r hfy ∈ Finset.univ.erase r := by
    simp only [Finset.mem_erase, Finset.mem_univ, and_true]
    intro h
    have hv := congrArg (fun z : K n fy => z.1.val) h
    simp only [prevK_val] at hv
    omega
  rw [Finset.sum_eq_single_of_mem (prevK r hfy) hpmem]
  · have hne : prevK r hfy ≠ r := by
      intro h
      have hv := congrArg (fun z : K n fy => z.1.val) h
      simp only [prevK_val] at hv
      omega
    have h1 : (prevK r hfy).1.val + 1 = r.1.val := by
      simp only [prevK_val]; omega
    have h2 : ¬ (r.1.val = fy.val + 1 ∧ (prevK r hfy).1.val = fx.val) := by
      intro hh; exact hfy hh.1
    have hpm : gapMatrix fx fy r (prevK r hfy) = -1 := by
      simp only [prevK_val] at h1 h2 ⊢
      simp [gapMatrix, hne, h1, h2]
    have hrr : gapMatrix fx fy r r = 1 := by simp [gapMatrix]
    rw [hrr, hpm]
    ring
  · intro c hc hcp
    simp only [Finset.mem_erase, Finset.mem_univ, and_true] at hc
    have hcr : c ≠ r := hc
    have h1 : c.1.val + 1 ≠ r.1.val := by
      intro h
      apply hcp
      apply Subtype.ext
      apply Fin.ext
      simp only [prevK_val]
      omega
    have h2 : ¬ (r.1.val = fy.val + 1 ∧ c.1.val = fx.val) := by
      intro hh; exact hfy hh.1
    simp [gapMatrix, hcr, h1, h2]

end Gap

namespace Gap

def shiftVec (fy : Fin n) (lam : ℝ) : K n fy → ℝ :=
  fun r => if r.1.val = fy.val + 1 then -lam else 0

def gapAffine {fx fy : Fin n} (hxy : fx < fy) (lam : ℝ) (u : K n fy → ℝ) : K n fy → ℝ :=
  gapLinearEquiv hxy u + shiftVec fy lam

def tOf {fx fy : Fin n} (hxy : fx < fy) (lam : ℝ) (u : K n fy → ℝ) : Fin n → ℝ :=
  fun p => if h : p = fy then u (xK hxy) + lam else u ⟨p, h⟩

@[simp] theorem tOf_fy {fx fy : Fin n} (hxy : fx < fy) (lam : ℝ) (u : K n fy → ℝ) :
    tOf hxy lam u fy = u (xK hxy) + lam := by
  simp [tOf]

@[simp] theorem tOf_ne {fx fy : Fin n} (hxy : fx < fy) (lam : ℝ) (u : K n fy → ℝ)
    {p : Fin n} (hp : p ≠ fy) : tOf hxy lam u p = u ⟨p, hp⟩ := by
  simp [tOf, hp]

theorem gapAffine_apply_zero {fx fy : Fin n} (hxy : fx < fy) (lam : ℝ) (u : K n fy → ℝ)
    (r : K n fy) (h0 : r.1.val = 0) :
    gapAffine hxy lam u r = tOf hxy lam u r.1 := by
  have hfy0 : fy.val + 1 ≠ 0 := by omega
  simp [gapAffine, shiftVec, h0, hfy0, gapLinearEquiv_apply_zero hxy u r h0, tOf, r.2]

theorem gapAffine_apply_after_y {fx fy : Fin n} (hxy : fx < fy) (lam : ℝ) (u : K n fy → ℝ)
    (r : K n fy) (hf : r.1.val = fy.val + 1) :
    gapAffine hxy lam u r = tOf hxy lam u r.1 - tOf hxy lam u fy := by
  simp [gapAffine, shiftVec, hf, gapLinearEquiv_apply_after_y hxy u r hf, tOf, r.2]
  ring

theorem gapAffine_apply_other {fx fy : Fin n} (hxy : fx < fy) (lam : ℝ) (u : K n fy → ℝ)
    (r : K n fy) (h0 : r.1.val ≠ 0) (hf : r.1.val ≠ fy.val + 1) :
    gapAffine hxy lam u r = tOf hxy lam u r.1 - tOf hxy lam u (prevK r hf).1 := by
  simp [gapAffine, shiftVec, h0, hf, gapLinearEquiv_apply_other hxy u r h0 hf, tOf, r.2,
    (prevK r hf).2]

end Gap

namespace Gap

variable {n : ℕ}

def predFin {n : ℕ} (p : Fin n) (hp0 : p.val ≠ 0) : Fin n :=
  ⟨p.val - 1, by have := p.isLt; omega⟩

def gapExt {fx fy : Fin n} (hxy : fx < fy) (lam : ℝ) (u : K n fy → ℝ) (p : Fin n) : ℝ :=
  if h : p = fy then 0 else gapAffine hxy lam u ⟨p, h⟩

theorem gapExt_of_ne {fx fy : Fin n} (hxy : fx < fy) (lam : ℝ) (u : K n fy → ℝ)
    {p : Fin n} (hp : p ≠ fy) :
    gapExt hxy lam u p = gapAffine hxy lam u ⟨p, hp⟩ := by
  simp [gapExt, hp]

theorem gapExt_zero [NeZero n] {fx fy : Fin n} (hxy : fx < fy) (lam : ℝ) (u : K n fy → ℝ)
    (h0 : (0 : Fin n).val = 0) :
    gapExt hxy lam u 0 = tOf hxy lam u 0 := by
  have hfy0 : (0 : Fin n) ≠ fy := by
    intro h
    have := congrArg Fin.val h
    simp only [Fin.val_zero] at this
    have := hxy
    simp only [Fin.lt_def] at this
    omega
  rw [gapExt_of_ne hxy lam u hfy0]
  have h0' : (⟨(0 : Fin n), hfy0⟩ : K n fy).1.val = 0 := rfl
  rw [gapAffine_apply_zero hxy lam u ⟨0, hfy0⟩ h0']

theorem gapExt_eq_diff {fx fy : Fin n} (hxy : fx < fy) (lam : ℝ) (u : K n fy → ℝ)
    {p : Fin n} (hp0 : p.val ≠ 0) (hpfy : p ≠ fy) :
    gapExt hxy lam u p = tOf hxy lam u p - tOf hxy lam u (predFin p hp0) := by
  rw [gapExt_of_ne hxy lam u hpfy]
  by_cases hf : p.val = fy.val + 1
  · rw [gapAffine_apply_after_y hxy lam u ⟨p,hpfy⟩ hf]
    congr 2
    apply Fin.ext
    simp [predFin, hf]
  · rw [gapAffine_apply_other hxy lam u ⟨p,hpfy⟩ hp0 hf]
    congr 2

theorem sum_gapExt_Ioc {fx fy : Fin n} (hxy : fx < fy) (lam : ℝ) (u : K n fy → ℝ)
    {a b : Fin n} (hab : a ≤ b) (hfy : ∀ x ∈ Finset.Ioc a b, x ≠ fy) :
    ∑ x ∈ Finset.Ioc a b, gapExt hxy lam u x = tOf hxy lam u b - tOf hxy lam u a := by
  classical
  -- extend tOf to Nat
  let T : ℕ → ℝ := fun i => if h : i < n then tOf hxy lam u ⟨i, h⟩ else 0
  have hT (x : Fin n) : T x.val = tOf hxy lam u x := by
    simp [T, x.isLt]
  -- all x in Ioc a b are nonzero and not fy
  have hterm : ∀ x : Fin n, x ∈ Finset.Ioc a b →
      gapExt hxy lam u x = T x.val - T (x.val - 1) := by
    intro x hx
    have hx0 : x.val ≠ 0 := by
      have hax : a < x := (Finset.mem_Ioc.mp hx).1
      have ha0 : 0 ≤ a.val := Nat.zero_le _
      omega
    have hxfy : x ≠ fy := hfy x hx
    rw [gapExt_eq_diff hxy lam u hx0 hxfy]
    have hpredval : (predFin x hx0).val = x.val - 1 := rfl
    rw [← hpredval, hT (predFin x hx0), hT x]
  calc
    ∑ x ∈ Finset.Ioc a b, gapExt hxy lam u x
        = ∑ x ∈ Finset.Ioc a b, (T x.val - T (x.val - 1)) := by
            apply Finset.sum_congr rfl; intro x hx; exact hterm x hx
    _ = ∑ i ∈ Finset.Ioc a.val b.val, (T i - T (i - 1)) := by
          rw [← Fin.map_valEmbedding_Ioc a b, Finset.sum_map]
          simp
    _ = T b.val - T a.val := by
          have habv : a.val ≤ b.val := hab
          -- rewrite Nat Ioc as range
          have hset : Finset.Ioc a.val b.val = Finset.Ico (a.val + 1) (b.val + 1) := by
            ext i; simp [Finset.mem_Ioc, Finset.mem_Ico, Nat.lt_succ_iff, and_comm]
          rw [hset, Finset.sum_Ico_eq_sum_range]
          have hlen : (b.val + 1) - (a.val + 1) = b.val - a.val := by omega
          rw [hlen]
          have hsum : (∑ k ∈ Finset.range (b.val - a.val),
              (T (a.val + 1 + k) - T (a.val + 1 + k - 1))) =
              ∑ k ∈ Finset.range (b.val - a.val),
                ((fun j => T (a.val + j)) (k + 1) - (fun j => T (a.val + j)) k) := by
            apply Finset.sum_congr rfl
            intro k hk
            have hklt : k < b.val - a.val := Finset.mem_range.mp hk
            have : a.val + 1 + k - 1 = a.val + k := by omega
            rw [this]
            ring
          rw [hsum]
          have hsr := Finset.sum_range_sub (fun j => T (a.val + j)) (b.val - a.val)
          have hba : a.val + (b.val - a.val) = b.val := by omega
          simpa [hba] using hsr
    _ = tOf hxy lam u b - tOf hxy lam u a := by rw [hT, hT]

end Gap

namespace Gap

variable {n : ℕ}

@[simp] def lastFin [NeZero n] : Fin n :=
  ⟨n - 1, by have hn : 0 < n := Nat.pos_of_ne_zero (NeZero.ne n); omega⟩

theorem sum_gapExt_Icc_zero [NeZero n] {fx fy : Fin n} (hxy : fx < fy) (lam : ℝ)
    (u : K n fy → ℝ) :
    ∑ x ∈ Finset.Icc (0 : Fin n) fx, gapExt hxy lam u x = tOf hxy lam u fx := by
  have hset : Finset.Icc (0 : Fin n) fx = insert 0 (Finset.Ioc (0 : Fin n) fx) := by
    ext x
    simp only [Finset.mem_Icc, Finset.mem_insert, Finset.mem_Ioc, Fin.zero_le, true_and]
    constructor
    · intro hx
      by_cases h0 : x = 0
      · exact Or.inl h0
      · exact Or.inr ⟨Fin.pos_iff_ne_zero.mpr h0, hx⟩
    · rintro (rfl | ⟨h0, hx⟩)
      · exact Fin.zero_le fx
      · exact hx
  rw [hset, Finset.sum_insert]
  · have hfy : ∀ x ∈ Finset.Ioc (0 : Fin n) fx, x ≠ fy := by
      intro x hx
      have hxle : x ≤ fx := (Finset.mem_Ioc.mp hx).2
      exact ne_of_lt (lt_of_le_of_lt hxle hxy)
    rw [sum_gapExt_Ioc hxy lam u (a := (0 : Fin n)) (b := fx) (by simp) hfy]
    rw [gapExt_zero hxy lam u rfl]
    ring
  · simp [Finset.mem_Ioc]

theorem sum_gapExt_Ioc_lt_fy {fx fy : Fin n} (hxy : fx < fy) (lam : ℝ) (u : K n fy → ℝ)
    {b : Fin n} (hxb : fx ≤ b) (hb : b < fy) :
    ∑ x ∈ Finset.Ioc fx b, gapExt hxy lam u x = tOf hxy lam u b - tOf hxy lam u fx := by
  apply sum_gapExt_Ioc hxy lam u hxb
  intro x hx
  have hxle : x ≤ b := (Finset.mem_Ioc.mp hx).2
  exact ne_of_lt (lt_of_le_of_lt hxle hb)

end Gap

namespace Gap

variable {n : ℕ}

lemma sum_subtype_pred_eq_filter {α : Type*} [Fintype α] (p : α → Prop) [DecidablePred p]
    (g : α → ℝ) :
    (∑ r : {a // p a}, g r.1) = ∑ r ∈ Finset.univ.filter p, g r := by
  simpa using (Finset.sum_subtype (Finset.univ.filter p) (by intro x; simp) g).symm

lemma sum_mid_subtype_eq {fx fy : Fin n} (hxy : fx < fy) (lam : ℝ) (u : K n fy → ℝ) :
    (∑ r : {r : K n fy // isMid fx fy r}, gapAffine hxy lam u r.1) =
      ∑ x ∈ Finset.Ioc fx (predFin fy (by
        intro h; have := hxy; simp only [Fin.lt_def] at this; omega)),
        gapExt hxy lam u x := by
  classical
  let hfy0 : fy.val ≠ 0 := by
    intro h; have := hxy; simp only [Fin.lt_def] at this; omega
  let b : Fin n := predFin fy hfy0
  have hb_lt : b < fy := by
    apply Fin.lt_def.mpr
    simp only [b, predFin]
    have := fy.isLt
    omega
  -- subtype -> filter over K
  rw [sum_subtype_pred_eq_filter]
  -- filter over K -> filter over Fin n by sum_bij
  have hbij := Finset.sum_bij (s := Finset.univ.filter (fun r : K n fy => isMid fx fy r))
    (t := Finset.univ.filter (fun x : Fin n => fx < x ∧ x < fy))
    (f := fun r : K n fy => gapAffine hxy lam u r)
    (g := fun x : Fin n => gapExt hxy lam u x)
    (fun r _ => r.1)
    ?_ ?_ ?_ ?_
  · rw [hbij]
    -- filter -> Ioc
    congr 1
    ext x
    simp only [Finset.mem_filter, Finset.mem_univ, true_and, Finset.mem_Ioc]
    constructor
    · rintro ⟨h1, h2⟩
      refine ⟨h1, ?_⟩
      apply Fin.le_def.mpr
      simp only [b, predFin]
      have := h2
      simp only [Fin.lt_def] at this
      omega
    · rintro ⟨h1, h2⟩
      refine ⟨h1, ?_⟩
      exact lt_of_le_of_lt h2 hb_lt
  · intro r hr
    simp only [Finset.mem_filter, Finset.mem_univ, true_and] at hr
    simp only [Finset.mem_filter, Finset.mem_univ, true_and]
    change fx < r.1 ∧ r.1 < fy
    exact hr
  · intro r1 _ r2 _ heq
    exact Subtype.ext heq
  · intro x hx
    simp only [Finset.mem_filter, Finset.mem_univ, true_and] at hx
    refine ⟨⟨x, by exact ne_of_lt hx.2⟩, ?_, rfl⟩
    simp only [Finset.mem_filter, Finset.mem_univ, true_and]
    change fx < x ∧ x < fy
    exact hx
  · intro r _
    exact (gapExt_of_ne hxy lam u r.2).symm

lemma sum_out_subtype_eq {fx fy : Fin n} [NeZero n] (hxy : fx < fy) (lam : ℝ)
    (u : K n fy → ℝ) :
    (∑ r : {r : K n fy // ¬ isMid fx fy r}, gapAffine hxy lam u r.1) =
      tOf hxy lam u lastFin - lam := by
  classical
  rw [sum_subtype_pred_eq_filter]
  have hbij := Finset.sum_bij (s := Finset.univ.filter (fun r : K n fy => ¬ isMid fx fy r))
    (t := Finset.univ.filter (fun x : Fin n => x ≤ fx ∨ fy < x))
    (f := fun r : K n fy => gapAffine hxy lam u r)
    (g := fun x : Fin n => gapExt hxy lam u x)
    (fun r _ => r.1)
    ?_ ?_ ?_ ?_
  · rw [hbij]
    have hset : Finset.univ.filter (fun x : Fin n => x ≤ fx ∨ fy < x) =
        Finset.Iic fx ∪ Finset.Ioi fy := by
      ext x; simp
    rw [hset, Finset.sum_union]
    · have hIic : Finset.Iic fx = Finset.Icc (0 : Fin n) fx := by
        ext x; simp
      have hIoi : Finset.Ioi fy = Finset.Ioc fy lastFin := by
        ext x
        simp only [Finset.mem_Ioi, Finset.mem_Ioc]
        constructor
        · intro hx
          refine ⟨hx, ?_⟩
          apply Fin.le_def.mpr
          simp only [lastFin]
          have := Nat.pos_of_ne_zero (NeZero.ne n)
          omega
        · exact And.left
      rw [hIic, hIoi]
      rw [sum_gapExt_Icc_zero hxy lam u]
      have hfy_le : fy ≤ lastFin := by
        apply Fin.le_def.mpr
        simp only [lastFin]
        have := fy.isLt
        have := Nat.pos_of_ne_zero (NeZero.ne n)
        omega
      have hfy_not : ∀ x ∈ Finset.Ioc fy lastFin, x ≠ fy := by
        intro x hx; exact ne_of_gt (Finset.mem_Ioc.mp hx).1
      rw [sum_gapExt_Ioc hxy lam u hfy_le hfy_not]
      have hfx : tOf hxy lam u fx = u (xK hxy) := by simp [tOf, xK, ne_of_lt hxy]
      have hfy : tOf hxy lam u fy = u (xK hxy) + lam := tOf_fy hxy lam u
      rw [hfx, hfy]; ring
    · rw [Finset.disjoint_left]
      intro x hx hx'
      simp only [Finset.mem_Iic, Finset.mem_Ioi] at hx hx'
      have h1 : x.val ≤ fx.val := hx
      have h2 : fy.val < x.val := hx'
      have h3 : fx.val < fy.val := hxy
      omega
  · intro r hr
    simp only [Finset.mem_filter, Finset.mem_univ, true_and] at hr
    simp only [Finset.mem_filter, Finset.mem_univ, true_and]
    by_cases h : r.1 ≤ fx
    · exact Or.inl h
    · right
      have hfxlt : fx < r.1 := lt_of_not_ge h
      have hne : r.1 ≠ fy := r.2
      rcases lt_or_gt_of_ne hne with hlt | hgt
      · exact absurd ⟨hfxlt, hlt⟩ hr
      · exact hgt
  · intro r1 _ r2 _ heq
    exact Subtype.ext heq
  · intro x hx
    simp only [Finset.mem_filter, Finset.mem_univ, true_and] at hx
    have hxne : x ≠ fy := by
      rcases hx with h | h
      · exact ne_of_lt (lt_of_le_of_lt h hxy)
      · exact ne_of_gt h
    refine ⟨⟨x, hxne⟩, ?_, rfl⟩
    simp only [Finset.mem_filter, Finset.mem_univ, true_and]
    change ¬ (fx < x ∧ x < fy)
    intro hm
    rcases hx with h | h
    · exact not_lt_of_ge h hm.1
    · exact not_lt_of_ge (le_of_lt hm.2) h
  · intro r _
    exact (gapExt_of_ne hxy lam u r.2).symm

end Gap

namespace Gap

variable {n : ℕ}

lemma mem_gapSimplexSet_iff {fx fy : Fin n} (g : K n fy → ℝ) (lam : ℝ) :
    g ∈ gapSimplexSet fx fy lam ↔
      (∀ r : {r : K n fy // isMid fx fy r}, 0 ≤ g r.1) ∧
      (∑ r : {r : K n fy // isMid fx fy r}, g r.1) ≤ lam ∧
      (∀ r : {r : K n fy // ¬ isMid fx fy r}, 0 ≤ g r.1) ∧
      (∑ r : {r : K n fy // ¬ isMid fx fy r}, g r.1) ≤ 1 - lam := by
  simp [gapSimplexSet, standardSimplex, MeasurableEquiv.piEquivPiSubtypeProd_apply]
  tauto

end Gap

namespace Gap

variable {n : ℕ}

lemma sum_mid_subtype_eq_tof {fx fy : Fin n} (hxy : fx < fy) (lam : ℝ) (u : K n fy → ℝ) :
    (∑ r : {r : K n fy // isMid fx fy r}, gapAffine hxy lam u r.1) =
      tOf hxy lam u (predFin fy (by
        intro h; have := hxy; simp only [Fin.lt_def] at this; omega)) - tOf hxy lam u fx := by
  let hfy0 : fy.val ≠ 0 := by
    intro h; have := hxy; simp only [Fin.lt_def] at this; omega
  let b := predFin fy hfy0
  have hb_lt : b < fy := by
    apply Fin.lt_def.mpr
    simp only [b, predFin]; have := fy.isLt; omega
  have hxb : fx ≤ b := by
    apply Fin.le_def.mpr
    simp only [b, predFin]; have := hxy; simp only [Fin.lt_def] at this; omega
  rw [sum_mid_subtype_eq hxy lam u]
  exact sum_gapExt_Ioc_lt_fy hxy lam u hxb hb_lt

end Gap

namespace Gap

variable {n : ℕ}

def chamberVals {fx fy : Fin n} (hxy : fx < fy) (lam : ℝ) (u : K n fy → ℝ) : Prop :=
  (∀ p q : Fin n, p ≤ q → tOf hxy lam u p ≤ tOf hxy lam u q) ∧
    (∀ p : Fin n, 0 ≤ tOf hxy lam u p ∧ tOf hxy lam u p ≤ 1)

theorem predFin_lt {n : ℕ} (p : Fin n) (hp0 : p.val ≠ 0) : predFin p hp0 < p := by
  apply Fin.lt_def.mpr
  simp only [predFin]
  have := p.isLt
  omega

theorem gapAffine_nonneg_of_monotone [NeZero n] {fx fy : Fin n} (hxy : fx < fy)
    {lam : ℝ} (u : K n fy → ℝ)
    (hmono : ∀ p q : Fin n, p ≤ q → tOf hxy lam u p ≤ tOf hxy lam u q)
    (h0bound : 0 ≤ tOf hxy lam u 0) (r : K n fy) : 0 ≤ gapAffine hxy lam u r := by
  by_cases hr0 : r.1.val = 0
  · rw [gapAffine_apply_zero hxy lam u r hr0]
    have hle : (0 : Fin n) ≤ r.1 := Fin.zero_le _
    exact h0bound.trans (hmono _ _ hle)
  · have hne : r.1 ≠ fy := r.2
    rw [← gapExt_of_ne hxy lam u hne, gapExt_eq_diff hxy lam u hr0 hne]
    exact sub_nonneg.mpr (hmono _ _ (le_of_lt (predFin_lt r.1 hr0)))

theorem chamberVals_iff_gapSimplexSet [NeZero n] {fx fy : Fin n} (hxy : fx < fy)
    {lam : ℝ} (h0 : 0 ≤ lam) (h1 : lam ≤ 1) (u : K n fy → ℝ) :
    chamberVals hxy lam u ↔ gapAffine hxy lam u ∈ gapSimplexSet fx fy lam := by
  classical
  let hfy0 : fy.val ≠ 0 := by
    intro h; have := hxy; simp only [Fin.lt_def] at this; omega
  let b : Fin n := predFin fy hfy0
  have hb_lt : b < fy := by
    apply Fin.lt_def.mpr; simp only [b, predFin]; have := fy.isLt; omega
  have hfy_le_last : fy ≤ lastFin := by
    apply Fin.le_def.mpr; simp only [lastFin]; have := fy.isLt; have := Nat.pos_of_ne_zero (NeZero.ne n); omega
  constructor
  · intro hch
    have hmono := hch.1
    have hbound := hch.2
    rw [mem_gapSimplexSet_iff]
    have hgn : ∀ r : K n fy, 0 ≤ gapAffine hxy lam u r :=
      fun r => gapAffine_nonneg_of_monotone (fx := fx) (fy := fy) hxy (lam := lam) u hmono (hbound 0).1 r
    refine ⟨?_, ?_, ?_, ?_⟩
    · intro r
      exact hgn r.1
    · rw [sum_mid_subtype_eq_tof hxy lam u]
      have hle : tOf hxy lam u b ≤ tOf hxy lam u fy := hmono _ _ (le_of_lt hb_lt)
      have hfy_eq : tOf hxy lam u fy = tOf hxy lam u fx + lam := by
        have hfx : tOf hxy lam u fx = u (xK hxy) := by simp [tOf, xK, ne_of_lt hxy]
        rw [hfx, tOf_fy]
      linarith
    · intro r
      exact hgn r.1
    · rw [sum_out_subtype_eq hxy lam u]
      have hlast := (hbound lastFin).2
      linarith
  · intro hmem
    rw [mem_gapSimplexSet_iff] at hmem
    obtain ⟨hMidNonneg, hMidSum, hOutNonneg, hOutSum⟩ := hmem
    -- gap nonnegativity extended to all Fin n
    have hgapNonneg : ∀ p : Fin n, 0 ≤ gapExt hxy lam u p := by
      intro p
      by_cases hp : p = fy
      · subst p
        simp [gapExt]
      · rw [gapExt_of_ne hxy lam u hp]
        let r : K n fy := ⟨p, hp⟩
        by_cases hm : isMid fx fy r
        · exact hMidNonneg ⟨r, hm⟩
        · exact hOutNonneg ⟨r, hm⟩
    have hsum_nonneg : ∀ {s : Finset (Fin n)}, (∀ x ∈ s, 0 ≤ gapExt hxy lam u x) →
        0 ≤ ∑ x ∈ s, gapExt hxy lam u x := fun h => Finset.sum_nonneg h
    -- key inequalities
    have hprefix : ∀ p : Fin n, p ≤ fx → tOf hxy lam u p ≤ tOf hxy lam u fx := by
      intro p hp
      have hfy_not : ∀ x ∈ Finset.Ioc p fx, x ≠ fy := by
        intro x hx
        exact ne_of_lt (lt_of_le_of_lt (Finset.mem_Ioc.mp hx).2 hxy)
      have hs := sum_gapExt_Ioc hxy lam u hp hfy_not
      have hnn : 0 ≤ ∑ x ∈ Finset.Ioc p fx, gapExt hxy lam u x :=
        Finset.sum_nonneg fun x _ => hgapNonneg x
      linarith
    have h0_nonneg : 0 ≤ tOf hxy lam u 0 := by
      rw [← gapExt_zero hxy lam u rfl]
      exact hgapNonneg 0
    have hfrom_zero : ∀ p : Fin n, p ≤ fx → tOf hxy lam u 0 ≤ tOf hxy lam u p := by
      intro p hp
      have hfy_not : ∀ x ∈ Finset.Ioc (0 : Fin n) p, x ≠ fy := by
        intro x hx
        have hxp : x ≤ p := (Finset.mem_Ioc.mp hx).2
        exact ne_of_lt (lt_of_le_of_lt (hxp.trans hp) hxy)
      have hs := sum_gapExt_Ioc hxy lam u (Fin.zero_le p) hfy_not
      have hnn : 0 ≤ ∑ x ∈ Finset.Ioc (0 : Fin n) p, gapExt hxy lam u x :=
        Finset.sum_nonneg fun x _ => hgapNonneg x
      linarith
    have hfx_nonneg : 0 ≤ tOf hxy lam u fx := h0_nonneg.trans (hfrom_zero fx (le_refl fx))
    have hbetween_ge : ∀ p : Fin n, fx ≤ p → p < fy → tOf hxy lam u fx ≤ tOf hxy lam u p := by
      intro p hpfx hp_lt
      have hs := sum_gapExt_Ioc_lt_fy hxy lam u hpfx hp_lt
      have hnn : 0 ≤ ∑ x ∈ Finset.Ioc fx p, gapExt hxy lam u x :=
        Finset.sum_nonneg fun x _ => hgapNonneg x
      linarith
    have hsumMidIoc : ∑ x ∈ Finset.Ioc fx b, gapExt hxy lam u x ≤ lam := by
      have h := sum_mid_subtype_eq hxy lam u
      have hb_eq : (predFin fy (by
          intro h; have := hxy; simp only [Fin.lt_def] at this; omega)) = b := by
        simp [b]
      rw [hb_eq] at h
      rw [← h]
      exact hMidSum
    have hbetween_le : ∀ p : Fin n, fx ≤ p → p < fy → tOf hxy lam u p ≤ tOf hxy lam u fx + lam := by
      intro p hpfx hp_lt
      have hpb : p ≤ b := by
        apply Fin.le_def.mpr
        simp only [b, predFin]
        have := hp_lt; simp only [Fin.lt_def] at this; omega
      have hs := sum_gapExt_Ioc_lt_fy hxy lam u hpfx hp_lt
      have hle : ∑ x ∈ Finset.Ioc fx p, gapExt hxy lam u x ≤
          ∑ x ∈ Finset.Ioc fx b, gapExt hxy lam u x :=
        Finset.sum_le_sum_of_subset_of_nonneg (Finset.Ioc_subset_Ioc_right hpb)
          (by intro x hx _; exact hgapNonneg x)
      linarith
    have hsuffix_ge : ∀ p : Fin n, fy ≤ p → tOf hxy lam u fy ≤ tOf hxy lam u p := by
      intro p hp
      have hfy_not : ∀ x ∈ Finset.Ioc fy p, x ≠ fy := by
        intro x hx; exact ne_of_gt (Finset.mem_Ioc.mp hx).1
      have hs := sum_gapExt_Ioc hxy lam u hp hfy_not
      have hnn : 0 ≤ ∑ x ∈ Finset.Ioc fy p, gapExt hxy lam u x :=
        Finset.sum_nonneg fun x _ => hgapNonneg x
      linarith
    have hsuffix_le_last : ∀ p : Fin n, fy ≤ p → tOf hxy lam u p ≤ tOf hxy lam u lastFin := by
      intro p hp
      have hplast : p ≤ lastFin := by
        apply Fin.le_def.mpr; simp only [lastFin]
        have := p.isLt; have := Nat.pos_of_ne_zero (NeZero.ne n); omega
      have hfy_not : ∀ x ∈ Finset.Ioc p lastFin, x ≠ fy := by
        intro x hx
        have hxgt : p < x := (Finset.mem_Ioc.mp hx).1
        exact ne_of_gt (lt_of_le_of_lt hp hxgt)
      have hs := sum_gapExt_Ioc hxy lam u hplast hfy_not
      have hnn : 0 ≤ ∑ x ∈ Finset.Ioc p lastFin, gapExt hxy lam u x :=
        Finset.sum_nonneg fun x _ => hgapNonneg x
      linarith
    have hfy_nonneg : 0 ≤ tOf hxy lam u fy := by
      have hfy_eq : tOf hxy lam u fy = tOf hxy lam u fx + lam := by
        have hfx : tOf hxy lam u fx = u (xK hxy) := by simp [tOf, xK, ne_of_lt hxy]
        rw [hfx, tOf_fy]
      rw [hfy_eq]
      exact add_nonneg hfx_nonneg h0
    have hlast_le : tOf hxy lam u lastFin ≤ 1 := by
      have hs := sum_out_subtype_eq hxy lam u
      rw [hs] at hOutSum
      linarith
    have hle_fy : ∀ p : Fin n, p ≤ fy → tOf hxy lam u p ≤ tOf hxy lam u fy := by
      intro p hp
      have hfy_eq : tOf hxy lam u fy = tOf hxy lam u fx + lam := by
        have hfx : tOf hxy lam u fx = u (xK hxy) := by simp [tOf, xK, ne_of_lt hxy]
        rw [hfx, tOf_fy]
      rcases lt_or_eq_of_le hp with hlt | rfl
      · by_cases hpfx : p ≤ fx
        · have h1 := hprefix p hpfx
          rw [hfy_eq]
          linarith
        · have hfx_le : fx ≤ p := le_of_lt (lt_of_not_ge hpfx)
          have h1 := hbetween_le p hfx_le hlt
          rw [hfy_eq]
          exact h1
      · rfl
    have hfx_le_fy : tOf hxy lam u fx ≤ tOf hxy lam u fy := by
      have hfy_eq : tOf hxy lam u fy = tOf hxy lam u fx + lam := by
        have hfx : tOf hxy lam u fx = u (xK hxy) := by simp [tOf, xK, ne_of_lt hxy]
        rw [hfx, tOf_fy]
      rw [hfy_eq]; linarith
    have hfx_le_of_ge_fx : ∀ p : Fin n, fx ≤ p → tOf hxy lam u fx ≤ tOf hxy lam u p := by
      intro p hp
      by_cases hpfy : p ≤ fy
      · rcases lt_or_eq_of_le hpfy with hlt | rfl
        · rcases lt_or_eq_of_le hp with hgt | rfl
          · exact hbetween_ge p (le_of_lt hgt) hlt
          · exact le_refl _
        · exact hfx_le_fy
      · have hfy_le : fy ≤ p := le_of_lt (lt_of_not_ge hpfy)
        exact hfx_le_fy.trans (hsuffix_ge p hfy_le)
    -- monotonicity
    have hmono : ∀ p q : Fin n, p ≤ q → tOf hxy lam u p ≤ tOf hxy lam u q := by
      intro p q hpq
      by_cases hqfx : q ≤ fx
      · have hfy_not : ∀ x ∈ Finset.Ioc p q, x ≠ fy := by
          intro x hx
          have hxq : x ≤ q := (Finset.mem_Ioc.mp hx).2
          have hxlefx : x ≤ fx := hxq.trans hqfx
          exact ne_of_lt (lt_of_le_of_lt hxlefx hxy)
        have hs := sum_gapExt_Ioc hxy lam u hpq hfy_not
        have hnn : 0 ≤ ∑ x ∈ Finset.Ioc p q, gapExt hxy lam u x :=
          Finset.sum_nonneg fun x _ => hgapNonneg x
        linarith
      · by_cases hpfx : p ≤ fx
        · have h1 := hprefix p hpfx
          have h2 : tOf hxy lam u fx ≤ tOf hxy lam u q := by
            by_cases hqfy : q ≤ fy
            · rcases lt_or_eq_of_le hqfy with hlt | rfl
              · have hfx_le_q : fx ≤ q := le_of_lt (lt_of_not_ge hqfx)
                exact hbetween_ge q hfx_le_q hlt
              · exact hfx_le_fy
            · have hfy_le : fy ≤ q := le_of_lt (lt_of_not_ge hqfy)
              exact hfx_le_fy.trans (hsuffix_ge q hfy_le)
          exact h1.trans h2
        · have hfx_lt_p : fx < p := lt_of_not_ge hpfx
          by_cases hqfy : q ≤ fy
          · rcases lt_or_eq_of_le hqfy with hqlt | rfl
            · -- both in (fx, fy)
              have hp_lt : p < fy := lt_of_le_of_lt hpq hqlt
              have hfy_not : ∀ x ∈ Finset.Ioc p q, x ≠ fy := by
                intro x hx
                exact ne_of_lt (lt_of_le_of_lt (Finset.mem_Ioc.mp hx).2 hqlt)
              have hs := sum_gapExt_Ioc hxy lam u hpq hfy_not
              have hnn : 0 ≤ ∑ x ∈ Finset.Ioc p q, gapExt hxy lam u x :=
                Finset.sum_nonneg fun x _ => hgapNonneg x
              linarith
            · -- q = fy
              exact hle_fy p hpq
          · have hfy_lt_q : fy < q := lt_of_not_ge hqfy
            by_cases hpfy : p ≤ fy
            · exact (hle_fy p hpfy).trans (hsuffix_ge q (le_of_lt hfy_lt_q))
            · have hfy_le_p : fy ≤ p := le_of_lt (lt_of_not_ge hpfy)
              have hfy_not : ∀ x ∈ Finset.Ioc p q, x ≠ fy := by
                intro x hx
                have hpx : p < x := (Finset.mem_Ioc.mp hx).1
                exact ne_of_gt (lt_of_le_of_lt hfy_le_p hpx)
              have hs := sum_gapExt_Ioc hxy lam u hpq hfy_not
              have hnn : 0 ≤ ∑ x ∈ Finset.Ioc p q, gapExt hxy lam u x :=
                Finset.sum_nonneg fun x _ => hgapNonneg x
              linarith
    -- bounds
    have hbounds : ∀ p : Fin n, 0 ≤ tOf hxy lam u p ∧ tOf hxy lam u p ≤ 1 := by
      intro p
      constructor
      · by_cases hpfx : p ≤ fx
        · exact h0_nonneg.trans (hfrom_zero p hpfx)
        · have hfx_le : fx ≤ p := le_of_lt (lt_of_not_ge hpfx)
          by_cases hpfy : p ≤ fy
          · exact hfx_nonneg.trans (hfx_le_of_ge_fx p hfx_le)
          · have hfy_le : fy ≤ p := le_of_lt (lt_of_not_ge hpfy)
            exact hfy_nonneg.trans (hsuffix_ge p hfy_le)
      · by_cases hpfy : p ≤ fy
        · exact (hle_fy p hpfy).trans ((hsuffix_ge lastFin hfy_le_last).trans hlast_le)
        · have hfy_le : fy ≤ p := le_of_lt (lt_of_not_ge hpfy)
          exact (hsuffix_le_last p hfy_le).trans hlast_le
    refine ⟨hmono, hbounds⟩

end Gap

namespace Gap

variable {n : ℕ}

lemma measurableSet_gapSimplexSet (fx fy : Fin n) (lam : ℝ) :
    MeasurableSet (gapSimplexSet fx fy lam) := by
  unfold gapSimplexSet
  exact ((measurableSet_standardSimplex _ _).prod (measurableSet_standardSimplex _ _)).preimage
    (MeasurableEquiv.measurable (MeasurableEquiv.piEquivPiSubtypeProd (fun _ : K n fy => ℝ)
      (isMid fx fy)))

lemma volume_preimage_gapAffine {fx fy : Fin n} (hxy : fx < fy) (lam : ℝ)
    {s : Set (K n fy → ℝ)} (hs : MeasurableSet s) :
    volume (gapAffine hxy lam ⁻¹' s) = volume s := by
  let T : (K n fy → ℝ) → (K n fy → ℝ) := fun v => v + shiftVec fy lam
  have hT : MeasurableSet (T ⁻¹' s) := by
    have hmeas : Measurable T := by fun_prop
    exact hs.preimage hmeas
  have hpre : gapAffine hxy lam ⁻¹' s = (gapLinearEquiv hxy) ⁻¹' (T ⁻¹' s) := by
    ext u; simp [gapAffine, T]
  rw [hpre]
  have hlin := (volume_preserving_gapLinearEquiv hxy).measure_preimage hT.nullMeasurableSet
  rw [hlin]
  change volume ((fun v => v + shiftVec fy lam) ⁻¹' s) = volume s
  exact measure_preimage_add_right volume (shiftVec fy lam) s

theorem volume_real_chamberVals [NeZero n] {fx fy : Fin n} (hxy : fx < fy)
    {lam : ℝ} (h0 : 0 ≤ lam) (h1 : lam ≤ 1) :
    volume.real {u : K n fy → ℝ | chamberVals hxy lam u} =
      (lam ^ Fintype.card {r : K n fy // isMid fx fy r} /
        (Fintype.card {r : K n fy // isMid fx fy r}).factorial) *
      ((1 - lam) ^ Fintype.card {r : K n fy // ¬ isMid fx fy r} /
        (Fintype.card {r : K n fy // ¬ isMid fx fy r}).factorial) := by
  have hset : {u : K n fy → ℝ | chamberVals hxy lam u} =
      gapAffine hxy lam ⁻¹' gapSimplexSet fx fy lam := by
    ext u
    exact chamberVals_iff_gapSimplexSet hxy h0 h1 u
  rw [hset, measureReal_def, volume_preimage_gapAffine hxy lam (measurableSet_gapSimplexSet fx fy lam)]
  exact volume_real_gapSimplexSet fx fy h0 h1

lemma card_mid (fx fy : Fin n) :
    Fintype.card {r : K n fy // isMid fx fy r} = fy.val - fx.val - 1 := by
  classical
  let f : {r : K n fy // isMid fx fy r} → {r : Fin n // r ∈ Finset.Ioo fx fy} :=
    fun r => ⟨r.1.1, by
      simp only [Finset.mem_Ioo]
      exact ⟨r.2.1, r.2.2⟩⟩
  have hf : Function.Bijective f := by
    constructor
    · intro a b hab
      apply Subtype.ext
      apply Subtype.ext
      exact congrArg (fun z : {r : Fin n // r ∈ Finset.Ioo fx fy} => z.1) hab
    · intro b
      have hb := b.2
      simp only [Finset.mem_Ioo] at hb
      refine ⟨⟨⟨b.1, ne_of_lt hb.2⟩, hb⟩, ?_⟩
      rfl
  let e : {r : K n fy // isMid fx fy r} ≃ {r : Fin n // r ∈ Finset.Ioo fx fy} :=
    Equiv.ofBijective f hf
  rw [Fintype.card_congr e, Fintype.card_coe, Fin.card_Ioo]

lemma card_out (fx fy : Fin n) (hxy : fx < fy) :
    Fintype.card {r : K n fy // ¬ isMid fx fy r} =
      n - (fy.val - fx.val) := by
  classical
  have hK : Fintype.card (K n fy) = n - 1 := by
    change Fintype.card {r : Fin n // r ≠ fy} = n - 1
    rw [Fintype.card_subtype_compl (fun r : Fin n => r = fy)]
    simp
  rw [Fintype.card_subtype_compl (fun r : K n fy => isMid fx fy r), hK, card_mid]
  have hfx := fx.isLt
  have hfy := fy.isLt
  have hxyv : fx.val < fy.val := hxy
  omega

end Gap

namespace Gap

theorem volume_real_chamberVals_formula [NeZero n] {fx fy : Fin n} (hxy : fx < fy)
    {lam : ℝ} (h0 : 0 ≤ lam) (h1 : lam ≤ 1) :
    volume.real {u : K n fy → ℝ | chamberVals hxy lam u} =
      (lam ^ (fy.val - fx.val - 1) / ((fy.val - fx.val - 1).factorial : ℝ)) *
      ((1 - lam) ^ (n - (fy.val - fx.val)) /
        ((n - (fy.val - fx.val)).factorial : ℝ)) := by
  rw [volume_real_chamberVals hxy h0 h1, card_mid, card_out fx fy hxy]

end Gap
