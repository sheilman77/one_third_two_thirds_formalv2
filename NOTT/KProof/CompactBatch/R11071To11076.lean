module

public import NOTT.KProof.SharedStart
public import NOTT.KProof.Replay2
public import NOTT.KProof.Codec
public import NOTT.KProof.Prices
public import NOTT.KProof.FastBoard
public import NOTT.KProof.NaturalStart

public import NOTT.KProof.Swift

@[expose] public section

namespace NOTTKernel.R11071
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096

noncomputable def key : Node := ([0,1,3,7,15,0],0)
noncomputable def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1229895666284382057646166,[],[[6034784013622208540892700000,8,4,5],[503192101469000000,24,5,1214711769170000,7714446721778647],[25306495190636762743610000000,1,0],[25306495190636762743610000000,1,1],[25306495190636762743610000000,1,2],[25306495190636762743610000000,1,3],[25306495190636762743610000000,1,4],[25306495190636762743610000000,1,5]]⟩

noncomputable def catalog : SiteCache.Index := (.node 32 ⟨6,5072245651975,0,35297386230495,[(0,84675362713)],[32,33,35,39,47,63]⟩ (.node 7 ⟨3,5094421014689,0,30630368117514,[(3,62499999999)],[7,15,31,39,47,63]⟩ (.node 1 ⟨1,5136087681355,0,30776201450845,[(0,20833333333)],[1,3,7,15,31,33,35,39,47,63]⟩ (.node 0 ⟨0,5156921014688,0,30817868117511,[],[0,1,3,7,15,31,32,33,35,39,47,63]⟩ .empty .empty) (.node 3 ⟨2,5115254348022,0,30713701450846,[(1,41666666666)],[3,7,15,31,35,39,47,63]⟩ .empty .empty)) (.node 31 ⟨5,84675362713,0,592727538991,[(15,24944561593215)],[31,63]⟩ (.node 15 ⟨4,5073587681356,0,30526201450849,[(7,83333333332)],[15,31,47,63]⟩ .empty .empty) .empty)) (.node 39 ⟨9,5009745651976,0,35047386230499,[(35,83333333332),(7,338701450852)],[39,47,63]⟩ (.node 35 ⟨8,5030578985309,0,35151552897164,[(33,62499999999),(3,254026088139)],[35,39,47,63]⟩ (.node 33 ⟨7,5051412318642,0,35234886230496,[(32,41666666666),(1,169350725426)],[33,35,39,47,63]⟩ .empty .empty) .empty) (.node 63 ⟨11,0,0,0,[(47,29933473911858),(31,508052176278)],[63]⟩ (.node 47 ⟨10,4988912318643,0,34922386230501,[(39,104166666665),(15,423376813565)],[47,63]⟩ .empty .empty) .empty)))
noncomputable def view : Image := ⟨[0,1,3,7,15,31,32,33,35,39,47,63],12,63,-19359050383403,#[],[0,1,3,7,15,31,32,33,35,39,47],true,catalog⟩
noncomputable def q0 : List (Nat × Nat) := []
noncomputable def qs : List (Nat × Nat) := q0
noncomputable def row : Evidence := ⟨key,packet,[]⟩
theorem checked : Rapid.certify row view qs = true := by decide +kernel
theorem excluded : Impossible ([0,1,3,7,15,0],0) := by
  intro α R A L g
  exact FastBoard.certified row checked
end NOTTKernel.R11071

namespace NOTTKernel.R11072
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096

noncomputable def key : Node := ([0,1,3,7,15,0],3)
noncomputable def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10070202176608,[],[[52239946508740000,8,4,5],[477600534912600000,6,5],[117003627680000000,1,0],[117003627680000000,1,1],[117003627680000000,1,2],[117003627680000000,1,3],[117003627680000000,1,4],[117003627680000000,1,5]]⟩

