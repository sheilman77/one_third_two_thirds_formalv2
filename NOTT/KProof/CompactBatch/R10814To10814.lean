module

public import NOTT.KProof.SharedStart
public import NOTT.KProof.Replay2
public import NOTT.KProof.Codec
public import NOTT.KProof.Prices
public import NOTT.KProof.FastBoard
public import NOTT.KProof.NaturalStart

public import NOTT.KProof.Swift

@[expose] public section

namespace NOTTKernel.R10814
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096

noncomputable def key : Node := ([0,1,0,3,3,4],3)
noncomputable def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10006106125522,[],[[943916641127800000,0,1,2],[5618512763090000000,1,5],[10176875870000000,1,0],[10176875870000000,1,1],[10176875870000000,1,2],[10176875870000000,1,3],[10176875870000000,1,4]]⟩

noncomputable def catalog : SiteCache.Index := (.node 23 ⟨9,562868963896,0,3378231470963,[(19,4070750348),(7,4070750348)],[23,31,55,63]⟩ (.node 5 ⟨4,564904339070,0,2265723481802,[(4,2035375174),(1,9441201786452)],[5,7,15,23,31,37,39,47,55,63]⟩ (.node 3 ⟨2,564904339070,0,2826557070524,[(1,2035375174)],[3,7,11,15,19,23,27,31,39,47,55,63]⟩ (.node 1 ⟨1,565922026657,0,2829610133285,[(0,1017687587)],[1,3,5,7,11,15,19,23,27,31,37,39,47,55,63]⟩ (.node 0 ⟨0,566939714244,0,2831645508459,[],[0,1,3,4,5,7,11,15,19,23,27,31,36,37,39,47,55,63]⟩ .empty .empty) .empty) (.node 4 ⟨3,565922026657,0,1707942955841,[(0,9440184098865)],[4,5,7,15,23,31,36,37,39,47,55,63]⟩ .empty .empty)) (.node 15 ⟨7,562868963896,0,3378231470963,[(11,4070750348),(7,4070750348)],[15,31,47,63]⟩ (.node 11 ⟨6,563886651483,0,3383319908898,[(3,3053062761)],[11,15,27,31,47,63]⟩ (.node 7 ⟨5,563886651483,0,2822486320176,[(5,3053062761),(3,3053062761)],[7,15,23,31,39,47,55,63]⟩ .empty .empty) .empty) (.node 19 ⟨8,563886651483,0,3383319908898,[(3,3053062761)],[19,23,27,31,55,63]⟩ .empty .empty))) (.node 39 ⟨14,2035375174,0,13229938631,[(37,4070750348),(7,2247405105236)],[39,47,55,63]⟩ (.node 36 ⟨12,4070750348,0,22389126914,[(4,1123702552618)],[36,37,39,47,55,63]⟩ (.node 31 ⟨11,561851276309,0,3932958934163,[(27,5088437935),(23,5088437935),(15,5088437935)],[31,63]⟩ (.node 27 ⟨10,562868963896,0,3939065059685,[(19,4070750348),(11,4070750348)],[27,31,63]⟩ .empty .empty) .empty) (.node 37 ⟨13,3053062761,0,18318376566,[(36,3053062761),(5,1685553828927)],[37,39,47,55,63]⟩ .empty .empty)) (.node 55 ⟨16,1017687587,0,7123813109,[(39,5088437935),(23,2809256381545)],[55,63]⟩ (.node 47 ⟨15,1017687587,0,7123813109,[(39,5088437935),(15,2809256381545)],[47,63]⟩ .empty .empty) (.node 63 ⟨17,0,0,0,[(55,6106125522),(47,6106125522),(31,3371107657854)],[63]⟩ .empty .empty))))
noncomputable def view : Image := ⟨[0,1,3,4,5,7,11,15,19,23,27,31,36,37,39,47,55,63],18,63,-7307260824481,#[],[1,3,4,5,7,11,15,19,23,27,31,36,37,39,47,55],true,catalog⟩
noncomputable def q0 : List (Nat × Nat) := [(1,2048),(3,1368147983),(11,327),(19,327),(27,11)]
noncomputable def qs : List (Nat × Nat) := q0
noncomputable def row : Evidence := ⟨key,packet,[]⟩
theorem checked : Rapid.certify row view qs = true := by decide +kernel
theorem excluded : Impossible ([0,1,0,3,3,4],3) := by
  intro α R A L g
  exact FastBoard.certified row checked
end NOTTKernel.R10814
