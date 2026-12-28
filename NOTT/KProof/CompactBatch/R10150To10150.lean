module

public import NOTT.KProof.SharedStart
public import NOTT.KProof.Replay2
public import NOTT.KProof.Codec
public import NOTT.KProof.Prices
public import NOTT.KProof.FastBoard
public import NOTT.KProof.NaturalStart

public import NOTT.KProof.Swift

@[expose] public section

namespace NOTTKernel.R10150
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096

noncomputable def key : Node := ([0,0,1,7,7,5,63],7)
noncomputable def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10040435062388,[],[[29982607254840000,7,3,4],[35008696372580000,7,4,5],[17562112561130000000,1,6],[1750434818629000000000,5,5,6],[57764374840000000,1,0],[57764374840000000,1,1],[57764374840000000,1,2],[57764374840000000,1,3],[57764374840000000,1,4],[57764374840000000,1,5]]⟩

noncomputable def catalog : SiteCache.Index := (.node 23 ⟨7,3760807741255,0,22582175759982,[(7,5514105990392)],[23,31,55,63,127]⟩ (.node 3 ⟨3,1779317006047,0,13664010948059,[(2,11552874968),(1,11552874968)],[3,7,15,23,31,39,47,55,63,127]⟩ (.node 1 ⟨1,1785093443531,0,13681340260511,[(0,5776437484)],[1,3,5,7,15,23,31,37,39,47,55,63,127]⟩ (.node 0 ⟨0,1790869881015,0,13692893135479,[],[0,1,2,3,5,7,15,23,31,37,39,47,55,63,127]⟩ .empty .empty) (.node 2 ⟨2,1785093443531,0,13681340260511,[(0,5776437484)],[2,3,7,15,23,31,39,47,55,63,127]⟩ .empty .empty)) (.node 7 ⟨5,5139334238853,0,27104079879283,[(5,-2218323797508),(3,-10080051698418)],[7,15,23,31,39,47,55,63,127]⟩ (.node 5 ⟨4,4399892973017,0,24146314815939,[(1,-5229599058972)],[5,7,15,23,31,37,39,47,55,63,127]⟩ .empty .empty) (.node 15 ⟨6,1390079372566,0,8357805547848,[(7,14997019465148)],[15,31,47,63,127]⟩ .empty .empty))) (.node 47 ⟨11,1384302935082,0,9695896983058,[(39,18746274331435),(15,28882187420)],[47,63,127]⟩ (.node 37 ⟨9,4394116535533,0,28494219851600,[(5,17329312452)],[37,39,47,55,63,127]⟩ (.node 31 ⟨8,11552874968,0,86646562260,[(23,18746274331435),(15,6892632487990)],[31,63,127]⟩ .empty .empty) (.node 39 ⟨10,5133557801369,0,32191426180780,[(37,-2957765063344),(7,23105749936)],[39,47,55,63,127]⟩ .empty .empty)) (.node 63 ⟨13,5776437484,0,46211499872,[(55,22495529197722),(47,8271158985588),(31,34658624904)],[63,127]⟩ (.node 55 ⟨12,3755031303771,0,26290995563881,[(39,6892632487990),(23,28882187420)],[55,63,127]⟩ .empty .empty) (.node 127 ⟨14,0,0,0,[(63,40435062388)],[127]⟩ .empty .empty))))
noncomputable def view : Image := ⟨[0,1,2,3,5,7,15,23,31,37,39,47,55,63,127],15,127,-12685181747832,#[],[3,5,7,15,23,31,37,39,47,55,63],true,catalog⟩
noncomputable def q0 : List (Nat × Nat) := []
noncomputable def qs : List (Nat × Nat) := q0
noncomputable def row : Evidence := ⟨key,packet,[]⟩
theorem checked : Rapid.certify row view qs = true := by decide +kernel
theorem excluded : Impossible ([0,0,1,7,7,5,63],7) := by
  intro α R A L g
  exact FastBoard.certified row checked
end NOTTKernel.R10150
