module

public import NOTT.KProof.SharedStart
public import NOTT.KProof.Replay2
public import NOTT.KProof.Codec
public import NOTT.KProof.Prices
public import NOTT.KProof.FastBoard
public import NOTT.KProof.NaturalStart

public import NOTT.KProof.Swift

@[expose] public section

namespace NOTTKernel.R07471
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096

noncomputable def key : Node := ([0,0,1,5,3,19],1)
noncomputable def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10009294855456,[],[[70107417625700000,0,1,2],[633458247049000000,0,3,4],[101293126712900000,4,1,2],[93848081899500000,4,3,4],[10144804097050000000,1,5],[15491425760000000,1,0],[15491425760000000,1,1],[15491425760000000,1,2],[15491425760000000,1,3],[15491425760000000,1,4]]⟩

noncomputable def catalog : SiteCache.Index := (.node 15 ⟨7,145870136908,0,1889701231153,[(13,4079601609312),(7,4033405460772)],[15,31,63]⟩ (.node 3 ⟨3,148259370171,0,2907609529398,[(2,-281027314588),(1,2039800804656)],[3,7,15,19,23,31,51,55,63]⟩ (.node 1 ⟨1,1168159772499,0,5967310736382,[(0,-72192253671)],[1,3,5,7,13,15,19,23,31,51,55,63]⟩ (.node 0 ⟨0,1095967518828,0,4662512169418,[],[0,1,2,3,5,7,13,15,19,23,31,51,55,63]⟩ .empty .empty) (.node 2 ⟨2,7745712877,0,2486068557516,[(0,1088221805951)],[2,3,7,15,19,23,31,51,55,63]⟩ .empty .empty)) (.node 7 ⟨5,1154221502101,0,6931458057118,[(5,3059701206984),(3,-3017886395790)],[7,15,23,31,55,63]⟩ (.node 5 ⟨4,2174121904429,0,11011059666430,[(1,-1310850087603)],[5,7,13,15,23,31,55,63]⟩ .empty .empty) (.node 13 ⟨6,1165770539236,0,6989203242793,[(5,3025054095579)],[13,15,31,63]⟩ .empty .empty))) (.node 51 ⟨11,2389233263,0,1022686764771,[(19,4057921638820)],[51,55,63]⟩ (.node 23 ⟨9,2022831774898,0,13145342014581,[(19,-4023848527720),(7,2860141379302)],[23,31,55,63]⟩ (.node 19 ⟨8,1016869642968,0,6095088813296,[(3,3728751652099)],[19,23,31,51,55,63]⟩ .empty .empty) (.node 31 ⟨10,1014480409705,0,7101362867935,[(23,5041756825965),(15,-4343051363985)],[31,63]⟩ .empty .empty)) (.node 63 ⟨13,0,0,0,[(55,6050108191158),(31,6086882458230)],[63]⟩ (.node 55 ⟨12,1008351365193,0,7058459556351,[(51,-5029810659650),(23,5072402048525)],[55,63]⟩ .empty .empty) .empty)))
noncomputable def view : Image := ⟨[0,1,2,3,5,7,13,15,19,23,31,51,55,63],14,63,-9089241596321,#[],[1,2,3,5,7,13,15,19,23,31,51,55],true,catalog⟩
noncomputable def q0 : List (Nat × Nat) := [(1,64),(2,128),(3,16),(5,4),(7,4),(13,2),(15,2)]
noncomputable def qs : List (Nat × Nat) := q0
noncomputable def row : Evidence := ⟨key,packet,[]⟩
theorem checked : Rapid.certify row view qs = true := by decide +kernel
theorem excluded : Impossible ([0,0,1,5,3,19],1) := by
  intro α R A L g
  exact FastBoard.certified row checked
end NOTTKernel.R07471

namespace NOTTKernel.R07472
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096

noncomputable def key : Node := ([0,0,1,5,3,23],1)
noncomputable def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10009705338017,[],[[110254930898700000,0,1,2],[793285380810800000,0,3,4],[48229844145300000,4,1,2],[4839159977890000000,1,5],[16175563360000000,1,0],[16175563360000000,1,1],[16175563360000000,1,2],[16175563360000000,1,3],[16175563360000000,1,4]]⟩

noncomputable def catalog : SiteCache.Index := (.node 13 ⟨6,1004560878451,0,5992253944169,[(5,4852669008)],[13,15,31,63]⟩ (.node 3 ⟨3,41581551881,0,1622926869899,[(2,-66987540404),(1,1038054648652)],[3,7,15,19,23,31,55,63]⟩ (.node 1 ⟨1,560608876207,0,3180008842877,[(0,-33493770202)],[1,3,5,7,13,15,19,23,31,55,63]⟩ (.node 0 ⟨0,527115106005,0,2560500207945,[],[0,1,2,3,5,7,13,15,19,23,31,55,63]⟩ .empty .empty) (.node 2 ⟨2,8087781679,0,1522445559293,[(0,519027324326)],[2,3,7,15,19,23,31,55,63]⟩ .empty .empty)) (.node 7 ⟨5,487151110461,0,3405205104219,[(5,1557081972978),(3,-1336708675740)],[7,15,23,31,55,63]⟩ (.node 5 ⟨4,1006178434787,0,5481314401523,[(1,211410191827)],[5,7,13,15,23,31,55,63]⟩ .empty .empty) .empty)) (.node 31 ⟨10,483915997789,0,3387411984523,[(23,8087781680),(15,8087781680)],[31,63]⟩ (.node 19 ⟨8,39963995545,0,686971088186,[(3,7937706477116)],[19,23,31,55,63]⟩ (.node 15 ⟨7,485533554125,0,3397117322539,[(13,2076109297304),(7,6470225344)],[15,31,63]⟩ .empty .empty) (.node 23 ⟨9,485533554125,0,2914818881086,[(19,-1782278234320),(7,7939324033452)],[23,31,55,63]⟩ .empty .empty)) (.node 63 ⟨12,0,0,0,[(55,9705338016),(31,2903495986734)],[63]⟩ (.node 55 ⟨11,1617556336,0,11322894352,[(23,2419579988945)],[55,63]⟩ .empty .empty) .empty)))
noncomputable def view : Image := ⟨[0,1,2,3,5,7,13,15,19,23,31,55,63],13,63,-6424432638156,#[],[1,2,3,5,7,13,15,19,23,31,55],true,catalog⟩
noncomputable def q0 : List (Nat × Nat) := [(1,128),(2,384),(3,16),(5,4),(7,4),(13,5),(15,5)]
noncomputable def qs : List (Nat × Nat) := q0
noncomputable def row : Evidence := ⟨key,packet,[]⟩
theorem checked : Rapid.certify row view qs = true := by decide +kernel
theorem excluded : Impossible ([0,0,1,5,3,23],1) := by
  intro α R A L g
  exact FastBoard.certified row checked
end NOTTKernel.R07472
