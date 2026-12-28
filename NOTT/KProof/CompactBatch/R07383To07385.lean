module

public import NOTT.KProof.SharedStart
public import NOTT.KProof.Replay2
public import NOTT.KProof.Codec
public import NOTT.KProof.Prices
public import NOTT.KProof.FastBoard
public import NOTT.KProof.NaturalStart

public import NOTT.KProof.Swift

@[expose] public section

namespace NOTTKernel.R07383
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096

noncomputable def key : Node := ([0,0,1,3,7,31,23],1)
noncomputable def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10003756043913,[],[[613052392999200000,0,0,1],[297997373569700000,0,3,4],[3350073539770000,7,0,1],[2194876263560000,7,5,6],[16750367698850000000,25,6,20,157],[5365777020000000,1,0],[5365777020000000,1,1],[5365777020000000,1,2],[5365777020000000,1,3],[5365777020000000,1,4],[5365777020000000,1,5],[5365777020000000,1,6]]⟩

noncomputable def catalog : SiteCache.Index := (.node 15 ⟨7,336617087082,0,2526392986726,[(11,2146310808),(7,2146310808)],[15,31,63,95,127]⟩ (.node 3 ⟨3,337690242486,0,2531222186044,[(2,837620019018),(1,-668941552550)],[3,7,11,15,23,31,63,87,95,127]⟩ (.node 1 ⟨1,3219466211,0,1192802503242,[(0,418810009509)],[1,3,5,7,11,15,23,31,63,87,95,127]⟩ (.node 0 ⟨0,422029475720,0,2030422522260,[],[0,1,2,3,5,7,11,15,23,31,63,87,95,127]⟩ .empty .empty) (.node 2 ⟨2,756500251995,0,3787652214571,[(0,5796053153717)],[2,3,7,11,15,23,31,63,87,95,127]⟩ .empty .empty)) (.node 7 ⟨5,337153664784,0,2529075875236,[(5,-1003412328825),(3,1609733106)],[7,15,23,31,63,87,95,127]⟩ (.node 5 ⟨4,2682888509,0,1191192770136,[(1,1073155404)],[5,7,15,23,31,63,87,95,127]⟩ .empty .empty) (.node 11 ⟨6,337153664784,0,2529075875236,[(3,1609733106)],[11,15,31,63,95,127]⟩ .empty .empty))) (.node 87 ⟨11,275114431290,0,2200378872618,[(23,580281526615)],[87,95,127]⟩ (.node 31 ⟨9,390634158911,0,2850495417700,[(23,2682888510),(15,-270085359145)],[31,63,95,127]⟩ (.node 23 ⟨8,391170736613,0,2853714883912,[(7,2763905448381)],[23,31,63,87,95,127]⟩ .empty .empty) (.node 63 ⟨10,116056305323,0,928450442584,[(31,1647467121528)],[63,127]⟩ .empty .empty)) (.node 127 ⟨13,0,0,0,[(95,1922044975116),(63,812394137261)],[127]⟩ (.node 95 ⟨12,274577853588,0,2196622828704,[(87,3219466212),(31,696337831938)],[95,127]⟩ .empty .empty) .empty)))
noncomputable def view : Image := ⟨[0,1,2,3,5,7,11,15,23,31,63,87,95,127],14,127,-5505383202445,#[],[1,2,3,5,7,11,15,23,31,63,87,95],true,catalog⟩
noncomputable def q0 : List (Nat × Nat) := [(1,262144),(5,16),(7,4),(15,2)]
noncomputable def qs : List (Nat × Nat) := q0
noncomputable def row : Evidence := ⟨key,packet,[]⟩
theorem checked : Rapid.certify row view qs = true := by decide +kernel
theorem excluded : Impossible ([0,0,1,3,7,31,23],1) := by
  intro α R A L g
  exact FastBoard.certified row checked
end NOTTKernel.R07383

namespace NOTTKernel.R07384
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096

noncomputable def key : Node := ([0,0,1,3,7,31,31],1)
noncomputable def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10001867974800,[],[[640297902159500000,0,0,1],[311505468841500000,0,3,4],[2350762092500000,7,5,6],[12344504036950000000,25,6,20,157],[2668535430000000,1,0],[2668535430000000,1,1],[2668535430000000,1,2],[2668535430000000,1,3],[2668535430000000,1,4],[2668535430000000,1,5],[2668535430000000,1,6]]⟩