noncomputable def catalog : SiteCache.Index := (.node 32 ⟨6,5282496464714,0,36860471625318,[(0,7879558488)],[32,33,35,39,47,63]⟩ (.node 7 ⟨3,5255274934898,0,31527828805108,[(3,35101088304)],[7,15,31,39,47,63]⟩ (.node 1 ⟨1,5278675660434,0,31609731344484,[(0,11700362768)],[1,3,7,15,31,33,35,39,47,63]⟩ (.node 0 ⟨0,5290376023202,0,31633132070020,[],[0,1,3,7,15,31,32,33,35,39,47,63]⟩ .empty .empty) (.node 3 ⟨2,5266975297666,0,31574630256180,[(1,23400725536)],[3,7,15,31,35,39,47,63]⟩ .empty .empty)) (.node 31 ⟨5,7879558488,0,55156909416,[(15,26178475068210)],[31,63]⟩ (.node 15 ⟨4,5243574572130,0,31469326991268,[(7,46801451072)],[15,31,47,63]⟩ .empty .empty) .empty)) (.node 39 ⟨9,5247395376410,0,36720067272102,[(35,46801451072),(7,31518233952)],[39,47,63]⟩ (.node 35 ⟨8,5259095739178,0,36778569085942,[(33,35101088304),(3,23638675464)],[35,39,47,63]⟩ (.node 33 ⟨7,5270796101946,0,36825370537014,[(32,23400725536),(1,15759116976)],[33,35,39,47,63]⟩ .empty .empty) .empty) (.node 63 ⟨11,0,0,0,[(47,31414170081852),(31,47277350928)],[63]⟩ (.node 47 ⟨10,5235695013642,0,36649865095494,[(39,58501813840),(15,39397792440)],[47,63]⟩ .empty .empty) .empty)))
noncomputable def view : Image := ⟨[0,1,3,7,15,31,32,33,35,39,47,63],12,63,-24273864363149,#[],[1,3,7,15,31,32,33,35,39,47],true,catalog⟩
noncomputable def q0 : List (Nat × Nat) := []
noncomputable def qs : List (Nat × Nat) := q0
noncomputable def row : Evidence := ⟨key,packet,[]⟩
theorem checked : Rapid.certify row view qs = true := by decide +kernel
theorem excluded : Impossible ([0,1,3,7,15,0],3) := by
  intro α R A L g
  exact FastBoard.certified row checked
end NOTTKernel.R11072

namespace NOTTKernel.R11073
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096

noncomputable def key : Node := ([0,1,3,7,15,1],0)
noncomputable def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1225962594028833639665114,[],[[6073558845850000000000000000,8,4,5],[500000000000000000,24,5,1214711769170000,7714446721778647],[18751374764722732775190000000,1,0],[18751374764722732775190000000,1,1],[18751374764722732775190000000,1,2],[18751374764722732775190000000,1,3],[18751374764722732775190000000,1,4],[18751374764722732775190000000,1,5]]⟩

noncomputable def catalog : SiteCache.Index := (.node 31 ⟨5,15436892307,0,108058246149,[(15,25077184461535)],[31,63]⟩ (.node 3 ⟨2,5061747569228,0,30339611630754,[(1,30873784614)],[3,7,15,31,35,39,47,63]⟩ (.node 1 ⟨1,5077184461535,0,30385922307675,[(0,15436892307)],[1,3,7,15,31,33,35,39,47,63]⟩ (.node 0 ⟨0,5092621353842,0,30416796092289,[],[0,1,3,7,15,31,33,35,39,47,63]⟩ .empty .empty) .empty) (.node 15 ⟨4,5030873784614,0,30200679599991,[(7,61747569228)],[15,31,47,63]⟩ (.node 7 ⟨3,5046310676921,0,30277864061526,[(3,46310676921)],[7,15,31,39,47,63]⟩ .empty .empty) .empty)) (.node 39 ⟨8,5030873784614,0,35200679599991,[(35,61747569228),(7,61747569228)],[39,47,63]⟩ (.node 35 ⟨7,5046310676921,0,35277864061526,[(33,46310676921),(3,46310676921)],[35,39,47,63]⟩ (.node 33 ⟨6,5061747569228,0,35339611630754,[(1,30873784614)],[33,35,39,47,63]⟩ .empty .empty) .empty) (.node 63 ⟨10,0,0,0,[(47,30092621353842),(31,92621353842)],[63]⟩ (.node 47 ⟨9,5015436892307,0,35108058246149,[(39,77184461535),(15,77184461535)],[47,63]⟩ .empty .empty) .empty)))
noncomputable def view : Image := ⟨[0,1,3,7,15,31,33,35,39,47,63],11,63,-21405867078803,#[],[0,1,3,7,15,31,33,35,39,47],true,catalog⟩
noncomputable def q0 : List (Nat × Nat) := []
noncomputable def qs : List (Nat × Nat) := q0
noncomputable def row : Evidence := ⟨key,packet,[]⟩
theorem checked : Rapid.certify row view qs = true := by decide +kernel
theorem excluded : Impossible ([0,1,3,7,15,1],0) := by
  intro α R A L g
  exact FastBoard.certified row checked
