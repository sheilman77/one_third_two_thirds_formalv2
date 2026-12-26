import NOTT.SingleSum

/- An arbitrary finite strict order admits a nonempty enumeration of
   the linear extensions. Finiteness is witnessed by a list of labels
   without repetitions. No outside library of posets is required. -/
namespace Insertion.Rank
open Classical Finite One
set_option autoImplicit false
set_option maxHeartbeats 5000000

structure Roster {α : Type} (A : List α) : Prop where
  unique : A.Nodup
  covers : ∀ x, x ∈ A

variable {α : Type} {R : α → α → Prop} {N : Int} {x : α} {L : List (α → Int)}

private theorem subtype_list (x : α) (A : List α) (h : x ∉ A) :
    ∃ B : List (Rest x), B.map Subtype.val = A := by
  induction A with
  | nil => exact ⟨[],rfl⟩
  | cons y ys ih =>
    have a : y ≠ x := by intro e;subst y;exact h (by simp)
    obtain ⟨B,p⟩ := ih (fun g => h (List.mem_cons_of_mem _ g))
    exact ⟨⟨y,a⟩::B,by simp [p]⟩

theorem remove_label {A : List α} (g : Roster (x::A)) :
    ∃ B : List (Rest x), Roster B ∧ B.length=A.length := by
  obtain ⟨h,d⟩ := List.nodup_cons.mp g.unique
  obtain ⟨B,b⟩ := subtype_list x A h
  rw [← b] at d
  have u : B.Nodup := by
    have q := List.pairwise_map.mp d
    exact List.Pairwise.imp (fun p e => p (congrArg Subtype.val e)) q
  have t : ∀ i, i ∈ B := by
    intro i
    have q := (List.mem_cons.mp (g.covers i.val)).resolve_left i.property
    rw [← b] at q
    obtain ⟨j,v,w⟩ := List.mem_map.mp q
    rwa [← Subtype.ext w]
  exact ⟨B,⟨u,t⟩,by rw [← b,List.length_map]⟩

private noncomputable def fromOld (ord : Strict R) (x : α) (N : Int) (e : Rest x → Int) :=
  if g : Listing (induced R x) N e then
    fiber (window ord (ι:=Subtype.val) g x) else []

theorem add_label (ord : Strict R) {E : List (Rest x → Int)}
    (d : Enumerates (induced R x) N E) (ne : E ≠ []) :
    ∃ L : List (α → Int), Enumerates R (N+1) L ∧ L ≠ [] := by
  let g := fromOld ord x N
  have eq : ∀ e ∈ E, ∀ f, f ∈ g e ↔ Listing R (N+1) f ∧ remove x f=e := by
    intro e h f
    have t := (d.exactList e).mp h
    unfold g fromOld
    rw [dif_pos t]
    exact One.member ord t _
  have distinct : (E.flatMap g).Nodup := by
    apply distinct_flat d.unique
    · intro e h
      unfold g fromOld
      rw [dif_pos ((d.exactList e).mp h)]
      exact fiber_nodup _
    · intro e h e' h' f u v
      exact ((eq e h f).mp u).2.symm.trans ((eq e' h' f).mp v).2
  have p : ∀ f, f ∈ E.flatMap g ↔ Listing R (N+1) f := by
    intro f
    rw [List.mem_flatMap]
    constructor
    · rintro ⟨e,h,t⟩
      exact ((eq e h f).mp t).1
    · intro t
      have h := (d.exactList _).mpr (remove_listing x t)
      exact ⟨_,h,(eq _ h f).mpr ⟨t,rfl⟩⟩
  refine ⟨E.flatMap g,⟨distinct,p⟩,?_⟩
  obtain ⟨e,h⟩ : ∃ e, e ∈ E := by
    cases E with
    | nil => contradiction
    | cons head tail => exact ⟨head,by simp⟩
  have t := (d.exactList e).mp h
  let X : Slots R N e := window ord (ι:=Subtype.val) t x
  have v := (p _).mpr (insert_listing ord t X (a:=X.lo) ⟨Int.le_refl _,X.width⟩)
  intro u
  rw [u] at v
  contradiction

theorem enumerate (A : List α) (g : Roster A) (ord : Strict R) :
    ∃ L : List (α → Int), Enumerates R ↑A.length L ∧ L ≠ [] := by
  suffices ∀ n : Nat, ∀ {β : Type} {S : β → β → Prop} (B : List β),
      B.length = n → Roster B → Strict S →
      ∃ E : List (β → Int), Enumerates S ↑n E ∧ E ≠ [] from
    this A.length A rfl g ord
  intro n
  induction n with
  | zero =>
    intro β S B hb h _
    have p : ∀ b : β, False := by
      intro b
      have a := h.covers b
      rw [List.length_eq_zero_iff.mp hb] at a
      contradiction
    refine ⟨[fun _ => 0],⟨by simp,?_⟩,by simp⟩
    intro f
    constructor
    · intro _
      exact ⟨by decide,fun a => False.elim (p a),
        fun {a} => False.elim (p a),by intros;omega,
        fun {a} => False.elim (p a)⟩
    · intro _
      exact List.mem_singleton.mpr (funext (fun b => False.elim (p b)))
  | succ n ih =>
    intro β S B hb h o
    cases B with
    | nil => simp at hb
    | cons y ys =>
      obtain ⟨C,w,q⟩ := remove_label h
      have k : Strict (induced S y) :=
        ⟨fun i => o.irrefl i.val,fun a b => o.trans a b⟩
      obtain ⟨E,d,t⟩ := ih C (by simp at hb;omega) w k
      rw [Int.natCast_succ]
      exact add_label o d t

#print axioms Insertion.Rank.enumerate
end Insertion.Rank
