module

public import NOTT.KProof.SharedStart
public import NOTT.KProof.Replay2
public import NOTT.KProof.Codec
public import NOTT.KProof.Prices
public import NOTT.KProof.FastBoard
public import NOTT.KProof.NaturalStart

public import NOTT.KProof.Swift

@[expose] public section

namespace NOTTKernel.R11049
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096

noncomputable def key : Node := ([0,1,3,3,15],0)
noncomputable def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1217313559937290777518565,[],[[6073558845850000000000000000,7,2,3],[177155588935408573725639000000000,5,3,4],[354158333333300000,24,4,1214711769170000,6827272709332647],[5203581534581555037130000000,1,0],[5203581534581555037130000000,1,1],[5203581534581555037130000000,1,2],[5203581534581555037130000000,1,3],[5203581534581555037130000000,1,4]]⟩

noncomputable def catalog : SiteCache.Index := (.node 7 ⟨3,8567598778,0,2130288459945,[(3,18741101398167)],[7,15,31]⟩ (.node 1 ⟨1,3558718530889,0,19027775055667,[(0,4283799389)],[1,3,7,11,15,31]⟩ (.node 0 ⟨0,3563002330278,0,19036342654445,[],[0,1,3,7,11,15,31]⟩ .empty .empty) (.node 3 ⟨2,6255601398167,0,27118423657501,[(1,-5393765734556)],[3,7,11,15,31]⟩ .empty .empty)) (.node 15 ⟨5,2087450466055,0,12524702796330,[(11,24988135197556),(7,-8315531469108)],[15,31]⟩ (.node 11 ⟨4,8334484265444,0,43759871793275,[(3,-6236648601831)],[11,15,31]⟩ .empty .empty) (.node 31 ⟨6,0,0,0,[(15,10437252330275)],[31]⟩ .empty .empty)))
noncomputable def view : Image := ⟨[0,1,3,7,11,15,31],7,31,-18333062842423,#[],[0,1,3,7,11,15],true,catalog⟩
noncomputable def q0 : List (Nat × Nat) := [(7,2)]
noncomputable def qs : List (Nat × Nat) := q0
noncomputable def row : Evidence := ⟨key,packet,[]⟩
theorem checked : Rapid.certify row view qs = true := by decide +kernel
theorem excluded : Impossible ([0,1,3,3,15],0) := by
  intro α R A L g
  exact FastBoard.certified row checked
end NOTTKernel.R11049
