import NOTT.AppendixE
import NOTT.Link3
/- A conditional bound for every history satisfying the analytic estimates
   of Appendix E. N clears denominators. Waits and spans have scale 10^6,
   scores 10^5, and the multiplier L is N*lambda/10. The hypotheses about
   true histories have no references to the proposed certificates. -/
namespace Rect3.Bridge
open AppendixE
set_option autoImplicit false
set_option maxRecDepth 12000
set_option maxHeartbeats 3000000

def times (n : Nat) (N : Int) := (n:Int)*N

theorem monotone {a b : Nat} {N : Int} (hn : 0 ≤ N) (h : a ≤ b) :
    times a N ≤ times b N := Int.mul_le_mul_of_nonneg_right (by omega) hn

theorem times_add (a b : Nat) (N : Int) : times (a+b) N = times a N + times b N := by
  simp [times, Int.add_mul]

structure Actual where
  u : Int
  y : Int
  s : Int

def encloses (N : Int) (r : Row) (a : Actual) : Prop :=
  times r.u N ≤ a.u ∧ times r.y N ≤ a.y ∧ a.s ≤ times r.s N

def box (P X R : Nat) (C : Int) : Box := ⟨↑P,↑X,↑R,C⟩

theorem tail_sound {P X R U : Nat} (hp : 0 < P) (ok : tail P X R U = true) :
    Tail (box P X R 0) (↑U) := by
  simp only [tail, decide_eq_true_eq] at ok
  rcases ok with h|h
  · left
    have hh := Int.ofNat_le.mpr h
    simp only [Int.natCast_mul, Int.natCast_add] at hh
    simp [PairOK,box]
    omega
  · right
    have hh := Int.ofNat_le.mpr h
    simp only [Int.natCast_mul, Int.natCast_add] at hh
    simp [PairOK,box]
    rw [← Int.add_assoc]
    rw [show ((225000 : Nat) : Int) = 225000 from rfl] at hh
    omega

theorem price_sound {P X R U pos neg : Nat} (hp : 0 < P) (hx : 0 < X)
    (ok : cancel P X R U pos neg = true) :
    Accept (box P X R ((pos:Int) - neg + R)) (↑U) := by
  unfold cancel at ok
  by_cases sign : pos ≤ neg
  · rw [if_pos sign,decide_eq_true_eq] at ok
    have hh := Int.ofNat_le.mpr ok
    simp only [Int.natCast_mul, Int.natCast_add, Int.ofNat_sub sign] at hh
    right; left
    show PairOK 0 (↑P) 33370 ((R:Int)-((pos:Int)-neg+R)) (↑U)
    rw [show (R:Int)-((pos:Int)-neg+R) = (neg:Int)-pos by omega]
    simp [PairOK]
    omega
  · rw [if_neg sign] at ok
    simp only [decide_eq_true_eq] at ok
    right; right
    have t : (pos:Int)-neg+R-R = (pos:Int) - neg := by omega
    simp only [box,t]
    rcases ok with h|h
    · left
      have hh := Int.ofNat_le.mpr h
      simp only [Int.natCast_mul, Int.natCast_add, Int.ofNat_sub (show neg ≤ pos by omega)] at hh
      unfold PairOK
      rw [Int.add_comm ((pos:Int)-neg) (↑X)]
      omega
    · right
      have hh := Int.ofNat_le.mpr h
      simp only [Int.natCast_mul, Int.natCast_add, Int.ofNat_sub (show neg ≤ pos by omega)] at hh
      unfold PairOK
      rw [Int.add_comm ((pos:Int)-neg) ((R:Int)+225000)]
      rw [show ((225000 : Nat) : Int) = 225000 from rfl] at hh
      omega

/-- The four analytic price options. These are upper bounds on U-d
    in the notation of Appendix D. Each is rounded outwards. -/
