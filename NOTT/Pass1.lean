import NOTT.Ledger
import NOTT.Raw1

/- Construct the history for pass 1 from the original sequences.
   No choice of indices or row widths is assumed. -/
namespace Ledger.Pass1
open SpanStep Rect1 Rect1.Bridge
set_option autoImplicit false
set_option maxHeartbeats 6000000
set_option maxRecDepth 12000

def atPoint (a : Data) (j : Nat) : Actual := ⟨a.U j,a.T j,budget a j⟩

variable {a : Data}
variable (h : Facts a) (hd : a.D ≤ 2000000*a.N) (hw : a.W ≤ 250000000*a.N)
include h hd hw

omit hd hw in
theorem span {r k : Nat} (hk : k < a.last) (lt : r < k)
    (u : Nat) (hu : 1000000 ≤ u) (au : times u a.N ≤ a.U r) :
    let g := Skips1.gap u
    let n := k-r
    let delta := if Linked1.stage.late then Skips1.improved u g n else
        max (Skips1.weak n) (g + Skips1.weak (n-1))
    a.T r + times delta a.N ≤ a.T k := by
  simp only [show Linked1.stage.late = false from rfl, Bool.false_eq_true, if_false, if_true]
  rw [show Skips1.gap = Skips3.gap from rfl,show Skips1.weak = Skips3.weak from rfl]
  exact Ledger.early h lt (Nat.le_of_lt hk) hu au

omit hw in
theorem rank {k : Nat} (hk : k ≤ a.last) :
    times (Skips1.low Linked1.stage k) a.N ≤ a.T k := by
  have hn := h.positive
  have bd : 20*a.D ≤ mul 40000000 a.N := by
    change 20*a.D ≤ 40000000*a.N
    omega
  exact Ledger.lower h hk bd

theorem jump {r k : Nat} (hk : k < a.last) (p : 0 < a.F (k+1))
    (hr : r ≤ k) (s : budget a r = budget a k) :
    (r = k ∧ atPoint a k = atPoint a r) ∨ Jump a.N r k (atPoint a r) (atPoint a k) := by
  by_cases same : r = k
  · exact .inl ⟨same,by rw [same]⟩
  right
  have lt : r < k := by omega
  refine ⟨lt,s.symm,h.low k (by omega),h.ceiling k (by omega),?_,
    rank h hd (Nat.le_of_lt hk),?_⟩
  · have t := precedes h k hk p
    change a.T k < 249450000*a.N
    omega
  · exact span h hk lt

theorem step {k : Nat} (hk : k < a.last) (p : 0 < a.F (k+1)) :
    Next a.N (k+1) (atPoint a k) (atPoint a (k+1)) := by
  have hn := h.positive
  have bd : 20*a.D ≤ mul 40000000 a.N := by
    change 20*a.D ≤ 40000000*a.N
    omega
  refine ⟨Int.le_trans (h.high (k+1) hk) hw, h.low (k+1) (by omega),
    Ledger.live h (k+1) hk p, h.ceiling (k+1) (by omega),
    Ledger.lower h hk bd,?_,?_,?_,?_⟩
  · have t := h.short 0 k (by omega)
    rw [Nat.zero_add,h.zero,Int.sub_zero] at t
    exact t
  · intro u w hu hw' au zw
    have t := h.space k (by omega) u w hu hw' au zw
    exact Int.add_le_of_le_sub_left t
  · intro w hw' zw
    have t := h.space (k+1) hk w 1000000 hw' (Nat.le_refl _) zw
      (h.low (k+1+1) (by omega))
    have y := h.ceiling (k+1+1) (by omega)
    exact Int.le_trans (Int.add_le_of_le_sub_left t) y
  · obtain ⟨e,f,g,b⟩ := Ledger.four h hk p
    refine ⟨a.L (k+1),a.C (k+1),h.probability (k+1) hk,?_,e,f,g,b⟩
    obtain ⟨x,y,z,w⟩ := (h.prices k hk p).rates
    exact ⟨x,y,z,w⟩

theorem path (j : Nat) (hj : j ≤ a.last) (keep : kept a j) :
    Trajectory a.N j (atPoint a j) := by
  induction j using Nat.strongRecOn with
  | ind j ih =>
    cases j with
    | zero =>
      apply Trajectory.first
      exact ⟨h.low 0 (Nat.zero_le _),Int.le_trans (h.high 0 hj) hw,h.zero,
        a.L 0,h.probability 0 hj,Ledger.start h⟩
    | succ k =>
      have hk : k < a.last := hj
      have p : 0 < a.F (k+1) := keep.resolve_left (by omega)
      obtain ⟨r,hr,q,s⟩ := last_kept a k
      have prev := ih r (by omega) (by omega) q
      exact Trajectory.advance prev (jump h hd hw hk p hr s) (step h hd hw hk p)

theorem result : a.D ≤ 197000*a.N := by
  obtain ⟨r,hr,q,s⟩ := last_kept a a.last
  have b := kept_sum h
  rw [←s] at b
  exact displacement h.positive (path h hd hw r hr q) b

#print axioms result
end Ledger.Pass1
