module

public import NOTT.KProof.SharedStart
public import NOTT.KProof.Replay2
public import NOTT.KProof.Codec
public import NOTT.KProof.Prices
public import NOTT.KProof.FastBoard
public import NOTT.KProof.NaturalStart

public import NOTT.KProof.Swift

@[expose] public section

namespace NOTTKernel.R10550
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096

noncomputable def key : Node := ([0,0,1,7,15,7,47],7)
noncomputable def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10070428649683,[],[[50000000000000000,7,4,5],[25100612356690000000,1,6],[2500000000000000000000,5,5,6],[100612356690000000,1,0],[100612356690000000,1,1],[100612356690000000,1,2],[100612356690000000,1,3],[100612356690000000,1,4],[100612356690000000,1,5]]⟩

noncomputable def catalog : SiteCache.Index := (.node 15 ⟨6,6272933707007,0,37667785949049,[(7,40244942676)],[15,31,47,63,111,127]⟩ (.node 3 ⟨3,2550306178345,0,22787337070070,[(2,20122471338),(1,20122471338)],[3,7,15,31,39,47,63,111,127]⟩ (.node 1 ⟨1,2560367414014,0,22817520777077,[(0,10061235669)],[1,3,5,7,15,31,39,47,63,111,127]⟩ (.node 0 ⟨0,2570428649683,0,22837643248415,[],[0,1,2,3,5,7,15,31,39,47,63,111,127]⟩ .empty .empty) (.node 2 ⟨2,2560367414014,0,22817520777077,[(0,10061235669)],[2,3,7,15,31,39,47,63,111,127]⟩ .empty .empty)) (.node 7 ⟨5,6282994942676,0,37718092127394,[(5,-11198066292993),(3,-11198066292993)],[7,15,31,39,47,63,111,127]⟩ (.node 5 ⟨4,2550306178345,0,22787337070070,[(1,20122471338)],[5,7,15,31,39,47,63,111,127]⟩ .empty .empty) .empty)) (.node 63 ⟨10,10061235669,0,80489885352,[(47,37516867414014),(31,60367414014)],[63,127]⟩ (.node 39 ⟨8,6272933707007,0,43910535949049,[(7,40244942676)],[39,47,63,111,127]⟩ (.node 31 ⟨7,20122471338,0,150918535035,[(15,31264056178345)],[31,63,127]⟩ .empty .empty) (.node 47 ⟨9,6262872471338,0,43850168535035,[(39,50306178345),(15,50306178345)],[47,63,111,127]⟩ .empty .empty)) (.node 127 ⟨12,0,0,0,[(111,43769678649683),(63,70428649683)],[127]⟩ (.node 111 ⟨11,6252811235669,0,50022489885352,[(47,60367414014)],[111,127]⟩ .empty .empty) .empty)))
noncomputable def view : Image := ⟨[0,1,2,3,5,7,15,31,39,47,63,111,127],13,127,-18570247572372,#[],[3,5,7,15,31,39,47,63,111],true,catalog⟩
noncomputable def q0 : List (Nat × Nat) := []
noncomputable def qs : List (Nat × Nat) := q0
noncomputable def row : Evidence := ⟨key,packet,[]⟩
theorem checked : Rapid.certify row view qs = true := by decide +kernel
theorem excluded : Impossible ([0,0,1,7,15,7,47],7) := by
  intro α R A L g
  exact FastBoard.certified row checked
end NOTTKernel.R10550

namespace NOTTKernel.R10551
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096

noncomputable def key : Node := ([0,0,1,7,15,7,63],7)
noncomputable def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10055555554446,[],[[50000000000000000,8,4,5],[25079365077780000000,1,6],[2500000000000000000000,5,5,6],[79365077780000000,1,0],[79365077780000000,1,1],[79365077780000000,1,2],[79365077780000000,1,3],[79365077780000000,1,4],[79365077780000000,1,5]]⟩

noncomputable def catalog : SiteCache.Index := (.node 15 ⟨6,5023809523334,0,30166666663338,[(7,31746031112)],[15,31,47,63,127]⟩ (.node 3 ⟨3,2539682538890,0,20238095233340,[(2,15873015556),(1,15873015556)],[3,7,15,31,39,47,63,127]⟩ (.node 1 ⟨1,2547619046668,0,20261904756674,[(0,7936507778)],[1,3,5,7,15,31,39,47,63,127]⟩ (.node 0 ⟨0,2555555554446,0,20277777772230,[],[0,1,2,3,5,7,15,31,39,47,63,127]⟩ .empty .empty) (.node 2 ⟨2,2547619046668,0,20261904756674,[(0,7936507778)],[2,3,7,15,31,39,47,63,127]⟩ .empty .empty)) (.node 7 ⟨5,5031746031112,0,30206349202228,[(5,-7476190476666),(3,-7476190476666)],[7,15,31,39,47,63,127]⟩ (.node 5 ⟨4,2539682538890,0,20238095233340,[(1,15873015556)],[5,7,15,31,39,47,63,127]⟩ .empty .empty) .empty)) (.node 47 ⟨9,5015873015556,0,35119047616670,[(39,39682538890),(15,39682538890)],[47,63,127]⟩ (.node 39 ⟨8,5023809523334,0,35166666663338,[(7,31746031112)],[39,47,63,127]⟩ (.node 31 ⟨7,15873015556,0,119047616670,[(15,25039682538890)],[31,63,127]⟩ .empty .empty) .empty) (.node 127 ⟨11,0,0,0,[(63,55555554446)],[127]⟩ (.node 63 ⟨10,7936507778,0,63492062224,[(47,30047619046668),(31,47619046668)],[63,127]⟩ .empty .empty) .empty)))
noncomputable def view : Image := ⟨[0,1,2,3,5,7,15,31,39,47,63,127],12,127,-15382777781887,#[],[3,5,7,15,31,39,47,63],true,catalog⟩
noncomputable def q0 : List (Nat × Nat) := []
noncomputable def qs : List (Nat × Nat) := q0
noncomputable def row : Evidence := ⟨key,packet,[]⟩
theorem checked : Rapid.certify row view qs = true := by decide +kernel
theorem excluded : Impossible ([0,0,1,7,15,7,63],7) := by
  intro α R A L g
  exact FastBoard.certified row checked
end NOTTKernel.R10551
