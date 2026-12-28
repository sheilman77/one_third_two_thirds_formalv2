module

public import NOTT.KProof.SharedStart
public import NOTT.KProof.Replay2
public import NOTT.KProof.Codec
public import NOTT.KProof.Prices
public import NOTT.KProof.FastBoard
public import NOTT.KProof.NaturalStart

public import NOTT.KProof.Swift

@[expose] public section

namespace NOTTKernel.R01353
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096

noncomputable def key : Node := ([0,0,1,1,9],4)
noncomputable def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10009991868656,[],[[254263098075900000,4,1,2],[37286845096210000,7,2,3],[25446293544900000000,1,4],[1186053528862000000000,5,3,4],[19983737310000000,1,0],[19983737310000000,1,1],[19983737310000000,1,2],[19983737310000000,1,3]]⟩

noncomputable def catalog : SiteCache.Index := (.node 11 ⟨7,3658495798486,0,19651054818058,[(9,8189198669667),(3,-4063737234498)],[11,15,27,31]⟩ (.node 3 ⟨3,2303916720320,0,10578239454370,[(2,-4591846450796),(1,5459465779778)],[3,7,11,15,27,31]⟩ (.node 1 ⟨1,5033649610209,0,18767438124037,[(0,-2295923225398)],[1,3,5,7,9,11,13,15,25,27,29,31]⟩ (.node 0 ⟨0,2737726384811,0,9149935557954,[],[0,1,2,3,5,7,9,11,13,15,25,27,29,31]⟩ .empty .empty) (.node 2 ⟨2,7993494922,0,3690469778176,[(0,2729732889889)],[2,3,7,11,15,27,31]⟩ .empty .empty)) (.node 7 ⟨5,3996747462,0,1378559562938,[(5,8189198669667),(3,6899759918574)],[7,15,31]⟩ (.node 5 ⟨4,2733729637351,0,12297491122494,[(1,4599839945716)],[5,7,13,15,29,31]⟩ .empty .empty) (.node 9 ⟨6,6388228688375,0,30569986377614,[(1,-2709158156332)],[9,11,13,15,25,27,29,31]⟩ .empty .empty))) (.node 27 ⟨11,2299919972858,0,13799519837148,[(25,10918931559556),(11,5434303302512)],[27,31]⟩ (.node 15 ⟨9,1358575825628,0,8151454953768,[(13,10918931559556),(11,9199679891432),(7,-5418316312664)],[15,31]⟩ (.node 13 ⟨8,4088308715517,0,21800119403213,[(9,6899759918574),(5,-4063737234498)],[13,15,29,31]⟩ .empty .empty) (.node 25 ⟨10,5029652862747,0,27448184286593,[(9,4075727476884)],[25,27,29,31]⟩ .empty .empty)) (.node 31 ⟨13,0,0,0,[(29,13648664449445),(27,11499599864290),(15,6792879128140)],[31]⟩ (.node 29 ⟨12,2729732889889,0,16378397339334,[(25,9199679891432),(13,5434303302512)],[29,31]⟩ .empty .empty) .empty)))
noncomputable def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,25,27,29,31],14,31,-13983657162176,#[],[1,2,3,5,7,9,11,13,15,25,27,29],true,catalog⟩
noncomputable def q0 : List (Nat × Nat) := [(2,16),(3,4),(7,11)]
noncomputable def qs : List (Nat × Nat) := q0
noncomputable def row : Evidence := ⟨key,packet,[]⟩
theorem checked : Rapid.certify row view qs = true := by decide +kernel
theorem excluded : Impossible ([0,0,1,1,9],4) := by
  intro α R A L g
  exact FastBoard.certified row checked
end NOTTKernel.R01353

namespace NOTTKernel.R01354
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096

noncomputable def key : Node := ([0,0,1,1,11],4)
noncomputable def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10006594408616,[],[[833821731493200000,0,2,3],[46343172606200000,4,1,2],[3435230772030000,7,2,3],[8561467635270000000,1,4],[13188817230000000,1,0],[13188817230000000,1,1],[13188817230000000,1,2],[13188817230000000,1,3]]⟩

