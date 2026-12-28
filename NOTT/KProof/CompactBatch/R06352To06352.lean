module

public import NOTT.KProof.SharedStart
public import NOTT.KProof.Replay2
public import NOTT.KProof.Codec
public import NOTT.KProof.Prices
public import NOTT.KProof.FastBoard
public import NOTT.KProof.NaturalStart

public import NOTT.KProof.Swift

@[expose] public section

namespace NOTTKernel.R06352
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096

noncomputable def key : Node := ([0,0,1,1,7,15,63],6)
noncomputable def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10003188408686,[],[[344736188568300000,0,1,2],[613414032473600000,0,2,3],[11731184425600000,0,4,5],[370922515400000000,1,6],[264549180741000000,27,7958],[4554869550000000,1,0],[4554869550000000,1,1],[4554869550000000,1,2],[4554869550000000,1,3],[4554869550000000,1,4],[4554869550000000,1,5]]⟩

noncomputable def catalog : SiteCache.Index := (.node 11 ⟨7,303007893146,0,2421330223438,[(9,1366460865),(3,6135506785601)],[11,15,31,47,63,127]⟩ (.node 3 ⟨3,303463380101,0,2423152171258,[(2,910973910),(1,910973910)],[3,7,11,15,23,31,47,63,127]⟩ (.node 1 ⟨1,303918867056,-1587295084446,2424518632123,[(0,455486955)],[1,3,5,7,9,11,13,15,23,31,47,63,127]⟩ (.node 0 ⟨0,304374354011,-1587295084446,2425429606033,[],[0,1,2,3,5,7,9,11,13,15,23,31,47,63,127]⟩ .empty .empty) (.node 2 ⟨2,303918867056,0,2424518632123,[(0,455486955)],[2,3,7,11,15,23,31,47,63,127]⟩ .empty .empty)) (.node 7 ⟨5,303007893146,0,2421330223438,[(5,1366460865),(3,1366460865)],[7,15,23,31,47,63,127]⟩ (.node 5 ⟨4,303463380101,-1587295084446,2423152171258,[(1,3448272859593)],[5,7,13,15,23,31,47,63,127]⟩ .empty .empty) (.node 9 ⟨6,303463380101,-1587295084446,2423152171258,[(1,6135051298646)],[9,11,13,15,31,47,63,127]⟩ .empty .empty))) (.node 31 ⟨11,302096919236,0,2416319866933,[(23,2277434775),(15,2277434775)],[31,63,127]⟩ (.node 15 ⟨9,302552406191,0,2419052788663,[(13,1821947820),(11,1821947820),(7,1821947820)],[15,31,47,63,127]⟩ (.node 13 ⟨8,303007893146,-1587295084446,2421330223438,[(9,3448728346548),(5,1366460865)],[13,15,31,47,63,127]⟩ .empty .empty) (.node 23 ⟨10,302552406191,0,2419052788663,[(7,1821947820)],[23,31,63,127]⟩ .empty .empty)) (.node 63 ⟨13,301641432281,0,2413131458248,[(47,2732921730),(31,2732921730)],[63,127]⟩ (.node 47 ⟨12,302096919236,0,2416319866933,[(15,119589279031)],[47,63,127]⟩ .empty .empty) (.node 127 ⟨14,0,0,0,[(63,2111490025967)],[127]⟩ .empty .empty))))
noncomputable def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,47,63,127],15,127,-5665149862868,#[],[2,3,5,7,9,11,13,15,23,31,47,63],true,catalog⟩
noncomputable def q0 : List (Nat × Nat) := [(2,2048),(3,128),(5,128),(7,32),(23,4)]
noncomputable def qs : List (Nat × Nat) := q0
noncomputable def row : Evidence := ⟨key,packet,[]⟩
theorem checked : Rapid.certify row view qs = true := by decide +kernel
theorem excluded : Impossible ([0,0,1,1,7,15,63],6) := by
  intro α R A L g
  exact FastBoard.certified row checked
end NOTTKernel.R06352
