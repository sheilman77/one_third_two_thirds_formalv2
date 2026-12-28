module

public import NOTT.KProof.SharedStart
public import NOTT.KProof.Replay2
public import NOTT.KProof.Codec
public import NOTT.KProof.Prices
public import NOTT.KProof.FastBoard
public import NOTT.KProof.NaturalStart

public import NOTT.KProof.Swift

@[expose] public section

namespace NOTTKernel.R07897
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096

noncomputable def key : Node := ([0,0,1,7,15,7,39],1)
noncomputable def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10089797221108,[],[[50000000000000000,7,4,5],[2500000000000000000000,5,5,6],[125000000000000000000,25,6,20,157],[128281744440000000,1,0],[128281744440000000,1,1],[128281744440000000,1,2],[128281744440000000,1,3],[128281744440000000,1,4],[128281744440000000,1,5],[128281744440000000,1,6]]⟩

noncomputable def catalog : SiteCache.Index := (.node 31 ⟨7,25656348888,0,192422616660,[(15,31277890872220)],[31,63,127]⟩ (.node 3 ⟨3,2564140872220,0,22870345233320,[(2,25656348888),(1,25656348888)],[3,7,15,31,39,47,63,103,111,127]⟩ (.node 1 ⟨1,2576969046664,0,22908829756652,[(0,12828174444)],[1,3,5,7,15,31,39,47,63,103,111,127]⟩ (.node 0 ⟨0,2589797221108,0,22934486105540,[],[0,1,2,3,5,7,15,31,39,47,63,103,111,127]⟩ .empty .empty) (.node 2 ⟨2,2576969046664,0,22908829756652,[(0,12828174444)],[2,3,7,15,31,39,47,63,103,111,127]⟩ .empty .empty)) (.node 7 ⟨5,6294062697776,0,37790032535544,[(5,-11189765476668),(3,-11189765476668)],[7,15,31,39,47,63,103,111,127]⟩ (.node 5 ⟨4,2564140872220,0,22870345233320,[(1,25656348888)],[5,7,15,31,39,47,63,103,111,127]⟩ .empty .empty) (.node 15 ⟨6,6281234523332,0,37725891663324,[(7,51312697776)],[15,31,47,63,111,127]⟩ .empty .empty))) (.node 103 ⟨11,6268406348888,0,50134422616660,[(39,64140872220)],[103,111,127]⟩ (.node 47 ⟨9,6268406348888,0,43891672616660,[(39,64140872220),(15,64140872220)],[47,63,111,127]⟩ (.node 39 ⟨8,6281234523332,0,43968641663324,[(7,51312697776)],[39,47,63,103,111,127]⟩ .empty .empty) (.node 63 ⟨10,12828174444,0,102625395552,[(47,37533469046664),(31,76969046664)],[63,127]⟩ .empty .empty)) (.node 127 ⟨13,0,0,0,[(111,43789047221108),(63,89797221108)],[127]⟩ (.node 111 ⟨12,6255578174444,0,50044625395552,[(103,76969046664),(47,76969046664)],[111,127]⟩ .empty .empty) .empty)))
noncomputable def view : Image := ⟨[0,1,2,3,5,7,15,31,39,47,63,103,111,127],14,127,-17399063115229,#[],[1,2,3,5,7,15,31,39,47,63,103,111],true,catalog⟩
noncomputable def q0 : List (Nat × Nat) := []
noncomputable def qs : List (Nat × Nat) := q0
noncomputable def row : Evidence := ⟨key,packet,[]⟩
theorem checked : Rapid.certify row view qs = true := by decide +kernel
theorem excluded : Impossible ([0,0,1,7,15,7,39],1) := by
  intro α R A L g
  exact FastBoard.certified row checked
end NOTTKernel.R07897

namespace NOTTKernel.R07898
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096

noncomputable def key : Node := ([0,0,1,7,15,7,47],1)
noncomputable def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10083981714166,[],[[50000000000000000,7,4,5],[781387500000000000000,5,5,6],[210930625000000000000,25,6,20,157],[119973877380000000,1,0],[119973877380000000,1,1],[119973877380000000,1,2],[119973877380000000,1,3],[119973877380000000,1,4],[119973877380000000,1,5],[119973877380000000,1,6]]⟩

