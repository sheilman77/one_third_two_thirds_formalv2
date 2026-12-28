module

public import NOTT.KProof.SharedStart
public import NOTT.KProof.Replay2
public import NOTT.KProof.Codec
public import NOTT.KProof.Prices
public import NOTT.KProof.FastBoard
public import NOTT.KProof.NaturalStart

public import NOTT.KProof.Swift

@[expose] public section

namespace NOTTKernel.R07620
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096

noncomputable def key : Node := ([0,0,1,7,5,21],1)
noncomputable def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10034123421375,[],[[120582440352450000,2,1,2],[37941755964750000,7,3,4],[24173360439450000000,1,5],[1382526789426000000000,5,4,5],[56872368960000000,1,0],[56872368960000000,1,1],[56872368960000000,1,2],[56872368960000000,1,3],[56872368960000000,1,4]]⟩

noncomputable def catalog : SiteCache.Index := (.node 15 ⟨6,11374473792,0,1103056097271,[(7,18971620711496)],[15,31,63]⟩ (.node 3 ⟨3,22748947583,0,5891459170309,[(2,11374473792),(1,4834672087890)],[3,7,15,23,31,55,63]⟩ (.node 1 ⟨1,2440084991528,0,13143467302144,[(0,5687236896)],[1,3,5,7,15,21,23,31,53,55,63]⟩ (.node 0 ⟨0,2445772228424,0,10743192968887,[],[0,1,2,3,5,7,15,21,23,31,53,55,63]⟩ .empty .empty) (.node 2 ⟨2,28436184479,0,5908520880997,[(0,2417336043945)],[2,3,7,15,23,31,55,63]⟩ .empty .empty)) (.node 7 ⟨5,4754279651666,0,24817581986641,[(5,7252008131835),(3,-14194592112249)],[7,15,23,31,55,63]⟩ (.node 5 ⟨4,7171615695611,0,34486926162421,[(1,-9463061408166)],[5,7,15,21,23,31,53,55,63]⟩ .empty .empty) .empty)) (.node 53 ⟨10,7160241221819,0,47704352508788,[(21,4139237018076)],[53,55,63]⟩ (.node 23 ⟨8,5777714432393,0,35701095848877,[(21,9669344175780),(7,-4093739122908)],[23,31,55,63]⟩ (.node 21 ⟨7,8195050476338,0,47787776068602,[(5,-3070304342181)],[21,23,31,53,55,63]⟩ .empty .empty) (.node 31 ⟨9,1034809254519,0,7243664781633,[(23,23714525889370),(15,-5117173903635)],[31,63]⟩ .empty .empty)) (.node 63 ⟨12,0,0,0,[(55,28457431067244),(31,6208855527114)],[63]⟩ (.node 55 ⟨11,4742905177874,0,33200336245118,[(53,12086680219725),(23,5174046272595)],[55,63]⟩ .empty .empty) .empty)))
noncomputable def view : Image := ⟨[0,1,2,3,5,7,15,21,23,31,53,55,63],13,63,-15048643078232,#[],[1,2,3,5,7,15,21,23,31,53,55],true,catalog⟩
noncomputable def q0 : List (Nat × Nat) := [(1,5),(2,8),(3,4),(15,2)]
noncomputable def qs : List (Nat × Nat) := q0
noncomputable def row : Evidence := ⟨key,packet,[]⟩
theorem checked : Rapid.certify row view qs = true := by decide +kernel
theorem excluded : Impossible ([0,0,1,7,5,21],1) := by
  intro α R A L g
  exact FastBoard.certified row checked
end NOTTKernel.R07620

namespace NOTTKernel.R07621
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096

noncomputable def key : Node := ([0,0,1,7,5,23],1)
noncomputable def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10029066301481,[],[[117835917622750000,2,1,2],[38216408237730000,7,3,4],[23615627360350000000,1,5],[1464922471318000000000,5,4,5],[48443835800000000,1,0],[48443835800000000,1,1],[48443835800000000,1,2],[48443835800000000,1,3],[48443835800000000,1,4]]⟩

