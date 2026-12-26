import NOTT.Blocks
import NOTT.Ledger

/- From local comparisons to the inputs in Ledger. Grid arguments are
   eliminated here. A gap is tested at the actual waits and the nine
   thresholds in the statement of the proposition. -/
namespace Ledger.Geometry
open SpanStep
set_option autoImplicit false
set_option maxHeartbeats 4000000
set_option maxRecDepth 12000

def thresholds : List (Nat × Nat) :=
  [(1000000,441600),(4000000,452300),(5000000,458800),(6000000,463500),
   (7000000,466800),(8000000,468900),(10000000,472300),(14000000,475500),
   (19000000,477300)]

def intercept (v : Nat) : Nat :=
  if v < 4000000 then 441600 else if v < 5000000 then 452300 else
    if v < 6000000 then 458800 else if v < 7000000 then 463500 else
    if v < 8000000 then 466800 else if v < 10000000 then 468900 else
    if v < 14000000 then 472300 else if v < 19000000 then 475500 else 477300

theorem lookup (v : Nat) (hv : 1000000 ≤ v) :
    ∃ t, t ≤ v ∧ (t,intercept v) ∈ thresholds := by
  unfold intercept
  split
  · exact ⟨1000000,hv,by decide⟩
  split
  · exact ⟨4000000,by omega,by decide⟩
  split
  · exact ⟨5000000,by omega,by decide⟩
  split
  · exact ⟨6000000,by omega,by decide⟩
  split
  · exact ⟨7000000,by omega,by decide⟩
  split
  · exact ⟨8000000,by omega,by decide⟩
  split
  · exact ⟨10000000,by omega,by decide⟩
  split
  · exact ⟨14000000,by omega,by decide⟩
  exact ⟨19000000,by omega,by decide⟩

structure Space (N U V d : Int) : Prop where
  basic : 664650*N ≤ d
  ratio : 9*max U V ≤ 100*d
  single : ∀ t b, (t,b) ∈ thresholds → mul t N ≤ max U V →
    min (4593800000*N) (1000*mul b N+93*max U V) ≤ 1000*d
  joint : min (45938000000*N) (3889000000*N+728*(U+V)) ≤ 10000*d

theorem downward {N : Int} (hn : 0 ≤ N) (x y m : Nat) :
    (m:Int)*mul (x*y/m) N ≤ (x:Int)*mul y N := by
  have z := Nat.mul_div_le (x*y) m
  have s := mono hn z
  simp only [mul,Int.natCast_mul,Int.mul_assoc] at s ⊢
  exact s

theorem grid {N U V d : Int} {u w : Nat} (hn : 0 ≤ N) (g : Space N U V d)
    (hu : 1000000 ≤ u) (lo : mul u N ≤ U) (hi : mul w N ≤ V) :
    mul (Rect1.gap u w) N ≤ d := by
  let v := max u w
  have low : mul v N ≤ max U V :=
    both (Int.le_trans lo (Int.le_max_left _ _)) (Int.le_trans hi (Int.le_max_right _ _))
  have m : 1000000 ≤ v := Nat.le_trans hu (Nat.le_max_left _ _)
  have b : 100*mul (9*v/100) N ≤ 9*mul v N := downward hn 9 v 100
  have c : 1000*mul (93*v/1000) N ≤ 93*mul v N := downward hn 93 v 1000
  have f : 10000*mul (728*(u+w)/10000) N ≤ 728*mul (u+w) N := downward hn 728 (u+w) 10000
  rw [add] at f
  obtain ⟨t,q,z⟩ := lookup v m
  have r := g.single _ _ z (Int.le_trans (mono hn q) low)
  have a := g.ratio
  change mul (max (max 664650 (9*v/100)) (min 4593800
    (max (intercept v+93*v/1000) (388900+728*(u+w)/10000)))) N ≤ d
  apply both (both g.basic (show mul (9*v/100) N ≤ d by omega))
  by_cases cap : 4593800*N ≤ d
  · exact Int.le_trans (mono hn (Nat.min_le_left _ _)) cap
  apply Int.le_trans (mono hn (Nat.min_le_right _ _))
  apply both
  · rw [add]
    omega
  · have j := g.joint
    rw [add]
    change 388900*N + mul (728*(u+w)/10000) N ≤ d
    omega

theorem high_wait {N U V d : Int} (hn : 0 ≤ N) (g : Space N U V d)
    (hw : 7500000*N < U) : 1164300*N ≤ d := by
  have b : 7000000*N ≤ max U V := by omega
  have p := g.single 7000000 466800 (by decide) b
  change min (4593800000*N) (1000*(466800*N)+93*max U V) ≤ 1000*d at p
  omega

#print axioms grid

/-- The case distinction is the number of antichain masses available
    outside a block, as in Appendix C.3. -/
def bonusCase (a : Data) (r : Nat) := if a.U r ≤ 7500000*a.N then 2 else 1

