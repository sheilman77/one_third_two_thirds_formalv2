module
public import NOTT.KProof.Rapid
public import NOTT.KProof.FastBoard
public import NOTT.First

@[expose] public section
noncomputable section
set_option backward.isDefEq.respectTransparency false
set_option autoImplicit false
set_option maxRecDepth 64000
set_option maxHeartbeats 16000000
namespace NOTTKernel.Rapid
open Insertion Insertion.Finite Insertion.Ideals Insertion.Tree Insertion.Rows
open Insertion.Rows.Graph Insertion.Rows.Replay Insertion.Score.Check
open Insertion.Gate (Image Table Site)
open Natural (Val val neg zero filt every)
open SiteCache (Reader)

/- Keep the two columns together from the first pass, including the
root and the terminal bonus. This also removes the initial table input. -/
def scan (v : Image) : List Nat → State → State → State :=
  List.rec (motive := fun _ => State → State → State) (fun _ s => s)
    (fun y _ h t s =>
      let z := v.atKey y
      let src := bif Nat.beq y 0 then Val.mk 1 (Natural.pos v.root) (neg v.root) else zero
      Val.casesOn (totals t z.pred src.n src.p src.m) fun n p m =>
      let a := Val.mk n (Nat.add p (Nat.mul n (Natural.pos z.bonus))) (Nat.add m (Nat.mul n (neg z.bonus)))
      h (.cons y ⟨n,p,m⟩ t) (.cons y a s))
def first (v : Image) := scan v v.keys .nil .nil

def firstList (v : Image) (x : State) : List Nat :=
  bif v.merge then
    let u := filt (fun y => !(above (v.atKey y) (find y x))) (v.cone 0)
    filt (fun y => Natural.retain true v.last y u) v.gates
  else v.gates

/-- Negative contribution to a residual budget. The positive contribution
is just the positive part of the residual. -/
def stage (paid : Bool) (s : Site) : Nat :=
  Nat.add (neg s.rest) (bif paid then Natural.pos s.price else 0)

/-- Compare the two signed budgets by adding opposite signs on each
side. This leaves an inequality between natural numbers. -/
def budgetTest (paid : Bool) (z : Site) (t : Int) (y : Site) :=
  Nat.ble (Nat.add (Natural.pos z.rest) (Nat.add (neg t) (stage paid y)))
          (Nat.add (Natural.pos t) (Nat.add (Natural.pos y.rest) (stage paid z)))

def budgetOK (v : Image) (f : Reader) (paid : Bool) : Bool :=
  (f v.last).budget paid == 0 && every (fun y =>
    every (fun e : Nat × Int => budgetTest paid (f e.1) e.2 (f y)) (f y).pred) v.keys

def suffixOK (v : Image) (f : Reader) : Bool :=
  ((f v.last).rest == 0 && (budgetOK v f true || budgetOK v f false)) &&
    (!v.merge || every (fun y => Nat.beq (neg (f y).price) 0) v.keys)

/-- Match the selected gates against the mask list in one pass. -/
def sameGates : List Nat → List (Nat × Nat) → Bool :=
  List.rec (motive := fun _ => List (Nat × Nat) → Bool) List.isEmpty
    (fun x _ h xs => List.casesOn xs false fun p ps =>
      bif Nat.beq x p.1 then h ps else false)

theorem budgetTest_ok (paid : Bool) (z : Site) (t : Int) (y : Site) :
    budgetTest paid z t y = decide (z.budget paid ≤ t + y.budget paid) := by
  have mp (x : Int) : (Natural.pos x : Int) = max x 0 := by
    cases x <;> simp [Natural.pos] <;> omega
  apply Bool.eq_iff_iff.mpr
  rw [decide_eq_true_eq]
  have hz := Natural.int_eq z.rest
  have hy := Natural.int_eq y.rest
  have ht := Natural.int_eq t
  have pz := mp z.price
  have py := mp y.price
  cases paid <;>
    simp only [budgetTest,stage,Site.budget,Nat.ble_eq,Nat.add_eq,
      Bool.cond_true,Bool.cond_false] <;> omega

theorem suffixOK_eq (v : Image) (f : Reader) :
    suffixOK v f = Natural.validRestAt v f := by
  have h (x : Int) : Nat.beq (neg x) 0 = decide (0 ≤ x) := by
    apply Bool.eq_iff_iff.mpr
    rw [Nat.beq_eq,decide_eq_true_eq]
    cases x <;> simp [neg]
  simp only [suffixOK,budgetOK,Natural.validRestAt,Natural.enoughAt,budgetTest_ok,h]

