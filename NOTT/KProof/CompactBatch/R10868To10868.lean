module

public import NOTT.KProof.SharedStart
public import NOTT.KProof.Replay2
public import NOTT.KProof.Codec
public import NOTT.KProof.Prices
public import NOTT.KProof.FastBoard
public import NOTT.KProof.NaturalStart

public import NOTT.KProof.Swift

@[expose] public section

namespace NOTTKernel.R10868
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096

noncomputable def key : Node := ([0,1,1,3,0,11],3)
noncomputable def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10003025189356,[],[[187311250947500000,0,2,3],[460710117550800000,0,3,4],[323294791428500000,0,4,5],[2873425989580000000,1,5],[5041982260000000,1,0],[5041982260000000,1,1],[5041982260000000,1,2],[5041982260000000,1,3],[5041982260000000,1,4]]⟩

noncomputable def catalog : SiteCache.Index := (.node 19 ⟨9,288350995410,0,2016944373192,[(17,1512594678),(3,4608613770186)],[19,23,27,31,59,63]⟩ (.node 7 ⟨4,288350995410,0,2016944373192,[(5,1512594678),(3,1512594678)],[7,15,23,31,47,63]⟩ (.node 3 ⟨2,288855193636,0,2018961166096,[(1,1008396452)],[3,7,11,15,19,23,27,31,43,47,59,63]⟩ (.node 1 ⟨1,289359391862,0,2020473760774,[(0,504198226)],[1,3,5,7,11,15,17,19,21,23,27,31,43,47,59,63]⟩ (.node 0 ⟨0,289863590088,0,2021482157226,[],[0,1,3,5,7,11,15,16,17,19,21,23,27,31,43,47,59,63]⟩ .empty .empty) .empty) (.node 5 ⟨3,288855193636,0,2018961166096,[(1,1008396452)],[5,7,15,21,23,31,47,63]⟩ .empty .empty)) (.node 16 ⟨7,289359391862,0,2020473760774,[(0,4607605373734)],[16,17,19,21,23,27,31,59,63]⟩ (.node 15 ⟨6,287846797184,0,2014423382062,[(11,2016792904),(7,2016792904)],[15,31,47,63]⟩ (.node 11 ⟨5,288350995410,0,1730105972460,[(3,1874625104153)],[11,15,27,31,43,47,59,63]⟩ .empty .empty) .empty) (.node 17 ⟨8,288855193636,0,2018961166096,[(16,1008396452),(1,4608109571960)],[17,19,21,23,27,31,59,63]⟩ .empty .empty))) (.node 43 ⟨14,1008396452,0,6554576938,[(11,4382318310117)],[43,47,59,63]⟩ (.node 27 ⟨12,287846797184,0,1727584981330,[(19,1875129302379),(11,2016792904)],[27,31,59,63]⟩ (.node 23 ⟨11,287846797184,0,2014423382062,[(21,2016792904),(19,2016792904),(7,4609117968412)],[23,31,63]⟩ (.node 21 ⟨10,288350995410,0,2016944373192,[(17,1512594678),(5,4608613770186)],[21,23,31,63]⟩ .empty .empty) .empty) (.node 31 ⟨13,287342598958,0,2011398192706,[(27,2520991130),(23,2520991130),(15,2520991130)],[31,63]⟩ .empty .empty)) (.node 59 ⟨16,504198226,0,3529387582,[(43,2520991130),(27,1436712994790)],[59,63]⟩ (.node 47 ⟨15,504198226,0,3529387582,[(43,2520991130),(15,4669660909075)],[47,63]⟩ .empty .empty) (.node 63 ⟨17,0,0,0,[(59,3025189356),(47,3025189356),(31,1724055593748)],[63]⟩ .empty .empty))))
noncomputable def view : Image := ⟨[0,1,3,5,7,11,15,16,17,19,21,23,27,31,43,47,59,63],18,63,-5367115085337,#[],[1,3,5,7,11,15,16,17,19,21,23,27,31,43,47,59],true,catalog⟩
noncomputable def q0 : List (Nat × Nat) := [(1,1572864),(3,128),(5,1665),(7,105),(11,25),(15,11)]
noncomputable def qs : List (Nat × Nat) := q0
noncomputable def row : Evidence := ⟨key,packet,[]⟩
theorem checked : Rapid.certify row view qs = true := by decide +kernel
theorem excluded : Impossible ([0,1,1,3,0,11],3) := by
  intro α R A L g
  exact FastBoard.certified row checked
end NOTTKernel.R10868