inductive Price (u w d : Nat) : Int → Prop where
  | basic : Price u w d (↑((3337*(d-498800)+974)/975 : Nat))
  | first (h : d ≤ 1288550) : Price u w d (Int.ofNat (4*d) - Int.ofNat (c1 u+700000))
  | second (h : d ≤ 1288550) :
    Price u w d (Int.ofNat (5*d) - Int.ofNat (c2 u+(extra w+1430000)))
  | third (h : d ≤ 1473800) :
    Price u w d ((↑((13*d+4)/5 : Nat)) -
       (↑(c3 u + min 1170000 (1310000 - (14*(d-498800)+38)/39) : Nat)) : Int)

theorem paid {N L F : Int} {P X R U kind u w d : Nat}
    (hn : 0 ≤ N) (hp : 0 < P) (hx : 0 < X)
    (ok : charge kind u w d P X R U = true)
    (three : Three (box P X R 0) N L F)
    (four : ∀ C, Price u w d C → F ≤ 33370*N+(C-↑R)*L) :
    F ≤ times U N := by
  have usePrice : ∀ (a b : Nat), cancel P X R U a (R+b) = true →
      Price u w d ((a:Int)-b) → F ≤ times U N := by
    intro a b h e
    have v := price_sound hp hx h
    rw [show (a:Int)-↑(R+b)+↑R = (a:Int)-↑b by omega] at v
    exact charge_bound (L:=L) hn v ⟨⟨three.wait,three.unit,three.gap⟩,four _ e⟩
  unfold charge at ok
  split at ok
  · exact tail_bound hn (tail_sound hp ok) three
  split at ok
  · apply usePrice ((3337*(d-498800)+974)/975) 0 (by simpa using ok)
    rw [show ((0:Nat):Int) = 0 by rfl, Int.sub_zero]
    exact Price.basic
  split at ok
  · simp only [Bool.and_eq_true, decide_eq_true_eq, Nat.add_assoc] at ok
    exact usePrice _ _ ok.2 (.first ok.1)
  split at ok
  · simp only [Bool.and_eq_true, decide_eq_true_eq, Nat.add_assoc] at ok
    exact usePrice _ _ ok.2 (.second ok.1)
  split at ok
  · simp only [Bool.and_eq_true, decide_eq_true_eq, Nat.add_assoc] at ok
    exact usePrice _ _ ok.2 (.third ok.1)
  contradiction

/-- The only use of the analytic estimates for a positive contribution.
    The inputs are true coordinates. The conclusions must hold for all
    integral lower and upper bounds on those coordinates. -/
structure Positive (p : Stage) (N : Int) (j : Nat) (a z : Actual) : Prop where
  top : z.u ≤ times p.top N
  bottom : times H N ≤ z.u
  live : z.y + times tau N < z.u
  indexed : z.y ≤ times (j*H) N
  lower : times (max (weak j) (j*H-p.twiceD)) N ≤ z.y
  before : times (if p.late then hard[j-1]?.getD 0 else weak (j-1)) N ≤ a.y
  previous : ∀ u w : Nat, H ≤ u → H ≤ w → times u N ≤ a.u → times w N ≤ z.u →
     a.y + times (gap u w) N ≤ z.y
  following : ∀ w : Nat, H ≤ w → times w N ≤ z.u →
     z.y ≤ times ((j+1)*H-gap w H) N
  lines : ∀ u y w v l h : Nat, H ≤ u → H ≤ w →
    times u N ≤ a.u → times y N ≤ a.y →
    times w N ≤ z.u → z.u ≤ times v N →
    times l N ≤ z.y → z.y ≤ times h N → l+tau < v → 664650 ≤ h-y →
    ∃ L : Int, Three (box (v-(l+tau)) (l+tau) (y+tau) 0) N L (z.s-a.s) ∧
      ∀ C, Price u w (h-y) C → z.s-a.s ≤ 33370*N + (C-↑(y+tau))*L

def Returned (N : Int) (t : Table) (z : Actual) : Prop :=
  ∃ i < t.kept, encloses N (read t i) z

