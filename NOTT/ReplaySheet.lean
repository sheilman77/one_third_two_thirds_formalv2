module

public import NOTT.ReplayCommon
public import NOTT.ReplayDelays
public import NOTT.ReplaySides
public import NOTT.ReplayCoeffs
meta import NOTT.ReplayCommon
meta import NOTT.ReplayDelays
meta import NOTT.ReplaySides
meta import NOTT.ReplayCoeffs

@[expose] public section

set_option backward.isDefEq.respectTransparency false

/- Every checked line combines admitted inequalities with nonnegative
   integer weights. Signed multipliers are restricted to identities. -/
namespace Insertion.Rows.Replay
open Rank Rank.One Finite Ideals Tree Certificate
set_option autoImplicit false
set_option maxRecDepth 32000
set_option maxHeartbeats 16000000
variable {d : List Nat} {r i j k n z : Nat} {D h : Int}

structure Packet where
  denom : Nat
  slack : Nat
  multiplicities : List Nat
  lines : List (List Nat)

def table (d : List Nat) (xs : List Nat) : Nat → Int :=
  let m := ((ideals d).zip xs).foldl
    (fun u t => u.insert t.1 (Int.ofNat t.2)) (∅ : Std.HashMap Nat Int)
  fun z => (m[z]?).getD 0

def sign (bit a : Nat) : Int := if bit=0 then ↑a else -↑a

def decode (d : List Nat) (r : Nat) (e : Option {f // Counts d f})
    (u : List Nat) : Option (Voucher d r) :=
  if u.headD 0 < 24 then basic d r u
  else if u.headD 0 < 28 then lateRows d r u
  else if u.headD 0 < 33 then sides d r u
  else match u with
    | [33,z,b,a] => some (flow d r z (sign b a))
    | [34,z,b,a] => do
      let q ← e
      if m : z ∈ ideals d then
        some (tag2 (BalanceRule.event q.property m (sign b a)))
      else none
    | _ => none

abbrev Parts (d : List Nat) (r : Nat) := List (Nat × Voucher d r)

def parse (d : List Nat) (r : Nat) (p : Packet) : Option (Parts d r) :=
  let e := if p.multiplicities.isEmpty then none else counts d (table d p.multiplicities)
  p.lines.mapM fun line => do
    let w::u := line | none
    let y ← decode d r e u
    some (w,y)

def terms (b : Parts d r) : List (Int × Form) :=
  b.map fun ⟨x,v⟩ => (↑x,v.val)

theorem licensed (b : Parts d r) (p : Int × Form) (m : p ∈ terms b) :
    0≤p.1 ∧ Rules d r p.2 := by
  obtain ⟨⟨w,x⟩,_,rfl⟩ := List.mem_map.mp m
  exact ⟨Int.ofNat_nonneg _,x.property⟩

structure Approved (d : List Nat) (r : Nat) where
  sheet : Sheet
  accept : Supports (Rules d r) sheet
  pos : 0<sheet.denominator
  strict : 0<sheet.slack
  weights : ∀ y ∈ sheet.rows, 0≤y.weight
  used : ∃ y ∈ sheet.rows, 0<y.weight
  legal : ∀ f ∈ sheet.columns, f.fits d

def inspect (d : List Nat) (r : Nat) (p : Packet) : Option (Approved d r) := do
  let b ← parse d r p
  let g := mix (terms b)
  let y := pack (collect g)
  let cols := columns d
  if q : (0:Int)<↑p.denom ∧ (0:Int)<↑p.slack ∧
       (∀ f ∈ cols, f.fits d) ∧ same (checkedRow cols y) g=true then
    some ⟨⟨cols,[y],↑p.denom,↑p.slack⟩, by
      intro v m _
      have h := List.mem_singleton.mp m
      subst v
      exact ⟨terms b,licensed b,(same_iff ..).mp q.2.2.2⟩,
      q.1,q.2.1,by
        intro v m
        have h := List.mem_singleton.mp m
        subst v
        exact Int.le_of_lt Int.zero_lt_one,
      ⟨y,List.mem_singleton_self _,Int.zero_lt_one⟩,q.2.2.1⟩
  else none

def Approved.charges (a : Approved d r) := fees d a.sheet.rounded a.sheet.columns

def Approved.numbers (a : Approved d r) :=
  let row := a.sheet.rounded
  row.term::a.sheet.columns.map row.coeff

theorem Approved.numeric (a : Approved d r) (p : Cleared d r a.charges) :
    Numeric d r a.sheet :=
  ⟨a.pos,a.strict,a.weights,a.used,a.legal,p⟩

#eval (inspect [0,0,1] 7 ⟨100,1,[],[[1,1,0]]⟩).map Approved.numbers
#eval (inspect [0,0,1] 7 ⟨100,1,[],[[1,15]]⟩).isSome
#print axioms Insertion.Rows.Replay.inspect
#print axioms Insertion.Rows.Replay.Approved.numeric
end Insertion.Rows.Replay
