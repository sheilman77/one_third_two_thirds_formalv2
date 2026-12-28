module

public import NOTT.KProof.SharedStart
public import NOTT.KProof.Replay2
public import NOTT.KProof.Codec
public import NOTT.KProof.Prices
public import NOTT.KProof.FastBoard
public import NOTT.KProof.NaturalStart

public import NOTT.KProof.Swift

@[expose] public section

namespace NOTTKernel.R10839
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096

noncomputable def key : Node := ([0,1,0,3,15],3)
noncomputable def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10027338622910,[],[[50000000000000000,8,1,2],[28758380949520000000,1,4],[2129629629630000000000,5,2,4],[54677245820000000,1,0],[54677245820000000,1,1],[54677245820000000,1,2],[54677245820000000,1,3]]⟩

noncomputable def catalog : SiteCache.Index := (.node 5 ⟨4,5757143914486,0,24526460313170,[(4,10935449164),(1,-1470546032316)],[5,7,15,31]⟩ (.node 3 ⟨2,16403173746,0,822756609470,[(1,10010935449164)],[3,7,11,15,31]⟩ (.node 1 ⟨1,5021870898328,0,15839159783216,[(0,5467724582)],[1,3,5,7,11,15,31]⟩ (.node 0 ⟨0,5027338622910,0,15850095232380,[],[0,1,3,4,5,7,11,15,31]⟩ .empty .empty) .empty) (.node 4 ⟨3,5762611639068,0,24542863486916,[(0,-735273016158)],[4,5,7,15,31]⟩ .empty .empty)) (.node 15 ⟨7,746208465322,0,4477250791932,[(11,-2941092064632),(7,21870898328)],[15,31]⟩ (.node 11 ⟨6,10935449164,0,800885711142,[(3,16403173746)],[11,15,31]⟩ (.node 7 ⟨5,751676189904,0,4504589414842,[(5,15016403173746),(3,-2205819048474)],[7,15,31]⟩ .empty .empty) .empty) (.node 31 ⟨8,0,0,0,[(15,3731042326610)],[31]⟩ .empty .empty)))
noncomputable def view : Image := ⟨[0,1,3,4,5,7,11,15,31],9,31,-12559751961469,#[],[1,3,4,5,7,11,15],true,catalog⟩
noncomputable def q0 : List (Nat × Nat) := [(3,4),(11,2)]
noncomputable def qs : List (Nat × Nat) := q0
noncomputable def row : Evidence := ⟨key,packet,[]⟩
theorem checked : Rapid.certify row view qs = true := by decide +kernel
theorem excluded : Impossible ([0,1,0,3,15],3) := by
  intro α R A L g
  exact FastBoard.certified row checked
end NOTTKernel.R10839
