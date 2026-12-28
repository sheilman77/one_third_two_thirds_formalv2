module

public import NOTT.KProof.SharedStart
public import NOTT.KProof.Replay2
public import NOTT.KProof.Codec
public import NOTT.KProof.Prices
public import NOTT.KProof.FastBoard
public import NOTT.KProof.NaturalStart

public import NOTT.KProof.Swift

@[expose] public section

namespace NOTTKernel.R10863
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096

noncomputable def key : Node := ([0,1,1,3,0],0)
noncomputable def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1216174409114509267224685,[],[[5539342229985908848996550000,2,2,3],[5318193996306522189308160000,7,3,4],[470980474100900000,24,4,1214711769170000,6827272709332647],[2925279889018534449370000000,1,0],[2925279889018534449370000000,1,1],[2925279889018534449370000000,1,2],[2925279889018534449370000000,1,3],[2925279889018534449370000000,1,4]]⟩

noncomputable def catalog : SiteCache.Index := (.node 16 ⟨7,5475975784930,0,28287104749071,[(0,334059933622)],[16,17,19,21,23,27,31]⟩ (.node 5 ⟨3,4893177057887,0,24797537013996,[(1,1828900903208)],[5,7,15,21,23,31]⟩ (.node 1 ⟨1,5807627509491,0,24810672147751,[(0,2408209061)],[1,3,5,7,11,15,17,19,21,23,27,31]⟩ (.node 0 ⟨0,5810035718552,0,24815488565873,[],[0,1,3,5,7,11,15,16,17,19,21,23,27,31]⟩ .empty .empty) (.node 3 ⟨2,5805219300430,0,24803447520568,[(1,4816418122)],[3,7,11,15,19,23,27,31]⟩ .empty .empty)) (.node 11 ⟨5,1248510385226,0,6576611859752,[(3,13670126745612)],[11,15,27,31]⟩ (.node 7 ⟨4,4890768848826,0,24787904177752,[(5,7224627183),(3,2743351354812)],[7,15,23,31]⟩ .empty .empty) (.node 15 ⟨6,334059933622,0,2004359601732,[(11,3657801806416),(7,18226835660816)],[15,31]⟩ .empty .empty))) (.node 23 ⟨11,4556708915204,0,27340253491224,[(21,9632836244),(19,3657801806416),(7,1336239734488)],[23,31]⟩ (.node 19 ⟨9,5471159366808,0,28270247285644,[(17,7224627183),(3,1002179800866)],[19,23,27,31]⟩ (.node 17 ⟨8,5473567575869,0,28279880121888,[(16,4816418122),(1,668119867244)],[17,19,21,23,27,31]⟩ .empty .empty) (.node 21 ⟨10,4559117124265,0,27352294536529,[(17,2743351354812),(5,1002179800866)],[21,23,31]⟩ .empty .empty)) (.node 31 ⟨13,0,0,0,[(27,4572252258020),(23,22783544576020),(15,1670299668110)],[31]⟩ (.node 27 ⟨12,914450451604,0,5486702709624,[(19,18226835660816),(11,1336239734488)],[27,31]⟩ .empty .empty) .empty)))
noncomputable def view : Image := ⟨[0,1,3,5,7,11,15,16,17,19,21,23,27,31],14,31,-22635190071257,#[],[0,1,3,5,7,11,15,16,17,19,21,23,27],true,catalog⟩
noncomputable def q0 : List (Nat × Nat) := [(11,1023),(15,31)]
noncomputable def qs : List (Nat × Nat) := q0
noncomputable def row : Evidence := ⟨key,packet,[]⟩
theorem checked : Rapid.certify row view qs = true := by decide +kernel
theorem excluded : Impossible ([0,1,1,3,0],0) := by
  intro α R A L g
  exact FastBoard.certified row checked
end NOTTKernel.R10863
