import NOTT.Regular

/- Tensor products of the one-dimensional test. No assumption on the
   signs of derivatives in a mixed direction is made outside a leaf.
   Each frozen direction is sampled only at its base. -/
namespace Insertion.Mesh
set_option autoImplicit false
set_option maxRecDepth 20000
set_option maxHeartbeats 6000000

def RowOK (s : Nat) (f : Nat → Z) :=
  Cubic (fun i => (f i).val) ∧ (s = 0 → ∀ i, f i = f 0)

def subtract {α : Type} (f g : α → Z) : α → Z := fun x => (f x).minus (g x)
def rise {α : Type} (f : Nat → α → Z) := fun i => subtract (f (i+1)) (f i)

theorem RowOK.sub {s : Nat} {f g : Nat → Z} (p : RowOK s f) (q : RowOK s g) :
    RowOK s (subtract f g) := by
  constructor
  · simp only [subtract,Z.diff]
    exact p.1.sub q.1
  · intro t j
    unfold subtract
    rw [p.2 t j,q.2 t j]

def tensor {α : Type} (s : Nat) (test : (α → Z) → Bool) (f : Nat → α → Z) :=
  test (f 0) && (s == 0 || (test (rise f 0) && test (rise (rise f) 0) &&
    test (rise (rise (rise f)) 0)))

theorem tensor_ok {α : Type} {s : Nat} {test : (α → Z) → Bool} {f : Nat → α → Z}
    {P : (α → Z) → Prop}
    (sub : ∀ g h, P g → P h → P (subtract g h))
    (imp : ∀ g, P g → test g = true → ∀ x, 0 ≤ (g x).val)
    (col : ∀ x, RowOK s (fun i => f i x)) (row : ∀ i, P (f i))
    (v : tensor s test f = true) : ∀ i x, 0 ≤ (f i x).val := by
  obtain ⟨a,b⟩ := Bool.and_eq_true_iff.mp v
  have h0 := imp _ (row 0) a
  by_cases u : s = 0
  · intro i x
    have q : f i x = f 0 x := (col x).2 u i
    rw [q]
    exact h0 x
  have strip : ∀ i, P (rise f i) := fun i => sub _ _ (row (i+1)) (row i)
  have strip2 : ∀ i, P (rise (rise f) i) := fun i => sub _ _ (strip (i+1)) (strip i)
  have strip3 : ∀ i, P (rise (rise (rise f)) i) := fun i => sub _ _ (strip2 (i+1)) (strip2 i)
  simp only [Bool.or_eq_true,beq_iff_eq,u,false_or,Bool.and_eq_true] at b
  intro i x
  have h1 := imp _ (strip 0) b.1.1 x
  have h2 := imp _ (strip2 0) b.1.2 x
  have h3 := imp _ (strip3 0) b.2 x
  simp only [rise,subtract,Z.diff] at h1 h2 h3
  exact newton (col x).1 (h0 x) h1 h2 h3 i

def test1 (w : Nat) (g : Nat → Z) :=
  tensor (α:=Unit) w (fun f => (f ()).ge) (fun i _ => g i)

theorem test1_ok {w : Nat} {g : Nat → Z} (a : RowOK w g) (b : test1 w g = true) :
    ∀ i, 0 ≤ (g i).val := by
  have t := tensor_ok (P:=fun _ => True) (fun _ _ _ _ => True.intro)
    (fun _ _ h x => by cases x; exact Z.nonneg h)
    (fun _ => a) (fun _ => True.intro)
    (show tensor w (fun f : Unit → Z => (f ()).ge) (fun i _ => g i) = true from b)
  exact fun i => t i ()

def SquareOK (v w : Nat) (g : Nat × Nat → Z) :=
  (∀ j, RowOK v (fun i => g (i,j))) ∧ (∀ i, RowOK w (fun j => g (i,j)))

def test2 (v w : Nat) (g : Nat × Nat → Z) :=
  tensor v (test1 w) (fun i j => g (i,j))

theorem test2_ok {v w : Nat} {g : Nat × Nat → Z}
    (a : SquareOK v w g) (b : test2 v w g = true) : ∀ x, 0 ≤ (g x).val := by
  have t := tensor_ok (P:=RowOK w) (fun _ _ p q => p.sub q)
    (fun _ => test1_ok) a.1 a.2 b
  exact fun x => t x.1 x.2

theorem SquareOK.sub {v w : Nat} {g h : Nat × Nat → Z}
    (a : SquareOK v w g) (b : SquareOK v w h) : SquareOK v w (subtract g h) :=
  ⟨fun j => (a.1 j).sub (b.1 j),fun i => (a.2 i).sub (b.2 i)⟩

def test3 (u v w : Nat) (f : Nat → Nat → Nat → Z) :=
  tensor u (test2 v w) (fun i t => f i t.1 t.2)

theorem test3_ok {u v w : Nat} {f : Nat → Nat → Nat → Z}
    (x : ∀ j k, RowOK u (fun i => f i j k))
    (y : ∀ i k, RowOK v (fun j => f i j k))
    (z : ∀ i j, RowOK w (f i j))
    (h : test3 u v w f = true) : ∀ i j k, 0 ≤ (f i j k).val := by
  have t := tensor_ok (P:=SquareOK v w) (fun _ _ a b => a.sub b)
    (fun _ => test2_ok) (fun j : Nat × Nat => x j.1 j.2)
    (fun i => ⟨y i,z i⟩) h
  exact fun i j k => t i (j,k)

def test (r : Rates) (p : Primitive) (q : Order) (a b c u v w : Nat) : Bool :=
  test3 u v w (fun i j k => surface r p q (step a u i) (step b v j) (step c w k))

def Claim (r : Rates) (p : Primitive) (q : Order) (a b c u v w : Nat) : Prop :=
  ∀ i j k, 0 ≤ (surface r p q (step a u i) (step b v j) (step c w k)).val

theorem finish {r : Rates} {p : Primitive} {q : Order} {a b c u v w : Nat}
    (h : ready r p (signs q) (frame q a b c) (frame q u v w) = true)
    (t : test r p q a b c u v w = true) : Claim r p q a b c u v w := by
  unfold test at t
  apply test3_ok _ _ _ t
  · intro j k
    constructor
    · have h1 := line (frame_mono h (a':=a) (b':=step b v j) (c':=step c w k)
          (u':=u) (v':=0) (w':=0) (by omega) (by unfold step; omega)
          (by unfold step; omega) (by omega) (by omega) (by omega))
      simpa only [step,Nat.zero_mul,Nat.add_zero] using h1
    · intro e i
      simp [step,e]
  · intro i k
    constructor
    · have h2 := line (frame_mono h (a':=step a u i) (b':=b) (c':=step c w k)
          (u':=0) (v':=v) (w':=0) (by unfold step; omega) (by omega)
          (by unfold step; omega) (by omega) (by omega) (by omega))
      simpa only [step,Nat.zero_mul,Nat.add_zero] using h2
    · intro e j
      simp [step,e]
  · intro i j
    constructor
    · have h3 := line (frame_mono h (a':=step a u i) (b':=step b v j) (c':=c)
          (u':=0) (v':=0) (w':=w) (by unfold step; omega) (by unfold step; omega)
          (by omega) (by omega) (by omega) (by omega))
      simpa only [step,Nat.zero_mul,Nat.add_zero] using h3
    · intro e k
      simp [step,e]

#print axioms Insertion.Mesh.finish
end Insertion.Mesh