theorem sameGates_eq (ks : List Nat) (qs : List (Nat × Nat)) :
    sameGates ks qs = true ↔ qs.map Prod.fst = ks := by
  induction ks generalizing qs with
  | nil => cases qs <;> simp [sameGates]
  | cons k ks ih =>
    cases qs with
    | nil => simp [sameGates]
    | cons q qs =>
      change (bif Nat.beq k q.1 then sameGates ks qs else false) = true ↔ _
      simp only [Bool.cond_eq_ite,Nat.beq_eq,List.map_cons,List.cons.injEq]
      split
      · rename_i e; simp [e,ih]
      · rename_i e; simp [Ne.symm e]

def ready (v : Image) (s : State) (qs : List (Nat × Nat)) : Bool :=
  let z := find v.last s
  suffixOK v v.atKey && Nat.ble z.m z.p &&
    sameGates (firstList v s) qs

def allSigns (v : Image) (x : State) (qs : List (Nat × Nat)) :=
  every (fun q => Nat.beq (run v v.atKey 128 q.1 x q.2) 1) qs

def certify (e : Evidence) (v : Image) (qs : List (Nat × Nat)) : Bool :=
  FastBoard.check e v .empty && ready v (first v) qs && allSigns v (first v) qs

def rootVal (v : Image) (y : Nat) :=
  bif Nat.beq y 0 then Val.mk 1 (Natural.pos v.root) (neg v.root) else zero
def accum (v : Image) (y : Nat) (t : State) :=
  let a := rootVal v y
  totals t (v.atKey y).pred a.n a.p a.m
def credit (a : Val) (q : Int) :=
  Val.mk a.n (Nat.add a.p (Nat.mul a.n (Natural.pos q))) (Nat.add a.m (Nat.mul a.n (neg q)))

theorem scan_cons (v : Image) (y : Nat) (l : List Nat) (t s : State) :
    scan v (y::l) t s =
      scan v l (.cons y (accum v y t) t) (.cons y (credit (accum v y t) (v.atKey y).bonus) s) := by
  simp only [scan,accum,rootVal,credit]

theorem credit_eq (a : Val) (q : Int) :
    val (credit a q) = Gate.seed true (val a) q := by
  rw [←Natural.seed_eq]
  simp only [credit,Bool.cond_true,Nat.mul_eq,Nat.mul_comm a.n]

variable {d : List Nat} {r : Nat} {h : Charges} {v : Image}
variable (p : Link d r h v) (g : OrderData d)
include p g in
theorem start_ok : Agree v (first v) v.start := by
  let F := fun y => (count d h 0 y,count d h 0 y*h.root+cost d h 0 y)
  have aux (l : List Nat) (order : l.Pairwise (· < ·))
      (subl : ∀ y ∈ l, y ∈ ideals d) (t s : State)
      (done : ∀ j ∈ ideals d, j ∉ l → read t j = F j ∧ read s j = v.get v.start j) :
      Agree v (scan v l t s) v.start := by
    induction l generalizing t s with
    | nil => exact fun j m => (done _ (p.keys ▸ m) (by simp)).2
    | cons y l ih =>
      obtain ⟨ge,ord⟩ := List.pairwise_cons.mp order
      have m := subl y (List.mem_cons_self ..)
      have early (i : Nat) (hi : i ∈ incoming d y) : read t (prev y i) = F (prev y i) := by
        obtain ⟨key,lt,_⟩ := g.edge y m i hi
        apply (done _ key ?_).1
        intro mem
        rcases List.mem_cons.mp mem with e|e
        · omega
        exact Nat.lt_asymm lt (ge _ e)
      have start : val (rootVal v y) = (Graph.delta 0 y,h.root*Graph.delta 0 y) := by
        by_cases b : y=0
        · subst y
          simp [rootVal,Natural.val_eq,Natural.int_eq,p.root,Graph.delta]
        simp [rootVal,Nat.beq_eq,Bool.cond_eq_ite,Graph.delta,b,Ne.symm b,Natural.zero,Natural.val_eq]
      have total : val (accum v y t) = F y := by
        unfold accum
        simp only [totals_ok,start]
        rw [p.gather (f:=read t) m (count d h 0)
          (fun j => count d h 0 j*h.root+cost d h 0 j) early]
        have e := g.first_fill h
        exact Prod.ext (e.ways y m).symm (e.pay y m).symm
      rw [scan_cons]
      apply ih ord (fun j hj => subl j (List.mem_cons_of_mem _ hj))
      intro j hj nj
      rw [cons_read,cons_read]
      by_cases e : j = y
      · subst j
        rw [ite_eq_left rfl,ite_eq_left rfl,credit_eq,total,(p.start g).atKey g m,
          p.bonus _ (p.key m)]
        exact ⟨rfl,by simp only [F,Gate.seed,ite_true,coords,OrderData.weights,OrderData.values,
          OrderData.initial,g.unpack m]⟩
      rw [ite_eq_right e,ite_eq_right e]
      exact done _ hj (by simp [nj,e])
  exact aux _ p.order (fun _ m => p.keys ▸ m) .nil .nil
    (fun j m no => False.elim (no (p.key m)))

