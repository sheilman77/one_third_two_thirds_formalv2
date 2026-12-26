import NOTT.Cubic

/- On an endpoint chamber every length is a sum of some of the gaps.
   Increasing any free gap can only push an argument farther into a tail. -/
namespace Insertion.Mesh
set_option autoImplicit false
set_option maxHeartbeats 5000000
set_option maxRecDepth 20000

def ray (p e : Frame) (i : Nat) : Frame :=
  ⟨step p.m e.m i,step p.n e.n i,step p.o e.o i,step p.x e.x i,
    step p.y e.y i,step p.u e.u i,step p.v e.v i⟩

def ready (r : Rates) (p : Primitive) (d : Signs) (f e : Frame) : Bool :=
  decide (Ready (select p d.x).cut f.x e.x ∧ Ready (select p d.y).cut f.y e.y ∧
    Ready (select p d.u).cut f.u e.u ∧ Ready (select p d.v).cut f.v e.v ∧
    (r.ax = 0 ∨ Ready 22 f.m e.m) ∧ (r.ay = 0 ∨ Ready 22 f.n e.n) ∧
    (r.by2 = 0 ∨ Ready 2 f.n e.n) ∧ (r.cy = 0 ∨ Ready 5 f.n e.n))

theorem fixed_cost (r : Fees) (f e : Frame) :
    Cubic (fun i =>
      6*(r.mx*↑(step f.n e.n i)+r.my*↑(step f.m e.m i)) -
      6*(r.wx*(↑(step f.m e.m i)+1)+r.wy*(↑(step f.n e.n i)+1))*
        (↑(step f.m e.m i)*↑(step f.n e.n i)+2*↑(step f.o e.o i))) := by
  have m := step_lin f.m e.m
  have n := step_lin f.n e.n
  have o := step_lin f.o e.o
  exact ((((n.scale _).add (m.scale _)).scale _).quad.cubic).sub
    (((((m.add (Lin.constant 1)).scale _).add ((n.add (Lin.constant 1)).scale _)).scale _).byQuad
      ((m.mul n).add (o.scale _).quad))

theorem variable_cost (r : Rates) (d : Signs) (f e : Frame) :
    Cubic (fun i => 3*↑r.loss*↑(step f.m e.m i)*
       (tri2 (signed d.u (step f.u e.u i)) - tri2 (signed d.y (step f.y e.y i)))) :=
  ((step_lin f.m e.m).scale _).byQuad ((dst_quad _ _ _).sub (dst_quad _ _ _))

theorem regular {r : Rates} {p : Primitive} {d : Signs} {f e : Frame}
    (t : ready r p d f e = true) :
    Cubic (fun i => (score r p d (ray f e i)).val) := by
  obtain ⟨x,y,u,v,a,b,c,k⟩ := of_decide_eq_true t
  have h := fixed_cost r.fees f e
  have m := cap_cubic (k:=22) (a:=f.m) (u:=e.m) f.n e.n f.o e.o (↑r.ax)
    (by rcases a with a|a; · left; omega
        · exact Or.inr a)
  have n := cap_cubic (k:=22) (a:=f.n) (u:=e.n) f.m e.m f.o e.o (↑r.ay)
    (by rcases b with b|b; · left; omega
        · exact Or.inr b)
  have o := cap_cubic (k:=2) (a:=f.n) (u:=e.n) f.m e.m f.o e.o (↑r.by2)
    (by rcases c with c|c; · left; omega
        · exact Or.inr c)
  have l := cap_cubic (k:=5) (a:=f.n) (u:=e.n) f.m e.m f.o e.o (↑r.cy)
    (by rcases k with k|k; · left; omega
        · exact Or.inr k)
  have left := (((side_cubic _ x).add (side_cubic _ y)).sub (side_cubic _ u)).sub
    (side_cubic _ v)
  simp only [score_eq,realScore,ray,charge]
  exact (left.add ((((h.sub m).sub n).sub o).sub l)).add (variable_cost r d f e)

theorem grow {k a u b v : Nat} (h : Ready k a u) (e : a ≤ b) (f : v ≤ u) :
    Ready k b v := by unfold Ready at *; omega

theorem grow' {k a u b v t : Nat} (h : t=0 ∨ Ready k a u) (e : a ≤ b) (f : v ≤ u) :
    t=0 ∨ Ready k b v := h.imp_right (fun q => grow q e f)

theorem regular_mono {r : Rates} {p : Primitive} {d : Signs} {f e g l : Frame}
    (h : ready r p d f e = true)
    (m : f.m ≤ g.m) (n : f.n ≤ g.n) (x : f.x ≤ g.x) (y : f.y ≤ g.y)
    (u : f.u ≤ g.u) (v : f.v ≤ g.v) (m' : l.m ≤ e.m) (n' : l.n ≤ e.n)
    (x' : l.x ≤ e.x) (y' : l.y ≤ e.y) (u' : l.u ≤ e.u) (v' : l.v ≤ e.v) :
    ready r p d g l = true := by
  obtain ⟨i,j,k,b,c,o,t,z⟩ := of_decide_eq_true h
  unfold ready
  apply decide_eq_true
  exact ⟨grow i x x',grow j y y',grow k u u',grow b v v',
    grow' c m m',grow' o n n',grow' t n n',grow' z n n'⟩

theorem frame_ray (q : Order) (a b c u v w i : Nat) :
    frame q (step a u i) (step b v i) (step c w i) =
      ray (frame q a b c) (frame q u v w) i := by
  cases q <;> simp [ray,frame,step,Nat.add_mul,Nat.add_assoc,Nat.add_comm,Nat.add_left_comm]

theorem frame_mono {q : Order} {a b c a' b' c' u v w u' v' w' : Nat}
    {r : Rates} {p : Primitive}
    (h : ready r p (signs q) (frame q a b c) (frame q u v w) = true)
    (x : a ≤ a') (y : b ≤ b') (z : c ≤ c') (l : u' ≤ u) (m : v' ≤ v) (n : w' ≤ w) :
    ready r p (signs q) (frame q a' b' c') (frame q u' v' w') = true := by
  apply regular_mono h <;> cases q <;> simp only [frame] <;> omega

def surface (r : Rates) (p : Primitive) (q : Order) (a b c : Nat) :=
  score r p (signs q) (frame q a b c)

theorem line {q : Order} {a b c u v w : Nat} {r : Rates} {p : Primitive}
    (h : ready r p (signs q) (frame q a b c) (frame q u v w) = true) :
    Cubic (fun i => (surface r p q (step a u i) (step b v i) (step c w i)).val) := by
  simp only [surface,frame_ray]
  exact regular h

#print axioms Insertion.Mesh.line
end Insertion.Mesh
