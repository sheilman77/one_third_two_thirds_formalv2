module
public import NOTT.KProof.NaturalStart
public import NOTT.GateSound

@[expose] public section
noncomputable section
set_option backward.isDefEq.respectTransparency false
set_option autoImplicit false
set_option maxRecDepth 64000
set_option maxHeartbeats 16000000
namespace NOTTKernel.Rapid
open Insertion Insertion.Finite Insertion.Ideals Insertion.Tree Insertion.Rows
open Insertion.Rows.Graph Insertion.Rows.Replay Insertion.Score.Check
open Insertion.Gate (Image Pair Table Site)
open Natural (Val val pos neg zero filt every retain)
open SiteCache (Reader)

/- Store coordinates by ideal mask. Carry the full current column in t and
the column selected by the proof bit in a. This lets each incoming edge
read the full value once, even when the next node uses a difference. -/
inductive State where
  | nil
  | cons (k : Nat) (a : Val) (s : State)

def find (i : Nat) : State → Val :=
  State.rec (motive := fun _ => Val) zero (fun k v _ h => bif Nat.beq i k then v else h)
def preds (f : Reader) (g y : Nat) :=
  filt (fun a => Nat.beq (Nat.land a.1 g) g) (f y).pred

def totals (t : State) :
    List (Nat × Int) → Nat → Nat → Nat → Val :=
  List.rec (motive := fun _ => Nat → Nat → Nat → Val) Val.mk (fun e _ h n p m =>
    Val.casesOn (find e.1 t) fun i j k =>
    h (Nat.add n i) (Nat.add p (Nat.add j (Nat.mul i (pos e.2))))
      (Nat.add m (Nat.add k (Nat.mul i (neg e.2)))))

structure Pass where
  out : State
  bad : List Nat
def traverse (f : Reader) (b : Bool) (g : Nat) (s : State) :
    List Nat → State → State → List Nat → Pass :=
  List.rec (motive := fun _ => State → State → List Nat → Pass) (fun _ a ys => ⟨a,ys⟩)
    (fun y _ h t a ys =>
      Val.casesOn (find y s) fun n p m =>
      let z := f y
      Val.casesOn (totals t (preds f g y) 0 (Nat.mul n (pos z.price)) (Nat.mul n (neg z.price))) fun i j k =>
      let full := Val.mk (Nat.add i n) (Nat.add j p) (Nat.add k m)
      let out := bif b then full else Val.mk i j k
      Val.casesOn out fun a1 a2 a3 =>
      let above := Nat.beq (neg z.price) 0 && Nat.ble (Nat.add a3 (Nat.mul (neg z.rest) a1)) (Nat.add a2 (Nat.mul (pos z.rest) a1))
      h (.cons y full t) (.cons y out a) (bif above then ys else y::ys))
def nextCells (_v : Image) (f : Reader) (b : Bool) (g : Nat) (s : State) : Pass :=
  traverse f b g s (f g).above .nil .nil []
def quiet (l : Nat) (s : State) (y : Nat) :=
  Nat.beq y l || (Nat.beq (find y s).n 0 && Nat.beq (find y s).m (find y s).p)
def visit (f : Nat → State → Nat → Nat) (s : State) : List Nat → Nat → Nat :=
  List.rec (motive := fun _ => Nat → Nat) (fun a => a)
    (fun y _ r a => bif Nat.beq a 0 then 0 else r (f y s a))
def node (v : Image) (f : Reader) (rec : Nat → State → Nat → Nat)
    (g : Nat) (p : Pass) (a : Nat) : Nat :=
  Pass.casesOn p fun s u =>
    let z := find v.last s
    bif Nat.ble z.m z.p then
      bif u.isEmpty || (!v.merge && every (quiet v.last s) (f g).above) then a
      else visit rec s (filt (fun y => retain v.merge v.last y u.reverse) (f g).above) a
    else 0
/-- Each gate has a low-bit-first proof word with a high sentinel.
Zero signals failure. No bit can bypass the sign test. -/
def run (v : Image) (f : Reader) : Nat → Nat → State → Nat → Nat :=
  Nat.rec (motive := fun _ => Nat → State → Nat → Nat) (fun _ _ _ => 0)
    (fun _ r g s a => node v f r g (nextCells v f (Nat.beq (Nat.land a 1) 1) g s) (Nat.shiftRight a 1))

def read (x : State) (y : Nat) := val (find y x)
def Agree (v : Image) (x : State) (t : Table) :=
  ∀ y ∈ v.keys, read x y = v.get t y

theorem cons_read (x : State) (k : Nat) (a : Val) (y : Nat) :
    read (.cons k a x) y = if y = k then val a else read x y := by
  change val (bif Nat.beq y k then a else find y x) = _
  simp only [Bool.cond_eq_ite,Nat.beq_eq]
  split <;> rfl