structure Primitive (a : Data) : Prop where
  positive : 0 < a.N
  neighbor : ∃ V d, Space a.N a.W V d ∧ d ≤ 1000000*a.N + 10*a.D
  zero : a.T 0 = 0
  ceiling : ∀ j, j ≤ a.last+1 → a.T j ≤ mul (j*1000000) a.N
  floor : ∀ j, j ≤ a.last → mul (j*1000000) a.N - 20*a.D ≤ a.T j
  low : ∀ j, j ≤ a.last+1 → 1000000*a.N ≤ a.U j
  high : ∀ j, j ≤ a.last → a.U j ≤ a.W
  space : ∀ j, j ≤ a.last → Space a.N (a.U j) (a.U (j+1)) (a.T (j+1)-a.T j)
  triple : ∀ j, j+3 ≤ a.last → 2212500*a.N ≤ a.T (j+3)-a.T j
  one : a.D ≤ 149000*a.N → ∀ k, k < a.last → 0 < a.F (k+1) →
    BlockProof.Window a.N a.T 0 0 k
  two : a.D ≤ 149000*a.N → ∀ k, k < a.last → 0 < a.F (k+1) →
    ∀ r i, 2 ≤ i → i ≤ 9 → r+i+1 ≤ k → a.T (r+i+1)-a.T r < a.U r →
      BlockProof.Window a.N a.T (bonusCase a r) (r+1) i
  probability : ∀ j, j ≤ a.last → 0 ≤ a.L j
  normalize : 10 * total a.L a.last = a.N
  value : ∀ j, j ≤ a.last → a.F j*a.N = a.G j*a.N - (a.T j+550000*a.N)*a.L j

structure Background (a : Data) : Prop extends Primitive a where
  initialD : a.D ≤ 2000000*a.N
  initialW : a.W ≤ 250000000*a.N

structure Inputs (a : Data) : Prop extends Background a where
  prices : ∀ k, k < a.last → 0 < a.F (k+1) → Costs a k

variable {a : Data} (h : Inputs a)
include h

theorem concatenated (r i : Nat) (bound : r+i ≤ a.last) :
    mul (Skips3.weak i) a.N ≤ a.T (r+i)-a.T r := by
  induction i using Nat.strongRecOn with
  | ind i ih =>
    by_cases p : i < 3
    · have j0 := (h.space r (by omega)).basic
      have y : i = 0 ∨ i = 1 ∨ i = 2 := by omega
      rcases y with z|z|z <;> subst i
      · change 0*a.N ≤ a.T r - a.T r
        simp
      · exact j0
      · have j1 := (h.space (r+1) (by omega)).basic
        change 1329300*a.N ≤ a.T (r+1+1) - a.T r
        omega
    · have q := ih (i-3) (by omega) (by omega)
      have t := h.triple (r+(i-3)) (by omega)
      have eq : Skips3.weak i = Skips3.weak (i-3)+2212500 := by
        unfold Skips3.weak
        omega
      rw [show r+(i-3)+3 = r+i by omega] at t
      rw [eq,add]
      change mul (Skips3.weak (i-3)) a.N + 2212500*a.N ≤ a.T (r+i)-a.T r
      omega

theorem outside (d : a.D ≤ 149000*a.N) (k : Nat) (hk : k < a.last)
    (positive : 0 < a.F (k+1)) : Outside a.N k a.T a.U := by
  have hn := Int.le_of_lt h.positive
  constructor
  · intro r s q e
    have t := concatenated h r (s-r) (by omega)
    have j := mono hn (Nat.zero_le (Skips3.weak (s-r)))
    rw [show r+(s-r)=s by omega] at t
    change 0*a.N ≤ _ at j
    omega
  · intro r i _ hi stop
    have w : BlockProof.Window a.N a.T 0 r i := by
      have c := h.one d k hk positive
      exact ⟨fun j _ he => c.single j (Nat.zero_le _) (by omega),
        fun j n _ he => c.cases j n (Nat.zero_le _) (by omega)⟩
    have t := BlockProof.scaled hn (by decide : 0 ≤ 2) w hi
    rw [Nat.zero_mul,Nat.add_zero] at t
    exact t
  · intro r i lo hi stop close
    have w := h.two d k hk positive r i lo hi stop close
    have cap : bonusCase a r ≤ 2 := by unfold bonusCase; split <;> decide
    have t := BlockProof.scaled hn cap w hi
    rw [show r+1+i=r+i+1 by omega] at t
    by_cases small : a.U r ≤ 7500000*a.N
    · rw [if_pos small]
      unfold bonusCase at t
      rw [if_pos small] at t
      exact t
    · rw [if_neg small]
      unfold bonusCase at t
      rw [if_neg small,Nat.one_mul] at t
      exact t
  · intro r q large
    exact high_wait hn (h.space r (by omega)) large

theorem estimates : Estimates a := by
  refine ⟨h.positive,h.initialD,h.initialW,?_,h.zero,h.ceiling,h.floor,
    concatenated h,outside h,h.low,h.high,?_,h.probability,h.normalize,h.value,h.prices⟩
  · intro hw
    obtain ⟨V,d,s,b⟩ := h.neighbor
    have w : 19000000*a.N ≤ max a.W V := by omega
    have t := s.single 19000000 477300 (by decide) w
    change min (4593800000*a.N) (1000*(477300*a.N)+93*max a.W V) ≤ 1000*d at t
    omega
  · intro j hj u w hu _ au aw
    exact grid (Int.le_of_lt h.positive) (h.space j hj) hu au aw

#print axioms estimates
end Ledger.Geometry
