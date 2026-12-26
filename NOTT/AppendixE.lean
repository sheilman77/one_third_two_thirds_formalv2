import Lean

/- Integer lemmas for a coverage certificate in Appendix E. Lean 4.19.0.
   No bound on a machine word is used. Mathematical quantities can be
   put over a common denominator N, since the underlying poset is finite.
   Scores have scale 10^5 and spans have scale 10^6.
   The four inequalities below use L = N * lambda / 10. -/

namespace AppendixE
set_option autoImplicit false
set_option maxHeartbeats 1800000

/-- The slopes of the two lines are a and -d. Either slope may vanish. -/
def PairOK (b a c d budget : Int) : Prop :=
  0 ≤ a ∧ 0 ≤ d ∧ 0 < a+d ∧ b*d+c*a ≤ budget*(a+d)

instance (b a c d u : Int) : Decidable (PairOK b a c d u) := by
  unfold PairOK
  infer_instance

theorem cancel {a b c d budget N L F : Int} (hn : 0 ≤ N)
    (h : PairOK b a c d budget)
    (up : F ≤ b*N + a*L) (down : F ≤ c*N - d*L) : F ≤ budget*N := by
  obtain ⟨ha,hd,hs,hc⟩ := h
  have x := Int.mul_le_mul_of_nonneg_right up hd
  have y := Int.mul_le_mul_of_nonneg_right down ha
  have z := Int.mul_le_mul_of_nonneg_right hc hn
  apply Int.le_of_mul_le_mul_right (a := a+d) _ hs
  simp only [Int.mul_add, Int.add_mul, Int.sub_mul, Int.mul_sub, Int.mul_assoc,
    Int.mul_comm, Int.mul_left_comm] at x y z ⊢
  omega

structure Box where
  P : Int
  X : Int
  R : Int
  C : Int
deriving Repr

/-- A certificate for a whole tail. These three bounds do not use C. -/
def Tail (b : Box) (u : Int) : Prop :=
  PairOK 0 b.P 100000 b.X u ∨ PairOK 0 b.P 62100 (b.R+225000) u

/-- Five possible pairs. The sign of the fourth slope selects the orientation. -/
def Accept (b : Box) (u : Int) : Prop :=
  Tail b u ∨ PairOK 0 b.P 33370 (b.R-b.C) u ∨
  PairOK 33370 (b.C-b.R) 100000 b.X u ∨
  PairOK 33370 (b.C-b.R) 62100 (b.R+225000) u

instance (b : Box) (u : Int) : Decidable (Accept b u) := by
  unfold Accept Tail
  infer_instance

structure Three (b : Box) (N L F : Int) : Prop where
  wait : F ≤ b.P*L
  unit : F ≤ 100000*N - b.X*L
  gap : F ≤ 62100*N - (b.R+225000)*L

structure Four (b : Box) (N L F : Int) : Prop extends Three b N L F where
  shortened : F ≤ 33370*N + (b.C-b.R)*L

theorem tail_bound {b : Box} {u N L F : Int} (hn : 0 ≤ N)
    (h : Tail b u) (e : Three b N L F) : F ≤ u*N := by
  rcases h with h | h
  · exact cancel hn h (by simpa using e.wait) e.unit
  · exact cancel hn h (by simpa using e.wait) e.gap

theorem charge_bound {b : Box} {u N L F : Int} (hn : 0 ≤ N)
    (h : Accept b u) (e : Four b N L F) : F ≤ u*N := by
  rcases h with h | h | h | h
  · exact tail_bound hn h e.toThree
  · apply cancel hn h (L := L)
    · simpa using e.wait
    · have t := e.shortened
      simp only [Int.sub_mul] at t ⊢
      omega
  · exact cancel hn h e.shortened e.unit
  · exact cancel hn h e.shortened e.gap

/-- A single accepted tail pair excludes all larger z with the same
    preceding height and wait upper endpoint. No monotonicity of C is needed. -/
