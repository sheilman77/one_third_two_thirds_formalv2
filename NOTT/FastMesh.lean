module

public import NOTT.Strips

@[expose] public section
namespace Insertion.Mesh.Fast
noncomputable section
set_option maxRecDepth 40000
set_option maxHeartbeats 16000000
set_option autoImplicit false

abbrev F := Nat → Nat → Nat → Z
abbrev R := Nat → Nat → Nat → Nat → Nat → Nat → Bool

def quickTest (f : F) (a b c u v w : Nat) : Bool :=
  test3 u v w (fun i j k => f (Nat.add a (Nat.mul u i)) (Nat.add b (Nat.mul v j)) (Nat.add c (Nat.mul w k)))

def point (f : F) (ok : R) (a b c u v w : Nat) : Bool :=
  bif Nat.beq (Nat.add (Nat.add u v) w) 0 then (f a b c).ge
  else ok a b c u v w && quickTest f a b c u v w

def all (n : Nat) (f : Nat → Bool) : Bool :=
  Nat.rec (motive := fun _ => Bool) true (fun i b => bif f i then b else false) n

theorem all_eq {n : Nat} {f : Nat → Bool} : all n f = true ↔ ∀ i < n, f i = true := by
  induction n with
  | zero => exact ⟨fun _ _ h => by omega, fun _ => rfl⟩
  | succ n ih =>
    change (bif f n then all n f else false) = true ↔ _
    simp only [Bool.cond_eq_ite]
    split
    · rw [ih]
      constructor
      · intro h i hi
        by_cases e : i = n
        · subst i; assumption
        exact h i (by omega)
      · exact fun h i hi => h i (by omega)
    · rename_i hn
      exact ⟨fun h => by simp at h, fun h => False.elim (hn (h n (by omega)))⟩

def run (f : F) (ok : R) : Plan → R :=
  Plan.rec (motive := fun _ => R) (point f ok)
    (fun l _ _ h t a b c u v w =>
      all l (fun i => h (Nat.add a (Nat.mul u i)) b c 0 v w) &&
      t (Nat.add a (Nat.mul u l)) b c u v w)
    (fun l _ _ h t a b c u v w =>
      all l (fun i => h a (Nat.add b (Nat.mul v i)) c u 0 w) &&
      t a (Nat.add b (Nat.mul v l)) c u v w)
    (fun l _ _ h t a b c u v w =>
      all l (fun i => h a b (Nat.add c (Nat.mul w i)) u v 0) &&
      t a b (Nat.add c (Nat.mul w l)) u v w)

def check (r : Rates) (p : Primitive) (q : Order) : R :=
  fun a b c u v w => ready r p (signs q) (frame q a b c) (frame q u v w)

variable {f : F} {ok : R} {r : Rates} {p : Primitive} {q : Order} {a b c u v w : Nat}

structure Good (r : Rates) (p : Primitive) (q : Order) (f : F) (ok : R) : Prop where
  value : f = surface r p q
  valid : ok = check r p q

theorem done (x : Good r p q f ok) (s : Plan) (a b c u v w : Nat)
    (h : run f ok s a b c u v w = true) : Claim r p q a b c u v w := by
  induction s generalizing a b c u v w with
  | leaf =>
    change point f ok a b c u v w = true at h
    apply base_case
    rw [x.value,x.valid] at h
    unfold point at h
    simp only [Bool.cond_eq_ite,Nat.beq_eq] at h
    exact h
  | x l i j ih jh =>
    change all l (fun k => run f ok i (step a u k) b c 0 v w) &&
      run f ok j (step a u l) b c u v w = true at h
    have z := Bool.and_eq_true_iff.mp h
    exact splitX l (fun i hi => ih _ _ _ _ _ _ (all_eq.mp z.1 i hi)) (jh _ _ _ _ _ _ z.2)
  | y l i j ih jh =>
    change all l (fun k => run f ok i a (step b v k) c u 0 w) &&
      run f ok j a (step b v l) c u v w = true at h
    have z := Bool.and_eq_true_iff.mp h
    exact splitY l (fun i hi => ih _ _ _ _ _ _ (all_eq.mp z.1 i hi)) (jh _ _ _ _ _ _ z.2)
  | z l i j ih jh =>
    change all l (fun k => run f ok i a b (step c w k) u v 0) &&
      run f ok j a b (step c w l) u v w = true at h
    have z := Bool.and_eq_true_iff.mp h
    exact splitZ l (fun i hi => ih _ _ _ _ _ _ (all_eq.mp z.1 i hi)) (jh _ _ _ _ _ _ z.2)

theorem chunkX (x : Good r p q f ok) (n : Nat) (s : Plan)
    (h : all n (fun i => run f ok s (step a u i) b c 0 v w) = true)
    (g : Claim r p q (step a u n) b c u v w) : Claim r p q a b c u v w :=
  splitX n (fun i hi => done x s _ _ _ _ _ _ (all_eq.mp h i hi)) g

theorem chunkY (x : Good r p q f ok) (n : Nat) (s : Plan)
    (h : all n (fun i => run f ok s a (step b v i) c u 0 w) = true)
    (g : Claim r p q a (step b v n) c u v w) : Claim r p q a b c u v w :=
  splitY n (fun i hi => done x s _ _ _ _ _ _ (all_eq.mp h i hi)) g