theorem totals_ok (t : State) (es : List (Nat × Int)) (a : Val) :
    val (totals t es a.n a.p a.m) =
      es.foldl (fun u e => Gate.add u (read t e.1) e.2) (val a) := by
  induction es generalizing a with
  | nil => rfl
  | cons e es ih =>
    rw [List.foldl_cons]
    unfold read
    simp only [totals]
    cases find e.1 t with
    | mk i j k =>
      rw [←Natural.add_eq]
      exact ih ⟨a.n + i,a.p + (j + i * Natural.pos e.2),a.m + (k + i * neg e.2)⟩

variable {d : List Nat} {r y : Nat} {h : Charges} {v : Image}
variable {s : Transfer.State (Vertex d)} {t : Table}
variable (p : Link d r h v) (g : OrderData d)

def delta (f : Reader) (z y : Nat) (a : Val) (x : State) :=
  totals x (preds f z y) 0 (Nat.mul a.n (pos (f y).price)) (Nat.mul a.n (neg (f y).price))

include p g in
theorem delta_ok (w : Represents v t s) (z : Vertex d) (m : y ∈ ideals d)
    (u : sub z.val y) (x : State) (a : Val) (ha : val a = v.get t y)
    (early : ∀ j ∈ ideals d, j < y → read x j = v.get (v.advance true z.val t) j) :
    val (delta v.atKey z.val y a x) = v.get (v.advance false z.val t) y := by
  have wf := p.advance g w z false
  have wt := p.advance g w z true
  let F := fun j => Gate.includeOld v false z.val t j (v.get (v.advance false z.val t) j)
  have eqF (j : Nat) (hj : j ∈ ideals d) : F j = coords g (move g h z s true) j := by
    unfold F
    rw [wf.atKey g hj]
    exact include_eq w g h z false hj
  have fold (es : List (Nat × Int))
      (ms : ∀ e ∈ es, e.1 ∈ ideals d ∧ e.1 < y) (a0 : Gate.Pair) :
      (es.filter (fun e => Nat.beq (Nat.land e.1 z.val) z.val)).foldl
        (fun b e => Gate.add b (read x e.1) e.2) a0 =
      es.foldl (fun b e => Gate.add b (F e.1) e.2) a0 := by
    induction es generalizing a0 with
    | nil => rfl
    | cons e es ih =>
      obtain ⟨hj,lt⟩ := ms _ (List.mem_cons_self ..)
      have tail := ih (fun k hk => ms k (List.mem_cons_of_mem _ hk))
      have subeq : Nat.beq (Nat.land e.1 z.val) z.val = true ↔ sub z.val e.1 := by
        rw [Nat.beq_eq]; rfl
      simp only [List.filter_cons,subeq,List.foldl_cons]
      split
      · rw [List.foldl_cons,tail,eqF _ hj,early _ hj lt,wt.atKey g hj]
      · rename_i outside
        rw [tail,eqF _ hj,move_out g h z s true hj outside]
        simp [Gate.add]
  have ms : ∀ e ∈ (v.atKey y).pred, e.1 ∈ ideals d ∧ e.1 < y := by
    rw [p.pred _ (p.key m),incomingCost]
    intro e he
    obtain ⟨i,hi,rfl⟩ := List.mem_map.mp he
    exact ⟨(g.edge y m i hi).1,(g.edge y m i hi).2.1⟩
  rw [wf.atKey g m,←p.adjust g w z false m u (v.advance false z.val t)
    (fun j hj _ => wf.atKey g hj)]
  let a0 := Val.mk 0 (Nat.mul a.n (pos (v.atKey y).price)) (Nat.mul a.n (neg (v.atKey y).price))
  have seed : val a0 = Gate.seed false (v.get t y) (v.atKey y).price := by
    rw [←ha,←Natural.seed_eq]
    simp only [a0,Bool.cond_false,Nat.mul_eq,Nat.mul_comm a.n]
  unfold delta preds
  rw [totals_ok x _ a0,Natural.f_eq,fold _ ms,seed]
  rfl

def above (z : Site) (a : Val) :=
  Nat.beq (neg z.price) 0 && Nat.ble (Nat.add a.m (Nat.mul (neg z.rest) a.n))
    (Nat.add a.p (Nat.mul (pos z.rest) a.n))