theorem interval {p : Stage} {N : Int} {j : Nat} {a z : Actual} {t : Table}
    {u y s w v T fuel l code : Nat}
    (hn : 0 ≤ N) (pos : Positive p N j a z)
    (hu : H ≤ u) (hw : H ≤ w)
    (au : times u N ≤ a.u) (ay : times y N ≤ a.y) (ascore : a.s ≤ times s N)
    (zw : times w N ≤ z.u) (zv : z.u ≤ times v N)
    (zl : times l N ≤ z.y) (zt : z.y ≤ times T N)
    (ok : stream t u y s w v T fuel l code = true) :
    Returned N t z := by
  induction fuel generalizing l code with
  | zero => contradiction
  | succ n ih =>
    simp only [stream, Bool.and_eq_true, decide_eq_true_eq] at ok
    obtain ⟨⟨⟨ki,wu,yz,sp,lq,qt,xv,hq⟩,cert⟩,more⟩ := ok
    let f := code % 100000000000000
    let k := f / 10 % 10000
    let q := f / 100000
    let r := read t k
    by_cases good : z.y ≤ times q N
    · obtain ⟨L,three,four⟩ := pos.lines u y w v l q hu hw au ay zw zv zl good xv hq
      have take := paid hn (Nat.sub_pos_of_lt xv) (show 0 < l+tau by unfold tau; omega)
        cert three four
      refine ⟨k,ki,Int.le_trans (monotone hn wu) zw,Int.le_trans (monotone hn yz) zl,?_⟩
      change z.s-a.s ≤ times (r.s-s) N at take
      change s ≤ r.s at sp
      change z.s ≤ times r.s N
      unfold times at take ascore ⊢
      rw [Int.ofNat_sub sp,Int.sub_mul] at take
      omega
    · have ne : q ≠ T := by
        intro he
        rw [he] at good
        exact good zt
      rw [if_neg (show ¬(q == T) = true by simpa using ne)] at more
      exact ih (show times q N ≤ z.y by omega) more

theorem lift_min {z N : Int} {a b : Nat} (h : z ≤ times a N) (e : z ≤ times b N) :
    z ≤ times (min a b) N := by
  rcases Nat.le_total a b with l|l
  · rw [Nat.min_eq_left l]; exact h
  · rw [Nat.min_eq_right l]; exact e

theorem lift_max {z N : Int} {a b : Nat} (h : times a N ≤ z) (e : times b N ≤ z) :
    times (max a b) N ≤ z := by
  rcases Nat.le_total a b with l|l
  · rw [Nat.max_eq_right l]; exact e
  · rw [Nat.max_eq_left l]; exact h

