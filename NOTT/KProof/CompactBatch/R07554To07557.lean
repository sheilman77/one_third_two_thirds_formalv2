module

public import NOTT.KProof.SharedStart
public import NOTT.KProof.Replay2
public import NOTT.KProof.Codec
public import NOTT.KProof.Prices
public import NOTT.KProof.FastBoard
public import NOTT.KProof.NaturalStart

public import NOTT.KProof.Swift

@[expose] public section

namespace NOTTKernel.R07554
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096

noncomputable def key : Node := ([0,0,1,7,2,18],1)
noncomputable def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10086154998748,[],[[50000000000000000,7,3,4],[25143591664580000000,1,5],[2500000000000000000000,5,4,5],[143591664580000000,1,0],[143591664580000000,1,1],[143591664580000000,1,2],[143591664580000000,1,3],[143591664580000000,1,4]]⟩

noncomputable def catalog : SiteCache.Index := (.node 18 ⟨7,6300186665832,0,37772401662076,[(2,28718332916)],[18,19,23,31,50,51,55,63]⟩ (.node 3 ⟨3,6300186665832,0,31529651662076,[(2,28718332916),(1,-7456781667084)],[3,7,15,19,23,31,51,55,63]⟩ (.node 1 ⟨1,2571795832290,0,16601729161450,[(0,14359166458)],[1,3,5,7,15,19,23,31,51,55,63]⟩ (.node 0 ⟨0,2586154998748,0,16630447494366,[],[0,1,2,3,5,7,15,18,19,23,31,50,51,55,63]⟩ .empty .empty) (.node 2 ⟨2,6314545832290,0,31572729161450,[(0,-3728390833542)],[2,3,7,15,18,19,23,31,50,51,55,63]⟩ .empty .empty)) (.node 7 ⟨5,6285827499374,0,31472214996244,[(5,-11185172500626),(3,43077499374)],[7,15,23,31,55,63]⟩ (.node 5 ⟨4,2557436665832,0,16558651662076,[(1,28718332916)],[5,7,15,23,31,55,63]⟩ .empty .empty) (.node 15 ⟨6,28718332916,0,186669163954,[(7,25028436665832)],[15,31,63]⟩ .empty .empty))) (.node 50 ⟨11,6285827499374,0,43957714996244,[(18,43077499374)],[50,51,55,63]⟩ (.node 23 ⟨9,6271468332916,0,37643169163954,[(19,57436665832),(7,57436665832)],[23,31,55,63]⟩ (.node 19 ⟨8,6285827499374,0,37714964996244,[(18,43077499374),(3,43077499374)],[19,23,31,51,55,63]⟩ .empty .empty) (.node 31 ⟨10,14359166458,0,100514165206,[(23,31285545832290),(15,71795832290)],[31,63]⟩ .empty .empty)) (.node 55 ⟨13,6257109166458,0,43799764165206,[(51,71795832290),(23,71795832290)],[55,63]⟩ (.node 51 ⟨12,6271468332916,0,43885919163954,[(50,57436665832),(19,57436665832)],[51,55,63]⟩ .empty .empty) (.node 63 ⟨14,0,0,0,[(55,37542654998748),(31,86154998748)],[63]⟩ .empty .empty))))
noncomputable def view : Image := ⟨[0,1,2,3,5,7,15,18,19,23,31,50,51,55,63],15,63,-17152963304002,#[],[1,2,3,5,7,15,18,19,23,31,50,51,55],true,catalog⟩
noncomputable def q0 : List (Nat × Nat) := [(1,3),(5,3)]
noncomputable def qs : List (Nat × Nat) := q0
noncomputable def row : Evidence := ⟨key,packet,[]⟩
theorem checked : Rapid.certify row view qs = true := by decide +kernel
theorem excluded : Impossible ([0,0,1,7,2,18],1) := by
  intro α R A L g
  exact FastBoard.certified row checked
end NOTTKernel.R07554

namespace NOTTKernel.R07555
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096

noncomputable def key : Node := ([0,0,1,7,2,19],1)
noncomputable def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10083324651526,[],[[50000000000000000,7,3,4],[25138874419210000000,1,5],[2500000000000000000000,5,4,5],[138874419210000000,1,0],[138874419210000000,1,1],[138874419210000000,1,2],[138874419210000000,1,3],[138874419210000000,1,4]]⟩

