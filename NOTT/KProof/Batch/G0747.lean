module

public import NOTT.KProof.SharedStart
public import NOTT.KProof.Replay2
public import NOTT.KProof.Codec
public import NOTT.KProof.Prices
public import NOTT.KProof.FastBoard
public import NOTT.KProof.NaturalStart

public import NOTT.KProof.Swift

@[expose] public section

namespace NOTTKernel.R10502
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096

noncomputable def key : Node := ([0,0,1,7,7,23],7)
noncomputable def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10003791665416,[],[[909090909090900000,0,3,4],[9097228533270000000,1,5],[6319442360000000,1,0],[6319442360000000,1,1],[6319442360000000,1,2],[6319442360000000,1,3],[6319442360000000,1,4]]⟩

noncomputable def catalog : SiteCache.Index := (.node 7 ⟨5,910986741799,0,6375011359885,[(5,1895832708),(3,1895832708)],[7,15,23,31,55,63]⟩ (.node 2 ⟨2,912250630271,0,6379434969537,[(0,631944236)],[2,3,7,15,23,31,55,63]⟩ (.node 1 ⟨1,912250630271,0,6379434969537,[(0,631944236)],[1,3,5,7,15,23,31,55,63]⟩ (.node 0 ⟨0,912882574507,0,6380698858009,[],[0,1,2,3,5,7,15,23,31,55,63]⟩ .empty .empty) .empty) (.node 5 ⟨4,911618686035,0,6377539136829,[(1,1263888472)],[5,7,15,23,31,55,63]⟩ (.node 3 ⟨3,911618686035,0,6377539136829,[(2,1263888472),(1,1263888472)],[3,7,15,23,31,55,63]⟩ .empty .empty) .empty)) (.node 31 ⟨8,909722853327,0,6368059973289,[(23,3159721180),(15,3159721180)],[31,63]⟩ (.node 23 ⟨7,910354797563,0,5462760729614,[(7,9093436867853)],[23,31,55,63]⟩ (.node 15 ⟨6,910354797563,0,6371851638705,[(7,2527776944)],[15,31,63]⟩ .empty .empty) .empty) (.node 63 ⟨10,0,0,0,[(55,3791665416),(31,5458337119962)],[63]⟩ (.node 55 ⟨9,631944236,0,4423609652,[(23,4548614266635)],[55,63]⟩ .empty .empty) .empty)))
noncomputable def view : Image := ⟨[0,1,2,3,5,7,15,23,31,55,63],11,63,-9742972958472,#[],[3,5,7,15,23,31,55],true,catalog⟩
noncomputable def q0 : List (Nat × Nat) := [(3,8),(5,4),(7,4),(15,11)]
noncomputable def qs : List (Nat × Nat) := q0
noncomputable def row : Evidence := ⟨key,packet,[]⟩
theorem checked : Rapid.certify row view qs = true := by decide +kernel
theorem excluded : Impossible ([0,0,1,7,7,23],7) := by
  intro α R A L g
  exact FastBoard.certified row checked
end NOTTKernel.R10502

namespace NOTTKernel.R10503
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096

noncomputable def key : Node := ([0,0,1,7,7,31],7)
noncomputable def packet : Insertion.Rows.Replay.Packet := ⟨54000000000,540048166533684,[1,1,1,2,1,3,3,3,6,6],[[22241176470586800000,0,3,4],[185294117646000000,2,1,2],[234786159909180000000,1,5],[3226797385621200000,31],[80277556140000000,1,0],[80277556140000000,1,1],[80277556140000000,1,2],[80277556140000000,1,3],[80277556140000000,1,4],[1,34,3,1,145205882352954000000000],[1,34,5,1,290411764705908000000000]]⟩

noncomputable def catalog : SiteCache.Index := (.node 7 ⟨5,435086509299,0,3045159578670,[(5,206328339363),(3,-205436366517)],[7,15,23,31,63]⟩ (.node 2 ⟨2,366756382601,0,2771690409737,[(0,68776113121)],[2,3,7,15,23,31,63]⟩ (.node 1 ⟨1,435383833581,0,2977572762677,[(0,148662141)],[1,3,5,7,15,23,31,63]⟩ (.node 0 ⟨0,435532495722,0,2909242635979,[],[0,1,2,3,5,7,15,23,31,63]⟩ .empty .empty) .empty) (.node 5 ⟨4,503862622420,-5377995642702,3320264031154,[(1,-136957577678)],[5,7,15,23,31,63]⟩ (.node 3 ⟨3,366607720460,-2688997821351,2771244423314,[(2,297324282),(1,137552226242)],[3,7,15,23,31,63]⟩ .empty .empty) .empty)) (.node 31 ⟨8,434789185017,0,3043524295119,[(23,743310705),(15,743310705)],[31,63]⟩ (.node 23 ⟨7,434937847158,0,3044416267965,[(7,4119331032006)],[23,31,63]⟩ (.node 15 ⟨6,434937847158,0,3044416267965,[(7,594648564)],[15,31,63]⟩ .empty .empty) .empty) (.node 63 ⟨9,0,0,0,[(31,2608735110102)],[63]⟩ .empty .empty)))
noncomputable def view : Image := ⟨[0,1,2,3,5,7,15,23,31,63],10,63,-4414559259714,#[],[3,5,7,15,23,31],true,catalog⟩
noncomputable def q0 : List (Nat × Nat) := [(3,40),(5,40),(7,4),(15,5)]
noncomputable def qs : List (Nat × Nat) := q0
noncomputable def row : Evidence := ⟨key,packet,[]⟩
theorem checked : Rapid.certify row view qs = true := by decide +kernel
theorem excluded : Impossible ([0,0,1,7,7,31],7) := by
  intro α R A L g
  exact FastBoard.certified row checked
end NOTTKernel.R10503
