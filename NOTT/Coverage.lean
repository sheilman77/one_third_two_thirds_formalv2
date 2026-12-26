import NOTT.Balance

namespace Insertion

/- A covering list does not require disjoint endpoints. At a shared
   endpoint either adjacent row gives the desired closed inequality. -/
namespace Coverage
set_option autoImplicit false
set_option maxHeartbeats 6000000
set_option maxRecDepth 14000
variable {α : Type} {a : Law}

def chain (pick : α → Grid) (endpt : Int) : Int → List α → Bool
  | _,[] => false
  | prev,p::ps =>
    let g := pick p
    decide (prev = g.l ∧ 1000 ≤ g.l ∧ g.l < g.r ∧ 0 < g.den) &&
      (if ps.isEmpty then decide (g.r=endpt) else chain pick endpt g.r ps)

theorem select {pick : α → Grid} {l r : Int} {L : List α}
    (t : a.Setup) (valid : chain pick r l L = true)
    (s : l*a.b ≤ 1000*a.P) (e : 1000*a.P ≤ r*a.b) :
    ∃ p ∈ L, (pick p).Inside a := by
  induction L generalizing l with
  | nil => simp [chain] at valid
  | cons p ps ih =>
    rw [chain] at valid
    obtain ⟨basic,next⟩ := Bool.and_eq_true_iff.mp valid
    obtain ⟨f,i,j,k⟩ := of_decide_eq_true basic
    by_cases v : 1000*a.P ≤ (pick p).r*a.b
    · refine ⟨p,List.mem_cons_self,⟨t,i,j,k,Int.sub_nonneg_of_le v,?_⟩⟩
      rw [f] at s
      exact Int.sub_nonneg_of_le s
    · split at next
      · have h := of_decide_eq_true next
        rw [h] at v
        exact False.elim (v e)
      · obtain ⟨z,h,y⟩ := ih next (by omega)
        exact ⟨z,List.mem_cons_of_mem _ h,y⟩

theorem begin_at (t : a.Setup) : 1000*a.b ≤ 1000*a.P := by
  have := Law.b_le t
  omega

end Coverage

namespace Grid
set_option autoImplicit false
set_option maxHeartbeats 6000000
variable {a : Law} {g : Grid} {d : Offer} {loss balance : Int}

def line (g : Grid) (m k : Int) : Chord := ⟨m+k*g.l,m+k*g.r⟩

theorem affine (h : g.Inside a) (m k : Int)
    (e : a.S*(g.line m k).val (g.u a) (g.v a) ≤ (g.u a+g.v a)*balance) :
    (m*a.b+1000*k*a.P)*a.S ≤ a.b*balance := by
  apply Int.le_of_mul_le_mul_left _ (Int.sub_pos_of_lt h.ordered)
  rw [show (g.r-g.l)*((m*a.b+1000*k*a.P)*a.S) =
         a.S*(g.line m k).val (g.u a) (g.v a) by
        simp only [line,Chord.val,u,v]; ipoly,
      ←Int.mul_assoc (g.r-g.l) a.b,←total]
  exact e

theorem constant (h : g.Inside a) {m : Int}
    (e : a.S*Chord.val ⟨m,m⟩ (g.u a) (g.v a) ≤ (g.u a+g.v a)*balance) :
    m*a.S ≤ balance := by
  apply Int.le_of_mul_le_mul_left _ (weights h)
  rw [show (g.u a+g.v a)*(m*a.S) =
      a.S*Chord.val ⟨m,m⟩ (g.u a) (g.v a) by simp only [Chord.val];ipoly]
  exact e

theorem upper (h : g.Inside a) {r : Int} (e : g.r ≤ r) :
    1000*a.P ≤ r*a.b := by
  have q := h.left
  unfold u at q
  exact Int.le_trans (show 1000*a.P ≤ g.r*a.b by omega)
    (Int.mul_le_mul_of_nonneg_right e (Int.le_of_lt h.law.pos))

end Grid
end Insertion
