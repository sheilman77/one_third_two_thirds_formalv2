module

public import NOTT.KProof.SharedStart
public import NOTT.KProof.Replay2
public import NOTT.KProof.Codec
public import NOTT.KProof.Prices
public import NOTT.KProof.FastBoard
public import NOTT.KProof.NaturalStart

public import NOTT.KProof.Swift

@[expose] public section

namespace NOTTKernel.R09920
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096

noncomputable def key : Node := ([0,0,1,5,3,15,31],7)
noncomputable def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10002419742262,[],[[514202533637600000,0,1,2],[460775828153300000,0,3,4],[2505620595570000000,1,6],[3456774660000000,1,0],[3456774660000000,1,1],[3456774660000000,1,2],[3456774660000000,1,3],[3456774660000000,1,4],[3456774660000000,1,5]]⟩

noncomputable def catalog : SiteCache.Index := (.node 15 ⟨7,251253414489,0,1758773901423,[(13,1382709864),(7,1382709864)],[15,31,47,63,95,127]⟩ (.node 3 ⟨3,251944769421,0,1761884998617,[(2,691354932),(1,691354932)],[3,7,15,19,23,31,47,63,95,127]⟩ (.node 1 ⟨1,252290446887,0,1762922031015,[(0,345677466)],[1,3,5,7,13,15,19,23,31,47,63,95,127]⟩ (.node 0 ⟨0,252636124353,0,1763613385947,[],[0,1,2,3,5,7,13,15,19,23,31,47,63,95,127]⟩ .empty .empty) (.node 2 ⟨2,252290446887,0,1762922031015,[(0,345677466)],[2,3,7,15,19,23,31,47,63,95,127]⟩ .empty .empty)) (.node 7 ⟨5,251599091955,0,1760502288753,[(5,1037032398),(3,1037032398)],[7,15,23,31,47,63,95,127]⟩ (.node 5 ⟨4,251944769421,0,1761884998617,[(1,5142716691308)],[5,7,13,15,23,31,47,63,95,127]⟩ .empty .empty) (.node 13 ⟨6,251599091955,0,1760502288753,[(5,1037032398)],[13,15,31,47,63,95,127]⟩ .empty .empty))) (.node 47 ⟨11,250907737023,0,2006916218718,[(15,1728387330)],[47,63,127]⟩ (.node 23 ⟨9,251253414489,0,1758773901423,[(19,1382709864),(7,4609140991397)],[23,31,63,95,127]⟩ (.node 19 ⟨8,251599091955,0,1760502288753,[(3,4608795313931)],[19,23,31,63,95,127]⟩ .empty .empty) (.node 31 ⟨10,250907737023,0,1756699836627,[(23,1728387330),(15,1728387330)],[31,63,95,127]⟩ .empty .empty)) (.node 95 ⟨13,345677466,0,2765419728,[(31,1503372357342)],[95,127]⟩ (.node 63 ⟨12,250562059557,0,2004496476456,[(47,2074064796),(31,2074064796)],[63,127]⟩ .empty .empty) (.node 127 ⟨14,0,0,0,[(95,2419742262),(63,1753934416899)],[127]⟩ .empty .empty))))
noncomputable def view : Image := ⟨[0,1,2,3,5,7,13,15,19,23,31,47,63,95,127],15,127,-5358281576104,#[],[3,5,7,13,15,19,23,31,47,63,95],true,catalog⟩
noncomputable def q0 : List (Nat × Nat) := [(3,4192),(7,16),(15,9),(47,2)]
noncomputable def qs : List (Nat × Nat) := q0
noncomputable def row : Evidence := ⟨key,packet,[]⟩
theorem checked : Rapid.certify row view qs = true := by decide +kernel
theorem excluded : Impossible ([0,0,1,5,3,15,31],7) := by
  intro α R A L g
  exact FastBoard.certified row checked
end NOTTKernel.R09920

namespace NOTTKernel.R09921
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096

noncomputable def key : Node := ([0,0,1,5,3,15,47],7)
noncomputable def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10001796147402,[],[[321457724127700000,0,1,2],[402828394866100000,0,3,4],[259270729798400000,0,4,5],[1646881045640000000,1,6],[2565924860000000,1,0],[2565924860000000,1,1],[2565924860000000,1,2],[2565924860000000,1,3],[2565924860000000,1,4],[2565924860000000,1,5]]⟩

