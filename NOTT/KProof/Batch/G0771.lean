module

public import NOTT.KProof.SharedStart
public import NOTT.KProof.Replay2
public import NOTT.KProof.Codec
public import NOTT.KProof.Prices
public import NOTT.KProof.FastBoard
public import NOTT.KProof.NaturalStart

public import NOTT.KProof.Swift

@[expose] public section

namespace NOTTKernel.R10840
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096

noncomputable def key : Node := ([0,1,0,4],3)
noncomputable def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10114570831668,[],[[50000000000000000,7,1,2],[25286427079170000000,1,3],[2500000000000000000000,5,2,3],[286427079170000000,1,0],[286427079170000000,1,1],[286427079170000000,1,2]]⟩

noncomputable def catalog : SiteCache.Index := (.node 5 ⟨4,6300035415834,0,25228784371253,[(4,57285415834),(1,57285415834)],[5,7,13,15]⟩ (.node 3 ⟨2,57285415834,0,257784371253,[(1,12542785415834)],[3,7,15]⟩ (.node 1 ⟨1,6328678123751,0,19071962495004,[(0,28642707917)],[1,3,5,7,13,15]⟩ (.node 0 ⟨0,6357320831668,0,19129247910838,[],[0,1,3,4,5,7,12,13,15]⟩ .empty .empty) .empty) (.node 4 ⟨3,6328678123751,0,25314712495004,[(0,28642707917)],[4,5,7,12,13,15]⟩ .empty .empty)) (.node 13 ⟨7,6271392707917,0,31356963539585,[(12,85928123751),(5,85928123751)],[13,15]⟩ (.node 12 ⟨6,6300035415834,0,31471534371253,[(4,57285415834)],[12,13,15]⟩ (.node 7 ⟨5,28642707917,0,143213539585,[(5,18814178123751),(3,85928123751)],[7,15]⟩ .empty .empty) .empty) (.node 15 ⟨8,0,0,0,[(13,25085570831668),(7,114570831668)],[15]⟩ .empty .empty)))
noncomputable def view : Image := ⟨[0,1,3,4,5,7,12,13,15],9,15,-11134993420354,#[],[1,3,4,5,7,12,13],true,catalog⟩
noncomputable def q0 : List (Nat × Nat) := []
noncomputable def qs : List (Nat × Nat) := q0
noncomputable def row : Evidence := ⟨key,packet,[]⟩
theorem checked : Rapid.certify row view qs = true := by decide +kernel
theorem excluded : Impossible ([0,1,0,4],3) := by
  intro α R A L g
  exact FastBoard.certified row checked
end NOTTKernel.R10840

namespace NOTTKernel.R10841
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096

noncomputable def key : Node := ([0,1,0,5],3)
noncomputable def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10105642974524,[],[[50000000000000000,7,1,2],[25264107436310000000,1,3],[2500000000000000000000,5,2,3],[264107436310000000,1,0],[264107436310000000,1,1],[264107436310000000,1,2]]⟩

noncomputable def catalog : SiteCache.Index := (.node 5 ⟨4,6295571487262,0,25208696692679,[(4,52821487262),(1,52821487262)],[5,7,13,15]⟩ (.node 3 ⟨2,52821487262,0,237696692679,[(1,12538321487262)],[3,7,15]⟩ (.node 1 ⟨1,6321982230893,0,19045178923572,[(0,26410743631)],[1,3,5,7,13,15]⟩ (.node 0 ⟨0,6348392974524,0,19098000410834,[],[0,1,3,4,5,7,13,15]⟩ .empty .empty) .empty) (.node 4 ⟨3,6321982230893,0,25287928923572,[(0,26410743631)],[4,5,7,13,15]⟩ .empty .empty)) (.node 13 ⟨6,6269160743631,0,31345803718155,[(5,79232230893)],[13,15]⟩ (.node 7 ⟨5,26410743631,0,132053718155,[(5,18807482230893),(3,79232230893)],[7,15]⟩ .empty .empty) (.node 15 ⟨7,0,0,0,[(13,25076642974524),(7,105642974524)],[15]⟩ .empty .empty)))
noncomputable def view : Image := ⟨[0,1,3,4,5,7,13,15],8,15,-11100531891769,#[],[1,3,4,5,7,13],true,catalog⟩
noncomputable def q0 : List (Nat × Nat) := []
noncomputable def qs : List (Nat × Nat) := q0
noncomputable def row : Evidence := ⟨key,packet,[]⟩
theorem checked : Rapid.certify row view qs = true := by decide +kernel
theorem excluded : Impossible ([0,1,0,5],3) := by
  intro α R A L g
  exact FastBoard.certified row checked
end NOTTKernel.R10841

namespace NOTTKernel.R10842
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096

noncomputable def key : Node := ([0,1,0,7],3)
noncomputable def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10083333331668,[],[[50000000000000000,8,1,2],[25208333329170000000,1,3],[2500000000000000000000,5,2,3],[208333329170000000,1,0],[208333329170000000,1,1],[208333329170000000,1,2]]⟩

noncomputable def catalog : SiteCache.Index := (.node 4 ⟨3,5062499998751,0,20249999995004,[(0,20833332917)],[4,5,7,15]⟩ (.node 1 ⟨1,5062499998751,0,15249999995004,[(0,20833332917)],[1,3,5,7,15]⟩ (.node 0 ⟨0,5083333331668,0,15291666660838,[],[0,1,3,4,5,7,15]⟩ .empty .empty) (.node 3 ⟨2,41666665834,0,187499996253,[(1,10041666665834)],[3,7,15]⟩ .empty .empty)) (.node 7 ⟨5,20833332917,0,104166664585,[(5,15062499998751),(3,62499998751)],[7,15]⟩ (.node 5 ⟨4,5041666665834,0,20187499996253,[(4,41666665834),(1,41666665834)],[5,7,15]⟩ .empty .empty) (.node 15 ⟨6,0,0,0,[(7,83333331668)],[15]⟩ .empty .empty)))
noncomputable def view : Image := ⟨[0,1,3,4,5,7,15],7,15,-7906666670322,#[],[1,3,4,5,7],true,catalog⟩
noncomputable def q0 : List (Nat × Nat) := []
noncomputable def qs : List (Nat × Nat) := q0
noncomputable def row : Evidence := ⟨key,packet,[]⟩
theorem checked : Rapid.certify row view qs = true := by decide +kernel
theorem excluded : Impossible ([0,1,0,7],3) := by
  intro α R A L g
  exact FastBoard.certified row checked
end NOTTKernel.R10842
