import NOTT.Rank

/- Inserting into simultaneous slots, and the inverse operation.
   There is no assumption about the probability law on erased lists. -/
namespace Insertion.Rank
set_option autoImplicit false
set_option maxHeartbeats 5000000
set_option maxRecDepth 20000

inductive Point (α : Type) where
 | x | y | old (i : α)

open Point
variable {α : Type} {R : Point α → Point α → Prop}
variable {N a b r s t : Int} {e : α → Int} {o : Bool}

def flag (p : Prop) [Decidable p] : Int := if p then 1 else 0

def align (a b : Int) (o : Bool) : Prop := if o then a ≤ b else b ≤ a
def rx (a : Int) (o : Bool) := if o then a else a+1
def ry (b : Int) (o : Bool) := if o then b+1 else b
def put (a b t : Int) := t+flag (a ≤ t)+flag (b ≤ t)
def pop (r s t : Int) := t-flag (r < t)-flag (s < t)
def slot (r s : Int) := r-flag (s < r)
def orient (r s : Int) := decide (r < s)

def pack (e : α → Int) (a b : Int) (o : Bool) : Point α → Int
 | x => rx a o
 | y => ry b o
 | old i => put a b (e i)

def erase (f : Point α → Int) (i : α) := pop (f x) (f y) (f (old i))

theorem rx_ry (h : align a b o) :
    (rx a o < ry b o ↔ o = true) ∧ (ry b o < rx a o ↔ o = false) := by
  cases o <;> simp [rx,ry,align] at * <;> omega

theorem choose_ranks (h : r ≠ s) :
    align (slot r s) (slot s r) (orient r s) ∧
    rx (slot r s) (orient r s) = r ∧ ry (slot s r) (orient r s) = s := by
  by_cases q : r < s
  · simp [align,orient,rx,ry,slot,flag,q,show ¬s<r by omega]
    omega
  · simp [align,orient,rx,ry,slot,flag,q,show s<r by omega]
    omega

theorem original_slots (h : align a b o) :
    slot (rx a o) (ry b o) = a ∧ slot (ry b o) (rx a o) = b ∧
    orient (rx a o) (ry b o) = o := by
  cases o <;> simp [align,slot,rx,ry,flag,orient] at * <;> split <;> split <;> omega

theorem cut (h : align a b o) (t : Int) :
    (put a b t < rx a o ↔ t < a) ∧ (rx a o < put a b t ↔ a ≤ t) ∧
    (put a b t < ry b o ↔ t < b) ∧ (ry b o < put a b t ↔ b ≤ t) := by
  cases o <;> simp only [align,put,flag,rx,ry,if_true,Bool.false_eq_true,if_false] at *
    <;> split <;> split <;> omega

theorem put_strict {i j : Int} (h : i < j) (a b : Int) : put a b i < put a b j := by
  unfold put flag
  split <;> split <;> split <;> split <;> omega

theorem put_range (ha : 0 ≤ a ∧ a ≤ N) (hb : 0 ≤ b ∧ b ≤ N)
    (ht : 0 ≤ t ∧ t < N+2) (h : align a b o) (x1 : t ≠ rx a o) (x2 : t ≠ ry b o) :
    0 ≤ pop (rx a o) (ry b o) t ∧ pop (rx a o) (ry b o) t < N ∧
    put a b (pop (rx a o) (ry b o) t) = t := by
  cases o <;> simp only [pop,put,flag,rx,ry,align,if_true,Bool.false_eq_true,if_false] at *
    <;> split <;> split <;> split <;> split <;> omega

theorem pop_put (h : align a b o) (t : Int) : pop (rx a o) (ry b o) (put a b t) = t := by
  have p := cut h t
  simp only [pop,flag,p.2.1,p.2.2.2]
  unfold put flag
  omega

theorem erase_pack (h : align a b o) (e : α → Int) : erase (pack e a b o) = e :=
  funext (fun i => pop_put h (e i))