theorem above_ok {a : Val} (ha : val a = v.get t y) :
    above (v.atKey y) a = !v.bad t y := by
  have e : (v.atKey y).rest * (a.n : Int) =
      ↑(Natural.pos (v.atKey y).rest) * (a.n : Int) - ↑(neg (v.atKey y).rest) * (a.n : Int) := by
    rw [← Int.sub_mul,Natural.int_eq]
  have nr : (v.atKey y).price < 0 ↔ neg (v.atKey y).price ≠ 0 := by
    cases (v.atKey y).price <;> simp [neg]
  apply Bool.eq_iff_iff.mpr
  simp only [above,Image.bad,←ha,Natural.val_eq,Bool.or_eq_true,Bool.and_eq_true,
    Bool.not_eq_true',Bool.eq_false_iff,Ne,Nat.ble_eq,Nat.beq_eq,decide_eq_true_eq,
    Nat.add_eq,Nat.mul_eq]
  rw [e,nr]
  omega

def select (b : Bool) (a u : Val) : Val := bif b then Natural.plus u a else u

theorem traverse_cons (f : Reader) (b : Bool) (z y : Nat) (s x o : State)
    (l ys : List Nat) :
    traverse f b z s (y::l) x o ys =
    let a := find y s
    let u := delta f z y a x
    let w := select b a u
    traverse f b z s l (.cons y (Natural.plus u a) x) (.cons y w o)
      (bif above (f y) w then ys else y::ys) := by
  simp only [traverse,delta,select,Natural.plus,above]

include p g in
theorem next_ok (w : Represents v t s) (z : Vertex d) (b : Bool)
    {x : State} (agr : Agree v x t) :
    Agree v (nextCells v v.atKey b z.val x).out (v.advance b z.val t) ∧
    (nextCells v v.atKey b z.val x).bad.reverse =
      (v.cone z.val).filter (v.bad (v.advance b z.val t)) := by
  let T := fun c => v.advance c z.val t
  let done := fun (l : List Nat) (o : State) (c : Bool) =>
    ∀ j ∈ ideals d, j ∉ l → read o j = v.get (T c) j
  have aux (l : List Nat) (order : l.Pairwise (· < ·))
      (subl : ∀ j ∈ l, j ∈ v.cone z.val) (acc o : State) (ys : List Nat)
      (ha : done l acc true) (ho : done l o b) :
      Agree v (traverse v.atKey b z.val x l acc o ys).out (T b) ∧
      (traverse v.atKey b z.val x l acc o ys).bad.reverse =
        ys.reverse ++ l.filter (v.bad (T b)) := by
    induction l generalizing acc o ys with
    | nil =>
      refine ⟨fun j m => ho j (p.keys ▸ m) (by simp),?_⟩
      exact (List.append_nil ys.reverse).symm
    | cons y l ih =>
      obtain ⟨ge,ord⟩ := List.pairwise_cons.mp order
      obtain ⟨m,u⟩ := (p.in_cone z.property).mp (subl y (List.mem_cons_self ..))
      let a := find y x
      let q := delta v.atKey z.val y a acc
      have eqA : val a = v.get t y := agr _ (p.key m)
      have eqQ : val q = v.get (T false) y := by
        apply delta_ok p g w z m u acc a eqA
        intro j hj lt
        apply ha j hj
        intro mem
        rcases List.mem_cons.mp mem with rfl|mem
        · omega
        exact Nat.lt_asymm lt (ge j mem)
      have eqF : val (Natural.plus q a) = v.get (T true) y := by
        have he := include_eq w g h z false m
        rw [←(p.advance g w z false).atKey g m] at he
        simp only [Gate.includeOld,(below ..).mpr u,Bool.not_true,Bool.false_or,
          Bool.false_eq_true,ite_false] at he
        rw [Natural.plus_eq,eqA,eqQ]
        unfold T
        rw [(p.advance g w z true).atKey g m,Int.add_comm,Int.add_comm (v.get _ _).2]
        exact he
      have eqB : val (select b a q) = v.get (T b) y := by
        cases b
        · exact eqQ
        · exact eqF
      have extend {c : Bool} {s0 : State} {a0 : Val}
          (old : done (y::l) s0 c) (e : val a0 = v.get (T c) y) :
          done l (.cons y a0 s0) c := by
        intro j hj nj
        rw [cons_read]
        split
        · subst j; exact e
        · exact old _ hj (by simp [*])
      rw [traverse_cons]
      let newYs := bif above (v.atKey y) (select b a q) then ys else y::ys
      have res := ih ord (fun j hj => subl j (List.mem_cons_of_mem _ hj))
        _ _ newYs (extend ha eqF) (extend ho eqB)
      refine ⟨res.1,res.2.trans ?_⟩
      unfold newYs
      rw [above_ok eqB]
      cases he : v.bad (T b) y <;> simp [he]
  have empty (c : Bool) : done (v.cone z.val) .nil c := by
    intro j hj no
    unfold T
    rw [(p.advance g w z c).atKey g hj,move_out g h z s c hj
      (fun u => no ((p.in_cone z.property).mpr ⟨hj,u⟩))]
    rfl
  exact aux _ (p.ordered z.property) (fun _ hj => hj) .nil .nil [] (empty true) (empty b)