theorem band {p : Stage} {N : Int} {j : Nat} {a z : Actual} {t : Table}
    {u y s w : Nat} {pl : Plan}
    (hn : 0 ≤ N) (pos : Positive p N j a z)
    (hu : H ≤ u) (hw : H ≤ w)
    (au : times u N ≤ a.u) (ay : times y N ≤ a.y) (ascore : a.s ≤ times s N)
    (zw : times w N ≤ z.u)
    (ok : strips t p.top j (max (weak j) (j*H-p.twiceD)) u y s w pl = true)
    (edge : w < p.top ∨ pl ≠ []) :
    Returned N t z := by
  induction pl generalizing w with
  | nil =>
    simp only [strips, beq_iff_eq] at ok
    rcases edge with h|h
    · omega
    · contradiction
  | cons pair pl ih =>
    obtain ⟨v,code⟩ := pair
    simp only [strips, Bool.and_eq_true, decide_eq_true_eq] at ok
    obtain ⟨⟨⟨lt,endv⟩,body⟩,more⟩ := ok
    by_cases zv : z.u ≤ times v N
    · let x := max (max (weak j) (j*H-p.twiceD)) (y+gap u w)
      let T := min (min (j*H) ((j+1)*H-gap w H)) (v-tau)
      have hx : times x N ≤ z.y := by
        unfold x
        apply lift_max pos.lower
        rw [times_add]
        have g := pos.previous u w hu hw au zw
        omega
      have nv : tau ≤ v := Nat.le_trans (by decide : tau ≤ H) (Nat.le_trans hw (Nat.le_of_lt lt))
      have hy : z.y ≤ times (v-tau) N := by
        have h := pos.live
        unfold times at h zv ⊢
        rw [Int.ofNat_sub nv,Int.sub_mul]
        omega
      have ht : z.y ≤ times T N := by
        exact lift_min (lift_min pos.indexed (pos.following w hw zw)) hy
      have hne : ¬(x>T ∨ x+tau ≥ v) := by
        rintro (h|h)
        · have hpos : 0 < N := by
            by_cases h0 : 0 < N
            · exact h0
            have n0 : N = 0 := by omega
            have zz := pos.live
            have g := pos.top
            have f := pos.lower
            simp [times,n0] at zz g f
            omega
          have p0 : times T N < times x N :=
            Int.mul_lt_mul_of_pos_right (Int.ofNat_lt.mpr h) hpos
          exact Int.lt_irrefl _ (Int.lt_of_lt_of_le p0 (Int.le_trans hx ht))
        · have m := monotone hn h
          rw [times_add] at m
          have zz := pos.live
          omega
      rw [if_neg hne] at body
      exact interval hn pos hu hw au ay ascore zw zv hx ht body
    · have vl : v < p.top := by
        have tmax := pos.top
        by_cases h : v=p.top
        · rw [h] at zv; contradiction
        · omega
      exact ih (Nat.le_trans hw (Nat.le_of_lt lt)) (by omega) more (.inl vl)

theorem next_row {p : Stage} {N : Int} {j : Nat} {a z : Actual} {src dest : Table}
    {i : Nat} (hn : 0 ≤ N) (pos : Positive p N j a z)
    (rdy : RangeOK p src dest j 0 src.total)
    (hi : i < src.total) (hu : H ≤ (read src i).u)
    (holds : encloses N (read src i) a) (nonempty : H < p.top) :
    Returned N dest z := by
  obtain ⟨pl,ok⟩ := rdy i (Nat.zero_le i) hi
  obtain ⟨au,ay,ascore⟩ := holds
  unfold checkRow at ok
  have y : times (max (read src i).y (if p.late then hard[j-1]?.getD 0 else weak (j-1))) N ≤ a.y := by
    exact lift_max ay pos.before
  exact band hn pos hu (Nat.le_refl _) au y ascore pos.bottom ok (.inl nonempty)

open Linked3
def fromSkip (x : Skips3.Row) : Row := ⟨x.u,x.y,x.s⟩

theorem eq_entry {x : Skips3.Row} {y : Row}
    (h : x.u = y.u ∧ x.y = y.y ∧ x.s = y.s) : fromSkip x = y := by
  cases x; cases y
  simp [fromSkip] at *
  exact h

theorem at_index {t : Table} {b a i : Nat} {xs : List Skips3.Row}
    (h : matchesRows t b a xs = true) (lo : a ≤ i) (hi : i < b) :
    ∃ x ∈ xs, fromSkip x = read t i := by
  induction xs generalizing a with
  | nil =>
    simp only [matchesRows,beq_iff_eq] at h
    omega
  | cons x xs ih =>
    simp only [matchesRows,Bool.and_eq_true,decide_eq_true_eq] at h
    by_cases e : i=a
    · subst i
      exact ⟨x,List.mem_cons_self,eq_entry h.1⟩
    · obtain ⟨y,m,g⟩ := ih h.2 (by omega)
      exact ⟨y,List.mem_cons_of_mem _ m,g⟩

theorem ends_after {t : Table} {b a : Nat} {xs : List Skips3.Row}
    (h : matchesRows t b a xs = true) : a ≤ b := by
  induction xs generalizing a with
  | nil => simp only [matchesRows,beq_iff_eq] at h; omega
  | cons x xs ih =>
    simp only [matchesRows,Bool.and_eq_true] at h
    have step := ih h.2
    omega