noncomputable def catalog : SiteCache.Index := (.node 11 ⟨6,247957494910,0,1805410820583,[(3,800560629)],[11,15,31,63,95,127]⟩ (.node 3 ⟨3,248224348453,0,1806478234755,[(2,533707086),(1,533707086)],[3,7,11,15,23,31,63,95,127]⟩ (.node 1 ⟨1,248491201996,0,1807278795384,[(0,266853543)],[1,3,5,7,11,15,23,31,63,95,127]⟩ (.node 0 ⟨0,248758055539,0,1807812502470,[],[0,1,2,3,5,7,11,15,23,31,63,95,127]⟩ .empty .empty) (.node 2 ⟨2,248491201996,0,1807278795384,[(0,6403245875138)],[2,3,7,11,15,23,31,63,95,127]⟩ .empty .empty)) (.node 7 ⟨5,247957494910,0,1805410820583,[(5,800560629),(3,800560629)],[7,15,23,31,63,95,127]⟩ (.node 5 ⟨4,248224348453,0,1806478234755,[(1,533707086)],[5,7,15,23,31,63,95,127]⟩ .empty .empty) .empty)) (.node 63 ⟨10,12080725032,0,96645800256,[(31,1762627527612)],[63,127]⟩ (.node 23 ⟨8,247690641367,0,1804076552868,[(7,3116122102587)],[23,31,63,95,127]⟩ (.node 15 ⟨7,247690641367,0,1804076552868,[(11,1067414172),(7,1067414172)],[15,31,63,95,127]⟩ .empty .empty) (.node 31 ⟨9,305851979634,0,2153044582470,[(23,-290806691335),(15,-290806691335)],[31,63,95,127]⟩ .empty .empty)) (.node 127 ⟨12,0,0,0,[(95,2056398782214),(63,84565075224)],[127]⟩ (.node 95 ⟨11,293771254602,0,2350170036816,[(31,72484350192)],[95,127]⟩ .empty .empty) .empty)))
noncomputable def view : Image := ⟨[0,1,2,3,5,7,11,15,23,31,63,95,127],13,127,-5045951698656,#[],[1,2,3,5,7,11,15,23,31,63,95],true,catalog⟩
noncomputable def q0 : List (Nat × Nat) := [(1,116719616),(3,4),(5,16),(7,4),(11,6),(15,6)]
noncomputable def qs : List (Nat × Nat) := q0
noncomputable def row : Evidence := ⟨key,packet,[]⟩
theorem checked : Rapid.certify row view qs = true := by decide +kernel
theorem excluded : Impossible ([0,0,1,3,7,31,31],1) := by
  intro α R A L g
  exact FastBoard.certified row checked
end NOTTKernel.R07384

namespace NOTTKernel.R07385
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096

noncomputable def key : Node := ([0,0,1,3,7,31,63],1)
noncomputable def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10002037455588,[],[[568357902613500000,0,0,1],[370127885440100000,0,3,4],[3075710597320000,7,0,1],[15378552986600000000,25,6,20,157],[2910650840000000,1,0],[2910650840000000,1,1],[2910650840000000,1,2],[2910650840000000,1,3],[2910650840000000,1,4],[2910650840000000,1,5],[2910650840000000,1,6]]⟩

noncomputable def catalog : SiteCache.Index := (.node 11 ⟨6,308735320068,0,2468136170040,[(3,873195252)],[11,15,31,63,127]⟩ (.node 3 ⟨3,309026385152,0,2469300430376,[(2,768617823424),(1,-614559989296)],[3,7,11,15,23,31,63,127]⟩ (.node 1 ⟨1,1746390504,0,1239889386700,[(0,384308911712)],[1,3,5,7,11,15,23,31,63,127]⟩ (.node 0 ⟨0,386055302216,0,2008507210124,[],[0,1,2,3,5,7,11,15,23,31,63,127]⟩ .empty .empty) (.node 2 ⟨2,693335296864,0,3622227165512,[(0,5376299031487)],[2,3,7,11,15,23,31,63,127]⟩ .empty .empty)) (.node 7 ⟨5,308735320068,0,2468136170040,[(5,-921839983944),(3,873195252)],[7,15,23,31,63,127]⟩ (.node 5 ⟨4,1455325420,0,1239016191448,[(1,582130168)],[5,7,15,23,31,63,127]⟩ .empty .empty) .empty)) (.node 31 ⟨9,308153189900,0,2464934454116,[(23,1455325420),(15,1455325420)],[31,63,127]⟩ (.node 23 ⟨8,308444254984,0,2466680844620,[(7,3702443114737)],[23,31,63,127]⟩ (.node 15 ⟨7,308444254984,0,2466680844620,[(11,1164260336),(7,1164260336)],[15,31,63,127]⟩ .empty .empty) .empty) (.node 127 ⟨11,0,0,0,[(63,2155034873712)],[127]⟩ (.node 63 ⟨10,307862124816,0,2462896998528,[(31,1746390504)],[63,127]⟩ .empty .empty) .empty)))
noncomputable def view : Image := ⟨[0,1,2,3,5,7,11,15,23,31,63,127],12,127,-5454613367036,#[],[1,2,3,5,7,11,15,23,31,63],true,catalog⟩
noncomputable def q0 : List (Nat × Nat) := [(1,2097152),(3,2),(5,16),(7,4),(11,2),(15,2)]
noncomputable def qs : List (Nat × Nat) := q0
noncomputable def row : Evidence := ⟨key,packet,[]⟩
theorem checked : Rapid.certify row view qs = true := by decide +kernel
theorem excluded : Impossible ([0,0,1,3,7,31,63],1) := by
  intro α R A L g
  exact FastBoard.certified row checked
end NOTTKernel.R07385
