module

public import NOTT.KProof.SharedStart
public import NOTT.KProof.Replay2
public import NOTT.KProof.Codec
public import NOTT.KProof.Prices
public import NOTT.KProof.FastBoard
public import NOTT.KProof.NaturalStart

public import NOTT.KProof.Swift

@[expose] public section

namespace NOTTKernel.R11048
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096

noncomputable def key : Node := ([0,1,3,3,11],0)
noncomputable def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1219503791206694218064305,[],[[6073558845850000000000000000,7,2,3],[113894412256802125000000000000000,5,3,4],[406237500000000000,24,4,1214711769170000,6827272709332647],[9584044073388436128610000000,1,0],[9584044073388436128610000000,1,1],[9584044073388436128610000000,1,2],[9584044073388436128610000000,1,3],[9584044073388436128610000000,1,4]]⟩

noncomputable def catalog : SiteCache.Index := (.node 11 ⟨4,9383279947666,0,50049039712163,[(3,-9350580078501)],[11,15,27,31]⟩ (.node 3 ⟨2,6266419921499,0,28214099607495,[(1,-4344970052334)],[3,7,11,15,27,31]⟩ (.node 1 ⟨1,4093934895332,0,21696644528994,[(0,7889973833)],[1,3,7,11,15,27,31]⟩ (.node 0 ⟨0,4101824869165,0,21712424476660,[],[0,1,3,7,11,15,27,31]⟩ .empty .empty) .empty) (.node 7 ⟨3,15779947666,0,3211539712163,[(3,18751919921499)],[7,15,31]⟩ .empty .empty)) (.node 27 ⟨6,6250639973833,0,37503839842998,[(11,12530559895332)],[27,31]⟩ (.node 15 ⟨5,3132639973833,0,18795839842998,[(11,25002559895332),(7,-12467440104668)],[15,31]⟩ .empty .empty) (.node 31 ⟨7,0,0,0,[(27,31253199869165),(15,15663199869165)],[31]⟩ .empty .empty)))
noncomputable def view : Image := ⟨[0,1,3,7,11,15,27,31],8,31,-21338780667110,#[],[0,1,3,7,11,15,27],true,catalog⟩
noncomputable def q0 : List (Nat × Nat) := [(7,2)]
noncomputable def qs : List (Nat × Nat) := q0
noncomputable def row : Evidence := ⟨key,packet,[]⟩
theorem checked : Rapid.certify row view qs = true := by decide +kernel
theorem excluded : Impossible ([0,1,3,3,11],0) := by
  intro α R A L g
  exact FastBoard.certified row checked
end NOTTKernel.R11048