theorem has_index {t : Table} {b a : Nat} {xs : List Skips3.Row}
    (h : matchesRows t b a xs = true) {x : Skips3.Row} (m : x ∈ xs) :
    ∃ i, a ≤ i ∧ i < b ∧ fromSkip x = read t i := by
  induction xs generalizing a with
  | nil => contradiction
  | cons y ys ih =>
    simp only [matchesRows,Bool.and_eq_true,decide_eq_true_eq] at h
    rcases List.mem_cons.mp m with e|e
    · subst y
      exact ⟨a,Nat.le_refl _,ends_after h.2,eq_entry h.1⟩
    · obtain ⟨i,l,u,z⟩ := ih h.2 e
      exact ⟨i,by omega,u,z⟩

theorem kept {j i a b : Nat} {t : Table} (m : Matched j t a b)
    (lo : a ≤ i) (hi : i < b) :
    ∃ x, fromSkip x = read t i ∧ Skips3.chargeReady stage j x = true ∧
      Skips3.test stage j x (Skips3.gap x.u) (j+1)
        (Skips3.intermediate.drop (j+1)) = true := by
  induction m with
  | empty => omega
  | partOK rd eq =>
    obtain ⟨x,h,e⟩ := at_index eq lo hi
    apply Exists.intro x
    simp only [Ready,Skips3.part,List.all_eq_true,Bool.and_eq_true] at rd
    exact ⟨e,rd x h⟩
  | @append l m r _ _ hl hr =>
    by_cases e : i < m
    · exact hl lo e
    · exact hr (by omega) hi

theorem layer {j i : Nat} {fs : List Skips3.Arrivals} {ts : List Table}
    (h : Aligned j fs ts) (hi : i < fs.length) :
    ∃ f t, fs[i]? = some f ∧ ts[i]? = some t ∧ Level (j+i) f t := by
  induction h generalizing i with
  | done => simp at hi
  | more x _ ih =>
    cases i with
    | zero => exact ⟨_,_,rfl,rfl,x⟩
    | succ i =>
      obtain ⟨f,t,a,b,c⟩ := ih (i:=i) (by simpa using hi)
      exact ⟨f,t,by simpa using a,by simpa using b,
        by simpa only [Nat.add_assoc, Nat.add_comm, Nat.add_left_comm] using c⟩

theorem link_charge {p : Stage} {j i : Nat} {ts : List Table} {a b : Table}
    (h : AllCharges p j ts) (ha : ts[i]? = some a) (hb : ts[i+1]? = some b) :
    RangeOK p a b (j+i) 0 a.total := by
  induction h generalizing i with
  | last =>
    simp at hb
  | next cur tail ih =>
    cases i with
    | zero =>
      simp at ha hb
      subst a; subst b;exact cur
    | succ i =>
      have r := ih (i:=i) (by simpa using ha) (by simpa using hb)
      simpa [Nat.add_assoc, Nat.add_comm, Nat.add_left_comm] using r

/-- The two initial estimates for tau-1+F_0. -/
structure Start (N : Int) (a : Actual) : Prop where
  low : times H N ≤ a.u
  high : a.u ≤ times stage.top N
  zero : a.y = 0
  lines : ∀ v : Nat, a.u ≤ times v N →
    ∃ L : Int, a.s ≤ 55000*N - 550000*L ∧
      a.s ≤ -45000*N + ((v:Int)-550000)*L

