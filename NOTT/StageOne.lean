module

public import NOTT.CloseRows
public import NOTT.SharpRows
public import NOTT.SixRows
public import NOTT.ModeFiveRows

@[expose] public section

set_option backward.isDefEq.respectTransparency false

/- All general arguments. A sheet consists only of numbers and fields
   associated to a finite word. No order-theoretic hypothesis is included
   in Docket. The independent replay discharges the finite checks externally. -/
namespace Insertion.Rows
open Rank Rank.One Finite Ideals Classical Tree Certificate
noncomputable section
set_option autoImplicit false
set_option maxRecDepth 32000
set_option maxHeartbeats 12000000
variable {d : List Nat} {r n i j k z : Nat}

def Rules (d : List Nat) (r : Nat) (x : Form) :=
  Common d r x ∨ SharpRule d r x ∨ DuoRule r x ∨ SixRule d r x ∨ Nominal r x ∨
    SideRule d r x ∨ CloseRule d r x

theorem rules (d : List Nat) (r : Nat) : Standard (Rules d r) d r :=
  either (common d r) (either (sharp_standard d r) (either (duo_standard d r)
    (either (six_standard d r) (either (nominal_standard d r)
      (either (side_standard d r) (close_standard d r))))))

def Docket :=
  ∀ t ∈ target, t≠([0,0,2],3) → ∃ s, Numeric t.1 t.2 s ∧ Supports (Rules t.1 t.2) s

theorem stage1 {α : Type} {R : α → α → Prop} {A : List α} {L : List (α → Int)}
    (ks : KahnSaks) (tables : Docket)
    (o : Strict R) (w : Roster A) (l : Enumerates R (↑A.length) L)
    (ne : L≠[]) (nott : ¬Ordinal.Tight R) : Ordinal.Balanced L :=
  stage_one ks Rules rules tables o w l ne nott

#check Insertion.Rows.stage1
#print axioms Insertion.Rows.rules
#print axioms Insertion.Rows.stage1
end
end Insertion.Rows
