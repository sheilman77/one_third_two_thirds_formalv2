module

public import NOTT.KProof.SharedStart
public import NOTT.KProof.Replay2
public import NOTT.KProof.Codec
public import NOTT.KProof.Prices
public import NOTT.KProof.FastBoard
public import NOTT.KProof.NaturalStart

public import NOTT.KProof.Swift

@[expose] public section

namespace NOTTKernel.R11056
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096

noncomputable def key : Node := ([0,1,3,7,7,1],0)
noncomputable def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1220853277429976563470463,[],[[3718359705177180061880430000,7,3,4],[4214378993262017324944370000,7,4,5],[346944773256100000,24,5,1214711769170000,7714446721778647],[10235847099758487155910000000,1,0],[10235847099758487155910000000,1,1],[10235847099758487155910000000,1,2],[10235847099758487155910000000,1,3],[10235847099758487155910000000,1,4],[10235847099758487155910000000,1,5]]⟩

noncomputable def catalog : SiteCache.Index := (.node 31 ⟨6,8426564523,0,58985951661,[(23,19151843157730),(15,6395504980665)],[31,63]⟩ (.node 7 ⟨3,5117896192202,0,26885435086189,[(3,-2257232902866)],[7,15,23,31,39,47,55,63]⟩ (.node 1 ⟨1,4373911789103,0,23901070909270,[(0,-853904669406)],[1,3,7,15,23,31,33,35,39,47,55,63]⟩ (.node 0 ⟨0,3520007119697,0,22193261570458,[],[0,1,3,7,15,23,31,33,35,39,47,55,63]⟩ .empty .empty) (.node 3 ⟨2,4365485224580,0,23875791215701,[(1,16853129046)],[3,7,15,23,31,35,39,47,55,63]⟩ .empty .empty)) (.node 23 ⟨5,3838795196069,0,23041197740937,[(7,5116403984532)],[23,31,55,63]⟩ (.node 15 ⟨4,1287527560656,0,7733591928459,[(7,15321474526184)],[15,31,47,63]⟩ .empty .empty) .empty)) (.node 47 ⟨10,1279100996133,0,8953706972931,[(39,19151843157730),(15,42132822615)],[47,63]⟩ (.node 35 ⟨8,4357058660057,0,28173863924097,[(33,25279693569),(3,25279693569)],[35,39,47,55,63]⟩ (.node 33 ⟨7,4365485224580,0,28207570182189,[(1,16853129046)],[33,35,39,47,55,63]⟩ .empty .empty) (.node 39 ⟨9,5109469627679,0,31935918762207,[(35,-3009643870488),(7,33706258092)],[39,47,55,63]⟩ .empty .empty)) (.node 63 ⟨12,0,0,0,[(55,22982211789276),(47,7674605976798),(31,50559387138)],[63]⟩ (.node 55 ⟨11,3830368631546,0,26812580420822,[(39,6395504980665),(23,42132822615)],[55,63]⟩ .empty .empty) .empty)))
noncomputable def view : Image := ⟨[0,1,3,7,15,23,31,33,35,39,47,55,63],13,63,-18658619591695,#[],[0,1,3,7,15,23,31,33,35,39,47,55],true,catalog⟩
noncomputable def q0 : List (Nat × Nat) := []
noncomputable def qs : List (Nat × Nat) := q0
noncomputable def row : Evidence := ⟨key,packet,[]⟩
theorem checked : Rapid.certify row view qs = true := by decide +kernel
theorem excluded : Impossible ([0,1,3,7,7,1],0) := by
  intro α R A L g
  exact FastBoard.certified row checked
end NOTTKernel.R11056

namespace NOTTKernel.R11057
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096

noncomputable def key : Node := ([0,1,3,7,7,3],0)
noncomputable def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1217932271446497573453601,[],[[3718359705177180061880430000,7,3,4],[4214378993262017324944370000,7,4,5],[346944773256100000,24,5,1214711769170000,7714446721778647],[5367503793960170461140000000,1,0],[5367503793960170461140000000,1,1],[5367503793960170461140000000,1,2],[5367503793960170461140000000,1,3],[5367503793960170461140000000,1,4],[5367503793960170461140000000,1,5]]⟩

noncomputable def catalog : SiteCache.Index := (.node 31 ⟨6,4418746842,0,30931227894,[(23,19131804069325),(15,6375465892260)],[31,63]⟩ (.node 7 ⟨3,5105872739159,0,26813294367931,[(3,-2269256355909)],[7,15,23,31,39,47,55,63]⟩ (.node 1 ⟨1,3491541466769,0,21213881765458,[(0,4418746842)],[1,3,7,15,23,31,35,39,47,55,63]⟩ (.node 0 ⟨0,3495960213611,0,21222719259142,[],[0,1,3,7,15,23,31,35,39,47,55,63]⟩ .empty .empty) (.node 3 ⟨2,4349453953856,0,23787619226719,[(1,-1715824974174)],[3,7,15,23,31,35,39,47,55,63]⟩ .empty .empty)) (.node 23 ⟨5,3830779560707,0,22989096111084,[(7,5100372713808)],[23,31,55,63]⟩ (.node 15 ⟨4,1279511925294,0,7681490298606,[(7,15305443255460)],[15,31,47,63]⟩ .empty .empty) .empty)) (.node 47 ⟨9,1275093178452,0,8925652249164,[(39,19131804069325),(15,22093734210)],[47,63]⟩ (.node 39 ⟨8,5101453992317,0,31883817132354,[(35,-3025675141212),(7,17674987368)],[39,47,55,63]⟩ (.node 35 ⟨7,4345035207014,0,28101723205839,[(3,13256240526)],[35,39,47,55,63]⟩ .empty .empty) .empty) (.node 63 ⟨11,0,0,0,[(55,22958164883190),(47,7650559070712),(31,26512481052)],[63]⟩ (.node 55 ⟨10,3826360813865,0,26784525697055,[(39,6375465892260),(23,22093734210)],[55,63]⟩ .empty .empty) .empty)))
noncomputable def view : Image := ⟨[0,1,3,7,15,23,31,35,39,47,55,63],12,63,-19264437590785,#[],[0,1,3,7,15,23,31,35,39,47,55],true,catalog⟩
noncomputable def q0 : List (Nat × Nat) := [(15,1152921504606846975),(31,1152921504606846975)]
noncomputable def qs : List (Nat × Nat) := q0
noncomputable def row : Evidence := ⟨key,packet,[]⟩
theorem checked : Rapid.certify row view qs = true := by decide +kernel
theorem excluded : Impossible ([0,1,3,7,7,3],0) := by
  intro α R A L g
  exact FastBoard.certified row checked
end NOTTKernel.R11057