theorem initial {N : Int} {a : Actual} {u : Nat} {xs : List Skips3.Row}
    (hn : 0 ≤ N) (st : Start N a)
    (h : Skips3.opening stage xs u = true) (hu : H ≤ u)
    (ub : times u N ≤ a.u) (ne : u < stage.top) :
    ∃ x ∈ xs, encloses N (fromSkip x) a := by
  induction xs generalizing u with
  | nil =>
    simp only [Skips3.opening,beq_iff_eq] at h
    omega
  | cons x xs ih =>
    let v := match xs with | [] => stage.top | y::_ => y.u
    simp only [Skips3.opening,Bool.and_eq_true,decide_eq_true_eq] at h
    obtain ⟨⟨e,lt,z,m⟩,rest⟩ := h
    change u < v at lt
    change 55000*(v-Skips3.H) ≤ x.s*v at m
    have hv := Nat.le_trans hu (Nat.le_of_lt lt)
    by_cases ok : a.u ≤ times v N
    · obtain ⟨L,h1,h2⟩ := st.lines v ok
      refine ⟨x,List.mem_cons_self,?_,?_,?_⟩
      · change times x.u N ≤ a.u
        rw [e]; exact ub
      · change times x.y N ≤ a.y
        simp [z,times,st.zero]
      · apply start_bound (v:=v) hn (Int.ofNat_le.mpr hv) _ h1 h2
        have vv := Int.ofNat_le.mpr m
        rw [Int.natCast_mul,Int.natCast_mul,Int.ofNat_sub (show Skips3.H ≤ v from hv)] at vv
        exact vv
    · have vtop : v < stage.top := by
        by_cases lt' : v < stage.top
        · exact lt'
        · have g := monotone hn (show stage.top ≤ v by omega)
          exact False.elim (ok (Int.le_trans st.high g))
      obtain ⟨q,mq,b⟩ := ih rest hv (by change times v N ≤ a.u; omega) vtop
      exact ⟨q,List.mem_cons_of_mem _ mq,b⟩

/-- The predecessor a immediately before the next charge. In a jump,
    the lower span estimate is required at all lower waits, regardless
    of which bounds were used at the preceding kept index. -/
structure Jump (N : Int) (r k : Nat) (x a : Actual) : Prop where
  order : r < k
  score : a.s = x.s
  wait : times H N ≤ a.u
  upper : a.y ≤ times (k*H) N
  live : a.y < times (Skips3.cutoff stage) N
  lower : times (Skips3.low stage k) N ≤ a.y
  span : ∀ u : Nat, H ≤ u → times u N ≤ x.u →
    let g := Skips3.gap u
    let n := k-r
    let delta := if stage.late then Skips3.improved u g n else
        max (Skips3.weak n) (g + Skips3.weak (n-1))
    x.y + times delta N ≤ a.y

theorem jump_bound {N : Int} {r k : Nat} {x a : Actual} {s : Skips3.Row}
    (h : Jump N r k x a) (hu : H ≤ s.u) (c : encloses N (fromSkip s) x) :
    times (Skips3.reach stage r (Skips3.gap s.u) k s) N ≤ a.y := by
  apply lift_max h.lower
  rw [times_add]
  exact Int.le_trans (Int.add_le_add_right c.2.1 _) (h.span s.u hu c.1)