end NOTTKernel.R11073

namespace NOTTKernel.R11074
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096

noncomputable def key : Node := ([0,1,3,7,15,3],0)
noncomputable def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1221625096905016848897542,[],[[6073558845850000000000000000,8,4,5],[500000000000000000,24,5,1214711769170000,7714446721778647],[11522212891694748162570000000,1,0],[11522212891694748162570000000,1,1],[11522212891694748162570000000,1,2],[11522212891694748162570000000,1,3],[11522212891694748162570000000,1,4],[11522212891694748162570000000,1,5]]⟩

noncomputable def catalog : SiteCache.Index := (.node 31 ⟨5,9485553021,0,66398871147,[(15,25047427765105)],[31,63]⟩ (.node 3 ⟨2,5037942212084,0,30208682166462,[(1,18971106042)],[3,7,15,31,35,39,47,63]⟩ (.node 1 ⟨1,5047427765105,0,30237138825525,[(0,9485553021)],[1,3,7,15,31,35,39,47,63]⟩ (.node 0 ⟨0,5056913318126,0,30256109931567,[],[0,1,3,7,15,31,35,39,47,63]⟩ .empty .empty) .empty) (.node 15 ⟨4,5018971106042,0,30123312189273,[(7,37942212084)],[15,31,47,63]⟩ (.node 7 ⟨3,5028456659063,0,30170739954378,[(3,28456659063)],[7,15,31,39,47,63]⟩ .empty .empty) .empty)) (.node 47 ⟨8,5009485553021,0,35066398871147,[(39,47427765105),(15,47427765105)],[47,63]⟩ (.node 39 ⟨7,5018971106042,0,35123312189273,[(35,37942212084),(7,37942212084)],[39,47,63]⟩ (.node 35 ⟨6,5028456659063,0,35170739954378,[(3,28456659063)],[35,39,47,63]⟩ .empty .empty) .empty) (.node 63 ⟨9,0,0,0,[(47,30056913318126),(31,56913318126)],[63]⟩ .empty .empty)))
noncomputable def view : Image := ⟨[0,1,3,7,15,31,35,39,47,63],10,63,-23724076025187,#[],[0,1,3,7,15,31,35,39,47],true,catalog⟩
noncomputable def q0 : List (Nat × Nat) := []
noncomputable def qs : List (Nat × Nat) := q0
noncomputable def row : Evidence := ⟨key,packet,[]⟩
theorem checked : Rapid.certify row view qs = true := by decide +kernel
theorem excluded : Impossible ([0,1,3,7,15,3],0) := by
  intro α R A L g
  exact FastBoard.certified row checked
end NOTTKernel.R11074

namespace NOTTKernel.R11075
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096

noncomputable def key : Node := ([0,1,3,7,15,7],0)
noncomputable def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1216941970268762006670356,[],[[5948330828409981656459150000,8,4,5],[510309278350500000,24,5,1214711769170000,7714446721778647],[3717001831270011117260000000,1,0],[3717001831270011117260000000,1,1],[3717001831270011117260000000,1,2],[3717001831270011117260000000,1,3],[3717001831270011117260000000,1,4],[3717001831270011117260000000,1,5]]⟩

noncomputable def catalog : SiteCache.Index := (.node 15 ⟨4,5109212756861,0,30864522094854,[(7,12239946712)],[15,31,47,63]⟩ (.node 3 ⟨2,5115332730217,0,30892061974956,[(1,6119973356)],[3,7,15,31,39,47,63]⟩ (.node 1 ⟨1,5118392716895,0,30901241934990,[(0,3059986678)],[1,3,7,15,31,39,47,63]⟩ (.node 0 ⟨0,5121452703573,0,30907361908346,[],[0,1,3,7,15,31,39,47,63]⟩ .empty .empty) .empty) (.node 7 ⟨3,5112272743539,0,30879822028244,[(3,9179960034)],[7,15,31,39,47,63]⟩ .empty .empty)) (.node 47 ⟨7,4899967203173,0,34299770422211,[(39,15299933390),(15,1046227768440)],[47,63]⟩ (.node 39 ⟨6,4903027189851,0,34318130342279,[(7,836982214752)],[39,47,63]⟩ (.node 31 ⟨5,209245553688,0,1464718875816,[(15,24499836015865)],[31,63]⟩ .empty .empty) .empty) (.node 63 ⟨8,0,0,0,[(47,29399803219038),(31,1255473322128)],[63]⟩ .empty .empty)))
noncomputable def view : Image := ⟨[0,1,3,7,15,31,39,47,63],9,63,-26803079753659,#[],[0,1,3,7,15,31,39,47],true,catalog⟩
noncomputable def q0 : List (Nat × Nat) := [(31,31)]
noncomputable def qs : List (Nat × Nat) := q0
noncomputable def row : Evidence := ⟨key,packet,[]⟩
theorem checked : Rapid.certify row view qs = true := by decide +kernel
theorem excluded : Impossible ([0,1,3,7,15,7],0) := by
  intro α R A L g
  exact FastBoard.certified row checked
