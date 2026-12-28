module

public import NOTT.KProof.SharedStart
public import NOTT.KProof.Replay2
public import NOTT.KProof.Codec
public import NOTT.KProof.Prices
public import NOTT.KProof.FastBoard
public import NOTT.KProof.NaturalStart

public import NOTT.KProof.Swift

@[expose] public section

namespace NOTTKernel.R09990
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096

noncomputable def key : Node := ([0,0,1,5,15,13],7)
noncomputable def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10008278811928,[],[[519076044640500000,4,1,2],[1980745642323000000000,5,2,3],[20554830995270000000,1,4],[7757704157210000000,1,5],[13798019880000000,1,0],[13798019880000000,1,1],[13798019880000000,1,2],[13798019880000000,1,3]]⟩

noncomputable def catalog : SiteCache.Index := (.node 13 ⟨6,8401281124139,0,45613429551664,[(5,-5938097521005)],[13,15,31,45,47,63]⟩ (.node 3 ⟨3,1885675640,0,4466454308442,[(2,-4714506401668),(1,11140055217782)],[3,7,15,31,47,63]⟩ (.node 1 ⟨1,5571913284531,0,21176537135115,[(0,-2357253200834)],[1,3,5,7,13,15,31,45,47,63]⟩ (.node 0 ⟨0,3214660083697,0,8534749923722,[],[0,1,2,3,5,7,13,15,31,45,47,63]⟩ .empty .empty) (.node 2 ⟨2,-2355367525194,0,-249937768866,[(0,5570027608891)],[2,3,7,15,31,47,63]⟩ .empty .empty)) (.node 7 ⟨5,851887674913,0,7866462305534,[(5,16710082826673),(3,-2550005997819)],[7,15,31,47,63]⟩ (.node 5 ⟨4,6421915283804,0,30146572741098,[(1,-1700003998546)],[5,7,13,15,31,45,47,63]⟩ .empty .empty) .empty)) (.node 45 ⟨9,7625510708418,0,47808547350035,[(13,3103081662884)],[45,47,63]⟩ (.node 31 ⟨8,775770415721,0,5430392910047,[(15,10277415497635)],[31,63]⟩ (.node 15 ⟨7,2831253515248,0,17763291507209,[(13,22280110435564),(7,-7917463361340)],[15,31,47,63]⟩ .empty .empty) .empty) (.node 63 ⟨11,0,0,0,[(47,12332898597162),(31,4654622494326)],[63]⟩ (.node 47 ⟨10,2055483099527,0,14388381696689,[(45,27850138044455),(15,3878852078605)],[47,63]⟩ .empty .empty) .empty)))
noncomputable def view : Image := ⟨[0,1,2,3,5,7,13,15,31,45,47,63],12,63,-16785160187795,#[],[3,5,7,13,15,31,45,47],false,catalog⟩
noncomputable def q0 : List (Nat × Nat) := [(3,48),(5,3),(7,2),(13,3),(15,3),(31,3),(45,3),(47,3)]
noncomputable def qs : List (Nat × Nat) := q0
noncomputable def row : Evidence := ⟨key,packet,[]⟩
theorem checked : Rapid.certify row view qs = true := by decide +kernel
theorem excluded : Impossible ([0,0,1,5,15,13],7) := by
  intro α R A L g
  exact FastBoard.certified row checked
end NOTTKernel.R09990

namespace NOTTKernel.R09991
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096

noncomputable def key : Node := ([0,0,1,5,15,15],7)
noncomputable def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10004012150422,[],[[907366865796700000,0,1,2],[8335770090290000000,1,4],[940917164780000000,1,5],[6686917370000000,1,0],[6686917370000000,1,1],[6686917370000000,1,2],[6686917370000000,1,3]]⟩