theorem visit_zero (f : Nat → State → Nat → Nat) (x : State) (l : List Nat) :
    visit f x l 0 = 0 := by cases l <;> rfl

theorem visited {f : Nat → State → Nat → Nat} {x : State} {l : List Nat} {a : Nat}
    (ok : visit f x l a ≠ 0) (mem : y ∈ l) : ∃ i, f y x i ≠ 0 := by
  induction l generalizing a with
  | nil => contradiction
  | cons j l ih =>
    have tail : visit f x l (f j x a) ≠ 0 := by
      change (bif Nat.beq a 0 then 0 else visit f x l (f j x a)) ≠ 0 at ok
      rw [Bool.cond_eq_ite] at ok
      split at ok
      · contradiction
      exact ok
    rcases List.mem_cons.mp mem with rfl|m
    · exact ⟨a,fun e => tail (by rw [e,visit_zero])⟩
    exact ih tail m

include p in
theorem node_ok (last : h.price (top d) = 0) (suf : v.validRest = true)
    (z : Vertex d) (w : Represents v t s) (c : Concentrated z s)
    (x : State) (agr : Agree v x t) (u : List Nat) (hu : u.reverse = (v.cone z.val).filter (v.bad t))
    (f : Nat → State → Nat → Nat) (a : Nat) (ok : node v v.atKey f z.val ⟨x,u⟩ a ≠ 0)
    (ih : ∀ j : Vertex d, ∀ i, f j.val x i ≠ 0 →
      Witness (g.net h) j ((g.net h).diff j s) ∨ Witness (g.net h) j ((g.net h).step j s)) :
    Witness (g.net h) z s := by
  simp only [node,Bool.cond_eq_ite,Nat.ble_eq] at ok
  split at ok
  case isFalse => contradiction
  rename_i topOK
  have base := p.sign g w (by
    have hl : v.last ∈ v.keys := p.endKey.symm ▸ p.key g.final
    rw [←agr _ hl,read,Natural.val_eq]
    omega)
  by_cases stop : (!v.merge && every (quiet v.last x) (v.atKey z.val).above) = true
  · have q := (Bool.and_eq_true_iff.mp stop).2
    rw [Natural.e_eq,List.all_eq_true] at q
    apply empty_steps (g.graded last).1 base (p.still g w z c ?_)
    rw [Image.still,List.all_eq_true]
    intro j m
    have e := q j m
    rw [←agr _ (p.key ((p.in_cone z.property).mp m).1)]
    simp only [quiet,read,Natural.val_eq,Bool.or_eq_true,Bool.and_eq_true,beq_iff_eq,
      Prod.mk.injEq,Nat.beq_eq] at e ⊢
    omega
  apply decide_child (C:=fun j => rest v j.val) base
  · intro j q; exact p.potential g suf j q
  intro j l ne dirty
  apply p.covered g last suf w z j base l ne dirty
  intro child mem
  simp only [Image.kids] at mem
  rw [←hu] at mem
  split at mem
  · contradiction
  rename_i notEmpty
  have neU : u.isEmpty ≠ true := fun e => notEmpty (by rw [List.isEmpty_iff.mp e];rfl)
  rw [ite_eq_right (fun h => Or.elim (Bool.or_eq_true_iff.mp h) neU stop)] at ok
  simp only [Natural.f_eq,Natural.retain,Natural.ex_eq,Natural.meetMask_eq,Bool.cond_eq_ite] at ok
  simp only [Gate.needed,Bool.cond_eq_ite,Image.cone] at mem
  obtain ⟨i,hi⟩ := visited ok mem
  exact ih child i hi

include p in
theorem run_ok (last : h.price (top d) = 0) (suf : v.validRest = true)
    (k : Nat) (z : Vertex d) (w : Represents v t s) {x : State} (agr : Agree v x t)
    (a : Nat) (ok : run v v.atKey k z.val x a ≠ 0) :
    Witness (g.net h) z ((g.net h).diff z s) ∨ Witness (g.net h) z ((g.net h).step z s) := by
  induction k generalizing z s t x a with
  | zero => exact False.elim (ok rfl)
  | succ k ih =>
    let b := Nat.beq (Nat.land a 1) 1
    let out := nextCells v v.atKey b z.val x
    obtain ⟨agree,bad⟩ := next_ok p g w z b agr
    have cert : Witness (g.net h) z (move g h z s b) := by
      apply node_ok p g last suf z (p.advance g w z b) (concentrated g h z s b)
        out.out agree out.bad bad (run v v.atKey k) (Nat.shiftRight a 1) ok
      intro j i hi
      exact ih j (p.advance g w z b) agree i hi
    unfold move at cert
    split at cert
    · exact Or.inr cert
    exact Or.inl cert

#print axioms run_ok
end NOTTKernel.Rapid
end
