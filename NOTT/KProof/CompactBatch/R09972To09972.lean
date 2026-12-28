module

public import NOTT.KProof.SharedStart
public import NOTT.KProof.Replay2
public import NOTT.KProof.Codec
public import NOTT.KProof.Prices
public import NOTT.KProof.FastBoard
public import NOTT.KProof.NaturalStart

public import NOTT.KProof.Swift

@[expose] public section

namespace NOTTKernel.R09972
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096

noncomputable def key : Node := ([0,0,1,5,7,15,13],7)
noncomputable def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10002625452067,[],[[746975331026100000,0,1,2],[199404065433300000,0,5,6],[1601999930090000000,1,4],[3767561715590000000,1,6],[3750645810000000,1,0],[3750645810000000,1,1],[3750645810000000,1,2],[3750645810000000,1,3],[3750645810000000,1,5]]⟩

noncomputable def catalog : SiteCache.Index := (.node 23 ⟨8,377506300721,0,3018925212025,[(7,640799972036)],[23,31,63,95,127]⟩ (.node 5 ⟨4,538081358311,0,3821425435394,[(1,7470503439423)],[5,7,13,15,23,31,47,63,77,79,95,111,127]⟩ (.node 2 ⟨2,538456422892,0,3822550629137,[(0,375064581)],[2,3,7,15,23,31,47,63,79,95,111,127]⟩ (.node 1 ⟨1,538456422892,0,3822550629137,[(0,375064581)],[1,3,5,7,13,15,23,31,47,63,77,79,95,111,127]⟩ (.node 0 ⟨0,538831487473,0,3823300758299,[],[0,1,2,3,5,7,13,15,23,31,47,63,77,79,95,111,127]⟩ .empty .empty) .empty) (.node 3 ⟨3,538081358311,0,3821425435394,[(2,750129162),(1,750129162)],[3,7,15,23,31,47,63,79,95,111,127]⟩ .empty .empty)) (.node 13 ⟨6,537706293730,0,3923018855376,[(5,1125193743)],[13,15,31,47,63,77,79,95,111,127]⟩ (.node 7 ⟨5,537706293730,0,3819925177070,[(5,1125193743),(3,1125193743)],[7,15,23,31,47,63,79,95,111,127]⟩ .empty .empty) (.node 15 ⟨7,537331229149,0,3921143532471,[(13,1500258324),(7,1500258324)],[15,31,47,63,79,95,111,127]⟩ .empty .empty))) (.node 79 ⟨13,160575057590,0,1124400467711,[(77,1875322905),(15,3877821512128)],[79,95,111,127]⟩ (.node 63 ⟨11,376756171559,0,3014049372472,[(47,961199958054),(31,2250387486)],[63,127]⟩ (.node 47 ⟨10,536956164568,0,3918893144985,[(15,1875322905)],[47,63,111,127]⟩ (.node 31 ⟨9,377131236140,0,3016674824539,[(23,1875322905),(15,800999965045)],[31,63,95,127]⟩ .empty .empty) .empty) (.node 77 ⟨12,160950122171,0,1126650855197,[(13,3501065340569)],[77,79,95,111,127]⟩ .empty .empty)) (.node 111 ⟨15,160199993009,0,1281599944072,[(79,2250387486),(47,2260537029354)],[111,127]⟩ (.node 95 ⟨14,375064581,0,3000516648,[(79,961199958054),(31,4254577683687)],[95,127]⟩ .empty .empty) (.node 127 ⟨16,0,0,0,[(111,1121399951063),(95,2625452067),(63,2637293200913)],[127]⟩ .empty .empty))))
noncomputable def view : Image := ⟨[0,1,2,3,5,7,13,15,23,31,47,63,77,79,95,111,127],17,127,-7335173078205,#[],[3,5,7,13,15,23,31,47,63,77,79,95,111],true,catalog⟩
noncomputable def q0 : List (Nat × Nat) := [(3,12416),(7,8),(23,2),(31,2),(63,3)]
noncomputable def qs : List (Nat × Nat) := q0
noncomputable def row : Evidence := ⟨key,packet,[]⟩
theorem checked : Rapid.certify row view qs = true := by decide +kernel
theorem excluded : Impossible ([0,0,1,5,7,15,13],7) := by
  intro α R A L g
  exact FastBoard.certified row checked
end NOTTKernel.R09972
