module

public import NOTT.ChildRows
public import NOTT.TriadRows

@[expose] public section

set_option backward.isDefEq.respectTransparency false

/- Reunion of rule families. A certificate may mix rules from any
   of these groups and may use both signs of every balance identity. -/
namespace Insertion.Rows
open Rank Rank.One Finite Ideals Classical Tree Certificate
noncomputable section
set_option autoImplicit false
set_option maxRecDepth 32000
set_option maxHeartbeats 12000000
variable {d : List Nat} {r n i j k z : Nat}

theorem either {f g : Form → Prop} (u : Standard f d r) (v : Standard g d r) :
    Standard (fun x => f x ∨ g x) d r :=
  fun s x h => Or.elim h (u s x) (v s x)

def Common (d : List Nat) (r : Nat) (x : Form) :=
  Ordinary d x ∨ SpanRule d r x ∨ BalanceRule d r x ∨ MinRule d r x ∨
  TriadRule r x ∨ LateRule d r x ∨ ChildFlow d r x ∨ ChildRule d r x

theorem common (d : List Nat) (r : Nat) : Standard (Common d r) d r :=
  either (ordinary d r) (either (span_standard d r) (either (balance_standard d r)
    (either (min_standard d r) (either (triad_standard d r) (either (late_standard d r)
      (either (child_flow d r) (child_standard d r)))))))

theorem common_leaf (s : Sheet) (n : Numeric d r s) (v : Supports (Common d r) s) :
    Impossible (d,r) := closed n (admits (common d r) v)

#print axioms Insertion.Rows.common_leaf
end
end Insertion.Rows
