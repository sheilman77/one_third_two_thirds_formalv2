module

public import NOTT.KProof.SharedStart
public import NOTT.KProof.Replay2
public import NOTT.KProof.Codec
public import NOTT.KProof.Prices
public import NOTT.KProof.FastBoard
public import NOTT.KProof.NaturalStart

public import NOTT.KProof.Swift

@[expose] public section

namespace NOTTKernel.R09986
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096

noncomputable def key : Node := ([0,0,1,5,13,31],7)
noncomputable def packet : Insertion.Rows.Replay.Packet := ⟨3000000000,30035014324716,[],[[952424697655800000,4,1,2],[95300826973440000000,1,5],[365050201562800000,16],[58357207860000000,1,0],[58357207860000000,1,1],[58357207860000000,1,2],[58357207860000000,1,3],[58357207860000000,1,4]]⟩

noncomputable def catalog : SiteCache.Index := (.node 7 ⟨5,3180584712972,0,22258257270018,[(5,21174953924121),(3,-8825046075879)],[7,15,31,63]⟩ (.node 2 ⟨2,9726201309,0,9803999709736,[(0,7058317974707)],[2,3,7,15,31,63]⟩ (.node 1 ⟨1,7297220662386,0,31666483092967,[(0,-229176486370)],[1,3,5,7,13,15,29,31,63]⟩ (.node 0 ⟨0,7068044176016,0,23920635659150,[],[0,1,2,3,5,7,13,15,29,31,63]⟩ .empty .empty) .empty) (.node 5 ⟨4,10238902687679,0,50491529168846,[(1,-5883364050586)],[5,7,13,15,29,31,63]⟩ (.node 3 ⟨3,238902687679,0,10491529168846,[(2,-458352972740),(1,14116635949414)],[3,7,15,31,63]⟩ .empty .empty) .empty)) (.node 29 ⟨8,10235012207155,0,64586767475378,[(13,7780961048)],[29,31,63]⟩ (.node 15 ⟨7,3178639472710,0,22248531068708,[(13,28233271898828),(7,7780961048)],[15,31,63]⟩ (.node 13 ⟨6,10236957447417,0,57540120942243,[(5,5835720786)],[13,15,29,31,63]⟩ .empty .empty) .empty) (.node 63 ⟨10,0,0,0,[(31,19060165394688)],[63]⟩ (.node 31 ⟨9,3176694232448,0,22236859627136,[(29,35291589873535),(15,9726201310)],[31,63]⟩ .empty .empty) .empty)))
noncomputable def view : Image := ⟨[0,1,2,3,5,7,13,15,29,31,63],11,63,-30722116160814,#[],[3,5,7,13,15,29,31],true,catalog⟩
noncomputable def q0 : List (Nat × Nat) := [(3,4),(7,3)]
noncomputable def qs : List (Nat × Nat) := q0
noncomputable def row : Evidence := ⟨key,packet,[]⟩
theorem checked : Rapid.certify row view qs = true := by decide +kernel
theorem excluded : Impossible ([0,0,1,5,13,31],7) := by
  intro α R A L g
  exact FastBoard.certified row checked
end NOTTKernel.R09986

namespace NOTTKernel.R09987
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096

noncomputable def key : Node := ([0,0,1,5,15,3],7)
noncomputable def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10003901411212,[],[[569669580231500000,0,1,2],[383812292429600000,0,4,5],[4140730108400000000,1,5],[517584977510000,7,4,5],[6502352020000000,1,0],[6502352020000000,1,1],[6502352020000000,1,2],[6502352020000000,1,3],[6502352020000000,1,4]]⟩

noncomputable def catalog : SiteCache.Index := (.node 13 ⟨6,415373481243,0,2866769739962,[(5,1950705606)],[13,15,31,47,63]⟩ (.node 3 ⟨3,428888291062,0,2933693553855,[(2,-24428678830),(1,-24428678830)],[3,7,15,31,35,39,47,63]⟩ (.node 1 ⟨1,416673951647,0,2897050535610,[(0,650235202)],[1,3,5,7,13,15,31,35,39,47,63]⟩ (.node 0 ⟨0,417324186849,0,2898351006014,[],[0,1,2,3,5,7,13,15,31,35,39,47,63]⟩ .empty .empty) (.node 2 ⟨2,416673951647,0,2897050535610,[(0,650235202)],[2,3,7,15,31,35,39,47,63]⟩ .empty .empty)) (.node 7 ⟨5,428238055860,0,2931092613047,[(5,-36643018245),(3,1950705606)],[7,15,31,39,47,63]⟩ (.node 5 ⟨4,416023716445,0,2869370680770,[(1,5697996272719)],[5,7,13,15,31,39,47,63]⟩ .empty .empty) .empty)) (.node 39 ⟨10,65923542771,0,460814564195,[(35,2600940808),(7,5287380976652)],[39,47,63]⟩ (.node 31 ⟨8,362314513089,0,2536201591623,[(15,326366537845)],[31,63]⟩ (.node 15 ⟨7,427587820658,0,2927841437037,[(13,-48857357660),(7,2600940808)],[15,31,47,63]⟩ .empty .empty) (.node 35 ⟨9,66573777973,0,464065740205,[(3,4925066463563)],[35,39,47,63]⟩ .empty .empty)) (.node 63 ⟨12,0,0,0,[(47,391639845414),(31,2173887078534)],[63]⟩ (.node 47 ⟨11,65273307569,0,456913152983,[(39,3251176010),(15,5649695489741)],[47,63]⟩ .empty .empty) .empty)))
noncomputable def view : Image := ⟨[0,1,2,3,5,7,13,15,31,35,39,47,63],13,63,-6226278162735,#[],[3,5,7,13,15,31,35,39,47],true,catalog⟩
noncomputable def q0 : List (Nat × Nat) := [(3,326552),(7,12),(15,2),(31,7),(35,19)]
noncomputable def qs : List (Nat × Nat) := q0
noncomputable def row : Evidence := ⟨key,packet,[]⟩
theorem checked : Rapid.certify row view qs = true := by decide +kernel
theorem excluded : Impossible ([0,0,1,5,15,3],7) := by
  intro α R A L g
  exact FastBoard.certified row checked