theorem pack_inj {a' b' : Int} {w : Bool} {g : α → Int} (h : align a b o)
    (k : align a' b' w) (z : pack e a b o = pack g a' b' w) :
    e = g ∧ a = a' ∧ b = b' ∧ o = w := by
  have eq := congrArg erase z
  rw [erase_pack h,erase_pack k] at eq
  have l : rx a o = rx a' w := congrFun z x
  have r : ry b o = ry b' w := congrFun z y
  have u := original_slots h
  rw [l,r] at u
  obtain ⟨s,t,v⟩ := original_slots k
  exact ⟨eq,u.1.symm.trans s,u.2.1.symm.trans t,u.2.2.symm.trans v⟩

def Legal (R : Point α → Point α → Prop) (N : Int) (e : α → Int)
    (a b : Int) (o : Bool) :=
  align a b o ∧ (R x y → o=true) ∧ (R y x → o=false) ∧
  (0 ≤ a ∧ a ≤ N) ∧ (0 ≤ b ∧ b ≤ N) ∧
  (∀ i, R (old i) x → e i < a) ∧ (∀ i, R x (old i) → a ≤ e i) ∧
  (∀ i, R (old i) y → e i < b) ∧ (∀ i, R y (old i) → b ≤ e i)

theorem pack_listing (ord : Strict R) (g : Listing (restrict R old) N e)
    (l : Legal R N e a b o) : Listing R (N+2) (pack e a b o) := by
  obtain ⟨al,x1,y1,ha,hb,x2,x3,y2,y3⟩ := l
  have z := rx_ry al
  have n := g.size
  constructor
  · omega
  · intro i
    cases i with
    | x => simp only [pack,rx]; split <;> omega
    | y => simp only [pack,ry]; split <;> omega
    | old i =>
      have t := g.bound i
      simp only [pack,put,flag]
      split <;> split <;> omega
  · have ne : rx a o ≠ ry b o := by cases o <;> simp at z <;> omega
    have nx : ∀ i, rx a o ≠ put a b (e i) := by
      intro i; have p := cut al (e i); omega
    have ny : ∀ i, ry b o ≠ put a b (e i) := by
      intro i; have p := cut al (e i); omega
    intro i j t
    cases i <;> cases j <;> simp only [pack] at t <;> try rfl
    · exact False.elim (ne t)
    · exact False.elim (nx _ t)
    · exact False.elim (ne t.symm)
    · exact False.elim (ny _ t)
    · exact False.elim (nx _ t.symm)
    · exact False.elim (ny _ t.symm)
    · have f := congrArg (pop (rx a o) (ry b o)) t
      rw [pop_put al,pop_put al] at f
      exact congrArg old (g.unique f)
  · intro t l u
    by_cases q : t = rx a o
    · exact ⟨x,q.symm⟩
    by_cases v : t = ry b o
    · exact ⟨y,v.symm⟩
    obtain ⟨f,j,k⟩ := put_range ha hb ⟨l,u⟩ al q v
    obtain ⟨i,p⟩ := g.full _ f j
    exact ⟨old i,by rw [pack,p,k]⟩
  · intro i j v
    cases i <;> cases j
    · exact False.elim (ord.irrefl _ v)
    · exact z.1.mpr (x1 v)
    · exact (cut al _).2.1.mpr (x3 _ v)
    · exact z.2.mpr (y1 v)
    · exact False.elim (ord.irrefl _ v)
    · exact (cut al _).2.2.2.mpr (y3 _ v)
    · exact (cut al _).1.mpr (x2 _ v)
    · exact (cut al _).2.2.1.mpr (y2 _ v)
    · exact put_strict (g.respects v) a b

#print axioms Insertion.Rank.pack_listing

