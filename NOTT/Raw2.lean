import NOTT.Bridge2

/- Derivation of the rectangle estimates from inequalities at the true
   values. Price quantities are scaled by 10^6 N. Gamma and F are scaled
   by 10^5 N and L by N/10. No division of unknown values is needed.
   The four capped penalties are bounded below at lower waits. -/
namespace Rect2.Bridge
open AppendixE
set_option autoImplicit false
set_option maxRecDepth 12000
set_option maxHeartbeats 3000000

/-- A scaled lower bound for one of the four penalty terms. Its analytic
    content is monotonicity of the capped waits from Appendix D. -/
def Penalty (N x A : Int) (f : Nat → Nat) :=
  ∀ i : Nat, H ≤ i → times i N ≤ x → times (f i) N ≤ A

/-- C is the true value of U-d in millionths times N. Put D equal to
    the actual gap. The minimum in the last price becomes a disjunction.
    The coefficient 577 equals 195*(13/5 + 14/39). -/
structure Prices (N D u w C : Int) : Prop where
  base : 975*C ≤ 3337*(D-498800*N)
  cap1 : D ≤ 1288550*N →
    ∃ A, Penalty N u A c1 ∧ C ≤ 4*D-A-700000*N
  cap2 : D ≤ 1288550*N →
    ∃ A E, Penalty N u A c2 ∧ Penalty N w E extra ∧ C ≤ 5*D-A-E-1430000*N
  cap3 : D ≤ 1473800*N →
    ∃ A, Penalty N u A c3 ∧
      (5*(C+A+1170000*N) ≤ 13*D ∨
       195*(C+A+1310000*N) ≤ 577*D-70*498800*N)

theorem rounded (x m : Nat) (hm : 0 < m) : x ≤ m*((x+(m-1))/m) := by
  have a := Nat.div_add_mod (x+(m-1)) m
  have b := Nat.mod_lt (x+(m-1)) hm
  omega

def knee (d : Nat) := min 1170000 (1310000 - (14*(d-498800)+38)/39)

theorem falling (d : Nat) (h : d ≤ 1473800) :
    39*(knee d:Int) ≤ 39*1310000-14*((d:Int)-498800) := by
  have a := Nat.min_le_right 1170000 (1310000 - (14*(d-498800)+38)/39)
  change knee d ≤ 1310000 - (14*(d-498800)+38)/39 at a
  have b : (14*(d-498800)+38)/39 ≤ 1310000 := by
    apply Nat.le_of_lt_succ
    rw [Nat.div_lt_iff_lt_mul (by decide)]
    omega
  have e := Nat.sub_add_cancel b
  have c : 14*(d-498800) ≤ 39*((14*(d-498800)+38)/39) :=
    rounded _ 39 (by decide)
  omega

/-- The rounding operations in the four price tests all increase the
    bound, including when the shorter-wait intercept changes formula. -/
theorem outward {N D U W C : Int} {u w d : Nat} {c : Int}
    (hn : 0 ≤ N) (prices : Prices N D U W C)
    (hu : H ≤ u) (hw : H ≤ w)
    (au : times u N ≤ U) (zw : times w N ≤ W)
    (gap_hi : D ≤ times d N) (fee : Price u w d c) :
    C ≤ c*N := by
  cases fee with
  | basic =>
    have ff : 3337*(d-498800) ≤ 975*((3337*(d-498800)+974)/975) :=
      rounded _ 975 (by decide)
    have f : 3337*((d:Int)-498800) ≤ 975*↑((3337*(d-498800)+974)/975 : Nat) := by omega
    have g := Int.mul_le_mul_of_nonneg_right f hn
    have h := prices.base
    simp only [Int.mul_assoc, Int.sub_mul, times] at g gap_hi ⊢
    omega
  | first h =>
    obtain ⟨A,pa,z⟩ := prices.cap1 (Int.le_trans gap_hi (monotone hn h))
    have p := pa u hu au
    change C ≤ ((↑(4*d : Nat) : Int) - ↑(c1 u + 700000))*N
    simp only [times,Int.natCast_mul,Int.natCast_add,Int.sub_mul,Int.add_mul,Int.mul_assoc] at p gap_hi ⊢
    omega
  | second h =>
    obtain ⟨A,E,pa,pe,z⟩ := prices.cap2 (Int.le_trans gap_hi (monotone hn h))
    have p := pa u hu au
    have q := pe w hw zw
    change C ≤ ((↑(5*d : Nat) : Int) - ↑(c2 u+(extra w+1430000)))*N
    simp only [times,Int.natCast_mul,Int.natCast_add,Int.sub_mul,Int.add_mul,Int.mul_assoc] at p q gap_hi ⊢
    omega
  | third h =>
    obtain ⟨A,pa,z⟩ := prices.cap3 (Int.le_trans gap_hi (monotone hn h))
    have p := pa u hu au
    let k := knee d
    let z0 := (13*d+4)/5
    have b1 : 13*(d:Int) ≤ 5*(z0:Int) := by unfold z0; omega
    have b2 : (k:Int) ≤ 1170000 := Int.ofNat_le.mpr (Nat.min_le_left _ _)
    have b3 := falling d h
    change 39*(k:Int) ≤ 39*1310000-14*((d:Int)-498800) at b3
    have q1 := Int.mul_le_mul_of_nonneg_right b1 hn
    have q2 := Int.mul_le_mul_of_nonneg_right b2 hn
    have q3 := Int.mul_le_mul_of_nonneg_right b3 hn
    change C ≤ ((z0:Int) - ↑(c3 u+k))*N
    simp only [times,Int.natCast_add,Int.sub_mul,Int.add_mul,Int.mul_assoc] at p q1 q2 q3 gap_hi ⊢
    omega