noncomputable def catalog : SiteCache.Index := (.node 15 ⟨7,165201289536,0,1320840538830,[(13,1026369944),(7,1026369944)],[15,31,47,63,111,127]⟩ (.node 3 ⟨3,165714474508,0,1323149871204,[(2,513184972),(1,513184972)],[3,7,15,19,23,31,47,63,111,127]⟩ (.node 1 ⟨1,165971066994,0,1323919648662,[(0,256592486)],[1,3,5,7,13,15,19,23,31,47,63,111,127]⟩ (.node 0 ⟨0,166227659480,0,1324432833634,[],[0,1,2,3,5,7,13,15,19,23,31,47,63,111,127]⟩ .empty .empty) (.node 2 ⟨2,165971066994,0,1323919648662,[(0,256592486)],[2,3,7,15,19,23,31,47,63,111,127]⟩ .empty .empty)) (.node 7 ⟨5,165457882022,0,1322123501260,[(5,769777458),(3,769777458)],[7,15,23,31,47,63,111,127]⟩ (.node 5 ⟨4,165714474508,0,1323149871204,[(1,3215090426249)],[5,7,13,15,23,31,47,63,111,127]⟩ .empty .empty) (.node 13 ⟨6,165457882022,0,1322123501260,[(5,769777458)],[13,15,31,47,63,111,127]⟩ .empty .empty))) (.node 47 ⟨11,164944697050,0,1154869471836,[(15,2593990260414)],[47,63,111,127]⟩ (.node 23 ⟨9,165201289536,0,1320840538830,[(19,1026369944),(7,4029310318605)],[23,31,63,127]⟩ (.node 19 ⟨8,165457882022,0,1322123501260,[(3,4029053726119)],[19,23,31,63,127]⟩ .empty .empty) (.node 31 ⟨10,164944697050,0,1319300983914,[(23,1282962430),(15,1282962430)],[31,63,127]⟩ .empty .empty)) (.node 111 ⟨13,256592486,0,2052739888,[(47,988128627384)],[111,127]⟩ (.node 63 ⟨12,164688104564,0,1317504836512,[(47,1539554916),(31,1539554916)],[63,127]⟩ .empty .empty) (.node 127 ⟨14,0,0,0,[(111,1796147402),(63,1152816731948)],[127]⟩ .empty .empty))))
noncomputable def view : Image := ⟨[0,1,2,3,5,7,13,15,19,23,31,47,63,111,127],15,127,-4666404005469,#[],[3,5,7,13,15,19,23,31,47,63,111],true,catalog⟩
noncomputable def q0 : List (Nat × Nat) := [(3,64),(5,8),(7,8),(13,12),(15,10),(31,3)]
noncomputable def qs : List (Nat × Nat) := q0
noncomputable def row : Evidence := ⟨key,packet,[]⟩
theorem checked : Rapid.certify row view qs = true := by decide +kernel
theorem excluded : Impossible ([0,0,1,5,3,15,47],7) := by
  intro α R A L g
  exact FastBoard.certified row checked
end NOTTKernel.R09921

namespace NOTTKernel.R09922
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096

noncomputable def key : Node := ([0,0,1,5,3,15,63],7)
noncomputable def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10001658674577,[],[[492390331244400000,0,1,2],[486123545210400000,0,3,4],[2150981889630000000,1,6],[2369535110000000,1,0],[2369535110000000,1,1],[2369535110000000,1,2],[2369535110000000,1,3],[2369535110000000,1,4],[2369535110000000,1,5]]⟩

noncomputable def catalog : SiteCache.Index := (.node 15 ⟨7,215572095985,0,1723865907347,[(13,947814044),(7,947814044)],[15,31,47,63,127]⟩ (.node 3 ⟨3,216046003007,0,1725998488946,[(2,473907022),(1,473907022)],[3,7,15,19,23,31,47,63,127]⟩ (.node 1 ⟨1,216282956518,0,1726709349479,[(0,236953511)],[1,3,5,7,13,15,19,23,31,47,63,127]⟩ (.node 0 ⟨0,216519910029,0,1727183256501,[],[0,1,2,3,5,7,13,15,19,23,31,47,63,127]⟩ .empty .empty) (.node 2 ⟨2,216282956518,0,1726709349479,[(0,236953511)],[2,3,7,15,19,23,31,47,63,127]⟩ .empty .empty)) (.node 7 ⟨5,215809049496,0,1725050674902,[(5,710860533),(3,710860533)],[7,15,23,31,47,63,127]⟩ (.node 5 ⟨4,216046003007,0,1725998488946,[(1,4924377219466)],[5,7,13,15,23,31,47,63,127]⟩ .empty .empty) (.node 13 ⟨6,215809049496,0,1725050674902,[(5,710860533)],[13,15,31,47,63,127]⟩ .empty .empty))) (.node 47 ⟨11,215335142474,0,1722444186281,[(15,1184767555)],[47,63,127]⟩ (.node 23 ⟨9,215572095985,0,1723865907347,[(19,947814044),(7,4862183266148)],[23,31,63,127]⟩ (.node 19 ⟨8,215809049496,0,1725050674902,[(3,4861946312637)],[19,23,31,63,127]⟩ .empty .empty) (.node 31 ⟨10,215335142474,0,1722444186281,[(23,1184767555),(15,1184767555)],[31,63,127]⟩ .empty .empty)) (.node 127 ⟨13,0,0,0,[(63,1505687322741)],[127]⟩ (.node 63 ⟨12,215098188963,0,1720785511704,[(47,1421721066),(31,1421721066)],[63,127]⟩ .empty .empty) .empty)))
noncomputable def view : Image := ⟨[0,1,2,3,5,7,13,15,19,23,31,47,63,127],14,127,-5070431239843,#[],[3,5,7,13,15,19,23,31,47,63],true,catalog⟩
noncomputable def q0 : List (Nat × Nat) := [(3,3072),(7,16),(15,17),(47,2)]
noncomputable def qs : List (Nat × Nat) := q0
noncomputable def row : Evidence := ⟨key,packet,[]⟩
theorem checked : Rapid.certify row view qs = true := by decide +kernel
theorem excluded : Impossible ([0,0,1,5,3,15,63],7) := by
  intro α R A L g
  exact FastBoard.certified row checked
end NOTTKernel.R09922
