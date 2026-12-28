module

public import NOTT.KProof.SharedStart
public import NOTT.KProof.Replay2
public import NOTT.KProof.Codec
public import NOTT.KProof.Prices
public import NOTT.KProof.FastBoard
public import NOTT.KProof.NaturalStart

public import NOTT.KProof.Swift

@[expose] public section

namespace NOTTKernel.R07534
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096

noncomputable def key : Node := ([0,0,1,5,15,13],1)
noncomputable def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10003034987914,[],[[305402049808900000,0,0,1],[644983810891700000,0,1,2],[3805238462670000000,1,4],[1166292093650000000,1,5],[5058313190000000,1,0],[5058313190000000,1,1],[5058313190000000,1,2],[5058313190000000,1,3]]⟩

noncomputable def catalog : SiteCache.Index := (.node 13 ⟨6,497658886951,0,3102076699752,[(5,1517493957)],[13,15,31,45,47,63]⟩ (.node 3 ⟨3,498164718270,0,3104100025028,[(2,1011662638),(1,1011662638)],[3,7,15,31,47,63]⟩ (.node 1 ⟨1,498670549589,0,3105617518985,[(0,505831319)],[1,3,5,7,13,15,31,45,47,63]⟩ (.node 0 ⟨0,499176380908,0,3106629181623,[],[0,1,2,3,5,7,13,15,31,45,47,63]⟩ .empty .empty) (.node 2 ⟨2,498670549589,0,3105617518985,[(0,3054526329408)],[2,3,7,15,31,47,63]⟩ .empty .empty)) (.node 7 ⟨5,497658886951,0,3102076699752,[(5,1517493957),(3,1517493957)],[7,15,31,47,63]⟩ (.node 5 ⟨4,498164718270,0,3104100025028,[(1,6450849771555)],[5,7,13,15,31,45,47,63]⟩ .empty .empty) .empty)) (.node 45 ⟨9,381029677586,0,2666701911783,[(13,466516837460)],[45,47,63]⟩ (.node 31 ⟨8,116629209365,0,816404465555,[(15,1902619231335)],[31,63]⟩ (.node 15 ⟨7,497153055632,0,3099547543157,[(13,2023325276),(7,2023325276)],[15,31,47,63]⟩ .empty .empty) .empty) (.node 63 ⟨11,0,0,0,[(47,2283143077602),(31,699775256190)],[63]⟩ (.node 47 ⟨10,380523846267,0,2663666923869,[(45,2529156595),(15,583146046825)],[47,63]⟩ .empty .empty) .empty)))
noncomputable def view : Image := ⟨[0,1,2,3,5,7,13,15,31,45,47,63],12,63,-6457770305911,#[],[1,2,3,5,7,13,15,31,45,47],true,catalog⟩
noncomputable def q0 : List (Nat × Nat) := [(1,4),(2,12),(3,12),(7,3)]
noncomputable def qs : List (Nat × Nat) := q0
noncomputable def row : Evidence := ⟨key,packet,[]⟩
theorem checked : Rapid.certify row view qs = true := by decide +kernel
theorem excluded : Impossible ([0,0,1,5,15,13],1) := by
  intro α R A L g
  exact FastBoard.certified row checked
end NOTTKernel.R07534

namespace NOTTKernel.R07535
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096

noncomputable def key : Node := ([0,0,1,5,15,15],1)
noncomputable def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10002083792728,[],[[301688282647600000,0,0,1],[653714221824700000,0,1,2],[3690861181080000000,1,4],[775834347450000000,1,5],[3472987880000000,1,0],[3472987880000000,1,1],[3472987880000000,1,2],[3472987880000000,1,3]]⟩