theorem bounds_of_ranks (h : align a b o) (g : 0 ≤ rx a o ∧ rx a o < N+2)
    (k : 0 ≤ ry b o ∧ ry b o < N+2) : (0 ≤ a ∧ a ≤ N) ∧ (0 ≤ b ∧ b ≤ N) := by
  cases o <;> simp [rx,ry,align] at * <;> omega

theorem unpack_listing (h : align a b o) (g : Listing R (N+2) (pack e a b o)) :
    Listing (restrict R old) N e ∧ Legal R N e a b o := by
  obtain ⟨ha,hb⟩ := bounds_of_ranks h (g.bound x) (g.bound y)
  have ne : ∀ t, put a b t ≠ rx a o ∧ put a b t ≠ ry b o := by
    intro t
    have v := cut h t
    omega
  constructor
  · constructor
    · omega
    · intro i
      have q := put_range ha hb (t:=put a b (e i)) (g.bound (old i)) h (ne _).1 (ne _).2
      rw [pop_put h] at q
      exact ⟨q.1,q.2.1⟩
    · intro i j eq
      have u := g.unique (i:=old i) (j:=old j) (by rw [pack,pack,eq])
      exact Point.old.inj u
    · intro t l u
      have r : 0 ≤ put a b t ∧ put a b t < N+2 := by
        unfold put flag
        split <;> split <;> omega
      obtain ⟨z,j⟩ := g.full _ r.1 r.2
      cases z with
      | x => exact False.elim ((ne _).1 j.symm)
      | y => exact False.elim ((ne _).2 j.symm)
      | old i =>
        refine ⟨i,?_⟩
        have k := congrArg (pop (rx a o) (ry b o)) j
        rwa [pack,pop_put h,pop_put h] at k
    · intro i j v
      have t : put a b (e i) < put a b (e j) := g.respects (i:=old i) (j:=old j) v
      by_cases k : e i = e j
      · rw [k] at t; omega
      by_cases w : e j < e i
      · have z := put_strict w a b; omega
      omega
  · have q := rx_ry h
    exact ⟨h,fun k => q.1.mp (g.respects k),fun k => q.2.mp (g.respects k),
      ha,hb,fun _ v => (cut h _).1.mp (g.respects v),
      fun _ v => (cut h _).2.1.mp (g.respects v),
      fun _ v => (cut h _).2.2.1.mp (g.respects v),
      fun _ v => (cut h _).2.2.2.mp (g.respects v)⟩

/-- The unique inverse is explicit, even at tied slots. -/
theorem decompose {f : Point α → Int} (g : Listing R (N+2) f) :
    Listing (restrict R old) N (erase f) ∧
    ∃ a b o, Legal R N (erase f) a b o ∧ pack (erase f) a b o = f := by
  have z : f x ≠ f y := fun v => by cases g.unique v
  let a := slot (f x) (f y)
  let b := slot (f y) (f x)
  let o := orient (f x) (f y)
  have p : align a b o ∧ rx a o = f x ∧ ry b o = f y := choose_ranks z
  obtain ⟨al,sx,sy⟩ := p
  have u := g.bound x
  have v := g.bound y
  rw [← sx] at u
  rw [← sy] at v
  obtain ⟨ha,hb⟩ := bounds_of_ranks al u v
  have k : pack (erase f) a b o = f := by
    funext i
    cases i with
    | x => exact sx
    | y => exact sy
    | old i =>
      have xx : f (old i) ≠ rx a o := by
        rw [sx]
        exact fun v => by cases g.unique v
      have yy : f (old i) ≠ ry b o := by
        rw [sy]
        exact fun v => by cases g.unique v
      have t := (put_range ha hb (g.bound (old i)) al xx yy).2.2
      rw [sx,sy] at t
      exact t
  have t := unpack_listing al (show Listing R (N+2) (pack (erase f) a b o) by rwa [k])
  exact ⟨t.1,a,b,o,t.2,k⟩

#print axioms Insertion.Rank.decompose
end Insertion.Rank