/-- Rescale an affine inequality at a larger slope. -/
theorem raise_slope {N L F b A c : Int}
    (n : 0 < N) (l : 0 ≤ L) (h : F*N ≤ b*N*N + A*L)
    (hi : A ≤ c*N) : F ≤ b*N + c*L := by
  apply Int.le_of_mul_le_mul_right _ n
  have g := Int.add_le_add_left (Int.mul_le_mul_of_nonneg_right hi l) (b*N*N)
  have t := Int.le_trans h g
  rw [Int.add_mul,Int.mul_right_comm c L N]
  exact t

/-- The four exact estimates for the new contribution before picking
    a wait interval or a span interval. C represents U-d in Appendix D. -/
structure Contribution (N : Int) (a z : Actual) (L C : Int) : Prop where
  positive : 0 ≤ L
  prices : Prices N (z.y-a.y) a.u z.u C
  wait : (z.s-a.s)*N ≤ (z.u-z.y-550000*N)*L
  unit : (z.s-a.s)*N ≤ 100000*N*N - (z.y+550000*N)*L
  offset : (z.s-a.s)*N ≤ 62100*N*N - (a.y+775000*N)*L
  loss : (z.s-a.s)*N ≤ 33370*N*N + (C-a.y-550000*N)*L

theorem shrink {N L C : Int} {a z : Actual} {u y w v l h : Nat}
    (hn : 0 < N) (val : Contribution N a z L C)
    (hu : H ≤ u) (hw : H ≤ w)
    (au : times u N ≤ a.u) (ay : times y N ≤ a.y)
    (zw : times w N ≤ z.u) (zv : z.u ≤ times v N)
    (zl : times l N ≤ z.y) (zh : z.y ≤ times h N)
    (hl : l+tau < v) (gd : 664650 ≤ h-y) :
    Three (box (v-(l+tau)) (l+tau) (y+tau) 0) N L (z.s-a.s) ∧
    ∀ c, Price u w (h-y) c → z.s-a.s ≤ 33370*N + (c-↑(y+tau))*L := by
  have p := val.positive
  have eq : ((tau : Nat) : Int) = 550000 := rfl
  have va := val.wait
  have vb := val.unit
  have vc := val.offset
  unfold times at ay zv zl zh
  constructor
  · constructor
    · have s : z.u-z.y-550000*N ≤ (↑(v-(l+tau)):Int)*N := by
        rw [Int.ofNat_sub (Nat.le_of_lt hl),Int.natCast_add,eq,Int.sub_mul,Int.add_mul]
        omega
      have t := raise_slope (F:=z.s-a.s) (b:=0) hn p (by simpa using va) s
      simpa [box] using t
    · have s : -(z.y+550000*N) ≤ (- (↑(l+tau):Int))*N := by
        rw [Int.natCast_add,eq,Int.neg_mul,Int.add_mul]
        omega
      have t := raise_slope (F:=z.s-a.s) (b:=100000) hn p (by rw [Int.neg_mul,Int.add_neg_eq_sub];exact vb) s
      simpa [box,Int.neg_mul,Int.add_neg_eq_sub] using t
    · have s : -(a.y+775000*N) ≤ (- ((↑(y+tau):Int)+225000))*N := by
        rw [Int.natCast_add,eq,Int.neg_mul,Int.add_mul,Int.add_mul]
        omega
      have t := raise_slope (F:=z.s-a.s) (b:=62100) hn p (by rw [Int.neg_mul,Int.add_neg_eq_sub];exact vc) s
      simpa [box,Int.neg_mul,Int.add_neg_eq_sub] using t
  · intro c fee
    apply raise_slope hn p val.loss
    have upperD : z.y-a.y ≤ times (h-y) N := by
      unfold times
      rw [Int.ofNat_sub (show y ≤ h by omega),Int.sub_mul]
      omega
    have cost := outward (Int.le_of_lt hn) val.prices hu hw au zw upperD fee
    rw [Int.natCast_add,eq,Int.sub_mul,Int.add_mul]
    omega