noncomputable def catalog : SiteCache.Index := (.node 7 ⟨5,928337417244,0,5663447528205,[(5,2006075211),(3,2006075211)],[7,15,31,47,63]⟩ (.node 2 ⟨2,929674800718,0,5668128370364,[(0,668691737)],[2,3,7,15,31,47,63]⟩ (.node 1 ⟨1,929674800718,0,5668128370364,[(0,668691737)],[1,3,5,7,13,15,31,47,63]⟩ (.node 0 ⟨0,930343492455,0,5669465753838,[],[0,1,2,3,5,7,13,15,31,47,63]⟩ .empty .empty) .empty) (.node 5 ⟨4,929006108981,0,5666122295153,[(1,9075006041441)],[5,7,13,15,31,47,63]⟩ (.node 3 ⟨3,929006108981,0,5666122295153,[(2,1337383474),(1,1337383474)],[3,7,15,31,47,63]⟩ .empty .empty) .empty)) (.node 31 ⟨8,94091716478,0,658642015346,[(15,4167885045145)],[31,63]⟩ (.node 15 ⟨7,927668725507,0,5660104069520,[(13,2674766948),(7,2674766948)],[15,31,47,63]⟩ (.node 13 ⟨6,928337417244,0,5663447528205,[(5,2006075211)],[13,15,31,47,63]⟩ .empty .empty) .empty) (.node 63 ⟨10,0,0,0,[(47,5001462054174),(31,564550298868)],[63]⟩ (.node 47 ⟨9,833577009029,0,5835039063203,[(15,470458582390)],[47,63]⟩ .empty .empty) .empty)))
noncomputable def view : Image := ⟨[0,1,2,3,5,7,13,15,31,47,63],11,63,-9032272652290,#[],[3,5,7,13,15,31,47],true,catalog⟩
noncomputable def q0 : List (Nat × Nat) := [(3,60),(7,3)]
noncomputable def qs : List (Nat × Nat) := q0
noncomputable def row : Evidence := ⟨key,packet,[]⟩
theorem checked : Rapid.certify row view qs = true := by decide +kernel
theorem excluded : Impossible ([0,0,1,5,15,15],7) := by
  intro α R A L g
  exact FastBoard.certified row checked
end NOTTKernel.R09991

namespace NOTTKernel.R09992
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096

noncomputable def key : Node := ([0,0,1,5,15,31],7)
noncomputable def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10003670332588,[],[[924127465857400000,0,1,2],[7593370635240000000,1,5],[6117220980000000,1,0],[6117220980000000,1,1],[6117220980000000,1,2],[6117220980000000,1,3],[6117220980000000,1,4]]⟩

noncomputable def catalog : SiteCache.Index := (.node 7 ⟨5,760560507720,0,5322088387746,[(5,1835166294),(3,1835166294)],[7,15,31,63]⟩ (.node 2 ⟨2,761783951916,0,5326370442432,[(0,611722098)],[2,3,7,15,31,63]⟩ (.node 1 ⟨1,761783951916,0,5326370442432,[(0,611722098)],[1,3,5,7,13,15,31,63]⟩ (.node 0 ⟨0,762395674014,0,5327593886628,[],[0,1,2,3,5,7,13,15,31,63]⟩ .empty .empty) .empty) (.node 5 ⟨4,761172229818,0,5324535276138,[(1,9242498102770)],[5,7,13,15,31,63]⟩ (.node 3 ⟨3,761172229818,0,5324535276138,[(2,1223444196),(1,1223444196)],[3,7,15,31,63]⟩ .empty .empty) .empty)) (.node 31 ⟨8,759337063524,0,5315359444668,[(15,3058610490)],[31,63]⟩ (.node 15 ⟨7,759948785622,0,5319029777256,[(13,2446888392),(7,2446888392)],[15,31,63]⟩ (.node 13 ⟨6,760560507720,0,5322088387746,[(5,1835166294)],[13,15,31,63]⟩ .empty .empty) .empty) (.node 63 ⟨9,0,0,0,[(31,4556022381144)],[63]⟩ .empty .empty)))
noncomputable def view : Image := ⟨[0,1,2,3,5,7,13,15,31,63],10,63,-8685869692843,#[],[3,5,7,13,15,31],true,catalog⟩
noncomputable def q0 : List (Nat × Nat) := [(3,8),(7,3)]
noncomputable def qs : List (Nat × Nat) := q0
noncomputable def row : Evidence := ⟨key,packet,[]⟩
theorem checked : Rapid.certify row view qs = true := by decide +kernel
theorem excluded : Impossible ([0,0,1,5,15,31],7) := by
  intro α R A L g
  exact FastBoard.certified row checked
end NOTTKernel.R09992