noncomputable def catalog : SiteCache.Index := (.node 15 ⟨6,6278742163214,0,41145670142498,[(7,47989550952)],[15,31,47,63,111,127]⟩ (.node 3 ⟨3,4278599438690,0,33157096632140,[(2,23994775476),(1,23994775476)],[3,7,15,31,39,47,63,111,127]⟩ (.node 1 ⟨1,4290596826428,0,33193088795354,[(0,11997387738)],[1,3,5,7,15,31,39,47,63,111,127]⟩ (.node 0 ⟨0,4302594214166,0,33217083570830,[],[0,1,2,3,5,7,15,31,39,47,63,111,127]⟩ .empty .empty) (.node 2 ⟨2,4290596826428,0,33193088795354,[(0,11997387738)],[2,3,7,15,31,39,47,63,111,127]⟩ .empty .empty)) (.node 7 ⟨5,6290739550952,0,41205657081188,[(5,-6036420336786),(3,-6036420336786)],[7,15,31,39,47,63,111,127]⟩ (.node 5 ⟨4,4278599438690,0,33157096632140,[(1,23994775476)],[5,7,15,31,39,47,63,111,127]⟩ .empty .empty) .empty)) (.node 63 ⟨10,3449222387738,0,27593779101904,[(47,37528484326428),(31,-20551365673572)],[63,127]⟩ (.node 39 ⟨8,9715967163214,0,71448995142498,[(7,-13700910449048)],[39,47,63,111,127]⟩ (.node 31 ⟨7,23994775476,0,3617185816070,[(15,31273736938690)],[31,63,127]⟩ .empty .empty) (.node 47 ⟨9,9703969775476,0,71377010816070,[(39,59986938690),(15,-17126138061310)],[47,63,111,127]⟩ .empty .empty)) (.node 127 ⟨12,0,0,0,[(111,43783231714166),(63,24144556714166)],[127]⟩ (.node 111 ⟨11,6254747387738,0,50037979101904,[(47,20695334326428)],[111,127]⟩ .empty .empty) .empty)))
noncomputable def view : Image := ⟨[0,1,2,3,5,7,15,31,39,47,63,111,127],13,127,-30859000123014,#[],[1,2,3,5,7,15,31,39,47,63,111],true,catalog⟩
noncomputable def q0 : List (Nat × Nat) := [(31,2)]
noncomputable def qs : List (Nat × Nat) := q0
noncomputable def row : Evidence := ⟨key,packet,[]⟩
theorem checked : Rapid.certify row view qs = true := by decide +kernel
theorem excluded : Impossible ([0,0,1,7,15,7,47],1) := by
  intro α R A L g
  exact FastBoard.certified row checked
end NOTTKernel.R07898

namespace NOTTKernel.R07899
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096

noncomputable def key : Node := ([0,0,1,7,15,7,63],1)
noncomputable def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10071604232224,[],[[50000000000000000,7,4,5],[1750060000000000000000,5,5,6],[162497000000000000000,25,6,20,157],[102291760320000000,1,0],[102291760320000000,1,1],[102291760320000000,1,2],[102291760320000000,1,3],[102291760320000000,1,4],[102291760320000000,1,5],[102291760320000000,1,6]]⟩

noncomputable def catalog : SiteCache.Index := (.node 15 ⟨6,6273437528096,0,39171192696672,[(7,40916704128)],[15,31,47,63,127]⟩ (.node 3 ⟨3,3301085880160,0,27292015280960,[(2,20458352064),(1,20458352064)],[3,7,15,31,39,47,63,127]⟩ (.node 1 ⟨1,3311315056192,0,27322702809056,[(0,10229176032)],[1,3,5,7,15,31,39,47,63,127]⟩ (.node 0 ⟨0,3321544232224,0,27343161161120,[],[0,1,2,3,5,7,15,31,39,47,63,127]⟩ .empty .empty) (.node 2 ⟨2,3311315056192,0,27322702809056,[(0,10229176032)],[2,3,7,15,31,39,47,63,127]⟩ .empty .empty)) (.node 7 ⟨5,6283666704128,0,39222338576832,[(5,-8947742471904),(3,-8947742471904)],[7,15,31,39,47,63,127]⟩ (.node 5 ⟨4,3301085880160,0,27292015280960,[(1,20458352064)],[5,7,15,31,39,47,63,127]⟩ .empty .empty) .empty)) (.node 47 ⟨9,7763088352064,0,55851727640480,[(39,51145880160),(15,-7448254119840)],[47,63,127]⟩ (.node 39 ⟨8,7773317528096,0,55913102696672,[(7,-5958603295872)],[39,47,63,127]⟩ (.node 31 ⟨7,20458352064,0,1653317640480,[(15,31264895880160)],[31,63,127]⟩ .empty .empty) .empty) (.node 127 ⟨11,0,0,0,[(63,10570764232224)],[127]⟩ (.node 63 ⟨10,1510109176032,0,12080873408256,[(47,37517875056192),(31,-8937904943808)],[63,127]⟩ .empty .empty) .empty)))
noncomputable def view : Image := ⟨[0,1,2,3,5,7,15,31,39,47,63,127],12,127,-23188577694793,#[],[1,2,3,5,7,15,31,39,47,63],true,catalog⟩
noncomputable def q0 : List (Nat × Nat) := []
noncomputable def qs : List (Nat × Nat) := q0
noncomputable def row : Evidence := ⟨key,packet,[]⟩
theorem checked : Rapid.certify row view qs = true := by decide +kernel
theorem excluded : Impossible ([0,0,1,7,15,7,63],1) := by
  intro α R A L g
  exact FastBoard.certified row checked
end NOTTKernel.R07899