theorem transfer {N : Int} {r k : Nat} {x a : Actual} {s : Skips3.Row}
    {ak : Skips3.Arrivals} {t : Table}
    (hn : 0 < N) (h : Jump N r k x a) (hu : H ≤ s.u)
    (c : encloses N (fromSkip s) x)
    (ok : Skips3.test stage r s (Skips3.gap s.u) (r+1)
      (Skips3.intermediate.drop (r+1)) = true)
    (atLevel : Skips3.allArrivals[k]? = some ak)
    (next : k+1 < Linked3.n)
    (lk : Level k ak t) :
    ∃ i < t.total, H ≤ (read t i).u ∧ encloses N (read t i) a := by
  let d := k-(r+1)
  have ed : r+1+d=k := by have := h.order; unfold d; omega
  have pos : (Skips3.intermediate.drop (r+1))[d]? = some ak := by
    rw [List.getElem?_drop,ed]
    unfold Skips3.intermediate
    rw [List.getElem?_dropLast]
    simp only [Linked3.n] at next
    rw [if_pos (by omega)]
    exact atLevel
  let v := Skips3.reach stage r (Skips3.gap s.u) k s
  have bound : times v N ≤ a.y := jump_bound h hu c
  have le : v ≤ k*H := by
    by_cases e : v ≤ k*H
    · exact e
    · have g : times (k*H) N < times v N :=
        Int.mul_lt_mul_of_pos_right (Int.ofNat_lt.mpr (Nat.lt_of_not_ge e)) hn
      exact False.elim (Int.lt_irrefl _ (Int.lt_of_lt_of_le g (Int.le_trans bound h.upper)))
  have lv : v < Skips3.cutoff stage := by
    by_cases e : v < Skips3.cutoff stage
    · exact e
    · have g := monotone (Int.le_of_lt hn) (Nat.le_of_not_lt e)
      exact False.elim (Int.lt_irrefl _ (Int.lt_of_lt_of_le h.live (Int.le_trans g bound)))
  have pick := Skips3.take_jump ok pos (by rw [ed]; exact le) (by rw [ed]; exact lv)
  rw [ed] at pick
  obtain ⟨y,hy,uy,yy,sy⟩ := pick
  obtain ⟨i,_,lt,e⟩ := has_index lk.2.1 hy
  refine ⟨i,lt,?_⟩
  rw [← e]
  refine ⟨Nat.le_of_eq uy.symm,?_,?_,?_⟩
  · change times y.u N ≤ a.u
    rw [uy]; exact h.wait
  · exact Int.le_trans (monotone (Int.le_of_lt hn) yy) bound
  · rw [h.score]
    exact Int.le_trans c.2.2 (monotone (Int.le_of_lt hn) sy)

/-- One history remembers only the kept indices. Between two successive
    kept indices the predecessor is either the old state or the result
    of a jump. There is deliberately no reference to tree data or rows. -/
inductive History (N : Int) : Nat → Actual → Prop where
  | first {a : Actual} : Start N a → History N 0 a
  | advance {r k : Nat} {x a z : Actual} :
      History N r x → ((r=k ∧ a=x) ∨ Jump N r k x a) →
      Positive phase N (k+1) a z → History N (k+1) z

theorem weak_mono {i j : Nat} (h : i ≤ j) : Skips3.weak i ≤ Skips3.weak j := by
  unfold Skips3.weak
  omega

theorem low_mono {i j : Nat} (h : i ≤ j) : Skips3.low stage i ≤ Skips3.low stage j := by
  have x := weak_mono h
  have y : i*Skips3.H-stage.twiceD ≤ j*Skips3.H-stage.twiceD :=
    Nat.sub_le_sub_right (Nat.mul_le_mul_right _ h) _
  unfold Skips3.low
  omega

theorem in_range {N : Int} {j : Nat} {a z : Actual}
    (hn : 0 < N) (pos : Positive phase N j a z)
    (cut : Skips3.low stage Linked3.n ≥ Skips3.cutoff stage) :
    j < Linked3.n := by
  by_cases h : j < Linked3.n
  · exact h
  · have b := monotone (Int.le_of_lt hn) (Nat.le_trans cut (low_mono (Nat.le_of_not_lt h)))
    have up : z.u ≤ times stage.top N := pos.top
    have lo : times (Skips3.low stage j) N ≤ z.y := pos.lower
    have e : Skips3.cutoff stage+tau = stage.top := by decide
    have c := pos.live
    rw [← e,times_add] at up
    exact False.elim (Int.lt_irrefl _ (Int.lt_of_lt_of_le c (Int.le_trans up
      (Int.add_le_add_right (Int.le_trans b lo) _))))

theorem actual_level {j : Nat} (h : Aligned 0 Skips3.allArrivals tables)
    (i : j < Linked3.n) :
    ∃ a t, Skips3.allArrivals[j]? = some a ∧ tables[j]? = some t ∧ Level j a t := by
  have v := layer h i
  rw [Nat.zero_add] at v
  exact v

def Located (N : Int) (j : Nat) (x : Actual) : Prop :=
  j < Linked3.n ∧ ∃ t, tables[j]? = some t ∧ Returned N t x

