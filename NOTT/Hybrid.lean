import NOTT.GateClose
set_option backward.isDefEq.respectTransparency false
/- A single Boolean with only numerical inputs. The list of terminal
   words is computed from the proved stopping rule. No graph, prior
   coverage result or externally supplied truth value is an input. -/
namespace Insertion.Rows.Graph
open Finite Ideals Tree Transfer Score.Check Replay
open Insertion.Gate (Image Table Cursor Choice)
set_option autoImplicit false
set_option maxRecDepth 32000
set_option maxHeartbeats 16000000
variable {d : List Nat} {r i j k x y z : Nat} {h : Charges} {v : Image}

structure Evidence where
  key : Node
  packet : Packet
  choices : List Choice

def prepare (k : Node) (p : Packet) :
    Option {u : BoundBoard // u.b.ticket.key=k} := do
  let a ← inspect k.1 k.2 p
  let shape ← checkOrder k.1
  if t : a.charges.price (top k.1)=0 then
    let b : Board := ⟨⟨k,a⟩,shape.property,t⟩
    match e : Gate.build b.data with
    | none => none
    | some v =>
      let w ← testLink k.1 k.2 a.charges v
      return ⟨⟨b,v,e,w.property⟩,rfl⟩
  else none

def single (e : Evidence) : Bool :=
  match prepare e.key e.packet with
  | none => false
  | some u => u.val.v.verify e.choices

theorem impossible (e : Evidence) (h : single e=true) : Impossible e.key := by
  unfold single at h
  split at h
  · contradiction
  rename_i u _
  suffices Impossible u.val.b.ticket.key by rwa [u.property] at this
  let b := u.val.b
  have q := u.val.link.tests b.shape b.terminal e.choices h
  have a := b.ticket.result.numeric (b.shape.clear b.terminal q)
  intro α R A L g
  exact closed a (admits (rules _ _) b.ticket.result.accept)

def check (xs : List Evidence) : Bool :=
  xs.map Evidence.key == target && xs.all single

theorem covers (xs : List Evidence) (pass : check xs=true) :
    ∀ k∈target, Impossible k := by
  simp only [check,Bool.and_eq_true,beq_iff_eq,List.all_eq_true] at pass
  intro k m
  rw [←pass.1] at m
  obtain ⟨e,b,rfl⟩ := List.mem_map.mp m
  exact impossible e (pass.2 e b)

theorem gap {α : Type} {R : α → α → Prop} {A : List α} {L : List (α → Int)}
    (ks : KahnSaks) {xs : List Evidence} (ok : check xs=true)
    (o : Rank.Strict R) (w : Rank.Roster A) (l : Rank.Enumerates R (↑A.length) L)
    (nott : ¬Ordinal.Tight R) : Ordinal.Balanced L := by
  obtain ⟨P,v,u⟩ := Rank.enumerate A w o
  have ne : L≠[] := by
    obtain ⟨f,m⟩ := List.exists_mem_of_ne_nil P u
    have k := (l.exactList f).mpr ((v.exactList f).mp m)
    exact List.ne_nil_of_mem k
  exact Tree.global ks expand (covers xs ok) o w l ne nott

#check Insertion.Rows.Graph.check
#check Insertion.Rows.Graph.gap
#print axioms Insertion.Rows.Graph.check
#print axioms Insertion.Rows.Graph.impossible
#print axioms Insertion.Rows.Graph.gap
end Insertion.Rows.Graph