noncomputable def catalog : SiteCache.Index := (.node 9 ⟨6,1355165924329,0,6277871907563,[(1,7653808923972)],[9,11,13,15,27,31]⟩ (.node 3 ⟨3,514473291407,0,3427982497202,[(2,-235603217548),(1,996976874884)],[3,7,11,15,27,31]⟩ (.node 1 ⟨1,1012961728849,0,4923447809528,[(0,-117801608774)],[1,3,5,7,9,11,13,15,27,31]⟩ (.node 0 ⟨0,895160120075,0,4071554545764,[],[0,1,2,3,5,7,9,11,13,15,27,31]⟩ .empty .empty) (.node 2 ⟨2,396671682633,0,3074577670880,[(0,498488437442)],[2,3,7,11,15,27,31]⟩ .empty .empty)) (.node 7 ⟨5,513942568047,0,3425859603762,[(5,1495465312326),(3,1592170080)],[7,15,31]⟩ (.node 5 ⟨4,1012431005489,0,5419813353530,[(1,1061446720)],[5,7,13,15,31]⟩ .empty .empty) .empty)) (.node 15 ⟨9,856146763527,0,5136880581162,[(13,1993953749768),(11,2122893440),(7,-1368816781920)],[15,31]⟩ (.node 13 ⟨8,1354635200969,0,7629322768372,[(9,1592170080),(5,-1026612586440)],[13,15,31]⟩ (.node 11 ⟨7,856677486887,0,4283918157795,[(9,1495465312326),(3,7311604728492)],[11,15,27,31]⟩ .empty .empty) .empty) (.node 31 ⟨11,0,0,0,[(27,2653616800),(15,4280733817635)],[31]⟩ (.node 27 ⟨10,530723360,0,3184340160,[(11,3424587054108)],[27,31]⟩ .empty .empty) .empty)))
noncomputable def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,27,31],12,31,-7953246766399,#[],[1,2,3,5,7,9,11,13,15,27],true,catalog⟩
noncomputable def q0 : List (Nat × Nat) := [(1,32),(2,16),(3,4),(5,4),(7,11)]
noncomputable def qs : List (Nat × Nat) := q0
noncomputable def row : Evidence := ⟨key,packet,[]⟩
theorem checked : Rapid.certify row view qs = true := by decide +kernel
theorem excluded : Impossible ([0,0,1,1,11],4) := by
  intro α R A L g
  exact FastBoard.certified row checked
end NOTTKernel.R01354

namespace NOTTKernel.R01355
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096

noncomputable def key : Node := ([0,0,1,1,13],4)
noncomputable def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10004659924016,[],[[314952088230000000,0,1,2],[638944133068200000,0,2,3],[4619697718220000000,1,4],[9319848030000000,1,0],[9319848030000000,1,1],[9319848030000000,1,2],[9319848030000000,1,3]]⟩

