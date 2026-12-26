import Std
set_option backward.isDefEq.respectTransparency false

/- Executable sign checker. This file is also compiled on its own.
   Choices affect where the proof uses a full step. No coefficient,
   positivity decision or pruning decision is accepted as a hint. -/
namespace Insertion.Gate
set_option autoImplicit false
set_option maxHeartbeats 4000000

structure Site where
  pos : Nat
  price : Int
  bonus : Int
  rest : Int
  pred : List (Nat × Int)
  above : List Nat
  deriving Inhabited

structure Image where
  keys : List Nat
  size : Nat
  last : Nat
  root : Int
  sites : Array Site
  gates : List Nat

@[inline] def below (x y : Nat) := y &&& x == x
@[inline] def Image.atKey (v : Image) (x : Nat) := v.sites[x]?.getD default
@[inline] def Image.loc (v : Image) (x : Nat) := (v.atKey x).pos
@[inline] def Image.cone (v : Image) (x : Nat) := (v.atKey x).above

abbrev Pair := Int × Int
abbrev Table := Array Pair
abbrev State := Table
abbrev Rule := Nat → Table → Pair

@[inline] def Image.get (v : Image) (t : Table) (x : Nat) : Pair :=
  t[v.loc x]?.getD (0,0)

def Image.solve (v : Image) (g : Nat) (fn : Rule) : State :=
  let init := Array.replicate v.size ((0,0) : Pair)
  let a := (v.cone g).foldl (fun t y =>
    let p := fn y t
    t.setIfInBounds (v.loc y) p) init
  a

@[inline] def add (a b : Pair) (q : Int) : Pair :=
  (a.1+b.1,a.2+(b.2+b.1*q))

def Image.fill (v : Image) (y : Nat) (t : Table) : Pair :=
  (v.atKey y).pred.foldl (fun a e => add a (v.get t e.1) e.2)
    (if y==0 then (1,v.root) else (0,0))

def Image.start (v : Image) : State :=
  let a := v.solve 0 v.fill
  v.solve 0 fun y _ =>
    let b := v.get a y
    (b.1,b.2+(v.atKey y).bonus*b.1)

@[inline] def seed (whole : Bool) (p : Pair) (fee : Int) : Pair :=
  if whole then (p.1,p.2+fee*p.1) else (0,fee*p.1)

@[inline] def includeOld (v : Image) (whole : Bool) (g : Nat) (s : State) (z : Nat) (b : Pair) : Pair :=
  if whole || !below g z then b else
    let x := v.get s z
    (x.1+b.1,x.2+b.2)

def Image.adjust (v : Image) (whole : Bool) (g : Nat) (s : State) (y : Nat) (t : Table) : Pair :=
  let a := v.atKey y
  a.pred.foldl (fun u e => add u (includeOld v whole g s e.1 (v.get t e.1)) e.2)
    (seed whole (v.get s y) a.price)

def Image.advance (v : Image) (whole : Bool) (g : Nat) (s : State) : State :=
  v.solve g (v.adjust whole g s)

def Image.bad (v : Image) (s : State) (y : Nat) : Bool :=
  let a := v.atKey y
  let p := v.get s y
  a.price < 0 || p.1 < 0 || p.2 + a.rest*p.1 < 0

def Image.kids (v : Image) (g : Nat) (s : State) : List Nat :=
  let c := v.cone g
  let b := c.filter (v.bad s)
  if b.isEmpty then [] else
    c.filter fun y => y != v.last && b.any (fun z => below y z)

def Image.still (v : Image) (g : Nat) (s : State) :=
  (v.cone g).all fun y => y==v.last || (v.get s y == (0,0))

structure Cursor where
  used : Nat
  steps : List Nat

def Cursor.next (a : Cursor) : Bool × Cursor :=
  match a.steps with
  | [] => (false,⟨a.used+1,[]⟩)
  | j::js => if j==a.used+1 then (true,⟨a.used+1,js⟩)
    else (false,⟨a.used+1,j::js⟩)

def Image.visit (v : Image) (s : State) (recall : Nat → State → Cursor → Option Cursor)
    (a : Cursor) (y : Nat) : Option Cursor :=
  let q := a.next
  recall y (v.advance q.1 y s) q.2

def Image.test (v : Image) : Nat → Nat → State → Cursor → Option Cursor
  | 0,_,_,_ => none
  | n+1,g,s,a =>
    if (v.get s v.last).2 < 0 then none
    else if v.still g s then some a
    else (v.kids g s).foldlM (v.visit s (v.test n)) a

structure Choice where
  gate : Nat
  expected : Nat
  steps : List Nat
  deriving Inhabited

def Image.runOne (v : Image) (s : State) (q : Choice) : Bool :=
  let x := v.advance true q.gate s
  match v.test 128 q.gate x ⟨0,q.steps⟩ with
  | none => false
  | some a => a.steps.isEmpty && a.used==q.expected

def Image.validRest (v : Image) : Bool :=
  (v.atKey v.last).rest==0 && v.keys.all fun y =>
    (v.atKey y).pred.all fun e => (v.atKey e.1).rest ≤ e.2+(v.atKey y).rest

def Image.verify (v : Image) (qs : List Choice) : Bool :=
  let s := v.start
  v.validRest && 0 ≤ (v.get s v.last).2 && qs.map Choice.gate==v.gates &&
    qs.all (v.runOne s)

#print axioms Insertion.Gate.Image.verify
end Insertion.Gate