include p g in
theorem firstList_ok : firstList v (first v) = v.firstGates (v.get v.start) := by
  have eq : (v.cone 0).filter (fun y => !(above (v.atKey y) (find y (first v)))) =
      (v.cone 0).filter (v.firstBad (v.get v.start)) := by
    apply List.filter_congr
    intro y m
    have a := (start_ok p g) _ (p.key ((p.in_cone g.start).mp m).1)
    unfold read at a
    rw [above_ok a,Bool.not_not]
    rfl
  simp only [firstList,Image.firstGates,Natural.f_eq,eq,Natural.retain,
    Natural.meetMask_eq,Natural.ex_eq,Gate.needed]

include p g in
theorem verifyFirst (last : h.price (top d)=0) {qs : List (Nat × Nat)}
    (head : ready v (first v) qs = true) (checks : allSigns v (first v) qs = true) :
    OrderData.Tests r h g := by
  simp only [ready,firstList_ok p g,Bool.and_eq_true,Nat.ble_eq,sameGates_eq,suffixOK_eq] at head
  obtain ⟨⟨rest,pos⟩,all⟩ := head
  simp only [Natural.validRestAt,Natural.enoughAt,Natural.e_eq] at rest
  have suf : v.validRest = true := rest
  have sign : 0 ≤ (v.get v.start v.last).2 := by
    have hl : v.last ∈ v.keys := p.endKey.symm ▸ p.key g.final
    rw [←start_ok p g _ hl,read,Natural.val_eq]
    omega
  apply p.first_of g last suf sign
  intro z hz
  rw [←all] at hz
  obtain ⟨q,mem,eq⟩ := List.mem_map.mp hz
  simp only [allSigns,Natural.e_eq,List.all_eq_true,Nat.beq_eq] at checks
  apply run_ok p g last suf 128 z (p.start g) (start_ok p g) q.2
  rw [←eq,checks q mem]
  decide

#print axioms verifyFirst
end NOTTKernel.Rapid
namespace NOTTKernel.FastBoard
open Insertion Insertion.Tree Insertion.Rows Insertion.Rows.Graph Insertion.Rows.Replay
open Insertion.Gate (Image Choice Site)
open Insertion.Certificate
open NOTTKernel.SiteCache
open NOTTKernel.Natural (filt every ex f_eq e_eq ex_eq)

theorem certified (e : Evidence) {v : Image} {qs : List (Nat × Nat)}
    (ok : Rapid.certify e v qs = true) : Impossible e.key := by
  simp only [Rapid.certify,Bool.and_eq_true] at ok
  obtain ⟨⟨board,head⟩,signs⟩ := ok
  have idxOK : refresh v .empty = .empty := rfl
  unfold check at board
  cases hb : readParts e.key.1 e.key.2 e.packet with
  | none => simp [hb] at board
  | some b =>
    simp only [hb, Bool.and_eq_true, beq_iff_eq, decide_eq_true_eq] at board
    obtain ⟨⟨⟨⟨⟨pos,strict⟩,sup⟩,s⟩,ht⟩,hl⟩ := board
    have link := links_ok idxOK s hl
    have st := orderCheck_ok (link.keys ▸ link.order) s
    obtain ⟨a, eq⟩ := approve e.packet b st pos strict sup
    have bound : Link e.key.1 e.key.2 a.charges v := by
      rw [Approved.charges,eq]
      rw [←rounded_eq,←together_eq]
      exact link
    have ht' : a.charges.price (top e.key.1) = 0 := by
      rw [Approved.charges,eq]
      rw [←rounded_eq,←together_eq]
      exact ht
    have q := Rapid.verifyFirst bound st ht' head signs
    have num := a.numeric (st.clear ht' q)
    intro α R A L g
    exact closed num (admits (rules _ _) a.accept)

#print axioms certified
end NOTTKernel.FastBoard
end