/-- At index zero and at subsequent positive indices only the true
    quantities enter the cost estimates. The lower gap bounds are
    requested at arbitrary smaller waits, using monotonicity. -/
structure Initial (N : Int) (x : Actual) : Prop where
  low : times H N ≤ x.u
  high : x.u ≤ times Linked2.stage.top N
  zero : x.y = 0
  cost : ∃ L : Int, 0 ≤ L ∧ x.s ≤ 55000*N-550000*L ∧
    x.s*N ≤ (-45000)*N*N+(x.u-550000*N)*L

structure Next (N : Int) (j : Nat) (a z : Actual) : Prop where
  top : z.u ≤ times phase.top N
  bottom : times H N ≤ z.u
  live : z.y + times tau N < z.u
  indexed : z.y ≤ times (j*H) N
  lower : times (max (weak j) (j*H-phase.twiceD)) N ≤ z.y
  before : times (if phase.late then hard[j-1]?.getD 0 else weak (j-1)) N ≤ a.y
  previous : ∀ u w : Nat, H ≤ u → H ≤ w → times u N ≤ a.u → times w N ≤ z.u →
     a.y + times (gap u w) N ≤ z.y
  following : ∀ w : Nat, H ≤ w → times w N ≤ z.u →
     z.y + times (gap w H) N ≤ times ((j+1)*H) N
  cost : ∃ L C : Int, Contribution N a z L C

inductive Trajectory (N : Int) : Nat → Actual → Prop where
  | first {x : Actual} : Initial N x → Trajectory N 0 x
  | advance {r k : Nat} {x a z : Actual} :
      Trajectory N r x → ((r=k ∧ a=x) ∨ Jump N r k x a) →
      Next N (k+1) a z → Trajectory N (k+1) z

theorem history {N j x} (hn : 0 < N) (t : Trajectory N j x) : History N j x := by
  induction t with
  | @first a b =>
    apply History.first
    refine ⟨b.low,b.high,b.zero,?_⟩
    intro v hv
    obtain ⟨L,p,q,s⟩ := b.cost
    refine ⟨L,q,?_⟩
    apply raise_slope hn p s
    unfold times at hv
    rw [Int.sub_mul]
    omega
  | @advance r k x a z _ edge h ih =>
    apply History.advance ih edge
    refine ⟨h.top,h.bottom,h.live,h.indexed,h.lower,h.before,h.previous,?_,?_⟩
    · intro w hw lo
      have e := h.following w hw lo
      have sub : (Int.ofNat ((k+1+1)*H) - ↑(gap w H)) ≤ ↑((k+1+1)*H-gap w H) := by
        change (((↑((k+1+1)*H) : Int) - ↑(gap w H))) ≤ _
        omega
      have q := Int.mul_le_mul_of_nonneg_right sub (Int.le_of_lt hn)
      rw [Int.sub_mul] at q
      apply Int.le_trans _ q
      unfold times at e
      change z.y ≤ (↑((k+1+1)*H) : Int)*N - ↑(gap w H)*N
      omega
    · intro u y w v l hi hu hw au ay zw zv zl zh lt gd
      obtain ⟨L,C,c⟩ := h.cost
      exact ⟨L,shrink hn c hu hw au ay zw zv zl zh lt gd⟩

/-- The certified numerical implication for this stage. For example,
    a bound 135600*N means a displacement at most 1.356. -/
theorem displacement {N D : Int} {j : Nat} {x : Actual} (hn : 0 < N)
    (path : Trajectory N j x) (weighted : D ≤ x.s) : D ≤ 148700*N :=
  Int.le_trans weighted (upper hn (history hn path))

#check displacement
#print axioms displacement

end Rect2.Bridge
