module

public import NOTT.KProof.SharedStart
public import NOTT.KProof.Replay2
public import NOTT.KProof.Codec
public import NOTT.KProof.Prices
public import NOTT.KProof.FastBoard
public import NOTT.KProof.NaturalStart

public import NOTT.KProof.Swift

@[expose] public section

namespace NOTTKernel.R10999
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096

noncomputable def key : Node := ([0,1,3,1,15],0)
noncomputable def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1227437401315135265331880,[],[[6073558845850000000000000000,7,2,3],[212581847875365020000000000000000,5,3,4],[324994000000000000,24,4,1214711769170000,6827272709332647],[25451264290270530663760000000,1,0],[25451264290270530663760000000,1,1],[25451264290270530663760000000,1,2],[25451264290270530663760000000,1,3],[25451264290270530663760000000,1,4]]⟩

noncomputable def catalog : SiteCache.Index := (.node 9 ⟨4,7805487539384,0,40527317696920,[(1,-2957854973744)],[9,11,15,31]⟩ (.node 3 ⟨2,6305607539384,0,26785167696920,[(1,41905026256)],[3,7,11,15,31]⟩ (.node 1 ⟨1,6326560052512,0,26848025236304,[(0,-2971857486872)],[1,3,7,9,11,15,31]⟩ (.node 0 ⟨0,3354702565640,0,20904310262560,[],[0,1,3,7,9,11,15,31]⟩ .empty .empty) .empty) (.node 7 ⟨3,41905026256,0,1730357644408,[(3,18791107539384)],[7,15,31]⟩ .empty .empty)) (.node 15 ⟨6,1520832513128,0,9124995078768,[(11,25054810052512),(7,-5915709947488)],[15,31]⟩ (.node 11 ⟨5,7784535026256,0,40443507644408,[(9,62857539384),(3,-4436782460616)],[11,15,31]⟩ .empty .empty) (.node 31 ⟨7,0,0,0,[(15,7604162565640)],[31]⟩ .empty .empty)))
noncomputable def view : Image := ⟨[0,1,3,7,9,11,15,31],8,31,-16015762997817,#[],[0,1,3,7,9,11,15],true,catalog⟩
noncomputable def q0 : List (Nat × Nat) := []
noncomputable def qs : List (Nat × Nat) := q0
noncomputable def row : Evidence := ⟨key,packet,[]⟩
theorem checked : Rapid.certify row view qs = true := by decide +kernel
theorem excluded : Impossible ([0,1,3,1,15],0) := by
  intro α R A L g
  exact FastBoard.certified row checked
end NOTTKernel.R10999