noncomputable def catalog : SiteCache.Index := (.node 9 ⟨6,463833741428,0,2780206494159,[(1,6391305300288)],[9,11,13,15,29,31]⟩ (.node 3 ⟨3,463833741428,0,2780206494159,[(2,1863969606),(1,1863969606)],[3,7,11,15,31]⟩ (.node 1 ⟨1,464765726231,0,2783002448568,[(0,931984803)],[1,3,5,7,9,11,13,15,29,31]⟩ (.node 0 ⟨0,465697711034,0,2784866418174,[],[0,1,2,3,5,7,9,11,13,15,29,31]⟩ .empty .empty) (.node 2 ⟨2,464765726231,0,2783002448568,[(0,931984803)],[2,3,7,11,15,31]⟩ .empty .empty)) (.node 7 ⟨5,462901756625,0,2776478554947,[(5,2795954409),(3,2795954409)],[7,15,31]⟩ (.node 5 ⟨4,463833741428,0,2319168707140,[(1,3151384851906)],[5,7,13,15,29,31]⟩ .empty .empty) .empty)) (.node 15 ⟨9,461969771822,0,2771818630932,[(13,3727939212),(11,3727939212),(7,3727939212)],[15,31]⟩ (.node 13 ⟨8,462901756625,0,2315440767928,[(9,3152316836709),(5,2795954409)],[13,15,29,31]⟩ (.node 11 ⟨7,462901756625,0,2776478554947,[(9,2795954409),(3,6392237285091)],[11,15,31]⟩ .empty .empty) .empty) (.node 31 ⟨11,0,0,0,[(29,4659924015),(15,2309848859110)],[31]⟩ (.node 29 ⟨10,931984803,0,5591908818,[(13,1847879087288)],[29,31]⟩ .empty .empty) .empty)))
noncomputable def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,29,31],12,31,-6135669294623,#[],[1,2,3,5,7,9,11,13,15,29],true,catalog⟩
noncomputable def q0 : List (Nat × Nat) := [(1,8),(2,48),(3,4),(5,2),(7,5)]
noncomputable def qs : List (Nat × Nat) := q0
noncomputable def row : Evidence := ⟨key,packet,[]⟩
theorem checked : Rapid.certify row view qs = true := by decide +kernel
theorem excluded : Impossible ([0,0,1,1,13],4) := by
  intro α R A L g
  exact FastBoard.certified row checked
end NOTTKernel.R01355

namespace NOTTKernel.R01356
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096

noncomputable def key : Node := ([0,0,1,1,15],4)
noncomputable def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10003166190630,[],[[348837209302300000,0,1,2],[606312292358800000,0,2,3],[4491382215150000000,1,4],[6332381260000000,1,0],[6332381260000000,1,1],[6332381260000000,1,2],[6332381260000000,1,3]]⟩

noncomputable def catalog : SiteCache.Index := (.node 7 ⟨5,449771459641,0,2697995519720,[(5,1899714378),(3,1899714378)],[7,15,31]⟩ (.node 2 ⟨2,451037935893,0,2702428186602,[(0,633238126)],[2,3,7,11,15,31]⟩ (.node 1 ⟨1,451037935893,0,2702428186602,[(0,633238126)],[1,3,5,7,9,11,13,15,31]⟩ (.node 0 ⟨0,451671174019,0,2703694662854,[],[0,1,2,3,5,7,9,11,13,15,31]⟩ .empty .empty) .empty) (.node 5 ⟨4,450404697767,0,2700528472224,[(1,3489638569275)],[5,7,13,15,31]⟩ (.node 3 ⟨3,450404697767,0,2700528472224,[(2,1266476252),(1,1266476252)],[3,7,11,15,31]⟩ .empty .empty) .empty)) (.node 13 ⟨8,449771459641,0,2697995519720,[(9,3490271807401),(5,1899714378)],[13,15,31]⟩ (.node 11 ⟨7,449771459641,0,2697995519720,[(9,1899714378),(3,6065022637966)],[11,15,31]⟩ (.node 9 ⟨6,450404697767,0,2700528472224,[(1,6064389399840)],[9,11,13,15,31]⟩ .empty .empty) .empty) (.node 31 ⟨10,0,0,0,[(15,2245691107575)],[31]⟩ (.node 15 ⟨9,449138221515,0,2694829329090,[(13,2532952504),(11,2532952504),(7,2532952504)],[15,31]⟩ .empty .empty) .empty)))
noncomputable def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,31],11,31,-6053630182548,#[],[1,2,3,5,7,9,11,13,15],true,catalog⟩
noncomputable def q0 : List (Nat × Nat) := [(1,8),(2,48),(3,4),(7,5)]
noncomputable def qs : List (Nat × Nat) := q0
noncomputable def row : Evidence := ⟨key,packet,[]⟩
theorem checked : Rapid.certify row view qs = true := by decide +kernel
theorem excluded : Impossible ([0,0,1,1,15],4) := by
  intro α R A L g
  exact FastBoard.certified row checked
end NOTTKernel.R01356
