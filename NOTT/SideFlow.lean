import NOTT.SideDemand
set_option backward.isDefEq.respectTransparency false
namespace Insertion.Rows
open Rank Rank.One Finite Ideals Classical Tree Certificate
noncomputable section
set_option autoImplicit false
set_option maxRecDepth 32000
set_option maxHeartbeats 12000000
variable {d : List Nat} {r n i j k z : Nat}

open Delay
open Ledger.Geometry
variable {D m b c t h F : Int} {u v : Nat}

open Opening

theorem few_points {α : Type} {A : List α} (w : Roster A) (f : α → Int) (B : Int)
    (nn : ∀ t, 0≤f t) (xs : List α) (nd : xs.Nodup) (h : ∀ x ∈ xs, B≤f x) :
    (↑xs.length:Int)*B ≤ tally A f := by
  have e : (↑xs.length:Int)*B=tally xs (fun x => tally A (fun y => if y=x then B else 0)) := by
    rw [←const]
    apply equal;intro x _
    rw [pick w.unique,if_pos (w.covers x)]
  rw [e,swap]
  apply Finite.mono;intro y _
  rw [show (fun x => if y=x then B else 0)=(fun x => if x=y then B else 0) from
        funext (fun x => by rw [eq_comm (a:=y) (b:=x)]),pick nd]
  split
  · rename_i e;exact h y e
  exact nn y

namespace Scene
variable (s : Scene d r)
def pay (z : Nat) (x : s.α) :=
  45*other s.R s.A s.K s.L s.D (Ideals.rest (s.labels z)) x

theorem few (a : z∈ideals d) (xs : List s.α) (nd : xs.Nodup)
    (h : ∀ x ∈ xs, s.start z≤s.pay z x) :
    (↑xs.length:Int)*s.start z ≤45*s.stop z := by
  have y := rest_below (s.ideal a)
  have p := few_points s.roster (s.pay z) (s.start z)
    (fun x => Int.mul_nonneg (by decide) (s.world.other_nn y s.D x)) xs nd h
  unfold pay at p
  rw [scale] at p
  exact Int.le_trans p (Int.mul_le_mul_of_nonneg_left (s.world.out_cost y s.D) (by decide))

theorem pays_side (v : r=7) (u : z∈ideals d) (m : Middle k)
    (e : s.Out i (wing k)) (a : z.testBit 0=true) (b : z.testBit k=true) :
    s.start z≤s.pay z (s.g i) := by
  obtain ⟨l,w,p⟩ := e
  have x : ¬s.D (s.g i) := fun t => Nat.not_lt.mpr l ((named_iff s.prof s.room w).mp t)
  have j := (s.valid_seven v).1
  have q : k<d.length := by unfold Middle at m;omega
  have t : Available s.R (Ideals.rest (s.labels z)) (s.g i) := by
    refine ⟨fun e => x (s.known z _ e),?_⟩
    intro y h g
    apply h
    rcases (s.wing_pred p y).mp g with rfl|rfl
    · exact (s.index (by omega)).mpr a
    exact (s.index q).mpr b
  have y : Wing (s.digitAt i) := by
    rw [p]
    rcases m with rfl|rfl
    · exact Or.inl rfl
    exact Or.inr rfl
  have c : 1*(mean s.L (s.g i)+W s.R s.L (s.g i))≤45*↑s.L.length := by
    have g := s.wing_time v y
    have r := (s.bounds w).2.2.1
    have h := s.positive
    unfold Scene.last Scene.H Scene.wait Scene.N at *
    omega
  have g := factor s.world s.positive (rest_below (s.ideal u)) t (by decide : (0:Int)≤1) c
  rw [Int.one_mul] at g
  rw [pay,other,if_neg x,take_next _ _ _ t]
  exact g

theorem out_ne {a b : Nat} (x : s.Out i a) (y : s.Out j b) (n : i≠j) :
    s.g i≠s.g j := fun h => n (Tree.inject s.prof x.2.1 y.2.1 h)

theorem out_diff {a b : Nat} (x : s.Out i a) (y : s.Out j b) (n : a≠b) :
    s.g i≠s.g j := s.out_ne x y (fun h => by subst j;exact n (x.2.2.symm.trans y.2.2))

theorem few1 {x : s.α} (a : z∈ideals d) (p : s.start z≤s.pay z x) :
    s.start z≤45*s.stop z := by
  have t := s.few a [x] (by simp) (by simpa using p)
  simpa using t

theorem few2 {x y : s.α} (a : z∈ideals d) (n : x≠y) (p : s.start z≤s.pay z x)
    (q : s.start z≤s.pay z y) : 2*s.start z≤45*s.stop z := by
  apply s.few a [x,y] (by simp [n])
  intro t h;rcases List.mem_cons.mp h with rfl|t
  · exact p
  rw [List.mem_singleton.mp t];exact q

theorem few3 {x y t : s.α} (a : z∈ideals d) (l : x≠y) (m : x≠t) (n : y≠t)
    (p : s.start z≤s.pay z x) (q : s.start z≤s.pay z y) (o : s.start z≤s.pay z t) :
    3*s.start z≤45*s.stop z := by
  apply s.few a [x,y,t] (by simp [l,m,n])
  intro b h
  simp at h
  rcases h with rfl|rfl|rfl <;> assumption

#print axioms Insertion.Rows.Scene.pays_side
#print axioms Insertion.Rows.Scene.few3
end Scene
end
end Insertion.Rows
