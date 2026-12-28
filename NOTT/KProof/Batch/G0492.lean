module

public import NOTT.KProof.SharedStart
public import NOTT.KProof.Replay2
public import NOTT.KProof.Codec
public import NOTT.KProof.Prices
public import NOTT.KProof.FastBoard
public import NOTT.KProof.NaturalStart

public import NOTT.KProof.Swift

@[expose] public section

namespace NOTTKernel.R06689
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096

noncomputable def key : Node := ([0,0,1,2,10],1)
noncomputable def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10011905157264,[],[[93324623000000,0,0,1],[49995333768850000,7,0,1],[2499766688442000000000,5,1,3],[25021477198950000000,1,4],[23810314530000000,1,0],[23810314530000000,1,1],[23810314530000000,1,2],[23810314530000000,1,3]]⟩

noncomputable def catalog : SiteCache.Index := (.node 10 ⟨6,8749077180510,0,37503218504841,[(2,-4994771313978)],[10,11,15,26,27,31]⟩ (.node 3 ⟨3,7143094359,0,2535482160237,[(2,12489096858324),(1,4762062904)],[3,7,11,15,27,31]⟩ (.node 1 ⟨1,9524125811,0,2542625254592,[(0,6244548429162)],[1,3,5,7,11,15,27,31]⟩ (.node 0 ⟨0,6254072554973,0,15031722112916,[],[0,1,2,3,5,7,10,11,15,26,27,31]⟩ .empty .empty) (.node 2 ⟨2,6251691523521,0,21269127447723,[(0,3314277682)],[2,3,7,10,11,15,26,27,31]⟩ .empty .empty)) (.node 7 ⟨5,4762062906,0,2525958034425,[(5,7143094356),(3,7143094359)],[7,15,31]⟩ (.node 5 ⟨4,7143094358,0,2535482160233,[(1,4762062906)],[5,7,15,31]⟩ .empty .empty) .empty)) (.node 26 ⟨9,6246929460615,0,31237028334528,[(10,7506443159685)],[26,27,31]⟩ (.node 15 ⟨8,2502147719895,0,15012886319370,[(11,9524125812),(7,-9989542627956)],[15,31]⟩ (.node 11 ⟨7,2504528751348,0,12525024788193,[(10,18733645287486),(3,-7492156970967)],[11,15,27,31]⟩ .empty .empty) .empty) (.node 31 ⟨11,0,0,0,[(27,11905157265),(15,12510738599475)],[31]⟩ (.node 27 ⟨10,2381031453,0,14286188718,[(26,24978193716648),(11,10008590879580)],[27,31]⟩ .empty .empty) .empty)))
noncomputable def view : Image := ⟨[0,1,2,3,5,7,10,11,15,26,27,31],12,31,-14285139513937,#[],[1,2,3,5,7,10,11,15,26,27],true,catalog⟩
noncomputable def q0 : List (Nat × Nat) := [(1,16385),(3,4),(5,4),(7,2)]
noncomputable def qs : List (Nat × Nat) := q0
noncomputable def row : Evidence := ⟨key,packet,[]⟩
theorem checked : Rapid.certify row view qs = true := by decide +kernel
theorem excluded : Impossible ([0,0,1,2,10],1) := by
  intro α R A L g
  exact FastBoard.certified row checked
end NOTTKernel.R06689

namespace NOTTKernel.R06690
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096

noncomputable def key : Node := ([0,0,1,2,11],1)
noncomputable def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10008871960171,[],[[824525899905300000,0,0,1],[8773705004740000,7,0,1],[8791448925080000000,1,4],[17743920340000000,1,0],[17743920340000000,1,1],[17743920340000000,1,2],[17743920340000000,1,3]]⟩