theorem init_loc {N : Int} {x : Actual} (hn : 0 < N)
    (h : Aligned 0 Skips3.allArrivals tables) (st : Start N x) : Located N 0 x := by
  have hi : 0 < Linked3.n := by decide +kernel
  obtain ⟨a,t,_,el,h0⟩ := actual_level h hi
  obtain ⟨xs,eq,op⟩ := h0.2.2 rfl
  obtain ⟨r,hr,g⟩ := initial (Int.le_of_lt hn) st op (Nat.le_refl _) st.low (by decide)
  obtain ⟨i,_,lt,hx⟩ := has_index eq hr
  exact ⟨hi,t,el,i,lt,hx ▸ g⟩

theorem take_step {N : Int} {r k : Nat} {x a z : Actual} (hn : 0 < N)
    (cut : Skips3.low stage Linked3.n ≥ Skips3.cutoff stage)
    (aligned : Aligned 0 Skips3.allArrivals tables)
    (all : AllCharges phase 1 tables)
    (old : Located N r x) (edge : (r=k ∧ a=x) ∨ Jump N r k x a)
    (pos : Positive phase N (k+1) a z) : Located N (k+1) z := by
  have hi := in_range hn pos cut
  obtain ⟨f,t,fa,ft,lf⟩ := actual_level aligned (Nat.lt_of_succ_lt hi)
  obtain ⟨b,t',_,ft',_⟩ := actual_level aligned hi
  obtain ⟨hr,src,src_eq,i,lt,cover⟩ := old
  obtain ⟨_,src',_,hsrc,ls⟩ := actual_level aligned hr
  rw [src_eq] at hsrc
  cases hsrc
  obtain ⟨u,eq,valid,ok⟩ := kept ls.1 (Nat.zero_le i) lt
  simp only [Skips3.chargeReady,decide_eq_true_eq] at valid
  have pre : ∃ i < t.total, H ≤ (read t i).u ∧ encloses N (read t i) a := by
    rcases edge with ⟨e,g⟩|jump
    · subst r; subst a
      rw [ft] at src_eq
      cases src_eq
      have htotal := ends_after lf.2.1
      refine ⟨i,Nat.lt_of_lt_of_le lt htotal,?_,cover⟩
      rw [← eq]
      exact valid.1
    · exact transfer hn jump valid.1 (by rwa [eq]) ok fa hi lf
  obtain ⟨ii,fii,hii,c⟩ := pre
  have h := link_charge all ft ft'
  rw [Nat.add_comm] at h
  exact ⟨hi,t',ft',next_row (Int.le_of_lt hn) pos h fii hii c (by decide)⟩

theorem locate {N : Int} {j : Nat} {x : Actual} (hn : 0 < N) (hist : History N j x) :
    Located N j x := by
  obtain ⟨bound,_,_,_,_,_,_,_,_,h,all⟩ := Linked3.verified
  induction hist with
  | first st => exact init_loc hn h st
  | advance _ edge pos ih => exact take_step hn bound h all ih edge pos

/-- Conclusion for the supplied certificates. The only hypotheses are a
    positive common denominator and a true history as defined above. -/
theorem upper {N : Int} {j : Nat} {x : Actual} (hn : 0 < N) (hist : History N j x) :
    x.s ≤ 135600*N := by
  obtain ⟨hi,t,ft,i,lt,c⟩ := locate hn hist
  obtain ⟨_,_,_,_,_,_,_,_,_,h,_⟩ := Linked3.verified
  obtain ⟨_,t',_,e,v⟩ := actual_level h hi
  rw [ft] at e
  cases e
  obtain ⟨r,hr,g,_⟩ := kept v.1 (Nat.zero_le i) lt
  simp only [Skips3.chargeReady,decide_eq_true_eq] at g
  apply Int.le_trans c.2.2
  rw [← hr]
  exact monotone (Int.le_of_lt hn) g.2.2.1

#check upper
#print axioms upper

end Rect3.Bridge
