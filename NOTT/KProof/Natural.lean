module
public import NOTT.KProof.SiteCache
@[expose] public section
noncomputable section
namespace NOTTKernel.Natural
open Insertion.Gate Sparse SiteCache
set_option autoImplicit false
set_option maxHeartbeats 4000000
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096

def fetchQuick (v : Image) : Index → Nat → Site :=
  Index.rec (motive := fun _ => Nat → Site) v.atKey (fun k a _ _ l r x =>
    bif Nat.beq x k then a else bif Nat.ble k x then r x else l x)

theorem fetchQuick_eq {v : Image} {idx : Index} (ok : refresh v idx = idx) :
    fetchQuick v idx = v.atKey := by
  suffices e : fetchQuick v idx = fetch v idx from e.trans (fetch_eq ok)
  clear ok
  induction idx with
  | empty => funext x; rfl
  | node k a l r hl hr =>
    funext x
    change (bif Nat.beq x k then a else bif Nat.ble k x then fetchQuick v r x else fetchQuick v l x) = _
    rw [hl,hr,fetch]
    simp only [Bool.cond_eq_ite,Nat.beq_eq,Nat.ble_eq,beq_iff_eq]
    split
    · rfl
    split <;> split <;> first | rfl | omega

structure Val where
  n : Nat
  p : Nat
  m : Nat

abbrev State := List (Nat × Val)
abbrev Stack := List (Nat × State × List Nat)

def pos : Int → Nat
  | .ofNat n => n
  | .negSucc _ => 0
def neg : Int → Nat
  | .ofNat _ => 0
  | .negSucc n => Nat.succ n
def ofCell (e : Nat × Pair) : Nat × Val :=
  (e.1, ⟨pos e.2.1, pos e.2.2, neg e.2.2⟩)
def ofTask (e : Nat × Cells × List Nat) := (e.1,e.2.1.map ofCell,e.2.2)
def toCell (e : Nat × Val) : Nat × Pair :=
  (e.1, .ofNat e.2.n, Int.subNatNat e.2.p e.2.m)
def toTask (e : Nat × State × List Nat) := (e.1,e.2.1.map toCell,e.2.2)

def zero := Val.mk 0 0 0
def filt {α : Type} (p : α → Bool) : List α → List α :=
  List.rec (motive := fun _ => List α) [] (fun y _ h => bif p y then y::h else h)
def every {α : Type} (p : α → Bool) : List α → Bool :=
  List.rec (motive := fun _ => Bool) true (fun y _ h => bif p y then h else false)
def ex {α : Type} (p : α → Bool) : List α → Bool :=
  List.rec (motive := fun _ => Bool) false (fun y _ h => bif p y then true else h)
def find (i : Nat) : State → Val :=
  List.rec (motive := fun _ => Val) zero (fun p _ h => bif Nat.beq i p.1 then p.2 else h)

def rd (v : Image) (f : Reader) (s : State) (y : Nat) : Val :=
  let i := (f y).pos
  bif Nat.ble v.size i then zero else find i s

def plus (x y : Val) : Val := ⟨Nat.add x.n y.n,Nat.add x.p y.p,Nat.add x.m y.m⟩

def old (v : Image) (f : Reader) (whole : Bool) (g : Nat) (s : State) (z : Nat) (b : Val) : Val :=
  bif whole || !below g z then b else plus (rd v f s z) b

def watch (f : Reader) (g z : Nat) : Bool :=
  Nat.beq (Nat.land z g) g || ex (fun y => Nat.beq (f z).pos (f y).pos) (f g).above

def sumAux (v : Image) (f : Reader) (whole : Bool) (g : Nat) (s : State) (t : State) :
    List (Nat × Int) → Val → Val :=
  List.rec (motive := fun _ => Val → Val) (fun a => a) (fun e _ h a =>
    let b := old v f whole g s e.1 (rd v f t e.1)
    h ⟨Nat.add a.n b.n,
        Nat.add a.p (Nat.add b.p (Nat.mul b.n (pos e.2))),
        Nat.add a.m (Nat.add b.m (Nat.mul b.n (neg e.2)))⟩)

