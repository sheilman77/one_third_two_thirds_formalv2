import NOTT.Expansion
import NOTT.Prune

/- Every nested word is represented on a saturated chain. Entry
   multiplicities can be zero, and trailing full requirements vanish. -/
namespace Insertion.Transfer
open Finite Classical
noncomputable section
set_option autoImplicit false
set_option maxHeartbeats 6000000
set_option maxRecDepth 25000
variable {α : Type}

namespace Net
variable (M : Net α) {g h : α} {gs : List α} {x y : State α} {k : Nat}

structure Graded : Prop extends M.Terminal where
  bridge : ∀ a b, M.le a b → a≠b → ∃ c, M.le a c ∧ M.size c=M.size a+1 ∧ M.le c b

inductive Saturated : α → List α → Prop
  | full : Saturated M.last []
  | push {g h cs} : M.le g h → M.size h=M.size g+1 → Saturated h cs → Saturated g (g::cs)

theorem ordered (p : M.Saturated g gs) : M.chain g gs := by
  induction p with
  | full => trivial
  | push u _ _ ih => exact ⟨M.refl _,M.weaken u ih⟩

theorem ignore (u : M.Terminal) (w : M.chain M.last gs) (x : State α) :
    M.read gs x=x.cost M.last := by
  induction gs with
  | nil => rfl
  | cons a gs ih =>
    rw [chain] at w
    have e := u.only a w.1
    subst a
    rw [M.split w.2,M.terminal u,ih w.2]
    have b : M.Level (M.size M.last+2) ⟨fun _ => 0,fun _ => 0⟩ :=
      ⟨fun _ _ => rfl,fun _ _ => rfl⟩
    rw [M.vanish b (by omega),Int.add_zero]

theorem block (u : M.Graded) (a : g ≠ M.last) (w : M.chain g gs) :
    ∃ n h t, M.le g h ∧ M.size h=M.size g+1 ∧ M.chain h t ∧ gs=many g n t := by
  induction gs with
  | nil =>
    obtain ⟨j,q,r,_⟩ := u.bridge _ _ (M.final _) a
    exact ⟨0,j,[],q,r,trivial,rfl⟩
  | cons b bs ih =>
    rw [chain] at w
    by_cases e : g=b
    · subst b
      obtain ⟨n,h,t,c,d,p,v⟩ := ih w.2
      exact ⟨n+1,h,t,c,d,p,by rw [v];simp only [many,List.replicate_succ,List.cons_append]⟩
    obtain ⟨h,f,y,s⟩ := u.bridge _ _ w.1 e
    exact ⟨0,h,b::bs,f,y,⟨s,w.2⟩,rfl⟩

theorem before (a b : List α) (q : ∀ x, M.read a x=M.read b x) (p : List α) (x : State α) :
    M.read (p++a) x=M.read (p++b) x := by
  induction p generalizing x with
  | nil => exact q x
  | cons i p ih => rw [List.cons_append,List.cons_append,read,read,ih]

theorem represent {g : α} {gs : List α} (u : M.Graded) (w : M.chain g gs) :
    ∃ (cs : List α) (z : List Nat), M.Saturated g cs ∧ z.length=cs.length ∧
      ∀ x, M.read gs x=M.read (stretch cs z) x := by
  by_cases a : g=M.last
  · subst g
    exact ⟨[],[],.full,rfl,M.ignore u.toTerminal w⟩
  obtain ⟨n,j,t,b,d,p,v⟩ := M.block u a w
  obtain ⟨cs,z,c,l,q⟩ := represent u p
  refine ⟨g::cs,n::z,.push b d c,by simp [l],?_⟩
  intro x
  rw [v,stretch]
  exact M.before _ _ q (List.replicate n g) x
termination_by M.size M.last - M.size g
decreasing_by have := M.bound j;omega

theorem all_chains (u : M.Graded)
    (proof : ∀ cs, M.Saturated g cs →
      Newton.Proof (M.size M.last+1) cs.length (M.coefficients cs x)) : M.Safe g x := by
  intro gs w
  obtain ⟨cs,z,c,l,q⟩ := M.represent u w
  rw [q]
  exact M.polynomial (M.ordered c) (proof _ c) z l

#print axioms Insertion.Transfer.Net.represent
#print axioms Insertion.Transfer.Net.all_chains
end Net
end
end Insertion.Transfer
