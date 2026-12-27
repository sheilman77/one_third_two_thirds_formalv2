module

public import NOTT.GraphOrder
meta import NOTT.GraphOrder

@[expose] public section

set_option backward.isDefEq.respectTransparency false
/- Common wire format. For each destination, record all incoming
   sources and the direct charge of the last addition. -/
namespace Insertion.Rows.Graph
open Finite Ideals Tree Transfer Score.Check Replay
set_option autoImplicit false
set_option maxRecDepth 32000
set_option maxHeartbeats 16000000
variable {d : List Nat} {r i j k x y z : Nat} {h : Charges}

def view (d : List Nat) (r : Nat) (h : Charges) : List Int :=
  let I := ideals d
  [↑d.length,↑r,h.root,↑I.length] ++ I.flatMap fun y =>
    let E := incoming d y
    [↑y,↑(ht d y),if allowed r y then 1 else 0,h.price y,h.bonus y,↑E.length] ++
      E.flatMap fun i => [↑(prev y i),h.step (prev y i) i]

structure Board where
  ticket : Ticket
  shape : OrderData ticket.key.1
  terminal : ticket.result.charges.price (top ticket.key.1)=0

def board (t : Ticket) : Option Board := do
  let s ← checkOrder t.key.1
  if e : t.result.charges.price (top t.key.1)=0 then
    some ⟨t,s.property,e⟩
  else none

def Board.data (b : Board) :=
  view b.ticket.key.1 b.ticket.key.2 b.ticket.result.charges

abbrev Batch := {ts : List Board // ts.map (fun b => b.ticket.key)=target}

def finishBoards (ts : List Board) : Option Batch :=
  if h : ts.map (fun b => b.ticket.key)=target then some ⟨ts,h⟩ else none

#eval ((inspect [0,0,2] 3 ⟨100,1,[],[[1,1,0]]⟩).bind
  (fun a => board ⟨([0,0,2],3),a⟩)).map Board.data
#print axioms Insertion.Rows.Graph.board
end Insertion.Rows.Graph
