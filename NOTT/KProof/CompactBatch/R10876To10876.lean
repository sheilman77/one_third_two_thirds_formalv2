module

public import NOTT.KProof.SharedStart
public import NOTT.KProof.Replay2
public import NOTT.KProof.Codec
public import NOTT.KProof.Prices
public import NOTT.KProof.FastBoard
public import NOTT.KProof.NaturalStart

public import NOTT.KProof.Swift

@[expose] public section

namespace NOTTKernel.R10876
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096

noncomputable def key : Node := ([0,1,1,3,0,31],3)
noncomputable def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10124999999998,[],[[126486435102700000,3,2,3,2],[26093642757200000,4,3,4],[41162208106280000,7,3,4],[28411854417300000000,1,5],[1537626302376000000000,5,4,5],[208333333330000000,1,0],[208333333330000000,1,1],[208333333330000000,1,2],[208333333330000000,1,3],[208333333330000000,1,4]]⟩

noncomputable def catalog : SiteCache.Index := (.node 16 ⟨7,6787136393365,0,38137891255759,[(0,-1262075128188)],[16,17,19,21,23,27,31,63]⟩ (.node 5 ⟨3,4218530247485,0,22435857226540,[(1,2806660138010)],[5,7,15,21,23,31,63]⟩ (.node 1 ⟨1,5621860316490,0,25275461335246,[(0,-96799051313)],[1,3,5,7,11,15,17,19,21,23,27,31,63]⟩ (.node 0 ⟨0,5525061265177,0,25081863232620,[],[0,1,3,5,7,11,15,16,17,19,21,23,27,31,63]⟩ .empty .empty) (.node 3 ⟨2,5620023155085,0,25269949851031,[(1,3674322810)],[3,7,11,15,19,23,27,31,63]⟩ .empty .empty)) (.node 11 ⟨5,1444814080171,0,8569113551375,[(3,12525627224742)],[11,15,27,31,63]⟩ (.node 7 ⟨4,4216693086080,0,22428508580920,[(5,5511484215),(3,4209990207015)],[7,15,23,31,63]⟩ .empty .empty) (.node 15 ⟨6,41484011166,0,1552463206350,[(11,5613320276020),(7,16700836299656)],[15,31,63]⟩ .empty .empty))) (.node 23 ⟨11,5478768214268,0,34176168424962,[(21,7348645620),(19,5613320276020),(7,-5048300512752)],[23,31,63]⟩ (.node 19 ⟨9,6882098283273,0,38420939764078,[(17,5511484215),(3,-3786225384564)],[19,23,27,31,63]⟩ (.node 17 ⟨8,6883935444678,0,38428288409698,[(16,-193598102626),(1,-2524150256376)],[17,19,21,23,27,31,63]⟩ .empty .empty) (.node 21 ⟨10,5480605375673,0,34185354231987,[(17,4209990207015),(5,-3786225384564)],[21,23,31,63]⟩ .empty .empty)) (.node 31 ⟨13,1303559139354,0,9124913975478,[(27,7016650345025),(23,20876045374570),(15,-6310375640940)],[31,63]⟩ (.node 27 ⟨12,2706889208359,0,17544894389508,[(19,16700836299656),(11,-5048300512752)],[27,31,63]⟩ .empty .empty) (.node 63 ⟨14,0,0,0,[(31,7821354836124)],[63]⟩ .empty .empty))))
noncomputable def view : Image := ⟨[0,1,3,5,7,11,15,16,17,19,21,23,27,31,63],15,63,-17619112701053,#[],[1,3,5,7,11,15,16,17,19,21,23,27,31],true,catalog⟩
noncomputable def q0 : List (Nat × Nat) := []
noncomputable def qs : List (Nat × Nat) := q0
noncomputable def row : Evidence := ⟨key,packet,[]⟩
theorem checked : Rapid.certify row view qs = true := by decide +kernel
theorem excluded : Impossible ([0,1,1,3,0,31],3) := by
  intro α R A L g
  exact FastBoard.certified row checked
end NOTTKernel.R10876
