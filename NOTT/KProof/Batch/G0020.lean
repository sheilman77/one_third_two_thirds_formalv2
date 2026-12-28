module

public import NOTT.KProof.SharedStart
public import NOTT.KProof.Replay2
public import NOTT.KProof.Codec
public import NOTT.KProof.Prices
public import NOTT.KProof.FastBoard
public import NOTT.KProof.NaturalStart

public import NOTT.KProof.Swift

@[expose] public section

namespace NOTTKernel.R00296
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096

noncomputable def key : Node := ([0,0,1,3,5,31],0)
noncomputable def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1216070724704387857293728,[],[[29951797048026981263092750000,2,3,4],[506849315068500000,24,5,1214711769170000,7714446721778647],[2264925890646428822880000000,1,0],[2264925890646428822880000000,1,1],[2264925890646428822880000000,1,2],[2264925890646428822880000000,1,3],[2264925890646428822880000000,1,4],[2264925890646428822880000000,1,5]]⟩

noncomputable def catalog : SiteCache.Index := (.node 11 ⟨6,142580037962,0,5923973378457,[(3,14800114284537)],[11,15,31,63]⟩ (.node 3 ⟨3,5075951466141,0,25657459091173,[(2,3729157728),(1,3729157728)],[3,7,11,15,23,31,63]⟩ (.node 1 ⟨1,5077816045005,0,25663052827765,[(0,1864578864)],[1,3,5,7,11,15,21,23,31,63]⟩ (.node 0 ⟨0,5079680623869,0,25666781985493,[],[0,1,2,3,5,7,11,15,21,23,31,63]⟩ .empty .empty) (.node 2 ⟨2,5077816045005,0,25663052827765,[(0,1864578864)],[2,3,7,11,15,23,31,63]⟩ .empty .empty)) (.node 7 ⟨5,5074086887277,0,30581507625032,[(5,5593736592),(3,5593736592)],[7,15,23,31,63]⟩ (.node 5 ⟨4,5075951466141,0,30588965940488,[(1,3729157728)],[5,7,15,21,23,31,63]⟩ .empty .empty) .empty)) (.node 23 ⟨9,10003729157728,0,65092732675917,[(21,7458315456),(7,-19718569081804)],[23,31,63]⟩ (.node 21 ⟨8,10005593736592,0,65102055570237,[(5,-14788926811353)],[21,23,31,63]⟩ (.node 15 ⟨7,140715459098,0,5914650484137,[(11,7458315456),(7,19733485712716)],[15,31,63]⟩ .empty .empty) .empty) (.node 63 ⟨11,0,0,0,[(31,30422146377294)],[63]⟩ (.node 31 ⟨10,5070357729549,0,35492504106843,[(23,24666857140895),(15,-24648211352255)],[31,63]⟩ .empty .empty) .empty)))
noncomputable def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,63],12,63,-28965861806245,#[],[0,1,2,3,5,7,11,15,21,23,31],true,catalog⟩
noncomputable def q0 : List (Nat × Nat) := [(0,17),(1,17),(2,17),(3,17),(11,4),(15,2)]
noncomputable def qs : List (Nat × Nat) := q0
noncomputable def row : Evidence := ⟨key,packet,[]⟩
theorem checked : Rapid.certify row view qs = true := by decide +kernel
theorem excluded : Impossible ([0,0,1,3,5,31],0) := by
  intro α R A L g
  exact FastBoard.certified row checked
end NOTTKernel.R00296