def change (v : Image) (f : Reader) (whole : Bool) (g : Nat) (s : State) (y : Nat) (t : State) : Val :=
  let p := rd v f s y
  let price := (f y).price
  let x := Nat.mul (pos price) p.n
  let z := Nat.mul (neg price) p.n
  sumAux v f whole g s t (filt (fun a => watch f g a.1) (f y).pred)
    (bif whole then ⟨p.n,Nat.add p.p x,Nat.add p.m z⟩ else ⟨0,x,z⟩)

/-- Keep the three integers separate through an entire incoming-edge fold. -/
def totals (v : Image) (f : Reader) (whole : Bool) (g : Nat) (s : State) (t : State) :
    List (Nat × Int) → Nat → Nat → Nat → Val :=
  List.rec (motive := fun _ => Nat → Nat → Nat → Val) Val.mk (fun e _ h n p m =>
    Val.casesOn (old v f whole g s e.1 (rd v f t e.1)) fun i j k =>
    h (Nat.add n i) (Nat.add p (Nat.add j (Nat.mul i (pos e.2))))
      (Nat.add m (Nat.add k (Nat.mul i (neg e.2)))))

def compute (v : Image) (f : Reader) (whole : Bool) (g : Nat) (s : State) (y : Nat) (t : State) : Val :=
  Val.casesOn (rd v f s y) fun n p m =>
    let price := (f y).price
    let x := Nat.mul (pos price) n
    let z := Nat.mul (neg price) n
    let h := totals v f whole g s t (filt (fun a => watch f g a.1) (f y).pred)
    bif whole then h n (Nat.add p x) (Nat.add m z) else h 0 x z

theorem compute_eq (v : Image) (f : Reader) (b : Bool) (g : Nat) (s : State) (y : Nat) (t : State) :
    compute v f b g s y t = change v f b g s y t := by
  have h (es : List (Nat × Int)) (n p m : Nat) :
      totals v f b g s t es n p m = sumAux v f b g s t es ⟨n,p,m⟩ := by
    induction es generalizing n p m with
    | nil => rfl
    | cons e es ih =>
      change Val.casesOn (old v f b g s e.1 (rd v f t e.1)) (fun i j k =>
        totals v f b g s t es (Nat.add n i) (Nat.add p (Nat.add j (Nat.mul i (pos e.2))))
          (Nat.add m (Nat.add k (Nat.mul i (neg e.2))))) =
        sumAux v f b g s t es (let u := old v f b g s e.1 (rd v f t e.1)
                               ⟨Nat.add n u.n, Nat.add p (Nat.add u.p (Nat.mul u.n (pos e.2))),
                                Nat.add m (Nat.add u.m (Nat.mul u.n (neg e.2)))⟩)
      cases old v f b g s e.1 (rd v f t e.1)
      exact ih _ _ _
  unfold compute change
  cases rd v f s y
  cases b <;> exact h _ _ _ _

def write (v : Image) (f : Reader) (b : Bool) (g : Nat) (s : State) :
    List Nat → State → State :=
  List.rec (motive := fun _ => State → State) (fun t => t) (fun y _ h t => h (((f y).pos, compute v f b g s y t)::t))

def nextCells (v : Image) (f : Reader) (b : Bool) (g : Nat) (s : State) : State :=
  write v f b g s (f g).above []

def badAt (v : Image) (f : Reader) (s : State) (y : Nat) : Bool :=
  let a := f y
  Val.casesOn (rd v f s y) fun n p m =>
    !(Nat.beq (neg a.price) 0) ||
    !(Nat.ble (Nat.add m (Nat.mul (neg a.rest) n)) (Nat.add p (Nat.mul (pos a.rest) n)))

/-- A primitive recursion for the computational part of the intersection.
For a fixed mask this avoids constructing another filtered list. -/
def meetMask (l x : Nat) : List Nat → Nat :=
  List.rec (motive := fun _ => Nat) l fun y _ r =>
    bif Nat.beq (Nat.land y x) x then Nat.land y r else r