noncomputable def catalog : SiteCache.Index := (.node 7 ⟨5,880919284542,0,5283741315218,[(5,-2626788325320),(3,5323176102)],[7,15,31]⟩ (.node 2 ⟨2,1979909006976,0,7705114374080,[(0,7369662890613)],[2,3,7,10,11,15,27,31]⟩ (.node 1 ⟨1,7097568136,0,1786680057560,[(0,1097215330400)],[1,3,5,7,11,15,27,31]⟩ (.node 0 ⟨0,1104312898536,0,3981110718360,[],[0,1,2,3,5,7,10,11,15,27,31]⟩ .empty .empty) .empty) (.node 5 ⟨4,5323176102,0,1781356881458,[(1,3548784068)],[5,7,15,31]⟩ (.node 3 ⟨3,882693676576,0,4413468382880,[(2,2194430660800),(1,-1751192216880)],[3,7,11,15,27,31]⟩ .empty .empty) .empty)) (.node 15 ⟨8,879144892508,0,5274869355048,[(11,7097568136),(7,7097568136)],[15,31]⟩ (.node 11 ⟨7,880919284542,0,4406370814744,[(10,3291645991200),(3,5323176102)],[11,15,27,31]⟩ (.node 10 ⟨6,1978134614942,0,8795232136344,[(2,3548784068)],[10,11,15,27,31]⟩ .empty .empty) .empty) (.node 31 ⟨10,0,0,0,[(27,8871960170),(15,4395724462540)],[31]⟩ (.node 27 ⟨9,1774392034,0,10646352204,[(11,3516579570032)],[27,31]⟩ .empty .empty) .empty)))
noncomputable def view : Image := ⟨[0,1,2,3,5,7,10,11,15,27,31],11,31,-8077905085116,#[],[1,2,3,5,7,10,11,15,27],true,catalog⟩
noncomputable def q0 : List (Nat × Nat) := [(1,1025),(5,4),(7,3)]
noncomputable def qs : List (Nat × Nat) := q0
noncomputable def row : Evidence := ⟨key,packet,[]⟩
theorem checked : Rapid.certify row view qs = true := by decide +kernel
theorem excluded : Impossible ([0,0,1,2,11],1) := by
  intro α R A L g
  exact FastBoard.certified row checked
end NOTTKernel.R06690

namespace NOTTKernel.R06691
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096

noncomputable def key : Node := ([0,0,1,2,15],1)
noncomputable def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10006483223194,[],[[913160250671400000,0,0,1],[17905102954300000,0,2,3],[6906431083810000000,1,4],[12966446390000000,1,0],[12966446390000000,1,1],[12966446390000000,1,2],[12966446390000000,1,3]]⟩

noncomputable def catalog : SiteCache.Index := (.node 7 ⟨5,691939753020,0,4150341873481,[(5,3889933917),(3,3889933917)],[7,15,31]⟩ (.node 2 ⟨2,694533042298,0,4159418385954,[(0,9132899151353)],[2,3,7,10,11,15,31]⟩ (.node 1 ⟨1,694533042298,0,4159418385954,[(0,1296644639)],[1,3,5,7,11,15,31]⟩ (.node 0 ⟨0,695829686937,0,4162011675232,[],[0,1,2,3,5,7,10,11,15,31]⟩ .empty .empty) .empty) (.node 5 ⟨4,693236397659,0,4155528452037,[(1,2593289278)],[5,7,15,31]⟩ (.node 3 ⟨3,693236397659,0,4155528452037,[(2,2593289278),(1,2593289278)],[3,7,11,15,31]⟩ .empty .empty) .empty)) (.node 15 ⟨8,690643108381,0,4143858650286,[(11,5186578556),(7,5186578556)],[15,31]⟩ (.node 11 ⟨7,691939753020,0,4150341873481,[(10,3889933917),(3,182940963460)],[11,15,31]⟩ (.node 10 ⟨6,693236397659,0,4155528452037,[(2,181644318821)],[10,11,15,31]⟩ .empty .empty) .empty) (.node 31 ⟨9,0,0,0,[(15,3453215541905)],[31]⟩ .empty .empty)))
noncomputable def view : Image := ⟨[0,1,2,3,5,7,10,11,15,31],10,31,-7519475457585,#[],[1,2,3,5,7,10,11,15],true,catalog⟩
noncomputable def q0 : List (Nat × Nat) := [(1,33),(5,4),(7,3)]
noncomputable def qs : List (Nat × Nat) := q0
noncomputable def row : Evidence := ⟨key,packet,[]⟩
theorem checked : Rapid.certify row view qs = true := by decide +kernel
theorem excluded : Impossible ([0,0,1,2,15],1) := by
  intro α R A L g
  exact FastBoard.certified row checked
end NOTTKernel.R06691
