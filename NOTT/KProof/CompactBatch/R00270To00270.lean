module

public import NOTT.KProof.SharedStart
public import NOTT.KProof.Replay2
public import NOTT.KProof.Codec
public import NOTT.KProof.Prices
public import NOTT.KProof.FastBoard
public import NOTT.KProof.NaturalStart

public import NOTT.KProof.Swift

@[expose] public section

namespace NOTTKernel.R00270
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096

noncomputable def key : Node := ([0,0,1,3,2],0)
noncomputable def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1215818642289016917765330,[],[[85981203691880818946817500000,0,0,1],[1316681867907270539851440000,7,0,1],[915633586697377025615370000,7,3,4],[108394592143200000,24,4,1214711769170000,6827272709332647],[2213746238033835530660000000,1,0],[2213746238033835530660000000,1,1],[2213746238033835530660000000,1,2],[2213746238033835530660000000,1,3],[2213746238033835530660000000,1,4]]⟩

noncomputable def catalog : SiteCache.Index := (.node 11 ⟨6,333804103967,0,1670842965533,[(3,2828888523138)],[11,15,27,31]⟩ (.node 3 ⟨3,1276766945013,0,5442694329717,[(2,2710366251802),(1,-2538954324444)],[3,7,11,15,19,23,27,31]⟩ (.node 1 ⟨1,7289782791,0,1634262843050,[(0,1355183125901)],[1,3,5,7,11,15,19,23,27,31]⟩ (.node 0 ⟨0,1362472908692,0,4344629094852,[],[0,1,2,3,5,7,11,15,18,19,23,27,31]⟩ .empty .empty) (.node 2 ⟨2,2631950070914,0,9508243707420,[(0,5808844286053)],[2,3,7,11,15,18,19,23,27,31]⟩ .empty .empty)) (.node 7 ⟨5,1274944499315,0,6706704154844,[(5,-3808431486666),(3,5467337094)],[7,15,23,31]⟩ (.node 5 ⟨4,5467337093,0,1628795505956,[(1,3644891396)],[5,7,15,23,31]⟩ .empty .empty) .empty)) (.node 23 ⟨10,942962841046,0,5657777046276,[(19,7289782792),(7,1327926633076)],[23,31]⟩ (.node 18 ⟨8,2299968412645,0,10146481383022,[(2,663963316538)],[18,19,23,27,31]⟩ (.node 15 ⟨7,331981658269,0,1991889949614,[(11,7289782792),(7,3771851364184)],[15,31]⟩ .empty .empty) (.node 19 ⟨9,944785286744,0,4725748879418,[(18,4065549377703),(3,995944974807)],[19,23,27,31]⟩ .empty .empty)) (.node 31 ⟨12,0,0,0,[(27,9112228490),(23,4714814205230),(15,1659908291345)],[31]⟩ (.node 27 ⟨11,1822445698,0,10934674188,[(19,3771851364184),(11,1327926633076)],[27,31]⟩ .empty .empty) .empty)))
noncomputable def view : Image := ⟨[0,1,2,3,5,7,11,15,18,19,23,27,31],13,31,-7881829421947,#[],[0,1,2,3,5,7,11,15,18,19,23,27],true,catalog⟩
noncomputable def q0 : List (Nat × Nat) := [(0,16),(1,112),(5,6),(15,3)]
noncomputable def qs : List (Nat × Nat) := q0
noncomputable def row : Evidence := ⟨key,packet,[]⟩
theorem checked : Rapid.certify row view qs = true := by decide +kernel
theorem excluded : Impossible ([0,0,1,3,2],0) := by
  intro α R A L g
  exact FastBoard.certified row checked
end NOTTKernel.R00270
