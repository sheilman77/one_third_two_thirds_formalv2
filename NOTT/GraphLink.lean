module

public import NOTT.GraphView
public import NOTT.GateRead
meta import NOTT.GraphView
meta import NOTT.GateRead

@[expose] public section

set_option backward.isDefEq.respectTransparency false
/- Recheck the image actually consumed by the standalone verifier.
   In particular certify array indexing, order, neighborhoods, and
   every slot charge, even for an arbitrary decoder. -/
namespace Insertion.Rows.Graph
open Finite Ideals Tree Transfer Score.Check Replay
open Insertion.Gate (Image Pair Cursor Choice Table)
set_option autoImplicit false
set_option maxRecDepth 32000
set_option maxHeartbeats 16000000
variable {d : List Nat} {r i j k x y z : Nat} {h : Charges} {v : Image}

def proper (d : List Nat) (r : Nat) :=
  (ideals d).filter (fun y => allowed r y && y != top d)

def incomingCost (d : List Nat) (h : Charges) (y : Nat) :=
  (incoming d y).map fun i => (prev y i,h.step (prev y i) i)

structure Link (d : List Nat) (r : Nat) (h : Charges) (v : Image) : Prop where
  keys : v.keys=ideals d
  order : v.keys.Pairwise (· < ·)
  proper : v.gates=Graph.proper d r
  endKey : v.last=top d
  root : v.root=h.root
  size : ∀ y∈v.keys, v.loc y<v.size
  id : ∀ y∈v.keys, v.keys[v.loc y]?=some y
  cone : ∀ y∈v.keys, v.cone y=v.keys.filter (Gate.below y)
  gap : ∀ y∈v.keys, (v.atKey y).price=h.price y
  bonus : ∀ y∈v.keys, (v.atKey y).bonus=h.bonus y
  pred : ∀ y∈v.keys, (v.atKey y).pred=incomingCost d h y

def testLink (d : List Nat) (r : Nat) (h : Charges) (v : Image) :
    Option { _s : Unit // Link d r h v } :=
  if a : v.keys=ideals d ∧ v.keys.Pairwise (· < ·) ∧ v.gates=proper d r ∧
      v.last=top d ∧ v.root=h.root then
    if b : ∀ y∈v.keys, v.loc y<v.size ∧ v.keys[v.loc y]?=some y ∧
      v.cone y=v.keys.filter (Gate.below y) ∧ (v.atKey y).price=h.price y ∧
      (v.atKey y).bonus=h.bonus y ∧ (v.atKey y).pred=incomingCost d h y then
      some ⟨(),a.1,a.2.1,a.2.2.1,a.2.2.2.1,a.2.2.2.2,fun y m => (b y m).1,
        fun y m => (b y m).2.1,fun y m => (b y m).2.2.1,fun y m => (b y m).2.2.2.1,
        fun y m => (b y m).2.2.2.2.1,fun y m => (b y m).2.2.2.2.2⟩
    else none
  else none

structure BoundBoard where
  b : Board
  v : Image
  parsed : Gate.build b.data=some v
  link : Link b.ticket.key.1 b.ticket.key.2 b.ticket.result.charges v

def bindBoard (b : Board) : Option BoundBoard :=
  match p : Gate.build b.data with
  | none => none
  | some v => do
    let q ← testLink b.ticket.key.1 b.ticket.key.2 b.ticket.result.charges v
    return ⟨b,v,p,q.property⟩

abbrev Complete := {l : List BoundBoard // l.map (fun t => t.b.ticket.key)=target}

def bundle (ts : List BoundBoard) : Option Complete :=
  if h : ts.map (fun t => t.b.ticket.key)=target then some ⟨ts,h⟩ else none

#eval (((inspect [0,0,2] 3 ⟨100,1,[],[[1,1,0]]⟩).bind
  (fun a => board ⟨([0,0,2],3),a⟩)).bind bindBoard).isSome
#print axioms Insertion.Rows.Graph.bindBoard
end Insertion.Rows.Graph
