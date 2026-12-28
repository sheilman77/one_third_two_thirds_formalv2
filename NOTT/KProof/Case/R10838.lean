module

public import NOTT.KProof.SharedStart
public import NOTT.KProof.Replay2
public import NOTT.KProof.Codec
public import NOTT.KProof.Prices
public import NOTT.KProof.FastBoard
public import NOTT.KProof.NaturalStart

public import NOTT.KProof.Swift

@[expose] public section

namespace NOTTKernel.R10838
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096

noncomputable def key : Node := ([0,1,0,3,11],3)
noncomputable def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10003361125755,[],[[580473246642500000,0,1,2],[396503943722000000,0,2,3],[2309003215060000000,1,4],[6722251510000000,1,0],[6722251510000000,1,1],[6722251510000000,1,2],[6722251510000000,1,3]]⟩

noncomputable def catalog : SiteCache.Index := (.node 7 ⟨5,231572546657,0,1388763054791,[(5,2016675453),(3,2016675453)],[7,15,31]⟩ (.node 3 ⟨2,232244771808,0,1391451955395,[(1,1344450302)],[3,7,11,15,27,31]⟩ (.node 1 ⟨1,232916996959,0,1393468630848,[(0,672225151)],[1,3,5,7,11,15,27,31]⟩ (.node 0 ⟨0,233589222110,0,1394813081150,[],[0,1,3,4,5,7,11,15,27,31]⟩ .empty .empty) .empty) (.node 5 ⟨4,232244771808,0,1391451955395,[(4,1344450302),(1,5806076916727)],[5,7,15,31]⟩ (.node 4 ⟨3,232916996959,0,1393468630848,[(0,5805404691576)],[4,5,7,15,31]⟩ .empty .empty) .empty)) (.node 27 ⟨8,672225151,0,4033350906,[(11,923601286024)],[27,31]⟩ (.node 15 ⟨7,230900321506,0,1385401929036,[(11,2688900604),(7,2688900604)],[15,31]⟩ (.node 11 ⟨6,231572546657,0,1158534958436,[(3,3967056112673)],[11,15,27,31]⟩ .empty .empty) .empty) (.node 31 ⟨9,0,0,0,[(27,3361125755),(15,1154501607530)],[31]⟩ .empty .empty)))
noncomputable def view : Image := ⟨[0,1,3,4,5,7,11,15,27,31],10,31,-4739078095360,#[],[1,3,4,5,7,11,15,27],true,catalog⟩
noncomputable def q0 : List (Nat × Nat) := [(1,8),(3,17)]
noncomputable def qs : List (Nat × Nat) := q0
noncomputable def row : Evidence := ⟨key,packet,[]⟩
theorem checked : Rapid.certify row view qs = true := by decide +kernel
theorem excluded : Impossible ([0,1,0,3,11],3) := by
  intro α R A L g
  exact FastBoard.certified row checked
end NOTTKernel.R10838
