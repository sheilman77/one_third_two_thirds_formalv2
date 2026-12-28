module

public import NOTT.KProof.SharedStart
public import NOTT.KProof.Replay2
public import NOTT.KProof.Codec
public import NOTT.KProof.Prices
public import NOTT.KProof.FastBoard
public import NOTT.KProof.NaturalStart

public import NOTT.KProof.Swift

@[expose] public section

namespace NOTTKernel.R06610
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096

noncomputable def key : Node := ([0,0,1,2,2],1)
noncomputable def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10005628593321,[],[[728274832012500000,0,0,1],[195044683719900000,0,3,4],[6034115211130000000,1,4],[1645190402280000,7,3,4],[11257186640000000,1,0],[11257186640000000,1,1],[11257186640000000,1,2],[11257186640000000,1,3]]⟩

noncomputable def catalog : SiteCache.Index := (.node 11 ⟨7,440018199549,0,2201216716409,[(10,3377155992),(3,619607899020)],[11,15,27,31]⟩ (.node 3 ⟨3,646554165889,0,3027360581769,[(2,2251437328),(1,-79530977570)],[3,7,11,15,19,23,27,31]⟩ (.node 1 ⟨1,606788677104,0,2908064115414,[(0,1125718664)],[1,3,5,7,11,15,19,23,27,31]⟩ (.node 0 ⟨0,607914395768,0,2910315552742,[],[0,1,2,3,5,7,10,11,15,18,19,23,26,27,31]⟩ .empty .empty) (.node 2 ⟨2,647679884553,0,2387560727864,[(0,7242982831340)],[2,3,7,10,11,15,18,19,23,26,27,31]⟩ .empty .empty)) (.node 7 ⟨5,645428447225,0,3666034717010,[(5,-119296466355),(3,3377155992)],[7,15,23,31]⟩ (.node 5 ⟨4,605662958440,0,3506972761870,[(1,2251437328)],[5,7,15,23,31]⟩ .empty .empty) (.node 10 ⟨6,441143918213,0,1767952828844,[(2,413071932680)],[10,11,15,26,27,31]⟩ .empty .empty))) (.node 23 ⟨11,206535966340,0,1239215798040,[(19,4502874656),(7,3706016760739)],[23,31]⟩ (.node 18 ⟨9,208787403668,0,838526770664,[(2,2828231798969)],[18,19,23,26,27,31]⟩ (.node 15 ⟨8,438892480885,0,2633354885310,[(11,4502874656),(7,826143865360)],[15,31]⟩ .empty .empty) (.node 19 ⟨10,207661685004,0,1039434143684,[(18,3377155992),(3,3267124279854)],[19,23,27,31]⟩ .empty .empty)) (.node 27 ⟨13,1125718664,0,6754311984,[(26,4502874656),(19,826143865360),(11,1755569923540)],[27,31]⟩ (.node 26 ⟨12,2251437328,0,12382905304,[(18,619607899020),(10,1316677442655)],[26,27,31]⟩ .empty .empty) (.node 31 ⟨14,0,0,0,[(27,5628593320),(23,1032679831700),(15,2194462404425)],[31]⟩ .empty .empty))))
noncomputable def view : Image := ⟨[0,1,2,3,5,7,10,11,15,18,19,23,26,27,31],15,31,-6881386086204,#[],[1,2,3,5,7,10,11,15,18,19,23,26,27],true,catalog⟩
noncomputable def q0 : List (Nat × Nat) := [(1,6339),(3,3),(5,12),(7,2)]
noncomputable def qs : List (Nat × Nat) := q0
noncomputable def row : Evidence := ⟨key,packet,[]⟩
theorem checked : Rapid.certify row view qs = true := by decide +kernel
theorem excluded : Impossible ([0,0,1,2,2],1) := by
  intro α R A L g
  exact FastBoard.certified row checked
end NOTTKernel.R06610

namespace NOTTKernel.R06611
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096

noncomputable def key : Node := ([0,0,1,2,3],1)
noncomputable def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10002476667995,[],[[692522604896900000,0,0,1],[263283551762700000,0,3,4],[4424337670030000000,1,4],[4953335990000000,1,0],[4953335990000000,1,1],[4953335990000000,1,2],[4953335990000000,1,3]]⟩

noncomputable def catalog : SiteCache.Index := (.node 10 ⟨6,443424434201,0,2217122171005,[(2,990667198)],[10,11,15,27,31]⟩ (.node 3 ⟨3,443424434201,0,2217122171005,[(2,990667198),(1,990667198)],[3,7,11,15,19,23,27,31]⟩ (.node 1 ⟨1,443919767800,0,2218608171802,[(0,495333599)],[1,3,5,7,11,15,19,23,27,31]⟩ (.node 0 ⟨0,444415101399,0,2219598839000,[],[0,1,2,3,5,7,10,11,15,19,23,27,31]⟩ .empty .empty) (.node 2 ⟨2,443919767800,0,2218608171802,[(0,6925721382568)],[2,3,7,10,11,15,19,23,27,31]⟩ .empty .empty)) (.node 7 ⟨5,442929100602,0,2657079270013,[(5,1486000797),(3,1486000797)],[7,15,23,31]⟩ (.node 5 ⟨4,443424434201,0,2659060604409,[(1,990667198)],[5,7,15,23,31]⟩ .empty .empty) .empty)) (.node 23 ⟨10,495333599,0,2972001594,[(19,1981334396),(7,4402570585639)],[23,31]⟩ (.node 15 ⟨8,442433767003,0,2654602602018,[(11,1981334396),(7,1981334396)],[15,31]⟩ (.node 11 ⟨7,442929100602,0,2215140836609,[(10,1486000797),(3,1486000797)],[11,15,27,31]⟩ .empty .empty) (.node 19 ⟨9,990667198,0,5448669589,[(3,3960136818636)],[19,23,27,31]⟩ .empty .empty)) (.node 31 ⟨12,0,0,0,[(27,2476667995),(23,2476667995),(15,2212168835015)],[31]⟩ (.node 27 ⟨11,495333599,0,2972001594,[(19,1981334396),(11,1769735068012)],[27,31]⟩ .empty .empty) .empty)))
noncomputable def view : Image := ⟨[0,1,2,3,5,7,10,11,15,19,23,27,31],13,31,-6011051863684,#[],[1,2,3,5,7,10,11,15,19,23,27],true,catalog⟩
noncomputable def q0 : List (Nat × Nat) := [(1,858243),(3,2),(5,105),(7,2)]
noncomputable def qs : List (Nat × Nat) := q0
noncomputable def row : Evidence := ⟨key,packet,[]⟩
theorem checked : Rapid.certify row view qs = true := by decide +kernel
theorem excluded : Impossible ([0,0,1,2,3],1) := by
  intro α R A L g
  exact FastBoard.certified row checked
end NOTTKernel.R06611
