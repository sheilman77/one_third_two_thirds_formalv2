module

public import Mathlib.Data.Fintype.Perm
public import Mathlib.MeasureTheory.Measure.Lebesgue.EqHaar
public import GapSimpl
public import LinExtHelper

@[expose] public section

open MeasureTheory Set Classical
noncomputable section

namespace KahnSaks

variable {α : Type*} [Fintype α] [PartialOrder α] [DecidableEq α]

def linExtFinset (α : Type*) [Fintype α] [PartialOrder α] [DecidableEq α] :
    Finset (α ≃ Fin (N α)) :=
  Finset.univ.filter IsLinExt

def eCount (x y : α) (k : ℤ) : ℕ :=
  (linExtFinset α |>.filter (fun f => ((f y : ℕ) : ℤ) - ((f x : ℕ) : ℤ) = k)).card

def orderPolytope (α : Type*) [Fintype α] [PartialOrder α] : Set (α → ℝ) :=
  {t | (∀ a b : α, a ≤ b → t a ≤ t b) ∧ ∀ a : α, 0 ≤ t a ∧ t a ≤ 1}

def extendCoord {x y : α} (hxy : x ≠ y) (lam : ℝ) (u : {z : α // z ≠ y} → ℝ) (z : α) : ℝ :=
  if h : z = y then u ⟨x, hxy⟩ + lam else u ⟨z, h⟩

def sliceCoord {x y : α} (hxy : x ≠ y) (lam : ℝ) : Set ({z : α // z ≠ y} → ℝ) :=
  {u | extendCoord hxy lam u ∈ orderPolytope α}

def reindexEquiv (f : α ≃ Fin (N α)) (y : α) :
    {z : α // z ≠ y} ≃ Gap.K (N α) (f y) where
  toFun z := ⟨f z.1, by
    intro h
    apply z.2
    apply f.injective
    simpa using h⟩
  invFun r := ⟨f.symm r.1, by
    intro h
    apply r.2
    have h' : f (f.symm r.1) = f y := by rw [h]
    simpa using h'⟩
  left_inv z := by
    apply Subtype.ext
    simp
  right_inv r := by
    apply Subtype.ext
    simp

def chamberSet {x y : α} (hxy : x ≠ y) (f : α ≃ Fin (N α))
    (hfx : f x < f y) (lam : ℝ) : Set ({z : α // z ≠ y} → ℝ) :=
  (MeasurableEquiv.piCongrLeft (fun _ : Gap.K (N α) (f y) => ℝ) (reindexEquiv f y)) ⁻¹'
    {v : Gap.K (N α) (f y) → ℝ | Gap.chamberVals hfx lam v}

end KahnSaks

namespace KahnSaks

variable {α : Type*} [Fintype α] [PartialOrder α] [DecidableEq α]

lemma measurable_gapAffine [NeZero (N α)] {fx fy : Fin (N α)} (hxy : fx < fy) (lam : ℝ) :
    Continuous (Gap.gapAffine hxy lam) := by
  unfold Gap.gapAffine
  exact (Gap.gapLinearEquiv hxy).toLinearMap.continuous_on_pi.add continuous_const

lemma measurableSet_chamberSet {x y : α} (hxy : x ≠ y) (f : α ≃ Fin (N α))
    (hfx : f x < f y) {lam : ℝ} (h0 : 0 ≤ lam) (h1 : lam ≤ 1) :
    MeasurableSet (chamberSet hxy f hfx lam) := by
  classical
  haveI : Nonempty α := ⟨x⟩
  haveI : NeZero (N α) := ⟨Fintype.card_ne_zero⟩
  let e := MeasurableEquiv.piCongrLeft (fun _ : Gap.K (N α) (f y) => ℝ) (reindexEquiv f y)
  have he : Measurable e := e.measurable
  have hS : MeasurableSet {v : Gap.K (N α) (f y) → ℝ | Gap.chamberVals hfx lam v} := by
    have hset : {v : Gap.K (N α) (f y) → ℝ | Gap.chamberVals hfx lam v} =
        Gap.gapAffine hfx lam ⁻¹' Gap.gapSimplexSet (f x) (f y) lam := by
      ext v
      exact Gap.chamberVals_iff_gapSimplexSet hfx h0 h1 v
    rw [hset]
    exact (Gap.measurableSet_gapSimplexSet (f x) (f y) lam).preimage
      (measurable_gapAffine hfx lam).measurable
  exact hS.preimage he

lemma volume_real_chamberSet {x y : α} (hxy : x ≠ y) (f : α ≃ Fin (N α))
    (hfx : f x < f y) {lam : ℝ} (h0 : 0 ≤ lam) (h1 : lam ≤ 1) :
    volume.real (chamberSet hxy f hfx lam) =
      (lam ^ ((f y).val - (f x).val - 1) /
        (((f y).val - (f x).val - 1).factorial : ℝ)) *
      ((1 - lam) ^ (N α - ((f y).val - (f x).val)) /
        ((N α - ((f y).val - (f x).val)).factorial : ℝ)) := by
  classical
  haveI : Nonempty α := ⟨x⟩
  haveI : NeZero (N α) := ⟨Fintype.card_ne_zero⟩
  let e := MeasurableEquiv.piCongrLeft (fun _ : Gap.K (N α) (f y) => ℝ) (reindexEquiv f y)
  have he : MeasurePreserving e volume volume :=
    volume_measurePreserving_piCongrLeft (fun _ : Gap.K (N α) (f y) => ℝ) (reindexEquiv f y)
  have hS : MeasurableSet {v : Gap.K (N α) (f y) → ℝ | Gap.chamberVals hfx lam v} := by
    have hset : {v : Gap.K (N α) (f y) → ℝ | Gap.chamberVals hfx lam v} =
        Gap.gapAffine hfx lam ⁻¹' Gap.gapSimplexSet (f x) (f y) lam := by
      ext v
      exact Gap.chamberVals_iff_gapSimplexSet hfx h0 h1 v
    rw [hset]
    exact (Gap.measurableSet_gapSimplexSet (f x) (f y) lam).preimage
      (measurable_gapAffine hfx lam).measurable
  have hv : volume (chamberSet hxy f hfx lam) =
      volume {v : Gap.K (N α) (f y) → ℝ | Gap.chamberVals hfx lam v} := by
    change volume (e ⁻¹' _) = _
    rw [he.measure_preimage hS.nullMeasurableSet]
  rw [measureReal_def, hv]
  exact Gap.volume_real_chamberVals_formula hfx h0 h1

lemma tOf_reindex {x y : α} (hxy : x ≠ y) (f : α ≃ Fin (N α))
    (hfx : f x < f y) (lam : ℝ) (u : {z : α // z ≠ y} → ℝ) (p : Fin (N α)) :
    let v : Gap.K (N α) (f y) → ℝ := fun r => u ((reindexEquiv f y).symm r)
    Gap.tOf hfx lam v p = extendCoord hxy lam u (f.symm p) := by
  intro v
  by_cases hp : p = f y
  · subst hp
    have hsymm_x : (reindexEquiv f y).symm (Gap.xK hfx) = ⟨x, hxy⟩ := by
      apply Subtype.ext
      simp [reindexEquiv, Gap.xK]
    simp only [Gap.tOf, dif_pos rfl, v, hsymm_x]
    simp [extendCoord]
  · have hz_ne : f.symm p ≠ y := by
      intro h
      apply hp
      have := congrArg f h
      simpa using this
    have hsymm : (reindexEquiv f y).symm ⟨p, hp⟩ = ⟨f.symm p, hz_ne⟩ := by
      apply Subtype.ext
      simp [reindexEquiv]
    simp only [Gap.tOf, dif_neg hp, v, hsymm]
    simp [extendCoord, hz_ne]

lemma mem_chamberSet_iff {x y : α} (hxy : x ≠ y) (f : α ≃ Fin (N α))
    (hfx : f x < f y) (lam : ℝ) (u : {z : α // z ≠ y} → ℝ) :
    u ∈ chamberSet hxy f hfx lam ↔
      Gap.chamberVals hfx lam (fun r : Gap.K (N α) (f y) => u ((reindexEquiv f y).symm r)) := by
  simp only [chamberSet, Set.mem_preimage, Set.mem_setOf_eq]
  have h : (MeasurableEquiv.piCongrLeft (fun _ : Gap.K (N α) (f y) => ℝ) (reindexEquiv f y)) u =
      (fun r : Gap.K (N α) (f y) => u ((reindexEquiv f y).symm r)) := by
    funext r
    simp [MeasurableEquiv.piCongrLeft, Equiv.piCongrLeft_apply_eq_cast]
  rw [h]

end KahnSaks

namespace KahnSaks

variable {α : Type*} [Fintype α] [PartialOrder α] [DecidableEq α]

lemma chamberSet_subset_slice {x y : α} (hxy : x ≠ y) (f : α ≃ Fin (N α))
    (hf : IsLinExt f) (hfx : f x < f y) {lam : ℝ} (h0 : 0 ≤ lam) (h1 : lam ≤ 1) :
    chamberSet hxy f hfx lam ⊆ sliceCoord hxy lam := by
  intro u hu
  have hv := (mem_chamberSet_iff hxy f hfx lam u).mp hu
  obtain ⟨hmono, hbound⟩ := hv
  let v : Gap.K (N α) (f y) → ℝ := fun r => u ((reindexEquiv f y).symm r)
  change extendCoord hxy lam u ∈ orderPolytope α
  constructor
  · intro a b hab
    have hle := hmono (f a) (f b) (hf a b hab)
    have ha := tOf_reindex hxy f hfx lam u (f a)
    have hb := tOf_reindex hxy f hfx lam u (f b)
    change Gap.tOf hfx lam v (f a) ≤ Gap.tOf hfx lam v (f b) at hle
    rw [ha, hb] at hle
    simpa using hle
  · intro a
    have hba := hbound (f a)
    have ha := tOf_reindex hxy f hfx lam u (f a)
    change 0 ≤ Gap.tOf hfx lam v (f a) ∧ Gap.tOf hfx lam v (f a) ≤ 1 at hba
    rw [ha] at hba
    simpa using hba

lemma cover_sliceCoord {x y : α} (hxy : x ≠ y) (hnot : ¬ y ≤ x) {lam : ℝ} (h0 : 0 ≤ lam)
    {u : {z : α // z ≠ y} → ℝ} (hu : u ∈ sliceCoord hxy lam) :
    ∃ f : α ≃ Fin (N α), ∃ hf : IsLinExt f, ∃ hfx : f x < f y,
      u ∈ chamberSet hxy f hfx lam := by
  classical
  have htC := hu
  change extendCoord hxy lam u ∈ orderPolytope α at htC
  obtain ⟨htord, htbound⟩ := htC
  let t := extendCoord hxy lam u
  have htxy : t x ≤ t y := by
    have hx : t x = u ⟨x, hxy⟩ := by simp [t, extendCoord, hxy]
    have hy : t y = u ⟨x, hxy⟩ + lam := by simp [t, extendCoord]
    rw [hx, hy]; linarith
  obtain ⟨f, hf, hfx, htmono⟩ := exists_linExt_sorted hxy hnot htord htxy
  refine ⟨f, hf, hfx, ?_⟩
  rw [mem_chamberSet_iff]
  let v : Gap.K (N α) (f y) → ℝ := fun r => u ((reindexEquiv f y).symm r)
  have htval : ∀ p : Fin (N α), Gap.tOf hfx lam v p = t (f.symm p) := by
    intro p
    exact tOf_reindex hxy f hfx lam u p
  constructor
  · intro p q hpq
    rw [htval p, htval q]
    apply htmono
    simpa using hpq
  · intro p
    rw [htval p]
    exact htbound (f.symm p)

end KahnSaks

namespace KahnSaks

variable {α : Type*} [Fintype α] [PartialOrder α] [DecidableEq α]

lemma volume_linear_eq_const_zero {ι : Type*} [Fintype ι]
    (L : (ι → ℝ) →ₗ[ℝ] ℝ) (hL : L ≠ 0) (c : ℝ) :
    volume {u : ι → ℝ | L u = c} = 0 := by
  obtain ⟨v, hv⟩ : ∃ v, L v ≠ 0 := by
    by_contra h
    push Not at h
    exact hL (LinearMap.ext h)
  let w : ι → ℝ := (-c / L v) • v
  have hw : L w = -c := by
    calc
      L w = (-c / L v) * L v := by simp [w, map_smul]
      _ = -c := by field_simp [hv]
  have hset : {u : ι → ℝ | L u = c} = (fun z : ι → ℝ => w + z) ⁻¹' (LinearMap.ker L : Set (ι → ℝ)) := by
    ext u
    simp only [Set.mem_setOf_eq, Set.mem_preimage, SetLike.mem_coe, LinearMap.mem_ker]
    rw [map_add, hw]
    constructor <;> intro h <;> linarith
  rw [hset, measure_preimage_add volume w (LinearMap.ker L : Set (ι → ℝ))]
  apply Measure.addHaar_submodule volume
  intro htop
  apply hL
  apply LinearMap.ext
  intro z
  have hmem : z ∈ LinearMap.ker L := htop ▸ Submodule.mem_top
  simpa [LinearMap.mem_ker] using hmem

lemma volume_extendCoord_eq_zero {x y : α} (hxy : x ≠ y) (lam : ℝ)
    {a b : α} (hab : a ≠ b) (hxy_pair : (a, b) ≠ (x, y)) (hyx_pair : (a, b) ≠ (y, x)) :
    volume {u : {z : α // z ≠ y} → ℝ | extendCoord hxy lam u a = extendCoord hxy lam u b} = 0 := by
  classical
  by_cases hay : a = y
  · subst a
    have hb_ne_y : b ≠ y := Ne.symm hab
    have hb_ne_x : b ≠ x := by
      intro hbx
      apply hyx_pair
      simp [hbx]
    let ib : {z : α // z ≠ y} := ⟨b, hb_ne_y⟩
    let ix : {z : α // z ≠ y} := ⟨x, hxy⟩
    let L : ({z : α // z ≠ y} → ℝ) →ₗ[ℝ] ℝ :=
      (LinearMap.proj (R := ℝ) (φ := fun _ : {z : α // z ≠ y} => ℝ) ib -
        LinearMap.proj (R := ℝ) (φ := fun _ : {z : α // z ≠ y} => ℝ) ix)
    have hL : L ≠ 0 := by
      intro hzero
      have hv := congrArg (fun f => f (Pi.single ib (1 : ℝ))) hzero
      simp [L, ib, ix, hb_ne_x.symm] at hv
    have hset : {u : {z : α // z ≠ y} → ℝ | extendCoord hxy lam u y = extendCoord hxy lam u b} =
        {u | L u = lam} := by
      ext u
      simp only [Set.mem_setOf_eq, extendCoord, dif_pos rfl, dif_neg hb_ne_y]
      change u ix + lam = u ib ↔ u ib - u ix = lam
      constructor <;> intro h <;> linarith
    rw [hset]
    exact volume_linear_eq_const_zero L hL lam
  · by_cases hby : b = y
    · subst b
      have ha_ne_y : a ≠ y := hay
      have ha_ne_x : a ≠ x := by
        intro hax
        apply hxy_pair
        simp [hax]
      let ia : {z : α // z ≠ y} := ⟨a, ha_ne_y⟩
      let ix : {z : α // z ≠ y} := ⟨x, hxy⟩
      let L : ({z : α // z ≠ y} → ℝ) →ₗ[ℝ] ℝ :=
        (LinearMap.proj (R := ℝ) (φ := fun _ : {z : α // z ≠ y} => ℝ) ia -
        LinearMap.proj (R := ℝ) (φ := fun _ : {z : α // z ≠ y} => ℝ) ix)
      have hL : L ≠ 0 := by
        intro hzero
        have hv := congrArg (fun f => f (Pi.single ia (1 : ℝ))) hzero
        simp [L, ia, ix, ha_ne_x.symm] at hv
      have hset : {u : {z : α // z ≠ y} → ℝ | extendCoord hxy lam u a = extendCoord hxy lam u y} =
          {u | L u = lam} := by
        ext u
        simp only [Set.mem_setOf_eq, extendCoord, dif_pos rfl, dif_neg ha_ne_y]
        change u ia = u ix + lam ↔ u ia - u ix = lam
        constructor <;> intro h <;> linarith
      rw [hset]
      exact volume_linear_eq_const_zero L hL lam
    · let ia : {z : α // z ≠ y} := ⟨a, hay⟩
      let ib : {z : α // z ≠ y} := ⟨b, hby⟩
      let L : ({z : α // z ≠ y} → ℝ) →ₗ[ℝ] ℝ :=
        (LinearMap.proj (R := ℝ) (φ := fun _ : {z : α // z ≠ y} => ℝ) ia -
        LinearMap.proj (R := ℝ) (φ := fun _ : {z : α // z ≠ y} => ℝ) ib)
      have hab' : ia ≠ ib := by
        intro h
        apply hab
        exact congrArg Subtype.val h
      have hL : L ≠ 0 := by
        intro hzero
        have hv := congrArg (fun f => f (Pi.single ia (1 : ℝ))) hzero
        simp [L, ia, ib, hab'] at hv
      have hset : {u : {z : α // z ≠ y} → ℝ | extendCoord hxy lam u a = extendCoord hxy lam u b} =
          {u | L u = 0} := by
        ext u
        simp only [Set.mem_setOf_eq, extendCoord, dif_neg hay, dif_neg hby]
        change u ia = u ib ↔ u ia - u ib = 0
        constructor <;> intro h <;> linarith
      rw [hset]
      exact volume_linear_eq_const_zero L hL 0

end KahnSaks

namespace KahnSaks

variable {α : Type*} [Fintype α] [PartialOrder α] [DecidableEq α]

lemma card_preimage_lt_fin {β : Type*} [Fintype β] [DecidableEq β] {n : ℕ}
    (f : β ≃ Fin n) (a : β) :
    Fintype.card {b : β // f b < f a} = (f a).val := by
  classical
  let e : {b : β // f b < f a} ≃ Fin (f a).val :=
    { toFun := fun b => ⟨(f b).val, b.2⟩
      invFun := fun k => ⟨f.symm ⟨k.1, by have := (f a).isLt; omega⟩, by
        simp [Fin.lt_def]⟩
      left_inv := fun b => by
        apply Subtype.ext
        simp
      right_inv := fun k => by
        apply Fin.ext
        simp }
  rw [Fintype.card_congr e, Fintype.card_fin]

lemma exists_disagreement {n : ℕ} {β : Type*} [Fintype β] [DecidableEq β]
    {f g : β ≃ Fin n} (hne : f ≠ g) :
    ∃ a b : β, f a < f b ∧ g b < g a := by
  classical
  by_contra h
  push Not at h
  apply hne
  apply Equiv.ext
  intro a
  apply Fin.ext
  have hiff : ∀ b : β, f b < f a ↔ g b < g a := by
    intro b
    constructor
    · intro hfb
      have hne_ba : b ≠ a := fun h' => by subst h'; exact lt_irrefl _ hfb
      have hgne : g b ≠ g a := fun h' => hne_ba (g.injective h')
      rcases lt_or_gt_of_ne hgne with hlt | hgt
      · exact hlt
      · exact False.elim ((not_lt_of_ge (h b a hfb)) hgt)
    · intro hgb
      have hne_ba : b ≠ a := fun h' => by subst h'; exact lt_irrefl _ hgb
      have hfne : f b ≠ f a := fun h' => hne_ba (f.injective h')
      rcases lt_or_gt_of_ne hfne with hlt | hgt
      · exact hlt
      · exact False.elim ((not_lt_of_ge (h a b hgt)) hgb)
  have hcard : Fintype.card {b : β // f b < f a} =
      Fintype.card {b : β // g b < g a} :=
    Fintype.card_congr (Equiv.subtypeEquivRight hiff)
  rw [card_preimage_lt_fin f a, card_preimage_lt_fin g a] at hcard
  exact hcard

end KahnSaks

namespace KahnSaks

variable {α : Type*} [Fintype α] [PartialOrder α] [DecidableEq α]

lemma chamberSet_inter_volume_zero {x y : α} (hxy : x ≠ y)
    (f g : α ≃ Fin (N α)) (hf : IsLinExt f) (hg : IsLinExt g)
    (hfx : f x < f y) (hgx : g x < g y) (hfg : f ≠ g)
    {lam : ℝ} (h0 : 0 ≤ lam) (h1 : lam ≤ 1) :
    volume (chamberSet hxy f hfx lam ∩ chamberSet hxy g hgx lam) = 0 := by
  classical
  obtain ⟨a, b, hfab, hgba⟩ := exists_disagreement hfg
  have hab : a ≠ b := by
    intro h; subst h; exact lt_irrefl _ hfab
  have hxy_pair : (a, b) ≠ (x, y) := by
    intro h
    injection h with ha hb
    subst ha; subst hb
    exact absurd hgba (not_lt_of_ge (le_of_lt hgx))
  have hyx_pair : (a, b) ≠ (y, x) := by
    intro h
    injection h with ha hb
    subst ha; subst hb
    exact absurd hfab (not_lt_of_ge (le_of_lt hfx))
  have hsub : chamberSet hxy f hfx lam ∩ chamberSet hxy g hgx lam ⊆
      {u : {z : α // z ≠ y} → ℝ | extendCoord hxy lam u a = extendCoord hxy lam u b} := by
    intro u hu
    have huf := hu.1
    have hug := hu.2
    have hvf := (mem_chamberSet_iff hxy f hfx lam u).mp huf
    have hvg := (mem_chamberSet_iff hxy g hgx lam u).mp hug
    obtain ⟨hmono_f, _⟩ := hvf
    obtain ⟨hmono_g, _⟩ := hvg
    have hle_f : Gap.tOf hfx lam (fun r => u ((reindexEquiv f y).symm r)) (f a) ≤
        Gap.tOf hfx lam (fun r => u ((reindexEquiv f y).symm r)) (f b) :=
      hmono_f (f a) (f b) (le_of_lt hfab)
    have hle_g : Gap.tOf hgx lam (fun r => u ((reindexEquiv g y).symm r)) (g b) ≤
        Gap.tOf hgx lam (fun r => u ((reindexEquiv g y).symm r)) (g a) :=
      hmono_g (g b) (g a) (le_of_lt hgba)
    have hta := tOf_reindex hxy f hfx lam u (f a)
    have htb := tOf_reindex hxy f hfx lam u (f b)
    have hga := tOf_reindex hxy g hgx lam u (g b)
    have hgb := tOf_reindex hxy g hgx lam u (g a)
    change Gap.tOf hfx lam _ (f a) ≤ Gap.tOf hfx lam _ (f b) at hle_f
    change Gap.tOf hgx lam _ (g b) ≤ Gap.tOf hgx lam _ (g a) at hle_g
    rw [hta, htb] at hle_f
    rw [hga, hgb] at hle_g
    simp only [Equiv.symm_apply_apply] at hle_f hle_g
    exact le_antisymm hle_f hle_g
  exact measure_mono_null hsub (volume_extendCoord_eq_zero hxy lam hab hxy_pair hyx_pair)

end KahnSaks

namespace KahnSaks

variable {α : Type*} [Fintype α] [PartialOrder α] [DecidableEq α]

abbrev goodExt (x y : α) := {f : α ≃ Fin (N α) // IsLinExt f ∧ f x < f y}

noncomputable instance goodExtFintype (x y : α) : Fintype (goodExt x y) := by
  classical
  unfold goodExt
  infer_instance

lemma volume_chamberSet_ne_top {x y : α} (hxy : x ≠ y) (f : α ≃ Fin (N α))
    (hf : IsLinExt f) (hfx : f x < f y) {lam : ℝ} (h0 : 0 ≤ lam) (h1 : lam ≤ 1) :
    volume (chamberSet hxy f hfx lam) ≠ ⊤ := by
  classical
  let ι := {z : α // z ≠ y}
  have hsub : chamberSet hxy f hfx lam ⊆ Set.Icc (0 : ι → ℝ) (fun _ => 1) := by
    intro u hu
    have hu_slice := chamberSet_subset_slice hxy f hf hfx h0 h1 hu
    have huC : extendCoord hxy lam u ∈ orderPolytope α := hu_slice
    obtain ⟨_, hb⟩ := huC
    have hpoint : ∀ z : ι, 0 ≤ u z ∧ u z ≤ 1 := by
      intro z
      have hz := hb z.1
      simpa [extendCoord, z.2] using hz
    rw [Set.mem_Icc]
    constructor
    · exact fun z => (hpoint z).1
    · exact Pi.le_def.mpr fun z => (hpoint z).2
  have hle : volume (chamberSet hxy f hfx lam) ≤ volume (Set.Icc (0 : ι → ℝ) (fun _ => 1)) :=
    measure_mono hsub
  have hvol : volume (Set.Icc (0 : ι → ℝ) (fun _ => 1)) = 1 := by
    rw [Real.volume_Icc_pi]
    simp
  rw [hvol] at hle
  exact ne_top_of_le_ne_top ENNReal.one_ne_top hle

lemma volume_sliceCoord_eq_sum_chambers [NeZero (N α)] {x y : α} (hxy : x ≠ y)
    (hnot : ¬ y ≤ x) {lam : ℝ} (h0 : 0 ≤ lam) (h1 : lam ≤ 1) :
    volume.real (sliceCoord hxy lam) =
      ∑ f : goodExt x y,
        volume.real (chamberSet hxy f.1 f.2.2 lam) := by
  classical
  have hUnion : sliceCoord hxy lam =
      ⋃ f : goodExt x y, chamberSet hxy f.1 f.2.2 lam := by
    ext u
    simp only [Set.mem_iUnion]
    constructor
    · intro hu
      obtain ⟨f, hf, hfx, hch⟩ := cover_sliceCoord hxy hnot h0 hu
      exact ⟨⟨f, hf, hfx⟩, hch⟩
    · rintro ⟨f, hf⟩
      exact chamberSet_subset_slice hxy f.1 f.2.1 f.2.2 h0 h1 hf
  rw [hUnion]
  have hmeas : ∀ f ∈ (Finset.univ : Finset (goodExt x y)),
      NullMeasurableSet (chamberSet hxy f.1 f.2.2 lam) volume :=
    fun f _ => (measurableSet_chamberSet hxy f.1 f.2.2 h0 h1).nullMeasurableSet
  have hdisj : (↑(Finset.univ : Finset (goodExt x y)) : Set (goodExt x y)).Pairwise
      (Function.onFun (AEDisjoint volume) (fun f => chamberSet hxy f.1 f.2.2 lam)) := by
    intro f _ g _ hfg
    exact chamberSet_inter_volume_zero hxy f.1 g.1 f.2.1 g.2.1 f.2.2 g.2.2
      (by intro h; apply hfg; apply Subtype.ext; exact h) h0 h1
  have hfin : ∀ f ∈ (Finset.univ : Finset (goodExt x y)),
      volume (chamberSet hxy f.1 f.2.2 lam) ≠ ⊤ :=
    fun f _ => volume_chamberSet_ne_top hxy f.1 f.2.1 f.2.2 h0 h1
  simpa using (measureReal_biUnion_finset₀ (μ := (volume : Measure ({z : α // z ≠ y} → ℝ)))
    (s := (Finset.univ : Finset (goodExt x y)))
    (f := fun f => chamberSet hxy f.1 f.2.2 lam) hdisj hmeas hfin)

end KahnSaks

namespace KahnSaks

variable {α : Type*} [Fintype α] [PartialOrder α] [DecidableEq α]

lemma eCount_eq_fintype_card (x y : α) (k : ℤ) :
    eCount x y k = Fintype.card {f : α ≃ Fin (N α) //
      IsLinExt f ∧ ((f y : ℕ) : ℤ) - ((f x : ℕ) : ℤ) = k} := by
  classical
  rw [eCount]
  -- both are cards of filtered subtype
  rw [Fintype.card_subtype]
  -- need identify Finset card
  congr 1
  ext f
  simp [linExtFinset]

def diffFin {x y : α} (f : goodExt x y) : Fin (N α) :=
  ⟨(f.1 y).val - (f.1 x).val, by
    have hfx : (f.1 x).val < (f.1 y).val := f.2.2
    have hy : (f.1 y).val < N α := (f.1 y).isLt
    omega⟩

@[simp] lemma diffFin_val {x y : α} (f : goodExt x y) :
    (diffFin f).val = (f.1 y).val - (f.1 x).val := rfl

lemma card_fiber_diffFin {x y : α} (j : Fin (N α)) (hj : 0 < j.val) :
    Fintype.card {f : goodExt x y // diffFin f = j} = eCount x y (j.val : ℤ) := by
  classical
  rw [eCount_eq_fintype_card]
  -- equivalence between fiber and lin ext with diff
  let e : {f : goodExt x y // diffFin f = j} ≃
      {f : α ≃ Fin (N α) // IsLinExt f ∧ ((f y : ℕ) : ℤ) - ((f x : ℕ) : ℤ) = (j.val : ℤ)} :=
    { toFun := fun f => ⟨f.1.1, f.1.2.1, by
        have hdiff := congrArg Fin.val f.2
        simp only [diffFin_val] at hdiff
        have hfx : (f.1.1 x).val ≤ (f.1.1 y).val := by
          have := f.1.2.2
          simp only [Fin.lt_def] at this
          omega
        rw [← hdiff]
        -- need cast difference
        have : ((f.1.1 y).val : ℤ) - ((f.1.1 x).val : ℤ) =
            (((f.1.1 y).val - (f.1.1 x).val : ℕ) : ℤ) := by
          omega
        simpa using this⟩
      invFun := fun f => ⟨⟨f.1, f.2.1, by
        have hd : ((f.1 y : ℕ) : ℤ) - ((f.1 x : ℕ) : ℤ) = (j.val : ℤ) := f.2.2
        have hpos : 0 < (f.1 y).val - (f.1 x).val := by
          have hxle : (f.1 x).val ≤ (f.1 y).val := by omega
          omega
        have hfxlt : (f.1 x).val < (f.1 y).val := by omega
        exact Fin.lt_def.mpr hfxlt⟩,
        by
          apply Fin.ext
          change (f.1 y).val - (f.1 x).val = j.val
          have hd : ((f.1 y : ℕ) : ℤ) - ((f.1 x : ℕ) : ℤ) = (j.val : ℤ) := f.2.2
          have hxle : (f.1 x).val ≤ (f.1 y).val := by omega
          omega⟩
      left_inv := fun f => by rfl
      right_inv := fun f => by rfl }
  exact Fintype.card_congr e

end KahnSaks

namespace KahnSaks

variable {α : Type*} [Fintype α] [PartialOrder α] [DecidableEq α]

lemma card_filter_diffFin_eq_eCount {x y : α} (j : Fin (N α)) (hj : 0 < j.val) :
    (Finset.univ.filter (fun f : goodExt x y => diffFin f = j)).card =
      eCount x y (j.val : ℤ) := by
  classical
  rw [eCount]
  refine Finset.card_bij (s := Finset.univ.filter (fun f : goodExt x y => diffFin f = j))
    (t := (linExtFinset α).filter (fun f => ((f y : ℕ) : ℤ) - ((f x : ℕ) : ℤ) = (j.val : ℤ)))
    (fun f _ => f.1) ?_ ?_ ?_
  · intro f hf
    simp only [Finset.mem_filter, Finset.mem_univ, true_and] at hf ⊢
    refine ⟨by simpa [linExtFinset] using f.2.1, ?_⟩
    have hdiff : (f.1 y).val - (f.1 x).val = j.val := by
      have := congrArg Fin.val hf
      simpa [diffFin] using this
    have hfx : (f.1 x).val < (f.1 y).val := f.2.2
    omega
  · intro f1 _ f2 _ heq
    apply Subtype.ext
    exact heq
  · intro g hg
    simp only [Finset.mem_filter, Finset.mem_univ, true_and] at hg
    obtain ⟨hglin_mem, hgdiff⟩ := hg
    have hglin : IsLinExt g := by simpa [linExtFinset] using hglin_mem
    have hgt : (g x).val < (g y).val := by
      have hkz : (0 : ℤ) < j.val := by exact_mod_cast hj
      omega
    have hfx : g x < g y := Fin.lt_def.mpr hgt
    refine ⟨⟨g, hglin, hfx⟩, ?_, rfl⟩
    simp only [Finset.mem_filter, Finset.mem_univ, true_and]
    apply Fin.ext
    change (g y).val - (g x).val = j.val
    omega

def gapVolumeTerm (n k : ℕ) (lam : ℝ) : ℝ :=
  if 1 ≤ k then
    (lam ^ (k - 1) / (((k - 1).factorial : ℝ))) *
      ((1 - lam) ^ (n - k) / (((n - k).factorial : ℝ)))
  else 0

lemma sum_goodExt_chamberVol_eq_sum [NeZero (N α)] {x y : α} (hxy : x ≠ y)
    (hnot : ¬ y ≤ x) {lam : ℝ} (h0 : 0 ≤ lam) (h1 : lam ≤ 1) :
    (∑ f : goodExt x y,
      volume.real (chamberSet hxy f.1 f.2.2 lam)) =
      ∑ k ∈ Finset.Icc 1 (N α - 1),
        (eCount x y (k : ℤ) : ℝ) * gapVolumeTerm (N α) k lam := by
  classical
  have hvol_f : ∀ f : goodExt x y,
      volume.real (chamberSet hxy f.1 f.2.2 lam) =
        gapVolumeTerm (N α) (diffFin f).val lam := by
    intro f
    have hpos : 1 ≤ (diffFin f).val := by
      have hfx : (f.1 x).val < (f.1 y).val := f.2.2
      simp only [diffFin_val]
      omega
    simp only [gapVolumeTerm, if_pos hpos]
    rw [volume_real_chamberSet hxy f.1 f.2.2 h0 h1]
    simp only [diffFin_val]
  have hmaps : ∀ f ∈ (Finset.univ : Finset (goodExt x y)),
      (diffFin f).val ∈ Finset.Icc 1 (N α - 1) := by
    intro f _
    simp only [Finset.mem_Icc]
    refine ⟨by
      have hfx : (f.1 x).val < (f.1 y).val := f.2.2
      simp only [diffFin_val]; omega, ?_⟩
    simp only [diffFin_val]
    have hx : (f.1 x).val < N α := (f.1 x).isLt
    have hy : (f.1 y).val < N α := (f.1 y).isLt
    have hfx : (f.1 x).val < (f.1 y).val := f.2.2
    omega
  rw [← Finset.sum_fiberwise_of_maps_to (s := (Finset.univ : Finset (goodExt x y)))
    (t := Finset.Icc 1 (N α - 1)) (g := fun f : goodExt x y => (diffFin f).val)
    (f := fun f : goodExt x y => volume.real (chamberSet hxy f.1 f.2.2 lam)) hmaps]
  apply Finset.sum_congr rfl
  intro k hk
  simp only [Finset.mem_Icc] at hk
  have hfilter_eq : (Finset.univ.filter (fun f : goodExt x y => (diffFin f).val = k)) =
      Finset.univ.filter (fun f : goodExt x y => diffFin f = ⟨k, by omega⟩) := by
    ext f
    simp only [Finset.mem_filter, Finset.mem_univ, true_and]
    constructor
    · intro h
      apply Fin.ext
      simpa using h
    · intro h
      have := congrArg Fin.val h
      simpa using this
  rw [hfilter_eq]
  let j : Fin (N α) := ⟨k, by omega⟩
  haveI hfiberFintype : Fintype {f : goodExt x y // diffFin f = j} := by
    classical exact inferInstance
  have hsum_const : (∑ f ∈ Finset.univ.filter
      (fun f : goodExt x y => diffFin f = ⟨k, by omega⟩),
        volume.real (chamberSet hxy f.1 f.2.2 lam)) =
      ((Finset.univ.filter (fun f : goodExt x y => diffFin f = ⟨k, by omega⟩)).card : ℝ) *
        gapVolumeTerm (N α) k lam := by
    have hconst : ∀ f ∈ Finset.univ.filter (fun f : goodExt x y => diffFin f = ⟨k, by omega⟩),
        volume.real (chamberSet hxy f.1 f.2.2 lam) = gapVolumeTerm (N α) k lam := by
      intro f hf
      rw [hvol_f f]
      simp only [Finset.mem_filter, Finset.mem_univ, true_and] at hf
      have hv : (diffFin f).val = k := by
        have := congrArg Fin.val hf
        simpa using this
      rw [hv]
    rw [Finset.sum_congr rfl hconst, Finset.sum_const, nsmul_eq_mul]
  rw [hsum_const, card_filter_diffFin_eq_eCount ⟨k, by omega⟩ (by show 0 < k; omega)]

end KahnSaks

namespace KahnSaks

variable {α : Type*} [Fintype α] [PartialOrder α] [DecidableEq α]

theorem volume_real_sliceCoord_eq_sum [NeZero (N α)] {x y : α} (hxy : x ≠ y)
    (hnot : ¬ y ≤ x) {lam : ℝ} (h0 : 0 ≤ lam) (h1 : lam ≤ 1) :
    volume.real (sliceCoord hxy lam) =
      ∑ k ∈ Finset.Icc 1 (N α - 1),
        (eCount x y (k : ℤ) : ℝ) * gapVolumeTerm (N α) k lam := by
  rw [volume_sliceCoord_eq_sum_chambers hxy hnot h0 h1,
    sum_goodExt_chamberVol_eq_sum hxy hnot h0 h1]

end KahnSaks
