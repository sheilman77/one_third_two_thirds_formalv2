module

public import NOTT.KProof.SharedStart
public import NOTT.KProof.Replay2
public import NOTT.KProof.Codec
public import NOTT.KProof.Prices
public import NOTT.KProof.FastBoard
public import NOTT.KProof.NaturalStart

public import NOTT.KProof.Swift

@[expose] public section

namespace NOTTKernel.R01255
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096

noncomputable def key : Node := ([0,0,1,1,7,13,63],4)
noncomputable def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10010422538673,[],[[27060337171800000,7,2,3],[2706033717180000000000,5,3,5],[824134868721000000000,5,5,6],[1881898848460000,12,1,3],[94094942423000000000,25,6,20,157],[14889340960000000,1,0],[14889340960000000,1,1],[14889340960000000,1,2],[14889340960000000,1,3],[14889340960000000,1,4],[14889340960000000,1,5],[14889340960000000,1,6]]⟩

noncomputable def catalog : SiteCache.Index := (.node 13 ⟨8,1887854584845,0,10505970508542,[(9,7667917388880),(5,4466802285)],[13,15,31,45,47,63,127]⟩ (.node 5 ⟨4,1889343518940,0,8630027396460,[(1,6760214663362)],[5,7,13,15,23,31,45,47,63,127]⟩ (.node 2 ⟨2,8933604575,0,4485517202490,[(0,1883387782556)],[2,3,7,11,15,23,31,47,63,127]⟩ (.node 1 ⟨1,5269450850621,0,18770349391503,[(0,-3377129463490)],[1,3,5,7,9,11,13,15,23,31,45,47,63,127]⟩ (.node 0 ⟨0,1892321387131,0,8252292767602,[],[0,1,2,3,5,7,9,11,13,15,23,31,45,47,63,127]⟩ .empty .empty) .empty) (.node 3 ⟨3,3386063068065,0,14616905592960,[(2,-6754258926980),(1,3766775565112)],[3,7,11,15,23,31,47,63,127]⟩ .empty .empty)) (.node 9 ⟨6,4443827047805,0,20729860360382,[(1,1651247605632)],[9,11,13,15,31,45,47,63,127]⟩ (.node 7 ⟨5,5955736384,0,1096476266236,[(5,5650163347668),(3,10140321995043)],[7,15,23,31,47,63,127]⟩ .empty .empty) (.node 11 ⟨7,2560439265249,0,13868893910562,[(9,5650163347668),(3,2476871408448)],[11,15,31,47,63,127]⟩ .empty .empty))) (.node 45 ⟨12,2944129630487,0,19784772544688,[(13,-4225100182568)],[45,47,63,127]⟩ (.node 23 ⟨10,4466802288,0,1089031595756,[(7,5955736384)],[23,31,63,127]⟩ (.node 15 ⟨9,4466802289,0,1089031595762,[(13,7533551130224),(11,10223889851840),(7,5955736380)],[15,31,47,63,127]⟩ .empty .empty) (.node 31 ⟨11,2977868193,0,1080097991186,[(23,7444670475),(15,7444670480)],[31,63,127]⟩ .empty .empty)) (.node 63 ⟨14,1059252913835,0,8474023310680,[(47,8933604576),(31,-6337650273852)],[63,127]⟩ (.node 47 ⟨13,1060741847931,0,8484445849352,[(45,9416938912780),(15,-5281375228210)],[47,63,127]⟩ .empty .empty) (.node 127 ⟨15,0,0,0,[(63,7414770396845)],[127]⟩ .empty .empty))))
noncomputable def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,45,47,63,127],16,127,-11359216476217,#[],[1,2,3,5,7,9,11,13,15,23,31,45,47,63],true,catalog⟩
noncomputable def q0 : List (Nat × Nat) := [(2,4096),(7,256),(23,4),(31,2)]
noncomputable def qs : List (Nat × Nat) := q0
noncomputable def row : Evidence := ⟨key,packet,[]⟩
theorem checked : Rapid.certify row view qs = true := by decide +kernel
theorem excluded : Impossible ([0,0,1,1,7,13,63],4) := by
  intro α R A L g
  exact FastBoard.certified row checked
end NOTTKernel.R01255