noncomputable def catalog : SiteCache.Index := (.node 18 ⟨7,6298299767684,0,37762023722262,[(2,27774883842)],[18,19,23,31,51,55,63]⟩ (.node 3 ⟨3,6298299767684,0,31519273722262,[(2,27774883842),(1,-7457725116158)],[3,7,15,19,23,31,51,55,63]⟩ (.node 1 ⟨1,2569437209605,0,16589936048025,[(0,13887441921)],[1,3,5,7,15,19,23,31,51,55,63]⟩ (.node 0 ⟨0,2583324651526,0,16617710931867,[],[0,1,2,3,5,7,15,18,19,23,31,51,55,63]⟩ .empty .empty) (.node 2 ⟨2,6312187209605,0,31560936048025,[(0,-3728862558079)],[2,3,7,15,18,19,23,31,51,55,63]⟩ .empty .empty)) (.node 7 ⟨5,6284412325763,0,31463723954578,[(5,-11186587674237),(3,41662325763)],[7,15,23,31,55,63]⟩ (.node 5 ⟨4,2555549767684,0,16548273722262,[(1,27774883842)],[5,7,15,23,31,55,63]⟩ .empty .empty) (.node 15 ⟨6,27774883842,0,180536744973,[(7,25026549767684)],[15,31,63]⟩ .empty .empty))) (.node 51 ⟨11,6270524883842,0,43879786744973,[(19,55549767684)],[51,55,63]⟩ (.node 23 ⟨9,6270524883842,0,37637036744973,[(19,55549767684),(7,55549767684)],[23,31,55,63]⟩ (.node 19 ⟨8,6284412325763,0,37706473954578,[(18,41662325763),(3,41662325763)],[19,23,31,51,55,63]⟩ .empty .empty) (.node 31 ⟨10,13887441921,0,97212093447,[(23,31283187209605),(15,69437209605)],[31,63]⟩ .empty .empty)) (.node 63 ⟨13,0,0,0,[(55,37539824651526),(31,83324651526)],[63]⟩ (.node 55 ⟨12,6256637441921,0,43796462093447,[(51,69437209605),(23,69437209605)],[55,63]⟩ .empty .empty) .empty)))
noncomputable def view : Image := ⟨[0,1,2,3,5,7,15,18,19,23,31,51,55,63],14,63,-17139207816500,#[],[1,2,3,5,7,15,18,19,23,31,51,55],true,catalog⟩
noncomputable def q0 : List (Nat × Nat) := [(1,3),(5,3)]
noncomputable def qs : List (Nat × Nat) := q0
noncomputable def row : Evidence := ⟨key,packet,[]⟩
theorem checked : Rapid.certify row view qs = true := by decide +kernel
theorem excluded : Impossible ([0,0,1,7,2,19],1) := by
  intro α R A L g
  exact FastBoard.certified row checked
end NOTTKernel.R07555

namespace NOTTKernel.R07556
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096

noncomputable def key : Node := ([0,0,1,7,2,23],1)
noncomputable def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10075140861844,[],[[50000000000000000,7,3,4],[25125234769740000000,1,5],[2500000000000000000000,5,4,5],[125234769740000000,1,0],[125234769740000000,1,1],[125234769740000000,1,2],[125234769740000000,1,3],[125234769740000000,1,4]]⟩

