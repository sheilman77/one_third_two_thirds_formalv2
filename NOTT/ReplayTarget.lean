module

public import NOTT.ReplaySheet

@[expose] public section

set_option backward.isDefEq.respectTransparency false
/- Key order is part of the run. A successful batch must return the exact
   terminal list of the proved reduction, including its modes. -/
namespace Insertion.Rows.Replay
open Rank Rank.One Finite Ideals Tree Certificate
set_option autoImplicit false
set_option maxRecDepth 32000
set_option maxHeartbeats 16000000
variable {d : List Nat} {r i j k n z : Nat} {D h : Int}

structure Ticket where
  key : Node
  result : Approved key.1 key.2

def Ticket.pass (t : Ticket) := Cleared t.key.1 t.key.2 t.result.charges

abbrev LedgerList := {ts : List Ticket // ts.map Ticket.key=target}

def finish (ts : List Ticket) : Option LedgerList :=
  if h : ts.map Ticket.key=target then some ⟨ts,h⟩ else none

theorem discharge (ts : LedgerList) (sgn : ∀ t ∈ ts.val, t.pass) : Docket := by
  intro k m _
  rw [←ts.property] at m
  obtain ⟨t,u,rfl⟩ := List.mem_map.mp m
  exact ⟨t.result.sheet,t.result.numeric (sgn t u),t.result.accept⟩

theorem verified {α : Type} {R : α → α → Prop} {A : List α} {L : List (α → Int)}
    (ks : KahnSaks) (ts : LedgerList) (sgn : ∀ t ∈ ts.val, t.pass)
    (o : Strict R) (w : Roster A) (l : Enumerates R (↑A.length) L)
    (ne : L≠[]) (nott : ¬Ordinal.Tight R) : Ordinal.Balanced L :=
  stage1 ks (discharge ts sgn) o w l ne nott

#check Insertion.Rows.Replay.verified
#print axioms Insertion.Rows.Replay.verified
end Insertion.Rows.Replay
