import NOTT.LinearRules
import NOTT.EarlierMask
import NOTT.RankRows
import NOTT.RootGoal
set_option backward.isDefEq.respectTransparency false

/- Semantics of a branch, and the link from exact signed combinations
   to the global theorem. -/
namespace Insertion.Rows
open Rank Rank.One Finite Ideals Classical Tree Certificate
noncomputable section
set_option autoImplicit false
set_option maxRecDepth 32000
set_option maxHeartbeats 12000000
variable {d : List Nat} {r n i j k z : Nat}

structure Scene (d : List Nat) (r : Nat) where
  α : Type
  R : α → α → Prop
  A : List α
  L : List (α → Int)
  g : Nat → α
  roster : Roster A
  prof : Ranked.Profile R A.length L g
  reduced : Ordinal.Reduced R
  many : 40 ≤ A.length
  small : d.length ≤ 11
  shape : word (digit R g) d.length=d
  mode : Tree.Valid (digit R g) A.length d.length r

namespace Scene
variable (s : Scene d r)

abbrev N := (↑s.L.length:Int)
abbrev K := s.A.length
abbrev D := Tree.named s.g d.length
abbrev labels (i : Nat) := members s.g d.length i
def start (z : Nat) := remaining s.R s.A s.K s.L (rest (s.labels z))
def stop (z : Nat) := exterior s.R s.A s.K s.L s.D (rest (s.labels z))
def H (i : Nat) := mean s.L (s.g i)+s.N
def wait (i : Nat) := W s.R s.L (s.g i)
def data : Values
  | .total => s.N
  | .field f => tally s.L (fun p => record s.R s.g d.length p f)
  | .start z => s.start z
  | .stop z => s.stop z

theorem world : World s.R s.A s.K s.L :=
  ⟨s.prof.hyp.strict,s.roster,rfl,s.prof.hyp.lists⟩

theorem room : d.length≤s.K := Nat.le_trans s.small (Nat.le_trans (by decide : 11≤40) s.many)

theorem valid (h : i<d.length) : i<s.K := Nat.lt_of_lt_of_le h s.room

theorem letter (h : i<d.length) : d.getD i 0=digit s.R s.g i := by
  have t := word_get (digit s.R s.g) h
  rwa [s.shape] at t

theorem count_rank (i : Nat) : s.data (.field (.rank i))=s.H i :=
  Score.rank_eq s.R s.D s.L (s.g i)

theorem count_last (i : Nat) : s.data (.field (.last i))=s.H i-s.wait i :=
  Score.last_eq s.R s.D s.L (s.g i)

theorem count_inv (i j : Nat) :
    s.data (.field (.inv i j))=(Law.ofPair s.L (s.g i) (s.g j)).P :=
  Score.earlier_eq s.R s.D s.L (s.g i) (s.g j)

theorem tally_row (I : List Field) (y : Line) :
    value s.data (checkedRow I y)=
      tally s.L (fun f => y.coeffs.atPoint I (record s.R s.g d.length f))-s.N*y.allowance := by
  rw [value,checkedRow,Finite.cons,mapped]
  simp only [Row.atPoint,plus s.L (fun _ => y.coeffs.term),const]
  rw [swap s.L I (fun f i => y.coeffs.coeff i*record s.R s.g d.length f i)]
  simp only [scale]
  change (y.coeffs.term-y.allowance)*s.N+
    tally I (fun i => y.coeffs.coeff i*s.data (.field i))=
      s.N*y.coeffs.term+tally I (fun i => y.coeffs.coeff i*s.data (.field i))-s.N*y.allowance
  rw [Int.sub_mul,Int.mul_comm y.coeffs.term,Int.mul_comm y.allowance]
  omega
end Scene

def Standard (P : Form → Prop) (d : List Nat) (r : Nat) :=
  ∀ s : Scene d r, ∀ f, P f → value s.data f≤0

def Supports (P : Form → Prop) (s : Sheet) :=
  ∀ y ∈ s.rows, 0<y.weight → ValidMix P (checkedRow s.columns y)

theorem admits {P : Form → Prop} {s : Sheet}
    (h : Standard P d r) (v : Supports P s) : Justified (d,r) s := by
  intro α R A L g w p q t k e m y i a
  let c : Scene d r := ⟨α,R,A,L,g,w,p,q,t,k,e,m⟩
  have z := (v y i a).sound (h c)
  rw [c.tally_row] at z
  exact Int.le_of_sub_nonpos z

theorem stage_one {α : Type} {R : α → α → Prop} {A : List α} {L : List (α → Int)}
    (ks : KahnSaks) (P : List Nat → Nat → Form → Prop)
    (sound : ∀ d r, Standard (P d r) d r)
    (certs : ∀ t ∈ target, t≠([0,0,2],3) →
      ∃ s, Numeric t.1 t.2 s ∧ Supports (P t.1 t.2) s)
    (o : Strict R) (w : Roster A) (l : Enumerates R (↑A.length) L)
    (ne : L≠[]) (nott : ¬Ordinal.Tight R) : Ordinal.Balanced L := by
  apply from_remaining ks _ o w l ne nott
  rintro ⟨d,r⟩ v z
  obtain ⟨s,a,b⟩ := certs _ v z
  exact closed a (admits (sound d r) b)

#check Insertion.Rows.stage_one
#print axioms Insertion.Rows.stage_one
end
end Insertion.Rows