noncomputable def catalog : SiteCache.Index := (.node 15 ⟨6,25046953948,0,162805200662,[(7,25021093907896)],[15,31,63]⟩ (.node 3 ⟨3,6292843907896,0,31489266493428,[(2,25046953948),(1,-7460453046052)],[3,7,15,19,23,31,55,63]⟩ (.node 1 ⟨1,2562617384870,0,16555836924350,[(0,12523476974)],[1,3,5,7,15,19,23,31,55,63]⟩ (.node 0 ⟨0,2575140861844,0,16580883878298,[],[0,1,2,3,5,7,15,18,19,23,31,55,63]⟩ .empty .empty) (.node 2 ⟨2,6305367384870,0,31526836924350,[(0,-3730226523026)],[2,3,7,15,18,19,23,31,55,63]⟩ .empty .empty)) (.node 7 ⟨5,6280320430922,0,31439172585532,[(5,-11190679569078),(3,37570430922)],[7,15,23,31,55,63]⟩ (.node 5 ⟨4,2550093907896,0,16518266493428,[(1,25046953948)],[5,7,15,23,31,55,63]⟩ .empty .empty) .empty)) (.node 31 ⟨10,12523476974,0,87664338818,[(23,31276367384870),(15,62617384870)],[31,63]⟩ (.node 19 ⟨8,6280320430922,0,37681922585532,[(18,37570430922),(3,37570430922)],[19,23,31,55,63]⟩ (.node 18 ⟨7,6292843907896,0,37732016493428,[(2,25046953948)],[18,19,23,31,55,63]⟩ .empty .empty) (.node 23 ⟨9,6267796953948,0,37619305200662,[(19,50093907896),(7,50093907896)],[23,31,55,63]⟩ .empty .empty)) (.node 63 ⟨12,0,0,0,[(55,37531640861844),(31,75140861844)],[63]⟩ (.node 55 ⟨11,6255273476974,0,43786914338818,[(23,62617384870)],[55,63]⟩ .empty .empty) .empty)))
noncomputable def view : Image := ⟨[0,1,2,3,5,7,15,18,19,23,31,55,63],13,63,-17099434598637,#[],[1,2,3,5,7,15,18,19,23,31,55],true,catalog⟩
noncomputable def q0 : List (Nat × Nat) := [(1,3),(5,3)]
noncomputable def qs : List (Nat × Nat) := q0
noncomputable def row : Evidence := ⟨key,packet,[]⟩
theorem checked : Rapid.certify row view qs = true := by decide +kernel
theorem excluded : Impossible ([0,0,1,7,2,23],1) := by
  intro α R A L g
  exact FastBoard.certified row checked
end NOTTKernel.R07556

namespace NOTTKernel.R07557
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096

noncomputable def key : Node := ([0,0,1,7,2,31],1)
noncomputable def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10057285207084,[],[[50000000000000000,7,3,4],[25095475345140000000,1,5],[2500000000000000000000,5,4,5],[95475345140000000,1,0],[95475345140000000,1,1],[95475345140000000,1,2],[95475345140000000,1,3],[95475345140000000,1,4]]⟩

noncomputable def catalog : SiteCache.Index := (.node 15 ⟨6,19095069028,0,124117948682,[(7,25009190138056)],[15,31,63]⟩ (.node 3 ⟨3,6280940138056,0,31423795759308,[(2,19095069028),(1,-7466404930972)],[3,7,15,19,23,31,63]⟩ (.node 1 ⟨1,2547737672570,0,16481438362850,[(0,9547534514)],[1,3,5,7,15,19,23,31,63]⟩ (.node 0 ⟨0,2557285207084,0,16500533431878,[],[0,1,2,3,5,7,15,18,19,23,31,63]⟩ .empty .empty) (.node 2 ⟨2,6290487672570,0,31452438362850,[(0,-3733202465486)],[2,3,7,15,18,19,23,31,63]⟩ .empty .empty)) (.node 7 ⟨5,6271392603542,0,31385605621252,[(5,-11199607396458),(3,28642603542)],[7,15,23,31,63]⟩ (.node 5 ⟨4,2538190138056,0,16452795759308,[(1,19095069028)],[5,7,15,23,31,63]⟩ .empty .empty) .empty)) (.node 23 ⟨9,6261845069028,0,37580617948682,[(19,38190138056),(7,38190138056)],[23,31,63]⟩ (.node 19 ⟨8,6271392603542,0,37628355621252,[(18,28642603542),(3,28642603542)],[19,23,31,63]⟩ (.node 18 ⟨7,6280940138056,0,37666545759308,[(2,19095069028)],[18,19,23,31,63]⟩ .empty .empty) .empty) (.node 63 ⟨11,0,0,0,[(31,57285207084)],[63]⟩ (.node 31 ⟨10,9547534514,0,66832741598,[(23,31261487672570),(15,47737672570)],[31,63]⟩ .empty .empty) .empty)))
noncomputable def view : Image := ⟨[0,1,2,3,5,7,15,18,19,23,31,63],12,63,-17012656116486,#[],[1,2,3,5,7,15,18,19,23,31],true,catalog⟩
noncomputable def q0 : List (Nat × Nat) := [(1,3),(5,3)]
noncomputable def qs : List (Nat × Nat) := q0
noncomputable def row : Evidence := ⟨key,packet,[]⟩
theorem checked : Rapid.certify row view qs = true := by decide +kernel
theorem excluded : Impossible ([0,0,1,7,2,31],1) := by
  intro α R A L g
  exact FastBoard.certified row checked
end NOTTKernel.R07557