theorem suffix_bound {b e : Box} {u N L F : Int} (hn : 0 ≤ N) (hl : 0 ≤ L)
    (h : Tail b u) (p : e.P ≤ b.P) (x : b.X ≤ e.X) (r : b.R ≤ e.R)
    (e' : Three e N L F) : F ≤ u*N := by
  apply tail_bound hn h (L := L)
  constructor
  · exact Int.le_trans e'.wait (Int.mul_le_mul_of_nonneg_right p hl)
  · have t := Int.mul_le_mul_of_nonneg_right x hl
    have t' := e'.unit
    omega
  · have t := Int.mul_le_mul_of_nonneg_right
      (show b.R+225000 ≤ e.R+225000 by omega) hl
    have t' := e'.gap
    omega

/-- If the initial overlap is at most 1 and at most lambda times the
    upper wait, this is the sole test required at index zero. -/
theorem start_bound {N L F v s : Int} (hn : 0 ≤ N) (hv : 1000000 ≤ v)
    (good : 55000*(v-1000000) ≤ s*v)
    (unit : F ≤ 55000*N - 550000*L)
    (wait : F ≤ (-45000)*N + (v-550000)*L) : F ≤ s*N := by
  apply cancel hn (b := -45000) (a := v-550000) (c := 55000)
      (d := 550000) (L := L) _ wait unit
  unfold PairOK
  rw [show v-550000+550000=v by omega]
  omega

#print axioms cancel
#print axioms charge_bound
#print axioms suffix_bound
#print axioms start_bound
/-- A table row and the exact history being represented. The three fields
    of a history are multiplied by the common denominator N. -/
structure State where
  wait : Int
  height : Int
  score : Int
deriving Repr, DecidableEq

def Covers (N : Int) (s x : State) : Prop :=
  s.wait*N ≤ x.wait ∧ s.height*N ≤ x.height ∧ x.score ≤ s.score*N

def Dominates (s t : State) : Prop :=
  s.wait ≤ t.wait ∧ s.height ≤ t.height ∧ t.score ≤ s.score

theorem replace {N : Int} {s t x : State} (hn : 0 ≤ N)
    (st : Dominates s t) (tx : Covers N t x) : Covers N s x := by
  obtain ⟨a,b,c⟩ := st
  obtain ⟨d,e,f⟩ := tx
  exact ⟨Int.le_trans (Int.mul_le_mul_of_nonneg_right a hn) d,
         Int.le_trans (Int.mul_le_mul_of_nonneg_right b hn) e,
         Int.le_trans f (Int.mul_le_mul_of_nonneg_right c hn)⟩

/-- A local obligation emitted by one grid interval or skipped block.
    The charge alternatives distinguish a single bin from an entire suffix.
    The terminal test is independent of how a state was found. -/
inductive Cost where
  | initial (v : Int)
  | jump (s : Int)
  | charge (s : Int) (b : Box)
  | tail (s : Int) (b : Box)

structure Need where
  wait : Int
  height : Int
  cost : Cost

def Affordable (s : Int) : Cost → Prop
  | .initial v => 1000000 ≤ v ∧ 55000*(v-1000000) ≤ s*v
  | .jump u => u ≤ s
  | .charge u b => Accept b (s-u)
  | .tail u b => Tail b (s-u)

instance (s : Int) (c : Cost) : Decidable (Affordable s c) := by
  cases c <;> simp only [Affordable, Tail, Accept] <;> infer_instance

def answers (s : State) (r : Need) : Bool :=
  decide (s.wait ≤ r.wait ∧ s.height ≤ r.height ∧ Affordable s.score r.cost)

/-- The potential represented by a request, before applying the certificate.
    The incoming score bound is u. The value F is the new contribution. -/
def Fits (N score : Int) : Cost → Prop
  | .initial v => ∃ L, score ≤ 55000*N-550000*L ∧ score ≤ -45000*N+(v-550000)*L
  | .jump u => score ≤ u*N
  | .charge u b => ∃ L F, Four b N L F ∧ score ≤ u*N+F
  | .tail u b => ∃ L F e, 0 ≤ L ∧ e.P ≤ b.P ∧ b.X ≤ e.X ∧ b.R ≤ e.R ∧
                    Three e N L F ∧ score ≤ u*N+F

theorem paid {N s z : Int} {c : Cost} (hn : 0 ≤ N) (ok : Affordable s c)
    (fit : Fits N z c) : z ≤ s*N := by
  cases c with
  | initial v =>
    obtain ⟨L,a,b⟩ := fit
    exact start_bound hn ok.1 ok.2 a b
  | jump u => exact Int.le_trans fit (Int.mul_le_mul_of_nonneg_right ok hn)
  | charge u b =>
    obtain ⟨L,F,e,h⟩ := fit
    have t := charge_bound hn (show Accept b (s-u) from ok) e
    rw [Int.sub_mul] at t
    omega
  | tail u b =>
    obtain ⟨L,F,e,hl,p,x,r,he,h⟩ := fit
    have t := suffix_bound hn hl (show Tail b (s-u) from ok) p x r he
    rw [Int.sub_mul] at t
    omega

def Meets (N : Int) (r : Need) (x : State) : Prop :=
  r.wait*N ≤ x.wait ∧ r.height*N ≤ x.height ∧ Fits N x.score r.cost

def closed (table : List State) (req : List Need) (bound : Int) : Bool :=
  table.all (fun s => decide (s.score ≤ bound)) &&
  req.all (fun r => table.any (fun s => answers s r))

theorem lookup {N bound : Int} {table : List State} {req : List Need}
    (hn : 0 ≤ N) (ok : closed table req bound = true)
    {r : Need} {x : State} (hr : r ∈ req) (hx : Meets N r x) :
    ∃ s ∈ table, Covers N s x ∧ s.score ≤ bound := by
  simp only [closed, Bool.and_eq_true, List.all_eq_true, List.any_eq_true,
    answers, decide_eq_true_eq] at ok
  obtain ⟨scores,all⟩ := ok
  obtain ⟨s,hs,w,t,a⟩ := all r hr
  obtain ⟨p,q,f⟩ := hx
  exact ⟨s,hs,⟨Int.le_trans (Int.mul_le_mul_of_nonneg_right w hn) p,
       Int.le_trans (Int.mul_le_mul_of_nonneg_right t hn) q, paid hn a f⟩,
       scores s hs⟩

/-- Requests can target the kept list or the union of kept and skipped
    rows. The index type records both the level and the kind of list.
    A step must give an applicable request for EVERY covering source row.
    In particular it cannot assume the previous row was generated by this
    history. This is the induction needed when dominated rows are omitted. -/
inductive History {I : Type} (N : Int) (tab : I → List State)
    (req : I → List Need) : I → State → Prop where
  | first {i : I} {x : State} {r : Need}
      (listed : r ∈ req i) (fits : Meets N r x) : History N tab req i x
  | step {i j : I} {x y : State} (old : History N tab req i x)
      (next : ∀ s ∈ tab i, Covers N s x → ∃ r ∈ req j, Meets N r y) :
      History N tab req j y

theorem covered {I : Type} {N bound : Int} {tab : I → List State} {req : I → List Need}
    (hn : 0 ≤ N) (ok : ∀ i, closed (tab i) (req i) bound = true)
    {i : I} {x : State} (walk : History N tab req i x) :
    (∃ s ∈ tab i, Covers N s x) ∧ x.score ≤ bound*N := by
  suffices ∃ s ∈ tab i, Covers N s x ∧ s.score ≤ bound by
    obtain ⟨s,hs,hc,hb⟩ := this
    exact ⟨⟨s,hs,hc⟩,Int.le_trans hc.2.2 (Int.mul_le_mul_of_nonneg_right hb hn)⟩
  induction walk with
  | first listed fits => exact lookup hn (ok _) listed fits
  | step old next ih =>
    obtain ⟨s,hs,hc,_⟩ := ih
    obtain ⟨r,hr,fit⟩ := next s hs hc
    exact lookup hn (ok _) hr fit

/-- Extra span from a second outside point. Here short means the observed
    subblock is shorter than the true wait. Then the previous point is also
    outside, and its mass gives the two possible linear improvements.
    All symbols may already have been scaled by a common denominator. -/
theorem two_outside {t u w g b z a : Int} (hw : u ≤ w)
    (short : t < w → (g+b+2*z ≤ t ∨ max g a+b+z ≤ t)) :
    min u (b + min (g+2*z) (max g a+z)) ≤ t := by
  by_cases h : t < w
  · rcases short h with h1 | h1 <;> omega
  · omega

#print axioms replace
#print axioms paid
#print axioms lookup
#print axioms covered
#print axioms two_outside

end AppendixE