noncomputable def catalog : SiteCache.Index := (.node 7 ⟨5,447016851641,0,2759337245803,[(5,1041896364),(3,1041896364)],[7,15,31,47,63]⟩ (.node 2 ⟨2,447711449217,0,2761768337319,[(0,3017230125264)],[2,3,7,15,31,47,63]⟩ (.node 1 ⟨1,447711449217,0,2761768337319,[(0,347298788)],[1,3,5,7,13,15,31,47,63]⟩ (.node 0 ⟨0,448058748005,0,2762462934895,[],[0,1,2,3,5,7,13,15,31,47,63]⟩ .empty .empty) .empty) (.node 5 ⟨4,447364150429,0,2760726440955,[(1,6537836815823)],[5,7,13,15,31,47,63]⟩ (.node 3 ⟨3,447364150429,0,2760726440955,[(2,694597576),(1,694597576)],[3,7,15,31,47,63]⟩ .empty .empty) .empty)) (.node 31 ⟨8,77583434745,0,543084043215,[(15,1845430590540)],[31,63]⟩ (.node 15 ⟨7,446669552853,0,2757600751863,[(13,1389195152),(7,1389195152)],[15,31,47,63]⟩ (.node 13 ⟨6,447016851641,0,2759337245803,[(5,1041896364)],[13,15,31,47,63]⟩ .empty .empty) .empty) (.node 63 ⟨10,0,0,0,[(47,2214516708648),(31,465500608470)],[63]⟩ (.node 47 ⟨9,369086118108,0,2583602826756,[(15,387917173725)],[47,63]⟩ .empty .empty) .empty)))
noncomputable def view : Image := ⟨[0,1,2,3,5,7,13,15,31,47,63],11,63,-6111942251603,#[],[1,2,3,5,7,13,15,31,47],true,catalog⟩
noncomputable def q0 : List (Nat × Nat) := [(1,4),(2,9),(3,9),(7,3)]
noncomputable def qs : List (Nat × Nat) := q0
noncomputable def row : Evidence := ⟨key,packet,[]⟩
theorem checked : Rapid.certify row view qs = true := by decide +kernel
theorem excluded : Impossible ([0,0,1,5,15,15],1) := by
  intro α R A L g
  exact FastBoard.certified row checked
end NOTTKernel.R07535

namespace NOTTKernel.R07536
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096

noncomputable def key : Node := ([0,0,1,5,15,31],1)
noncomputable def packet : Insertion.Rows.Replay.Packet := ⟨12000000000,120022899923424,[1,1,1,2,1,3,1,4,4,4],[[2938953857140800000,0,0,1],[5802244889329200000,0,1,2],[33866553253920000000,1,5],[730129346595300000000,11,1],[38166539040000000,1,0],[38166539040000000,1,1],[38166539040000000,1,2],[38166539040000000,1,3],[38166539040000000,1,4],[1,33,1,1,730129346595300000000],[1,34,1,1,28475044517216700000000],[1,33,3,1,730129346595300000000],[1,34,3,0,365064673297650000000],[1,33,5,1,730129346595300000000],[1,34,5,0,730129346595300000000],[1,33,7,1,1460258693190600000000],[1,34,7,0,486752897730200000000],[1,33,13,1,730129346595300000000],[1,34,13,0,730129346595300000000],[1,33,15,1,2190388039785900000000],[1,34,15,0,547597009946475000000],[1,33,31,1,2190388039785900000000],[1,34,31,0,547597009946475000000],[1,33,63,1,2190388039785900000000],[1,34,63,0,547597009946475000000]]⟩

noncomputable def catalog : SiteCache.Index := (.node 7 ⟨5,282857386100,40562741477,1979047539224,[(5,954163476),(3,954163476)],[7,15,31,63]⟩ (.node 2 ⟨2,283493495084,0,1981273920668,[(0,2449446268776)],[2,3,7,15,31,63]⟩ (.node 1 ⟨1,283493495084,-2372920376435,1981273920668,[(0,318054492)],[1,3,5,7,13,15,31,63]⟩ (.node 0 ⟨0,283811549576,0,1981910029652,[],[0,1,2,3,5,7,13,15,31,63]⟩ .empty .empty) .empty) (.node 5 ⟨4,283175440592,60844112216,1980319757192,[(1,4835840183425)],[5,7,13,15,31,63]⟩ (.node 3 ⟨3,283175440592,30422056108,1980319757192,[(2,636108984),(1,636108984)],[3,7,15,31,63]⟩ .empty .empty) .empty)) (.node 31 ⟨8,282221277116,45633084162,1975548939812,[(15,1590272460)],[31,63]⟩ (.node 15 ⟨7,282539331608,45633084162,1977457266764,[(13,1272217968),(7,1272217968)],[15,31,63]⟩ (.node 13 ⟨6,282857386100,60844112216,1979047539224,[(5,954163476)],[13,15,31,63]⟩ .empty .empty) .empty) (.node 63 ⟨9,0,45633084162,0,[(31,1693327662696)],[63]⟩ .empty .empty)))
noncomputable def view : Image := ⟨[0,1,2,3,5,7,13,15,31,63],10,63,-4514863882249,#[],[1,2,3,5,7,13,15,31],true,catalog⟩
noncomputable def q0 : List (Nat × Nat) := [(1,64),(2,8),(3,8),(7,3)]
noncomputable def qs : List (Nat × Nat) := q0
noncomputable def row : Evidence := ⟨key,packet,[]⟩
theorem checked : Rapid.certify row view qs = true := by decide +kernel
theorem excluded : Impossible ([0,0,1,5,15,31],1) := by
  intro α R A L g
  exact FastBoard.certified row checked
end NOTTKernel.R07536
