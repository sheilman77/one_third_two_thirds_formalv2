module

public import NOTT.KProof.SharedStart
public import NOTT.KProof.Replay2
public import NOTT.KProof.Codec
public import NOTT.KProof.Prices
public import NOTT.KProof.FastBoard
public import NOTT.KProof.NaturalStart

public import NOTT.KProof.Swift

@[expose] public section

namespace NOTTKernel.R00824
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096

noncomputable def key : Node := ([0,0,1,1,5,15,63],4)
noncomputable def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10008309784546,[],[[213911783557900000,0,1,2],[128468334342600000,4,1,2],[30485218359490000,7,2,3],[1763838492523000000000,5,3,5],[479155149097000000000,5,5,6],[64234167171300000000,25,6,20,157],[11871120780000000,1,0],[11871120780000000,1,1],[11871120780000000,1,2],[11871120780000000,1,3],[11871120780000000,1,4],[11871120780000000,1,5],[11871120780000000,1,6]]⟩

noncomputable def catalog : SiteCache.Index := (.node 13 ⟨8,903801590042,0,5331658817007,[(9,9987899798560),(5,1441026783525)],[13,15,29,31,47,63,127]⟩ (.node 5 ⟨4,1384143851217,0,6353974719977,[(1,7371639144233)],[5,7,13,15,21,23,29,31,47,63,127]⟩ (.node 2 ⟨2,7122672466,0,3459776435146,[(0,1379395402905)],[2,3,7,11,15,23,31,47,63,127]⟩ (.node 1 ⟨1,4000404505544,0,15439621934380,[(0,-2613886430173)],[1,3,5,7,9,11,13,15,21,23,29,31,47,63,127]⟩ (.node 0 ⟨0,1386518075371,0,6218567240956,[],[0,1,2,3,5,7,9,11,13,15,21,23,29,31,47,63,127]⟩ .empty .empty) .empty) (.node 3 ⟨3,2621009102639,0,11301435725665,[(2,-5227772860346),(1,2758790805810)],[3,7,11,15,23,31,47,63,127]⟩ .empty .empty)) (.node 9 ⟨6,3520062244369,0,17033566685737,[(1,960684522350)],[9,11,13,15,29,31,47,63,127]⟩ (.node 7 ⟨5,4748448312,0,836393108357,[(5,4138186208715),(3,7848781962981)],[7,15,23,31,47,63,127]⟩ .empty .empty) (.node 11 ⟨7,2140666841464,0,11515985074117,[(9,4138186208715),(3,1441026783525)],[11,15,31,47,63,127]⟩ .empty .empty))) (.node 31 ⟨13,2374224156,0,823334875499,[(29,4501201269040),(23,5935560390),(15,5935560390)],[31,63,127]⟩ (.node 23 ⟨11,3561336234,0,830457547967,[(21,5517581611620),(7,4748448312)],[23,31,63,127]⟩ (.node 21 ⟨10,1382956739139,0,7727434562492,[(5,3561336234)],[21,23,29,31,63,127]⟩ (.node 15 ⟨9,3561336234,0,830457547967,[(13,3600961015232),(11,8548422020920),(7,4748448312)],[15,31,47,63,127]⟩ .empty .empty) .empty) (.node 29 ⟨12,902614477964,0,6224776398347,[(21,1921369044700),(13,4748448312)],[29,31,63,127]⟩ .empty .empty)) (.node 63 ⟨15,806715306407,0,6453722451256,[(47,7122672468),(31,-4826046493506)],[63,127]⟩ (.node 47 ⟨14,807902418485,0,6462032235802,[(15,-4021705411255)],[47,63,127]⟩ .empty .empty) (.node 127 ⟨16,0,0,0,[(63,5647007144849)],[127]⟩ .empty .empty))))
noncomputable def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,21,23,29,31,47,63,127],17,127,-9327899920897,#[],[1,2,3,5,7,9,11,13,15,21,23,29,31,47,63],true,catalog⟩
noncomputable def q0 : List (Nat × Nat) := [(2,4096),(7,256),(23,4)]
noncomputable def qs : List (Nat × Nat) := q0
noncomputable def row : Evidence := ⟨key,packet,[]⟩
theorem checked : Rapid.certify row view qs = true := by decide +kernel
theorem excluded : Impossible ([0,0,1,1,5,15,63],4) := by
  intro α R A L g
  exact FastBoard.certified row checked
end NOTTKernel.R00824