end NOTTKernel.R11075

namespace NOTTKernel.R11076
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096

noncomputable def key : Node := ([0,1,3,7,15,15,0],0)
noncomputable def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1226329532325363857110746,[],[[1412434521583153650537150000,7,4,5],[5367341585057815818846840000,7,5,6],[441861330505200000,24,6,1214711769170000,8602688867880647],[16596804507836183268090000000,1,0],[16596804507836183268090000000,1,1],[16596804507836183268090000000,1,2],[16596804507836183268090000000,1,3],[16596804507836183268090000000,1,4],[16596804507836183268090000000,1,5],[16596804507836183268090000000,1,6]]⟩

noncomputable def catalog : SiteCache.Index := (.node 64 ⟨8,5598838618083,0,40809689904500,[(0,13663162677)],[64,65,67,71,79,95,111,127]⟩ (.node 15 ⟨4,5846856456111,0,36573908940650,[(7,-1101376653528)],[15,31,47,63,79,95,111,127]⟩ (.node 3 ⟨2,5585175455406,0,35251840774448,[(1,27326325354)],[3,7,15,31,47,63,67,71,79,95,111,127]⟩ (.node 1 ⟨1,5598838618083,0,35292830262479,[(0,13663162677)],[1,3,7,15,31,47,63,65,67,71,79,95,111,127]⟩ (.node 0 ⟨0,5612501780760,0,35320156587833,[],[0,1,3,7,15,31,47,63,64,65,67,71,79,95,111,127]⟩ .empty .empty) .empty) (.node 7 ⟨3,5571512292729,0,35197188123740,[(3,40989488031)],[7,15,31,47,63,71,79,95,111,127]⟩ .empty .empty)) (.node 47 ⟨6,1479107041307,0,10367412451826,[(15,21838747074020)],[47,63,111,127]⟩ (.node 31 ⟨5,4381412577481,0,30683551205044,[(15,7327219393150)],[31,63,95,127]⟩ .empty .empty) (.node 63 ⟨7,13663162677,0,109305301416,[(47,8792663271780),(31,26206496488824)],[63,127]⟩ .empty .empty))) (.node 79 ⟨12,5833193293434,0,42297796932668,[(71,-1376720816910),(15,68315813385)],[79,95,111,127]⟩ (.node 67 ⟨10,5571512292729,0,40714047765761,[(65,40989488031),(3,40989488031)],[67,71,79,95,111,127]⟩ (.node 65 ⟨9,5585175455406,0,40768700416469,[(64,27326325354),(1,27326325354)],[65,67,71,79,95,111,127]⟩ .empty .empty) (.node 71 ⟨11,5557849130052,0,40645731952376,[(67,54652650708),(7,54652650708)],[71,79,95,111,127]⟩ .empty .empty)) (.node 111 ⟨14,1465443878630,0,11723551029040,[(79,26206496488824),(47,81978976062)],[111,127]⟩ (.node 95 ⟨13,4367749414804,0,34941995318432,[(79,8792663271780),(31,81978976062)],[95,127]⟩ .empty .empty) (.node 127 ⟨15,0,0,0,[(111,10258107150410),(95,30574245903628),(63,95642138739)],[127]⟩ .empty .empty))))
noncomputable def view : Image := ⟨[0,1,3,7,15,31,47,63,64,65,67,71,79,95,111,127],16,127,-26264597906580,#[],[0,1,3,7,15,31,47,63,64,65,67,71,79,95,111],true,catalog⟩
noncomputable def q0 : List (Nat × Nat) := []
noncomputable def qs : List (Nat × Nat) := q0
noncomputable def row : Evidence := ⟨key,packet,[]⟩
theorem checked : Rapid.certify row view qs = true := by decide +kernel
theorem excluded : Impossible ([0,1,3,7,15,15,0],0) := by
  intro α R A L g
  exact FastBoard.certified row checked
end NOTTKernel.R11076