end NOTTKernel.R09987

namespace NOTTKernel.R09988
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096

noncomputable def key : Node := ([0,0,1,5,15,5],7)
noncomputable def packet : Insertion.Rows.Replay.Packet := ⟨1260000000000,12628176145643520,[1,1,1,2,1,3,1,4,4,1,4,2,10,14],[[507379735480212000000,4,1,2],[31969247770517400000000,1,5],[28253293959744000000,7,4,5],[50288149881522000000,20],[46960242739200000000,1,0],[46960242739200000000,1,1],[46960242739200000000,1,2],[46960242739200000000,1,3],[46960242739200000000,1,4],[1,33,3,0,6034577985782640000000000],[1,34,3,1,3017288992891320000000000]]⟩

noncomputable def catalog : SiteCache.Index := (.node 15 ⟨7,3098298748170,0,18884709458129,[(13,17294812147636),(7,14908013568)],[15,31,47,63]⟩ (.node 3 ⟨3,12089237258,-2394673803882,6543598417873,[(2,-578851465328),(1,8647406073818)],[3,7,15,31,39,47,63]⟩ (.node 1 ⟨1,4335792274167,0,19514707528600,[(0,-289425732664)],[1,3,5,7,13,15,31,37,39,45,47,63]⟩ (.node 0 ⟨0,4046366541503,0,14322727293699,[],[0,1,2,3,5,7,13,15,31,37,39,45,47,63]⟩ .empty .empty) (.node 2 ⟨2,-277336495406,0,5952657715287,[(0,4323703036909)],[2,3,7,15,31,39,47,63]⟩ .empty .empty)) (.node 7 ⟨5,3102025751562,0,18903344475089,[(5,12971109110727),(3,-9269809542912)],[7,15,31,39,47,63]⟩ (.node 5 ⟨4,7425728788471,0,36198156622725,[(1,-6179873028608)],[5,7,13,15,31,37,39,45,47,63]⟩ .empty .empty) (.node 13 ⟨6,7422001785079,0,40503224642674,[(5,11181010176)],[13,15,31,45,47,63]⟩ .empty .empty))) (.node 45 ⟨11,7127084815970,0,45565890674881,[(37,14908013568),(13,1179667876436)],[45,47,63]⟩ (.node 37 ⟨9,7130811819362,0,41264549658324,[(5,884750907327)],[37,39,45,47,63]⟩ (.node 31 ⟨8,294916969109,0,2064418783763,[(15,14016908895305)],[31,63]⟩ .empty .empty) (.node 39 ⟨10,2807108782453,0,19646034473779,[(37,17294812147636),(7,1179667876436)],[39,47,63]⟩ .empty .empty)) (.node 63 ⟨13,0,0,0,[(47,16820290674366),(31,1769501814654)],[63]⟩ (.node 47 ⟨12,2803381779061,0,19623672453427,[(45,21618515184545),(39,18635016960),(15,1474584845545)],[47,63]⟩ .empty .empty) .empty)))
noncomputable def view : Image := ⟨[0,1,2,3,5,7,13,15,31,37,39,45,47,63],14,63,-19176889437828,#[],[3,5,7,13,15,31,37,39,45,47],false,catalog⟩
noncomputable def q0 : List (Nat × Nat) := [(3,113),(5,3),(7,3),(13,3),(15,3),(31,7),(37,3),(39,3),(45,3),(47,3)]
noncomputable def qs : List (Nat × Nat) := q0
noncomputable def row : Evidence := ⟨key,packet,[]⟩
theorem checked : Rapid.certify row view qs = true := by decide +kernel
theorem excluded : Impossible ([0,0,1,5,15,5],7) := by
  intro α R A L g
  exact FastBoard.certified row checked
end NOTTKernel.R09988