theorem meetMask_eq (l x : Nat) (ys : List Nat) :
    meetMask l x ys = Insertion.Gate.intersection l x ys := by
  induction ys with
  | nil => rfl
  | cons y ys ih =>
    change (bif Nat.beq (Nat.land y x) x then Nat.land y (meetMask l x ys) else meetMask l x ys) = _
    rw [ih]
    rfl

def retain (b : Bool) (l x : Nat) (ys : List Nat) : Bool :=
  !(Nat.beq x l) && (bif b then Nat.beq (meetMask l x ys) x
    else ex (fun z => below x z) ys)

def children (v : Image) (f : Reader) (g : Nat) (s : State) : List Nat :=
  let c := (f g).above
  let b := filt (badAt v f s) c
  bif b.isEmpty then [] else
    filt (fun y => retain v.merge v.last y b) c

def push (n : Nat) (s : State) (ys : List Nat) (rest : Stack) : Stack :=
  match ys with
  | [] => rest
  | y::ys => (n,s,y::ys)::rest

def expandAt (v : Image) (f : Reader) : Nat → Nat → State → Stack → Option Stack
  | 0,_,_,_ => none
  | n+1,g,s,rest =>
    let p := rd v f s v.last
    bif !(Nat.ble p.m p.p) then none
    else bif every (fun y => Nat.beq y v.last || 
        (Nat.beq (rd v f s y).n 0 && Nat.beq (rd v f s y).m (rd v f s y).p)) (f g).above then some rest
    else some (push n s (children v f g s) rest)

def stepAt (v : Image) (f : Reader) (b : Bool) : Stack → Option Stack
  | (n,s,y::ys)::rest => expandAt v f n y (nextCells v f b y s) (push n s ys rest)
  | _ => none

