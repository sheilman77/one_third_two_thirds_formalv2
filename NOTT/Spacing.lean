import NOTT.BaseCurve
import NOTT.SinglePrice
import NOTT.Groups

/- One proof for the two kinds of spacing panels. Coefficients of
   the target are in ten-thousandths. The input price and wait
   multiplier share the integer scale of the row. -/
namespace Insertion.Spacing
open Grid Coverage Rank Rank.One Finite Tables
set_option autoImplicit false
set_option maxHeartbeats 8000000
set_option maxRecDepth 24000

structure Goal where
  minimum : Int
  C : Int
  B : Int

structure Entry where
  d : Offer
  M : Int
  l : Int
  r : Int
  j : Int

def grid (p : Entry) := Grid.panel p.l p.r (max p.d.B.length p.j.toNat)
def slack (t : Goal) (p : Entry) := 10000*p.M-t.B*p.d.A

def fits (g : Grid) (z : Chord) (t : Int) : Bool :=
  decide (10000*g.den*t ≤ z.x ∧ 10000*g.den*t ≤ z.y)

def cost (p : Entry) :=
  let g := grid p
  g.minusCost p.d.U (g.charges p.d 0).1

def test (t : Goal) (p : Entry) : Bool :=
  let g := grid p
  let k := slack t p
  decide (0 < p.d.A ∧ 0 < p.M ∧ 0 ≤ t.B ∧ 0 ≤ k) && p.d.Standard &&
  (g.charges p.d 0).2 &&
    if p.j < 0 then
      fits g (Chord.mul 10000 (cost p)) (p.d.A*t.C-k*t.minimum)
    else
      let z := g.basis p.j.toNat
      z.2 && fits g ((Chord.mul (2*t.B) (cost p)).add (Chord.mul k z.1)) (2*p.M*t.C)

def Valid (a : Law) (W : Int) (p : Entry) : Prop :=
  (grid p).Inside a → p.d.Standard=true →
    p.d.U*a.S ≤ p.d.A*a.D-p.M*W+a.expense p.d 0

def Result (a : Law) (W : Int) (t : Goal) : Prop :=
  t.minimum*a.S ≤ W → t.C*a.S+t.B*W ≤ 10000*a.D

variable {a : Law} {W : Int} {p : Entry} {t : Goal}

theorem row (h : (grid p).Inside a) (l : a.Local)
    (v : Valid a W p) (ok : test t p=true) : Result a W t := by
  intro low
  simp only [test,Bool.and_eq_true,decide_eq_true_eq] at ok
  obtain ⟨⟨⟨⟨ha,hm,hb,hk⟩,std⟩,ck⟩,b⟩ := ok
  have z : (grid p).Lower a (p.d.A*a.D-p.M*W) (cost p) :=
    subtract h (charges_ok h ck) (v h std)
  split at b
  · have k := lower_mul z (by decide : (0:Int)≤10000)
    obtain ⟨f,g⟩ := of_decide_eq_true b
    have key := extract h k f g
    have mul := Int.mul_le_mul_of_nonneg_left low hk
    apply Int.le_of_mul_le_mul_left _ ha
    rw [show p.d.A*(t.C*a.S+t.B*W) =
        (p.d.A*t.C-slack t p*t.minimum)*a.S+slack t p*(t.minimum*a.S)
        -slack t p*W+10000*p.M*W by unfold slack;ipoly,
        show p.d.A*(10000*a.D)=10000*(p.d.A*a.D-p.M*W)+10000*p.M*W by ipoly]
    omega
  · obtain ⟨dec,k⟩ := Bool.and_eq_true_iff.mp b
    have q := lower_add (lower_mul z (by omega : 0 ≤ 2*t.B))
      (lower_mul (basis_ok h l dec) hk)
    obtain ⟨f,g⟩ := of_decide_eq_true k
    have key := extract h q f g
    apply Int.le_of_mul_le_mul_left _ (Int.mul_pos (show (0:Int) < 2 by decide) hm)
    rw [show 2*p.M*(t.C*a.S+t.B*W)=2*p.M*t.C*a.S+2*p.M*t.B*W by ipoly,
      show 2*p.M*(10000*a.D)=2*t.B*(p.d.A*a.D-p.M*W)+slack t p*(2*a.D)+
        2*p.M*t.B*W by unfold slack;ipoly]
    omega

def check {α : Type} (t : Goal) (toEntry : α → Entry) (L : List α) :=
  chain (fun p => grid (toEntry p)) 42000 1000 L &&
    L.all (fun p => test t (toEntry p))

theorem cover {α : Type} {toEntry : α → Entry} {L : List α} (s : a.Setup)
    (l : a.Local) (r : 1000*a.P ≤ 42000*a.b)
    (ok : check t toEntry L=true)
    (v : ∀ p ∈ L, Valid a W (toEntry p)) : Result a W t := by
  obtain ⟨k,b⟩ := Bool.and_eq_true_iff.mp ok
  obtain ⟨p,f,h⟩ := select s k (begin_at s) r
  exact row h l (v p f) (List.all_eq_true.mp b p f)

structure Solo where
  src : NOTT.Row × Int
  l : Int
  r : Int
  j : Int

def solo (q : Solo) : Entry := ⟨singlePrice q.src.1,q.src.1.M,q.l,q.r,q.j⟩

theorem single {α : Type} {R : α → α → Prop} {N : Int}
    {L : List (α → Int)} {x y : α} {q : Solo}
    (ord : Strict R) (ls : Enumerates R (N+1) L) (ne : x ≠ y)
    (m : q.src ∈ NOTT.entries) :
    Valid (Law.ofPair L x y) (max (Rank.One.W R L x) (Rank.One.W R L y)) (solo q) := by
  intro h std
  have u := all_single ord ls ne (r:=q.src.1) (o:=q.src.2) m
  have k := Law.expected h.law std (.inl rfl) 0
  have z : tally (Law.ofPair L x y).vals (solo q).d.price =
      tally L (fun f => (singlePrice q.src.1).price (V x y f)) := by
    simp only [Law.ofPair,mapped,solo]
  rw [z,Int.zero_mul] at k
  change (solo q).M * max (Rank.One.W R L x) (Rank.One.W R L y) ≤ _ at u
  omega

def joint (p : Panel) : Entry := ⟨p.d,2*p.row.fees.wx,p.left,p.d.right,p.aux⟩

def jointForm (p : Panel) :=
  decide (p.row.fees=⟨0,0,0,p.row.fees.wx,p.row.fees.wx,0,0,0,0⟩)

theorem joint_ok {q : Pair} {p : Panel} (u : Paid q) (h : p ∈ panels)
    (e : jointForm p=true) : Valid q.law (q.wx+q.wy) (joint p) := by
  intro g _
  have v := u p h (upper g (Int.le_refl _))
  have f := of_decide_eq_true e
  unfold Pair.Priced at v
  rw [f] at v
  simp only [Pair.balance,Int.zero_mul] at v
  simp only [joint,Int.mul_add]
  omega

#print axioms Insertion.Spacing.cover
#print axioms Insertion.Spacing.single
#print axioms Insertion.Spacing.joint_ok
end Insertion.Spacing