noncomputable def catalog : SiteCache.Index := (.node 15 ⟨6,9688767160,0,954772867677,[(7,19105416136404)],[15,31,63]⟩ (.node 3 ⟨3,19377534319,0,5769881970414,[(2,9688767160),(1,4723125472070)],[3,7,15,23,31,55,63]⟩ (.node 1 ⟨1,2380940270354,0,12854570178519,[(0,4844383580)],[1,3,5,7,15,21,23,31,55,63]⟩ (.node 0 ⟨0,2385784653934,0,10507540593224,[],[0,1,2,3,5,7,15,21,23,31,55,63]⟩ .empty .empty) (.node 2 ⟨2,24221917899,0,5784415121154,[(0,2361562736035)],[2,3,7,15,23,31,55,63]⟩ .empty .empty)) (.node 7 ⟨5,4786042801261,0,24836543038182,[(5,7084688208105),(3,-14299995800826)],[7,15,23,31,55,63]⟩ (.node 5 ⟨4,7147605537296,0,34282793982322,[(1,-9533330533884)],[5,7,15,21,23,31,55,63]⟩ .empty .empty) .empty)) (.node 31 ⟨9,896640264717,0,6276481853019,[(23,23881770170505),(15,-4434757487785)],[31,63]⟩ (.node 23 ⟨8,5672994298818,0,34934606057625,[(21,9446250944140),(7,-3547805990228)],[23,31,55,63]⟩ (.node 21 ⟨7,8034557034853,0,46742419737800,[(5,-2660854492671)],[21,23,31,55,63]⟩ .empty .empty) .empty) (.node 63 ⟨11,0,0,0,[(55,28658124204606),(31,5379841588302)],[63]⟩ (.node 55 ⟨10,4776354034101,0,33434478238707,[(23,4483201323585)],[55,63]⟩ .empty .empty) .empty)))
noncomputable def view : Image := ⟨[0,1,2,3,5,7,15,21,23,31,55,63],12,63,-14647136815892,#[],[1,2,3,5,7,15,21,23,31,55],true,catalog⟩
noncomputable def q0 : List (Nat × Nat) := [(1,5),(2,8),(3,4),(15,2)]
noncomputable def qs : List (Nat × Nat) := q0
noncomputable def row : Evidence := ⟨key,packet,[]⟩
theorem checked : Rapid.certify row view qs = true := by decide +kernel
theorem excluded : Impossible ([0,0,1,7,5,23],1) := by
  intro α R A L g
  exact FastBoard.certified row checked
end NOTTKernel.R07621

namespace NOTTKernel.R07622
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096

noncomputable def key : Node := ([0,0,1,7,5,31],1)
noncomputable def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10017472748308,[],[[112414015714800000,2,1,2],[38758598428520000,7,3,4],[22511924390140000000,1,5],[1627579528556000000000,5,4,5],[29121247180000000,1,0],[29121247180000000,1,1],[29121247180000000,1,2],[29121247180000000,1,3],[29121247180000000,1,4]]⟩

noncomputable def catalog : SiteCache.Index := (.node 7 ⟨5,4847941180946,0,24869143064624,[(5,6753577317042),(3,-14508878046225)],[7,15,23,31,63]⟩ (.node 2 ⟨2,14560623589,0,5532708710478,[(0,2251192439014)],[2,3,7,15,23,31,63]⟩ (.node 1 ⟨1,2262840937885,0,12277549653366,[(0,2912124718)],[1,3,5,7,15,21,23,31,63]⟩ (.node 0 ⟨0,2265753062603,0,10035093588506,[],[0,1,2,3,5,7,15,21,23,31,63]⟩ .empty .empty) .empty) (.node 5 ⟨4,7099133619960,0,33873912820680,[(1,-9672585364150)],[5,7,15,21,23,31,63]⟩ (.node 3 ⟨3,11648498871,0,5523972336324,[(2,5824249436),(1,4502384878028)],[3,7,15,23,31,63]⟩ .empty .empty) .empty)) (.node 23 ⟨8,5465729841968,0,33417991962266,[(21,9004769756056),(7,-2471154644088)],[23,31,63]⟩ (.node 21 ⟨7,7716922280982,0,44673954157336,[(5,-1853365983066)],[21,23,31,63]⟩ (.node 15 ⟨6,5824249436,0,658558407074,[(7,19368467726040)],[15,31,63]⟩ .empty .empty) .empty) (.node 63 ⟨10,0,0,0,[(31,3741677462748)],[63]⟩ (.node 31 ⟨9,623612910458,0,4365290373206,[(23,24210584657550),(15,-3088943305110)],[31,63]⟩ .empty .empty) .empty)))
noncomputable def view : Image := ⟨[0,1,2,3,5,7,15,21,23,31,63],11,63,-13846698462470,#[],[1,2,3,5,7,15,21,23,31],true,catalog⟩
noncomputable def q0 : List (Nat × Nat) := [(1,5),(2,8),(3,4),(15,6)]
noncomputable def qs : List (Nat × Nat) := q0
noncomputable def row : Evidence := ⟨key,packet,[]⟩
theorem checked : Rapid.certify row view qs = true := by decide +kernel
theorem excluded : Impossible ([0,0,1,7,5,31],1) := by
  intro α R A L g
  exact FastBoard.certified row checked
end NOTTKernel.R07622