def go (v : Image) (f : Reader) : Nat → Stack → Cursor → Option (Stack × Cursor) :=
  Nat.rec (motive := fun _ => Stack → Cursor → Option (Stack × Cursor)) (fun j a => some (j,a)) (fun _ h j a => do
    let q := a.next
    let j' ← stepAt v f q.1 j
    h j' q.2)

def runAt (v : Image) (f : Reader) (k : Nat) (j : Jobs) (a : Cursor) : Option (Jobs × Cursor) :=
  (go v f k (j.map ofTask) a).map fun b => (b.1.map toTask,b.2)


def validCells (s : Cells) := every (fun e => Nat.beq (neg e.2.1) 0) s
def valid (j : Jobs) := every (fun e => validCells e.2.1) j

def val (a : Val) : Pair := (.ofNat a.n, Int.subNatNat a.p a.m)
def dec (s : State) : Cells := s.map toCell
def decStack (j : Stack) : Jobs := j.map toTask

theorem f_eq {α : Type} (p : α → Bool) (xs : List α) :
    filt p xs = xs.filter p := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    change (bif p x then x :: filt p xs else filt p xs) = _
    rw [List.filter_cons, ih, Bool.cond_eq_ite]

theorem e_eq {α : Type} (p : α → Bool) (xs : List α) :
    every p xs = xs.all p := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    change (bif p x then every p xs else false) = _
    rw [List.all_cons, ih]
    cases p x <;> rfl

theorem ex_eq {α : Type} (p : α → Bool) (xs : List α) :
    ex p xs = xs.any p := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    change (bif p x then true else ex p xs) = _
    rw [List.any_cons, ih]
    cases p x <;> rfl

theorem int_eq (x : Int) : (pos x : Int) - (neg x : Int) = x := by
  cases x <;> simp [pos,neg,Int.negSucc_eq]

theorem initCells {s : Cells} (h : validCells s = true) : dec (s.map ofCell) = s := by
  rw [validCells,e_eq,List.all_eq_true] at h
  induction s with
  | nil => rfl
  | cons e es ih =>
    have hx := h e (List.mem_cons_self ..)
    have t := ih (fun y hy => h y (List.mem_cons_of_mem _ hy))
    change toCell (ofCell e) :: dec (es.map ofCell) = _
    rw [t]
    rcases e with ⟨i, x, y⟩
    cases x
    · simp only [toCell,ofCell,Int.subNatNat_eq_coe,int_eq]; rfl
    · simp [neg,Nat.beq_eq] at hx

theorem initStack {j : Jobs} (h : valid j = true) : decStack (j.map ofTask) = j := by
  rw [valid,e_eq,List.all_eq_true] at h
  induction j with
  | nil => rfl
  | cons e es ih =>
    have hx := initCells (h e (List.mem_cons_self ..))
    have t := ih (fun y hy => h y (List.mem_cons_of_mem _ hy))
    change (e.1,dec (e.2.1.map ofCell),e.2.2) :: decStack (es.map ofTask) = _
    rw [t,hx]

theorem find_eq (i : Nat) (s : State) :
    val (find i s) = ((dec s).lookup i).getD (0,0) := by
  induction s with
  | nil => rfl
  | cons e es ih =>
    change val (bif Nat.beq i e.1 then e.2 else find i es) =
      (((e.1,val e.2) :: dec es).lookup i).getD (0,0)
    rw [List.lookup_cons]
    change val (bif i == e.1 then e.2 else find i es) = _
    cases i == e.1 <;> first | rfl | exact ih

theorem rd_eq (v : Image) (f : Reader) (s : State) (y : Nat) :
    val (rd v f s y) = readAt v f (dec s) y := by
  simp only [rd,readAt,Bool.cond_eq_ite,Nat.ble_eq]
  by_cases h : v.size ≤ (f y).pos
  · rw [ite_eq_left h,ite_eq_right (Nat.not_lt.mpr h)]; rfl
  · rw [ite_eq_right h,ite_eq_left (Nat.lt_of_not_ge h),find_eq]

theorem val_eq (a : Val) : val a = (↑a.n, (a.p : Int) - (a.m : Int)) := by
  simp [val,Int.subNatNat_eq_coe]

theorem plus_eq (x y : Val) : val (plus x y) =
    ((val x).1 + (val y).1, (val x).2 + (val y).2) := by
  simp only [val_eq,plus,Nat.add_eq,Int.natCast_add,Prod.mk.injEq]
  constructor
  · trivial
  · omega

theorem old_eq (v : Image) (f : Reader) (whole : Bool) (g : Nat) (s : State)
    (z : Nat) (b : Val) :
    val (old v f whole g s z b) = oldAt v f whole g (dec s) z (val b) := by
  simp only [old,oldAt,Bool.cond_eq_ite]
  split
  · rfl
  · rw [plus_eq,rd_eq]

theorem add_eq (a b : Val) (q : Int) :
    val ⟨Nat.add a.n b.n, Nat.add a.p (Nat.add b.p (Nat.mul b.n (pos q))),
        Nat.add a.m (Nat.add b.m (Nat.mul b.n (neg q)))⟩ =
    add (val a) (val b) q := by
  simp only [val_eq,add,Prod.mk.injEq]
  constructor
  · rfl
  · change ((↑(a.p + (b.p + b.n * pos q)) : Int) - ↑(a.m + (b.m + b.n * neg q))) = _
    have e : (b.n : Int) * q = (b.n : Int) * ↑(pos q) - (b.n : Int) * ↑(neg q) := by
      rw [← Int.mul_sub,int_eq]
    simp only [Int.natCast_add,Int.natCast_mul,e]
    omega

theorem seed_eq (b : Bool) (p : Val) (q : Int) :
    val (bif b then ⟨p.n,Nat.add p.p (Nat.mul (pos q) p.n),Nat.add p.m (Nat.mul (neg q) p.n)⟩
      else ⟨0,Nat.mul (pos q) p.n,Nat.mul (neg q) p.n⟩) = seed b (val p) q := by
  have e : q * (p.n : Int) = ↑(pos q) * (p.n : Int) - ↑(neg q) * (p.n : Int) := by
    rw [← Int.sub_mul,int_eq]
  cases b <;> simp [val_eq,seed,Nat.add_eq,Nat.mul_eq,e] <;> omega

theorem sum_eq (v : Image) (f : Reader) (b : Bool) (g : Nat) (s t : State)
    (es : List (Nat × Int)) (a : Val) :
    val (sumAux v f b g s t es a) =
      es.foldl (fun u e => add u (oldAt v f b g (dec s) e.1 (readAt v f (dec t) e.1)) e.2) (val a) := by
  induction es generalizing a with
  | nil => rfl
  | cons e es ih =>
    let x := old v f b g s e.1 (rd v f t e.1)
    change val (sumAux v f b g s t es ⟨Nat.add a.n x.n,
      Nat.add a.p (Nat.add x.p (Nat.mul x.n (pos e.2))),
      Nat.add a.m (Nat.add x.m (Nat.mul x.n (neg e.2)))⟩) = _
    rw [ih,add_eq,List.foldl_cons]
    unfold x
    rw [old_eq,rd_eq]

theorem change_eq (v : Image) (f : Reader) (b : Bool) (g : Nat) (s : State) (y : Nat) (t : State) :
    val (change v f b g s y t) = SiteCache.change v f b g (dec s) y (dec t) := by
  simp only [watch,neededAt,ex_eq,change,sum_eq,seed_eq,rd_eq,f_eq,SiteCache.change,neededAt]
  <;> rfl

theorem write_eq (v : Image) (f : Reader) (b : Bool) (g : Nat) (s : State)
    (ys : List Nat) (t : State) :
    dec (write v f b g s ys t) = ys.foldl
      (fun u y => ((f y).pos, SiteCache.change v f b g (dec s) y u)::u) (dec t) := by
  induction ys generalizing t with
  | nil => rfl
  | cons y ys ih =>
    change dec (write v f b g s ys (((f y).pos, compute v f b g s y t)::t)) = _
    rw [compute_eq]
    rw [ih,List.foldl_cons]

    have e : dec (((f y).pos, change v f b g s y t)::t) =
        ((f y).pos, SiteCache.change v f b g (dec s) y (dec t)) :: dec t := by
      rw [← change_eq]
      rfl
    rw [e]

theorem nextCells_eq (v : Image) (f : Reader) (b : Bool) (g : Nat) (s : State) :
    dec (nextCells v f b g s) = SiteCache.nextCells v f b g (dec s) := by
  unfold nextCells SiteCache.nextCells
  rw [write_eq]
  rfl

theorem bad_eq (v : Image) (f : Reader) (s : State) (y : Nat) :
    badAt v f s y = SiteCache.badAt v f (dec s) y := by
  let p := rd v f s y
  have e : (f y).rest * (p.n : Int) =
      ↑(pos (f y).rest) * (p.n : Int) - ↑(neg (f y).rest) * (p.n : Int) := by
    rw [← Int.sub_mul,int_eq]
  have nr : (f y).price < 0 ↔ neg (f y).price ≠ 0 := by
    cases (f y).price <;> simp [neg]
  apply Bool.eq_iff_iff.mpr
  simp only [badAt,SiteCache.badAt,← rd_eq,val_eq,Bool.or_eq_true,
     Bool.not_eq_true',Bool.eq_false_iff,Ne,Nat.ble_eq,Nat.beq_eq,decide_eq_true_eq,
     Nat.add_eq,Nat.mul_eq]
  dsimp [p] at e
  rw [e,nr]
  cases rd v f s y
  omega

theorem children_eq (v : Image) (f : Reader) (g : Nat) (s : State) :
    children v f g s = SiteCache.children v f g (dec s) := by
  have e : badAt v f s = SiteCache.badAt v f (dec s) := funext (bad_eq v f s)
  simp only [children,SiteCache.children,f_eq,e,Bool.cond_eq_ite,retain,Insertion.Gate.needed,meetMask_eq,ex_eq]

theorem still_eq (v : Image) (f : Reader) (s : State) (y : Nat) :
    (Nat.beq y v.last || (Nat.beq (rd v f s y).n 0 &&
        Nat.beq (rd v f s y).m (rd v f s y).p)) =
    (y == v.last || (readAt v f (dec s) y == (0,0))) := by
  apply Bool.eq_iff_iff.mpr
  simp only [← rd_eq, val_eq,Bool.or_eq_true,Bool.and_eq_true,beq_iff_eq,
    Prod.mk.injEq,Nat.beq_eq]
  omega

theorem push_eq (n : Nat) (s : State) (ys : List Nat) (rest : Stack) :
    decStack (push n s ys rest) = Sparse.push n (dec s) ys (decStack rest) := by
  cases ys <;> rfl

theorem expand_eq (v : Image) (f : Reader) (n g : Nat) (s : State) (rest : Stack) :
    (expandAt v f n g s rest).map decStack =
    SiteCache.expandAt v f n g (dec s) (decStack rest) := by
  cases n with
  | zero => rfl
  | succ n =>
    have e : ((!(Nat.ble (rd v f s v.last).m (rd v f s v.last).p)) = true) =
        ((readAt v f (dec s) v.last).2 < 0) := by
      simp only [← rd_eq,val_eq,Bool.not_eq_true',Bool.eq_false_iff,Ne,Nat.ble_eq]
      apply propext
      omega
    simp only [expandAt,SiteCache.expandAt,Bool.cond_eq_ite,e,e_eq,still_eq,children_eq]
    split
    · rfl
    · split
      · rfl
      · rw [Option.map_some,push_eq]

theorem step_eq (v : Image) (f : Reader) (b : Bool) (j : Stack) :
    (stepAt v f b j).map decStack = SiteCache.stepAt v f b (decStack j) := by
  match j with
  | [] => rfl
  | (_,_,[])::_ => rfl
  | (n,s,y::ys)::rest =>
    change (expandAt v f n y (nextCells v f b y s) (push n s ys rest)).map decStack =
        SiteCache.expandAt v f n y (SiteCache.nextCells v f b y (dec s))
          (Sparse.push n (dec s) ys (decStack rest))
    rw [expand_eq,nextCells_eq,push_eq]

def decoded (b : Stack × Cursor) : Jobs × Cursor := (decStack b.1,b.2)

theorem go_eq (v : Image) (f : Reader) (k : Nat) (j : Stack) (a : Cursor) :
    (go v f k j a).map decoded = SiteCache.runAt v f k (decStack j) a := by
  induction k generalizing j a with
  | zero => rfl
  | succ k ih =>
    change ((stepAt v f a.next.1 j).bind (fun jj =>
      go v f k jj a.next.2)).map decoded = _
    rw [SiteCache.runAt]
    simp only [← step_eq]
    cases stepAt v f a.next.1 j with
    | none => rfl
    | some jj => exact ih jj a.next.2

theorem run_eq (v : Image) (f : Reader) (k : Nat) (j : Jobs) (a : Cursor)
    (h : valid j = true) :
    runAt v f k j a = SiteCache.runAt v f k j a := by
  change (go v f k (j.map ofTask) a).map decoded = _
  rw [go_eq,initStack h]

theorem segment {v : Image} {idx : Index} (indexOK : refresh v idx = idx)
    (j : Jobs) (i : Nat) (xs : List Nat) (j' : Jobs) (count : Nat)
    (lower : xs.all (fun x => decide (i < x)) = true)
    (startOK : valid j = true)
    (ok : runAt v (fetchQuick v idx) count j ⟨i,xs⟩ = some (j',⟨i+count,[]⟩)) :
    Segment v j i xs j' (i+count) := by
  rw [run_eq _ _ _ _ _ startOK] at ok
  rw [fetchQuick_eq indexOK, ← SiteCache.fetch_eq indexOK] at ok
  exact SiteCache.segment indexOK j i xs j' count lower ok

def launch (v : Image) (f : Reader) (s : Cells) (q : Choice) : Option (Jobs × Cursor) :=
  let init := s.map ofCell
  ((expandAt v f 128 q.gate (nextCells v f true q.gate init) []).bind fun ys =>
      go v f q.expected ys ⟨0,q.steps⟩).map decoded

def one (v : Image) (f : Reader) (s : Cells) (q : Choice) : Bool :=
  decide (launch v f s q = some (([] : Jobs),(⟨q.expected,[]⟩ : Cursor)))

theorem launch_eq (v : Image) (f : Reader) (s : Cells) (q : Choice)
    (initial : validCells s = true) :
    launch v f s q = (SiteCache.expandAt v f 128 q.gate
      (SiteCache.nextCells v f true q.gate s) []).bind fun ys =>
        SiteCache.runAt v f q.expected ys ⟨0,q.steps⟩ := by
  let j := nextCells v f true q.gate (s.map ofCell)
  have k := expand_eq v f 128 q.gate j []
  have e : dec j = SiteCache.nextCells v f true q.gate s := by
    unfold j
    rw [nextCells_eq,initCells initial]
  rw [e] at k
  change (expandAt v f 128 q.gate j []).map decStack =
    SiteCache.expandAt v f 128 q.gate (SiteCache.nextCells v f true q.gate s) [] at k
  rw [← k]
  unfold launch
  dsimp only
  change ((expandAt v f 128 q.gate j []).bind _).map decoded = _
  cases expandAt v f 128 q.gate j [] with
  | none => rfl
  | some t => exact go_eq v f q.expected t ⟨0,q.steps⟩

theorem one_ok {v : Image} {idx : Index} {s : Cells} {q : Choice}
    (indexOK : refresh v idx = idx) (startEq : start v = s)
    (initial : validCells s = true)
    (ok : one v (fetchQuick v idx) s q = true) : runOne v (start v) q = true := by
  unfold one at ok
  have h := of_decide_eq_true ok
  rw [launch_eq _ _ _ _ initial, fetchQuick_eq indexOK, ← startEq] at h
  have initEq : SiteCache.expandAt v v.atKey 128 q.gate
        (SiteCache.nextCells v v.atKey true q.gate (start v)) [] =
      beginGate v q.gate := by
    rw [SiteCache.expand_eq]
    change expand v 128 q.gate (FilterStep.advanceFast v true q.gate (start v)) [] = _
    rw [FilterStep.advance_eq]
    rfl
  rw [initEq] at h
  cases h0 : beginGate v q.gate with
  | none => simp [h0] at h
  | some j =>
    rw [h0,Option.bind_some,SiteCache.run_eq,FilterStep.execute_eq] at h
    have t : finish v j ⟨0,q.steps⟩ = some ⟨q.expected,[]⟩ := by
      have e := Sparse.execute_ok h [] (by simp)
      simpa only [Sparse.extend,List.append_nil,Sparse.finish] using e
    have z := Sparse.expand_ok h0 (⟨0,q.steps⟩ : Cursor)
    rw [t] at z
    have y : test v 128 q.gate (advance v true q.gate (start v)) ⟨0,q.steps⟩ =
        some ⟨q.expected,[]⟩ := by
      change (test v 128 q.gate (advance v true q.gate (start v)) ⟨0,q.steps⟩).bind
        (finish v []) = _ at z
      have bind_some : ∀ a : Option Cursor, a.bind (finish v []) = a := by intro a; cases a <;> rfl
      rwa [bind_some] at z
    simp [runOne,y]

theorem batch {v : Image} {idx : Index} {s : Cells} {qs : List Choice}
    (indexOK : refresh v idx = idx) (startEq : start v = s)
    (initial : validCells s = true)
    (ok : every (one v (fetchQuick v idx) s) qs = true) :
    qs.all (runOne v (start v)) = true := by
  rw [e_eq,List.all_eq_true] at ok
  exact List.all_eq_true.mpr (fun q hq => one_ok indexOK startEq initial (ok q hq))

#print axioms segment
#print axioms batch
end NOTTKernel.Natural
end
