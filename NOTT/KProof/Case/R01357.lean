module

public import NOTT.KProof.SharedStart
public import NOTT.KProof.Replay2
public import NOTT.KProof.Codec
public import NOTT.KProof.Prices
public import NOTT.KProof.FastBoard
public import NOTT.KProof.NaturalStart

public import NOTT.KProof.Swift

@[expose] public section

namespace NOTTKernel.R01357
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096

noncomputable def key : Node := ([0,0,1,1,5],5)
noncomputable def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10001812152741,[],[[659980707399600000,0,1,2],[213333641997700000,0,2,3],[103520176714800000,0,3,4],[31891263130000000,1,3],[2291904736630000000,1,4],[3624305480000000,1,0],[3624305480000000,1,1],[3624305480000000,1,2]]⟩

noncomputable def catalog : SiteCache.Index := (.node 11 ⟨7,229552904211,0,1376954994718,[(9,1087291644),(3,2142903798916)],[11,15,31]⟩ (.node 3 ⟨3,232742030524,0,1392538195735,[(2,724861096),(1,724861096)],[3,7,11,15,23,31]⟩ (.node 1 ⟨1,233104461072,0,1393625487379,[(0,362430548)],[1,3,5,7,9,11,13,15,21,23,29,31]⟩ (.node 0 ⟨0,233466891620,0,1394350348475,[],[0,1,2,3,5,7,9,11,13,15,21,23,29,31]⟩ .empty .empty) (.node 2 ⟨2,233104461072,0,1393625487379,[(0,362430548)],[2,3,7,11,15,23,31]⟩ .empty .empty)) (.node 7 ⟨5,232379599976,0,1391088473543,[(5,1087291644),(3,1087291644)],[7,15,23,31]⟩ (.node 5 ⟨4,232742030524,0,1160883456855,[(1,6600531935092)],[5,7,13,15,21,23,29,31]⟩ .empty .empty) (.node 9 ⟨6,229915334759,0,1378404716910,[(1,2139714672603)],[9,11,13,15,29,31]⟩ .empty .empty))) (.node 23 ⟨11,3189126313,0,19134757878,[(21,1449722192),(7,1951963661800)],[23,31]⟩ (.node 15 ⟨9,229190473663,0,1375142841978,[(13,1449722192),(11,1449722192),(7,12756505252)],[15,31]⟩ (.node 13 ⟨8,229552904211,0,1148126951603,[(9,6600894365640),(5,9567378939)],[13,15,29,31]⟩ .empty .empty) (.node 21 ⟨10,3551556861,0,18120214853,[(5,1722773188137)],[21,23,29,31]⟩ .empty .empty)) (.node 31 ⟨13,0,0,0,[(29,1812152740),(23,15945631565),(15,1145952368315)],[31]⟩ (.node 29 ⟨12,362430548,0,2174583288,[(21,12756505252),(13,916761894652)],[29,31]⟩ .empty .empty) .empty)))
noncomputable def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,21,23,29,31],14,31,-4738095253097,#[],[5,7,9,11,13,15,21,23,29],true,catalog⟩
noncomputable def q0 : List (Nat × Nat) := [(7,11),(9,4),(11,23)]
noncomputable def qs : List (Nat × Nat) := q0
noncomputable def row : Evidence := ⟨key,packet,[]⟩
theorem checked : Rapid.certify row view qs = true := by decide +kernel
theorem excluded : Impossible ([0,0,1,1,5],5) := by
  intro α R A L g
  exact FastBoard.certified row checked
end NOTTKernel.R01357