theorem chunkZ (x : Good r p q f ok) (n : Nat) (s : Plan)
    (h : all n (fun i => run f ok s a b (step c w i) u v 0) = true)
    (g : Claim r p q a b (step c w n) u v w) : Claim r p q a b c u v w :=
  splitZ n (fun i hi => done x s _ _ _ _ _ _ (all_eq.mp h i hi)) g

def triF (t : Nat) := Nat.mul t (Nat.add t 1)
def capF (m n o k : Nat) := Nat.add (Nat.mul n (Nat.sub (triF m) (triF (Nat.sub m k))))
  (Nat.mul (Nat.mul 2 o) (bif Nat.ble (Nat.add m 1) k then Nat.add m 1 else k))
def feeF (w m n o k : Nat) :=
  bif Nat.beq w 0 then 0 else Nat.mul (Nat.mul 3 w) (capF m n o k)
def fees (ax ay by2 cy m n o : Nat) :=
  Nat.add (Nat.add (Nat.add (feeF ax m n o 22) (feeF ay n m o 22))
    (feeF by2 n m o 2)) (feeF cy n m o 5)
def income (mx my wx wy m n o : Nat) :=
  Nat.add (Nat.mul 6 (Nat.add (Nat.mul mx n) (Nat.mul my m)))
    (Nat.mul (Nat.mul 6 (Nat.add (Nat.mul wx (Nat.add m 1)) (Nat.mul wy (Nat.add n 1))))
      (Nat.add (Nat.mul m n) (Nat.mul 2 o)))
def atSide (p : Side) (t : Nat) :=
  bif Nat.ble p.cut t then
   ⟨Nat.add p.d.p (Nat.mul t (Nat.add p.c.p (Nat.mul t (Nat.add p.b.p (Nat.mul t p.a.p))))),
    Nat.add p.d.n (Nat.mul t (Nat.add p.c.n (Nat.mul t (Nat.add p.b.n (Nat.mul t p.a.n)))))⟩
  else p.tab[t]?.getD ⟨0,0⟩
def dist (s : Bool) (t : Nat) := bif s then triF t else 0
def surfaceF (h l t : Nat) (a b c d : Z) (u v : Nat) : Z :=
  ⟨Nat.add (Nat.add (Nat.add (Nat.add (Nat.add a.p b.p) c.n) d.n) h) (Nat.mul t u),
   Nat.add (Nat.add (Nat.add (Nat.add (Nat.add a.n b.n) c.p) d.p) l) (Nat.mul t v)⟩
def quick (r : Rates) (p : Primitive) (q : Order) (a b c : Nat) :=
  let s := signs q
  let y := frame q a b c
  surfaceF (income r.mx r.my r.wx r.wy y.m y.n y.o)
      (fees r.ax r.ay r.by2 r.cy y.m y.n y.o)
      (Nat.mul (Nat.mul 3 r.loss) y.m)
      (atSide (select p s.x) y.x) (atSide (select p s.y) y.y)
      (atSide (select p s.u) y.u) (atSide (select p s.v) y.v)
      (dist s.u y.u) (dist s.y y.y)
theorem feeF_eq (w m n o k : Nat) : feeF w m n o k = fee w m n o k := by
  have : (bif Nat.ble (Nat.add m 1) k then Nat.add m 1 else k) = min (m+1) k := by
    simp only [Bool.cond_eq_ite,Nat.ble_eq,Nat.add_eq]
    split <;> omega
  unfold feeF capF
  simp only [Bool.cond_eq_ite,Nat.beq_eq, Nat.ble_eq,Nat.add_eq] at this ⊢
  rw [this]
  rfl

theorem atSide_eq (p : Side) (t : Nat) : atSide p t = p.get t := by
  unfold atSide Side.get
  simp only [Bool.cond_eq_ite,Nat.ble_eq]
  split <;> split <;> first | rfl | omega
theorem dist_eq (s : Bool) (t : Nat) : dist s t = dst s t := by cases s <;> rfl
theorem quick_eq (r : Rates) (p : Primitive) (q : Order) : quick r p q = surface r p q := by
  funext a b c
  simp only [quick,fees,feeF_eq,atSide_eq,dist_eq]
  rfl

def atReady (k a u : Nat) := Nat.beq u 0 || Nat.ble k a
def can (x y u v ax ay by2 cy m n i j k l m' n' i' j' k' l' : Nat) :=
  atReady x i i' && atReady y j j' && atReady u k k' && atReady v l l' &&
   (Nat.beq ax 0 || atReady 22 m m') && (Nat.beq ay 0 || atReady 22 n n') &&
   (Nat.beq by2 0 || atReady 2 n n') && (Nat.beq cy 0 || atReady 5 n n')
def canRun (r : Rates) (p : Primitive) (q : Order) (a b c u v w : Nat) :=
  let s := signs q
  let f := frame q a b c
  let g := frame q u v w
  can (select p s.x).cut (select p s.y).cut (select p s.u).cut (select p s.v).cut
    r.ax r.ay r.by2 r.cy f.m f.n f.x f.y f.u f.v g.m g.n g.x g.y g.u g.v

theorem canRun_eq (r : Rates) (p : Primitive) (q : Order) : canRun r p q = check r p q := by
  funext a b c u v w
  simp only [canRun,can,atReady,check,ready,Ready]
  apply Bool.eq_iff_iff.mpr
  simp only [Bool.and_eq_true,Bool.or_eq_true,Nat.ble_eq,Nat.beq_eq,decide_eq_true_eq]
  simp only [and_assoc]
end
end Insertion.Mesh.Fast
