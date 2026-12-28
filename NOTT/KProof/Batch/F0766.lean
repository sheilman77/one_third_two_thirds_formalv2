module

public import NOTT.KProof.SharedStart
public import NOTT.KProof.Replay2
public import NOTT.KProof.Codec
public import NOTT.KProof.Prices
public import NOTT.KProof.FastBoard
public import NOTT.KProof.NaturalStart

public import NOTT.KProof.Swift

@[expose] public section

namespace NOTTKernel.R10783
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096

noncomputable def key : Node := ([0,0,3,1],3)
noncomputable def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10002508414276,[],[[551648162749900000,0,0,1],[405478183397800000,0,2,3],[4159360021260000000,1,3],[134276399660000,7,2,3],[6271035690000000,1,0],[6271035690000000,1,1],[6271035690000000,1,2]]⟩

noncomputable def catalog : SiteCache.Index := (.node 7 ⟨4,402508362160,0,2012541810800,[(3,52176550344)],[7,15]⟩ (.node 2 ⟨2,417190209263,0,2073979535557,[(0,5517108731068)],[2,3,7,11,15]⟩ (.node 1 ⟨1,420527649177,0,2083991855299,[(0,-2710336345)],[1,3,7,9,11,15]⟩ (.node 0 ⟨0,417817312832,0,2078571182609,[],[0,1,2,3,7,9,11,15]⟩ .empty .empty) .empty) (.node 3 ⟨3,419900545608,0,2082110544592,[(2,-5420672690),(1,1254207138)],[3,7,11,15]⟩ .empty .empty)) (.node 11 ⟨6,17392183448,0,86960917240,[(9,1881310707),(3,5262306920458)],[11,15]⟩ (.node 9 ⟨5,18019287017,0,89469331516,[(1,4859798558298)],[9,11,15]⟩ .empty .empty) (.node 15 ⟨7,0,0,0,[(11,69568733792),(7,1610033448640)],[15]⟩ .empty .empty)))
noncomputable def view : Image := ⟨[0,1,2,3,7,9,11,15],8,15,-5425195384214,#[],[1,2,3,7,9,11],true,catalog⟩
noncomputable def q0 : List (Nat × Nat) := [(1,1524),(3,2),(7,7),(9,12287)]
noncomputable def qs : List (Nat × Nat) := q0
noncomputable def row : Evidence := ⟨key,packet,[]⟩
theorem checked : Rapid.certify row view qs = true := by decide +kernel
theorem excluded : Impossible ([0,0,3,1],3) := by
  intro α R A L g
  exact FastBoard.certified row checked
end NOTTKernel.R10783

namespace NOTTKernel.R10784
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096

noncomputable def key : Node := ([0,0,3,2],3)
noncomputable def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10022687111763,[],[[789187673091200000,0,0,1],[10540616345440000,7,0,1],[9396206460390000000,1,2],[1257845443860000000,1,3],[56717779410000000,1,0],[56717779410000000,1,1]]⟩

noncomputable def catalog : SiteCache.Index := (.node 7 ⟨4,125784544386,0,628922721930,[(3,2818861938117)],[7,15]⟩ (.node 2 ⟨2,2387125622175,0,8352566601336,[(0,6843486874309)],[2,3,7,10,11,15]⟩ (.node 1 ⟨1,17015333822,0,1242235736277,[(0,1321720431750)],[1,3,7,11,15]⟩ (.node 0 ⟨0,1338735765572,0,3885676599777,[],[0,1,2,3,7,10,11,15]⟩ .empty .empty) .empty) (.node 3 ⟨3,1065405190425,0,4387405306086,[(2,2643440863500),(1,-2096779713206)],[3,7,11,15]⟩ .empty .empty)) (.node 11 ⟨6,939620646039,0,4698103230195,[(10,3965161295250),(3,377353633158)],[11,15]⟩ (.node 10 ⟨5,2261341077789,0,9984984957195,[(2,251569088772)],[10,11,15]⟩ .empty .empty) (.node 15 ⟨7,0,0,0,[(11,3758482584156),(7,503138177544)],[15]⟩ .empty .empty)))
noncomputable def view : Image := ⟨[0,1,2,3,7,10,11,15],8,15,-7085752386042,#[],[1,2,3,7,10,11],true,catalog⟩
noncomputable def q0 : List (Nat × Nat) := [(1,121)]
noncomputable def qs : List (Nat × Nat) := q0
noncomputable def row : Evidence := ⟨key,packet,[]⟩
theorem checked : Rapid.certify row view qs = true := by decide +kernel
theorem excluded : Impossible ([0,0,3,2],3) := by
  intro α R A L g
  exact FastBoard.certified row checked
