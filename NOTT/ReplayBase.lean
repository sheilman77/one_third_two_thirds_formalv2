import NOTT.StageOne
set_option backward.isDefEq.respectTransparency false
/- Each successful decoder returns a row with its rule derivation.
   The parser is free to reject a malformed certificate. -/
namespace Insertion.Rows.Replay
open Rank Rank.One Finite Ideals Tree Certificate
set_option autoImplicit false
set_option maxRecDepth 32000
set_option maxHeartbeats 16000000
variable {d : List Nat} {r i j k n z : Nat} {D h : Int}

abbrev Voucher (d : List Nat) (r : Nat) := { f : Form // Rules d r f }

def tag0 {f : Form} (q : Ordinary d f) : Voucher d r :=
  ⟨f,Or.inl (Or.inl (q))⟩

def tag1 {f : Form} (q : SpanRule d r f) : Voucher d r :=
  ⟨f,Or.inl (Or.inr (Or.inl (q)))⟩

def tag2 {f : Form} (q : BalanceRule d r f) : Voucher d r :=
  ⟨f,Or.inl (Or.inr (Or.inr (Or.inl (q))))⟩

def tag3 {f : Form} (q : MinRule d r f) : Voucher d r :=
  ⟨f,Or.inl (Or.inr (Or.inr (Or.inr (Or.inl (q)))))⟩

def tag4 {f : Form} (q : TriadRule r f) : Voucher d r :=
  ⟨f,Or.inl (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl (q))))))⟩

def tag5 {f : Form} (q : LateRule d r f) : Voucher d r :=
  ⟨f,Or.inl (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl (q)))))))⟩

def tag6 {f : Form} (q : ChildFlow d r f) : Voucher d r :=
  ⟨f,Or.inl (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl (q))))))))⟩

def tag7 {f : Form} (q : ChildRule d r f) : Voucher d r :=
  ⟨f,Or.inl (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (q))))))))⟩

def tag8 {f : Form} (q : SharpRule d r f) : Voucher d r :=
  ⟨f,Or.inr (Or.inl (q))⟩

def tag9 {f : Form} (q : DuoRule r f) : Voucher d r :=
  ⟨f,Or.inr (Or.inr (Or.inl (q)))⟩

def tag10 {f : Form} (q : SixRule d r f) : Voucher d r :=
  ⟨f,Or.inr (Or.inr (Or.inr (Or.inl (q))))⟩

def tag11 {f : Form} (q : Nominal r f) : Voucher d r :=
  ⟨f,Or.inr (Or.inr (Or.inr (Or.inr (Or.inl (q)))))⟩

def tag12 {f : Form} (q : SideRule d r f) : Voucher d r :=
  ⟨f,Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl (q))))))⟩

def tag13 {f : Form} (q : CloseRule d r f) : Voucher d r :=
  ⟨f,Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (q))))))⟩

instance (d : List Nat) (i j : Nat) : Decidable (containsAll d i j) := by
  unfold containsAll; infer_instance
instance (d : List Nat) (z i : Nat) : Decidable (ready d z i) := by
  unfold ready; infer_instance
instance (d : List Nat) (x y i : Nat) : Decidable (free d x y i) := by
  unfold free; infer_instance
instance (r i : Nat) : Decidable (Promised r i) := by unfold Promised; infer_instance
instance (r : Nat) : Decidable (Children r) := by unfold Children; infer_instance
instance (r : Nat) : Decidable (TwoChildren r) := by unfold TwoChildren; infer_instance
instance (z : Nat) : Decidable (Wing z) := by unfold Wing; infer_instance
instance (d : List Nat) : Decidable (DenseWord d) := by unfold DenseWord; infer_instance

def fastFlow (d : List Nat) (z : Nat) : Form :=
  (startVar z,1)::(lam z,-1)::(List.range d.length).map
    (fun i => (startVar (z ||| 2^i),if ready d z i then -1 else 0))

def fastBack (d : List Nat) (x y : Nat) (f : Nat → Nat → Int) :=
  tally (digits d.length y) (fun i => if free d x y i then f (y ^^^ 2^i) i else 0)

theorem flow_eq (d : List Nat) (z : Nat) : fastFlow d z=flowRow d z := by
  unfold fastFlow flowRow
  congr 3
  funext i
  by_cases e : ready d z i <;> simp [e]

theorem back_eq (d : List Nat) (x y : Nat) (f : Nat → Nat → Int) :
    fastBack d x y f=backSum d x y f := by
  apply equal
  intro i _
  by_cases e : free d x y i <;> simp [e]

def flow (d : List Nat) (r z : Nat) (a : Int) : Voucher d r :=
  ⟨times a (fastFlow d z), by
    rw [flow_eq]
    exact (tag2 (r:=r) (BalanceRule.flow (d:=d) z a)).property⟩

def counts (d : List Nat) (e : Nat → Int) : Option {u : Nat → Int // Counts d u} :=
  if h : e 0=1 ∧ ∀ z ∈ ideals d, z≠0 → e z=fastBack d 0 z (fun a _ => e a) then
    some ⟨e, h.1,fun z m v => (h.2 z m v).trans (back_eq ..)⟩
  else none

#eval (fastFlow [0,0,1] 1).length
#eval fastBack [0,0,1] 0 7 (fun a _ => a)
#print axioms Insertion.Rows.Replay.flow
#print axioms Insertion.Rows.Replay.counts
end Insertion.Rows.Replay
