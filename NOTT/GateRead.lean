import NOTT.GateCore
set_option backward.isDefEq.respectTransparency false
/- Codec for a transfer image and proposed branching choices.
   Serious checks are on the resulting mathematical data. -/
namespace Insertion.Gate
set_option autoImplicit false

structure Record where
  mask : Nat
  gate : Bool
  price : Int
  bonus : Int
  pred : List (Nat × Int)

def nat? (a : Int) : Option Nat :=
  if a<0 then none else some a.toNat

def edges : Nat → List Int → Option (List (Nat × Int) × List Int)
  | 0,xs => some ([],xs)
  | k+1,x::a::xs => do
    let i ← nat? x
    let (ys,t) ← edges k xs
    return ((i,a)::ys,t)
  | _,_ => none

def records : Nat → List Int → Option (List Record)
  | 0,[] => some []
  | k+1,y::_::g::p::b::n::xs => do
    let i ← nat? y
    let m ← nat? n
    let (es,t) ← edges m xs
    return ⟨i,g==1,p,b,es⟩::(← records k t)
  | _,_ => none

def lower (a : Array (Option Int)) (r : Record) : Array (Option Int) :=
  let q := (a[r.mask]?.join).getD 0
  r.pred.foldl (fun t e =>
    let x := q+e.2
    let cost := min x ((t[e.1]?.join).getD x)
    t.setIfInBounds e.1 (some cost)) a

def build (xs : List Int) : Option Image := do
  let n::_::root::a::ys := xs | none
  let width ← nat? n
  let k ← nat? a
  guard (width≤11 && k≤2048)
  let last := 2^width-1
  let rs ← records k ys
  let keys := rs.map Record.mask
  let gates := (rs.filter fun r => r.mask != last && r.gate).map Record.mask
  let costs := rs.foldr (fun r a => lower a r) (Array.replicate (2^width) none)
  let mut sites := Array.replicate (2^width) (default : Site)
  let mut j := 0
  for r in rs do
    let C := (costs[r.mask]?.join).getD 0
    let ys := keys.filter (below r.mask)
    sites := sites.setIfInBounds r.mask ⟨j,r.price,r.bonus,C,r.pred,ys⟩
    j := j+1
  return ⟨keys,k,last,root,sites,gates⟩

def unpack : Nat → List Nat → Option (List Choice)
  | _,[] => some []
  | k+1,g::n::l::xs => do
    let steps := xs.take l
    guard (steps.length==l)
    let qs ← unpack k (xs.drop l)
    return ⟨g,n,steps⟩::qs
  | _,_ => none

def input (graph hints : String) : Option (String × Image × List Choice) := do
  let tag::xs := graph.splitOn " " | none
  let name::count::hs := hints.splitOn " " | none
  guard (name==tag)
  let m ← count.toNat?
  let price ← (hs.take m).mapM String.toInt?
  let args ← xs.mapM String.toInt?
  let v ← build args
  guard (v.keys.map (fun x => (v.atKey x).rest)==price)
  let ns ← (hs.drop m).mapM String.toNat?
  let qs ← unpack m ns
  return (tag,v,qs)

#print axioms Insertion.Gate.input
end Insertion.Gate