end NOTTKernel.R10784

namespace NOTTKernel.R10785
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096

noncomputable def key : Node := ([0,0,3,3],3)
noncomputable def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10009100493724,[],[[762464893134800000,0,0,1],[11876755343260000,7,0,1],[8984500019780000000,1,2],[2937757792100000000,1,3],[22751234310000000,1,0],[22751234310000000,1,1]]⟩

noncomputable def catalog : SiteCache.Index := (.node 3 ⟨3,1192225781188,0,5062678903962,[(2,2970294823626),(1,-2370800821790)],[3,7,11,15]⟩ (.node 1 ⟨1,6825370293,0,1506477671277,[(0,1485147411813)],[1,3,7,11,15]⟩ (.node 0 ⟨0,1491972782106,0,4476772494903,[],[0,1,2,3,7,11,15]⟩ .empty .empty) (.node 2 ⟨2,2677373193001,0,9518121139401,[(0,6439248520453)],[2,3,7,11,15]⟩ .empty .empty)) (.node 11 ⟨5,898450001978,0,4492250009890,[(3,881327337630)],[11,15]⟩ (.node 7 ⟨4,293775779210,0,1468878896050,[(3,2695350005934)],[7,15]⟩ .empty .empty) (.node 15 ⟨6,0,0,0,[(11,3593800007912),(7,1175103116840)],[15]⟩ .empty .empty)))
noncomputable def view : Image := ⟨[0,1,2,3,7,11,15],7,15,-7653565145355,#[],[1,2,3,7,11],true,catalog⟩
noncomputable def q0 : List (Nat × Nat) := [(1,4)]
noncomputable def qs : List (Nat × Nat) := q0
noncomputable def row : Evidence := ⟨key,packet,[]⟩
theorem checked : Rapid.certify row view qs = true := by decide +kernel
theorem excluded : Impossible ([0,0,3,3],3) := by
  intro α R A L g
  exact FastBoard.certified row checked
end NOTTKernel.R10785

namespace NOTTKernel.R10786
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096

noncomputable def key : Node := ([0,0,3,7],3)
noncomputable def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10011859496848,[],[[45505311200150000,7,0,1],[2724734439993000000000,5,1,2],[18287615542340000000,1,3],[898937759970000000000,5,2,3],[29648742120000000,1,0],[29648742120000000,1,1],[29648742120000000,1,2]]⟩

noncomputable def catalog : SiteCache.Index := (.node 3 ⟨3,5929748423,0,953542787956,[(2,9571185488272),(1,5929748426)],[3,7,15]⟩ (.node 1 ⟨1,8894622636,0,962437410595,[(0,5684530504106)],[1,3,7,15]⟩ (.node 0 ⟨0,5693425126742,0,12331498418807,[],[0,1,2,3,7,15]⟩ .empty .empty) (.node 2 ⟨2,4791522492559,0,15310321020364,[(0,901902634183)],[2,3,7,15]⟩ .empty .empty)) (.node 15 ⟨5,0,0,0,[(7,3719295177056)],[15]⟩ (.node 7 ⟨4,929823794264,0,4649118971320,[(3,-2771682137523)],[7,15]⟩ .empty .empty) .empty))
noncomputable def view : Image := ⟨[0,1,2,3,7,15],6,15,-8316038430131,#[],[1,2,3,7],true,catalog⟩
noncomputable def q0 : List (Nat × Nat) := [(1,4)]
noncomputable def qs : List (Nat × Nat) := q0
noncomputable def row : Evidence := ⟨key,packet,[]⟩
theorem checked : Rapid.certify row view qs = true := by decide +kernel
theorem excluded : Impossible ([0,0,3,7],3) := by
  intro α R A L g
  exact FastBoard.certified row checked
end NOTTKernel.R10786
