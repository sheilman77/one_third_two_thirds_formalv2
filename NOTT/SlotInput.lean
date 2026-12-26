import NOTT.IntegerPoly
import NOTT.Insertion

/- File format of the two-slot tests. Every entry is integral. The
   sample list has indices -k-1 through k+1, including BOTH observations
   needed to specify the affine extension on each side. -/
namespace Insertion
set_option autoImplicit false
set_option maxHeartbeats 4000000
set_option maxRecDepth 12000

structure Input where
  k : Nat
  fees : Fees
  raw : List Int
  deriving DecidableEq, Repr

def Input.read (r : Input) (i : Nat) : Int := r.raw[i]?.getD 0

def Input.value (r : Input) (z : Int) : Int :=
  if z < -↑r.k then r.read 1 + (-↑r.k-z)*(r.read 0-r.read 1)
  else if ↑r.k < z then
    r.read (2*r.k+1)+(z-↑r.k)*(r.read (2*r.k+2)-r.read (2*r.k+1))
  else r.read (z+↑r.k+1).toNat

def Input.test (r : Input) (f : Int → Int) : Bool :=
  decide (r.raw.length = 2*r.k+3) && (List.range (2*r.k+3)).all
    (fun i => decide (f (↑i-↑r.k-1) = r.read i))

/-- Outside the sampling window the formula has an affine extension. -/
def Affine (k : Nat) (f : Int → Int) : Prop :=
  (∃ a b : Int, ∀ z : Int, z ≤ -↑k → f z = a*z+b) ∧
  (∃ a b : Int, ∀ z : Int, ↑k ≤ z → f z = a*z+b)

theorem faithful {r : Input} {f : Int → Int} (a : Affine r.k f) (h : r.test f = true) :
    r.value = f := by
  have g : ∀ i : Nat, i < 2*r.k+3 → r.read i = f (↑i-↑r.k-1) := by
    intro i hi
    exact (of_decide_eq_true (List.all_eq_true.mp
      (Bool.and_eq_true_iff.mp h).2 i (List.mem_range.mpr hi))).symm
  funext z
  unfold Input.value
  split
  · rename_i q
    obtain ⟨l,d,e⟩ := a.1
    rw [g 1 (by omega),g 0 (by omega),e _ (by omega),e _ (by omega),e z (by omega)]
    simp only [Int.ofNat_zero,Int.ofNat_one]
    ipoly
  split
  · rename_i q
    obtain ⟨l,d,e⟩ := a.2
    rw [g (2*r.k+1) (by omega),g (2*r.k+2) (by omega),
        e _ (by omega),e _ (by omega),e z (by omega),
        show (↑(2*r.k+1):Int)-↑r.k-1 = ↑r.k by omega,
        show (↑(2*r.k+2):Int)-↑r.k-1 = ↑r.k+1 by omega]
    ipoly
  · rw [g _ (by omega),show (↑(z+↑r.k+1).toNat:Int)-↑r.k-1=z by omega]

def Valid (r : Input) := ∀ (m n : Nat) (s : Int), 0 ≤ total r.fees r.value m n s
def OrderedValid (r : Input) := ∀ (m n : Nat) (s : Int),
    0 ≤ s → ↑m ≤ s+↑n → 0 ≤ total r.fees r.value m n s

end Insertion
