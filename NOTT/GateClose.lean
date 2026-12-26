import NOTT.GateSound
set_option backward.isDefEq.respectTransparency false
/- From an accepted image to the original transfer obligations. -/
namespace Insertion.Rows.Graph
open Finite Ideals Tree Transfer Score.Check Replay
open Insertion.Gate (Image Table Cursor Choice)
set_option autoImplicit false
set_option maxRecDepth 32000
set_option maxHeartbeats 16000000
variable {d : List Nat} {r i j k x y z : Nat} {h : Charges} {v : Image}

namespace Link
variable (p : Link d r h v) (g : OrderData d)
include p

theorem at_gate (last : h.price (top d)=0) (suf : v.validRest=true)
    (q : Choice) (a : q.gate∈ideals d) (ok : v.runOne v.start q=true) :
    Witness (g.net h) (g.encode q.gate)
      ((g.net h).step (g.encode q.gate) (OrderData.initial d h)) := by
  let z := g.encode q.gate
  have e : z.val=q.gate := g.unpack a
  unfold Image.runOne at ok
  simp only [←e] at ok
  split at ok
  · contradiction
  rename_i c valid
  exact p.sound g last suf z (p.advance g (p.start g) z true)
    (concentrated g h z (OrderData.initial d h) true) valid

theorem tests (last : h.price (top d)=0) (qs : List Choice) (ok : v.verify qs=true) :
    OrderData.Tests r h g := by
  simp only [Image.verify,Bool.and_eq_true,decide_eq_true_eq,beq_iff_eq,
    List.all_eq_true] at ok
  refine ⟨p.sign g (p.start g) ok.1.1.2,?_⟩
  intro z m a nt
  have u : z ∈ qs.map Choice.gate := by
    rw [ok.1.2,p.proper]
    exact List.mem_filter.mpr ⟨m,by simp [a,nt]⟩
  obtain ⟨q,w,rfl⟩ := List.mem_map.mp u
  exact p.at_gate g last ok.1.1.1 q m (ok.2 q w)
end Link

def BoundBoard.ok (u : BoundBoard) : Prop := ∃ qs, u.v.verify qs=true

theorem accepted {α : Type} {R : α → α → Prop} {A : List α} {L : List (α → Int)}
    (ks : KahnSaks) (ts : Complete) (pass : ∀ b ∈ ts.val, b.ok)
    (o : Rank.Strict R) (w : Rank.Roster A) (l : Rank.Enumerates R (↑A.length) L)
    (ne : L≠[]) (nott : ¬Ordinal.Tight R) : Ordinal.Balanced L := by
  refine finish ks ⟨ts.val.map BoundBoard.b,?_⟩ ?_ o w l ne nott
  · rw [List.map_map]
    exact ts.property
  intro b m
  obtain ⟨u,k,rfl⟩ := List.mem_map.mp m
  obtain ⟨qs,s⟩ := pass u k
  exact u.link.tests u.b.shape u.b.terminal qs s

#check Insertion.Rows.Graph.accepted
#print axioms Insertion.Rows.Graph.Link.tests
#print axioms Insertion.Rows.Graph.accepted
end Insertion.Rows.Graph
