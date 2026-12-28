module

public import NOTT.KProof.SharedStart
public import NOTT.KProof.Replay2
public import NOTT.KProof.Codec
public import NOTT.KProof.Prices
public import NOTT.KProof.FastBoard
public import NOTT.KProof.NaturalStart

public import NOTT.KProof.Swift

@[expose] public section

namespace NOTTKernel.R10987
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096

noncomputable def key : Node := ([0,1,3,0,7],3)
noncomputable def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10001673495795,[],[[566874865388800000,0,2,3],[396295498600000000,0,3,4],[89498186940000000,1,3],[3600159397360000000,1,4],[3346991590000000,1,0],[3346991590000000,1,1],[3346991590000000,1,2]]⟩

noncomputable def catalog : SiteCache.Index := (.node 9 ⟨5,360685338054,0,2163107930847,[(8,669398318),(1,5686648291276)],[9,11,15,31]⟩ (.node 3 ⟨2,369300457589,0,2206183528522,[(1,669398318)],[3,7,11,15,23,31]⟩ (.node 1 ⟨1,369635156748,0,2207187625999,[(0,334699159)],[1,3,7,9,11,15,23,31]⟩ (.node 0 ⟨0,369969855907,0,2207857024317,[],[0,1,3,7,8,9,11,15,23,31]⟩ .empty .empty) .empty) (.node 8 ⟨4,361020037213,0,2164112028324,[(0,5677698472582)],[8,9,11,15,31]⟩ (.node 7 ⟨3,368965758430,0,2204844731886,[(3,1004097477)],[7,15,23,31]⟩ .empty .empty) .empty)) (.node 23 ⟨8,8949818694,0,53698912164,[(7,5403018744944)],[23,31]⟩ (.node 15 ⟨7,360015939736,0,2160095638416,[(11,1338796636),(7,35799274776)],[15,31]⟩ (.node 11 ⟨6,360350638895,0,2161769134211,[(9,1004097477),(3,5695598109970)],[11,15,31]⟩ .empty .empty) .empty) (.node 31 ⟨9,0,0,0,[(23,44749093470),(15,1800079698680)],[31]⟩ .empty .empty)))
noncomputable def view : Image := ⟨[0,1,3,7,8,9,11,15,23,31],10,31,-5555145687076,#[],[1,3,7,8,9,11,15,23],true,catalog⟩
noncomputable def q0 : List (Nat × Nat) := [(1,112),(3,12),(7,27),(23,4095)]
noncomputable def qs : List (Nat × Nat) := q0
noncomputable def row : Evidence := ⟨key,packet,[]⟩
theorem checked : Rapid.certify row view qs = true := by decide +kernel
theorem excluded : Impossible ([0,1,3,0,7],3) := by
  intro α R A L g
  exact FastBoard.certified row checked
end NOTTKernel.R10987

namespace NOTTKernel.R10988
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096

noncomputable def key : Node := ([0,1,3,0,8],3)
noncomputable def packet : Insertion.Rows.Replay.Packet := ⟨3540000000000,35905714285706700,[1,1,1,1,1,2,3,4,1,3,6,10],[[160909092518178600000,8,2,3],[129738702585949200000000,1,4],[3218181850364280000000000,5,3,4],[6818181136365000000000,9,25,1],[1011428571413400000000,1,0],[1011428571413400000000,1,1],[1011428571413400000000,1,2],[1011428571413400000000,1,3],[1,34,25,0,227272704545500000000000],[1,34,27,1,536363582727380000000000]]⟩

noncomputable def catalog : SiteCache.Index := (.node 11 ⟨6,7329870202596,0,39405195196096,[(9,85714285713),(3,-8096103977922)],[11,15,27,31]⟩ (.node 7 ⟨3,57142857142,0,3041558468826,[(3,13722078058440)],[7,15,31]⟩ (.node 1 ⟨1,4659740305193,0,21423376832459,[(0,28571428571)],[1,3,7,9,11,15,25,27,31]⟩ (.node 0 ⟨0,4688311733764,0,21480519689601,[],[0,1,3,7,8,9,11,15,24,25,27,31]⟩ .empty .empty) (.node 3 ⟨2,4631168876622,0,21337662546746,[(1,57142857142)],[3,7,11,15,27,31]⟩ .empty .empty)) (.node 9 ⟨5,7358441631167,0,38610389992199,[(8,57142857142),(1,-5397402651948)],[9,11,15,25,27,31]⟩ (.node 8 ⟨4,7387013059738,0,35968831523367,[(0,-2698701325974)],[8,9,11,15,24,25,27,31]⟩ .empty .empty) .empty)) (.node 25 ⟨9,4602597448051,64201328967,27587013259735,[(24,85714285713),(9,8267532549348)],[25,27,31]⟩ (.node 24 ⟨8,4631168876622,0,27701298974019,[(8,5511688366232)],[24,25,27,31]⟩ (.node 15 ⟨7,2755844183116,0,16535065098696,[(11,18296104077920),(7,-10794805303896)],[15,31]⟩ .empty .empty) .empty) (.node 31 ⟨11,0,0,0,[(27,22870130097400),(15,13779220915580)],[31]⟩ (.node 27 ⟨10,4574026019480,-151515136364,27444156116880,[(25,114285714284),(11,11023376732464)],[27,31]⟩ .empty .empty) .empty)))
noncomputable def view : Image := ⟨[0,1,3,7,8,9,11,15,24,25,27,31],12,31,-16198539126928,#[],[1,3,7,8,9,11,15,24,25,27],true,catalog⟩
noncomputable def q0 : List (Nat × Nat) := []
noncomputable def qs : List (Nat × Nat) := q0
noncomputable def row : Evidence := ⟨key,packet,[]⟩
theorem checked : Rapid.certify row view qs = true := by decide +kernel
theorem excluded : Impossible ([0,1,3,0,8],3) := by
  intro α R A L g
  exact FastBoard.certified row checked
end NOTTKernel.R10988

namespace NOTTKernel.R10989
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096

noncomputable def key : Node := ([0,1,3,0,9],3)
noncomputable def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10142857142855,[],[[50000000000000000,8,2,3],[47061437158620000000,1,4],[322427712709000000000,5,3,4],[285714285710000000,1,0],[285714285710000000,1,1],[285714285710000000,1,2],[285714285710000000,1,3]]⟩

noncomputable def catalog : SiteCache.Index := (.node 9 ⟨5,9440858860295,0,47849149726893,[(8,57142857142),(1,-8653146292022)],[9,11,15,25,27,31]⟩ (.node 3 ⟨2,5085714285713,0,24783716003147,[(1,57142857142)],[3,7,11,15,27,31]⟩ (.node 1 ⟨1,5114285714284,0,24869430288860,[(0,28571428571)],[1,3,7,9,11,15,25,27,31]⟩ (.node 0 ⟨0,5142857142855,0,24926573146002,[],[0,1,3,7,8,9,11,15,25,27,31]⟩ .empty .empty) .empty) (.node 8 ⟨4,9469430288866,0,47934864012606,[(0,-4326573146011)],[8,9,11,15,25,27,31]⟩ (.node 7 ⟨3,57142857142,0,4669430288863,[(3,15085714285713)],[7,15,31]⟩ .empty .empty) .empty)) (.node 25 ⟨8,5057142857142,0,30314285714281,[(9,13151148009459)],[25,27,31]⟩ (.node 15 ⟨7,4383716003153,0,26302296018918,[(11,20114285714284),(7,-17306292584044)],[15,31]⟩ (.node 11 ⟨6,9412287431724,0,51445153161773,[(9,85714285713),(3,-12979719438033)],[11,15,27,31]⟩ .empty .empty) .empty) (.node 31 ⟨10,0,0,0,[(27,25142857142855),(15,21918580015765)],[31]⟩ (.node 27 ⟨9,5028571428571,0,30171428571426,[(25,114285714284),(11,17534864012612)],[27,31]⟩ .empty .empty) .empty)))
noncomputable def view : Image := ⟨[0,1,3,7,8,9,11,15,25,27,31],11,31,-22065466900162,#[],[1,3,7,8,9,11,15,25,27],true,catalog⟩
noncomputable def q0 : List (Nat × Nat) := [(7,2)]
noncomputable def qs : List (Nat × Nat) := q0
noncomputable def row : Evidence := ⟨key,packet,[]⟩
theorem checked : Rapid.certify row view qs = true := by decide +kernel
theorem excluded : Impossible ([0,1,3,0,9],3) := by
  intro α R A L g
  exact FastBoard.certified row checked
end NOTTKernel.R10989

namespace NOTTKernel.R10990
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096

noncomputable def key : Node := ([0,1,3,0,11],3)
noncomputable def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10142857142855,[],[[50000000000000000,8,2,3],[46716122116520000000,1,4],[356959216919000000000,5,3,4],[285714285710000000,1,0],[285714285710000000,1,1],[285714285710000000,1,2],[285714285710000000,1,3]]⟩

noncomputable def catalog : SiteCache.Index := (.node 9 ⟨5,9371795851875,0,51145060825537,[(8,57142857142),(1,-8515020275182)],[9,11,15,27,31]⟩ (.node 3 ⟨2,5085714285713,0,24714652994727,[(1,57142857142)],[3,7,11,15,27,31]⟩ (.node 1 ⟨1,5114285714284,0,24800367280440,[(0,28571428571)],[1,3,7,9,11,15,27,31]⟩ (.node 0 ⟨0,5142857142855,0,24857510137582,[],[0,1,3,7,8,9,11,15,27,31]⟩ .empty .empty) .empty) (.node 8 ⟨4,9400367280446,0,51230775111250,[(0,-4257510137591)],[8,9,11,15,27,31]⟩ (.node 7 ⟨3,57142857142,0,4600367280443,[(3,15085714285713)],[7,15,31]⟩ .empty .empty) .empty)) (.node 27 ⟨8,5028571428571,0,30171428571426,[(11,17258611978932)],[27,31]⟩ (.node 15 ⟨7,4314652994733,0,25887917968398,[(11,20114285714284),(7,-17030040550364)],[15,31]⟩ (.node 11 ⟨6,9343224423304,0,51030775111253,[(9,85714285713),(3,-12772530412773)],[11,15,27,31]⟩ .empty .empty) .empty) (.node 31 ⟨9,0,0,0,[(27,25142857142855),(15,21573264973665)],[31]⟩ .empty .empty)))
noncomputable def view : Image := ⟨[0,1,3,7,8,9,11,15,27,31],10,31,-21845846533386,#[],[1,3,7,8,9,11,15,27],true,catalog⟩
noncomputable def q0 : List (Nat × Nat) := [(7,2)]
noncomputable def qs : List (Nat × Nat) := q0
noncomputable def row : Evidence := ⟨key,packet,[]⟩
theorem checked : Rapid.certify row view qs = true := by decide +kernel
theorem excluded : Impossible ([0,1,3,0,11],3) := by
  intro α R A L g
  exact FastBoard.certified row checked
end NOTTKernel.R10990

namespace NOTTKernel.R10991
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096

noncomputable def key : Node := ([0,1,3,0,15],3)
noncomputable def packet : Insertion.Rows.Replay.Packet := ⟨2316000000000,23490857142852180,[1,1,1,1,1,2,3,4,4],[[112611169282580520000,8,2,3],[72098170715568000000000,1,4],[4117471285271688000000000,5,3,4],[826121947518000000000,9,15,4],[661714285704360000000,1,0],[661714285704360000000,1,1],[661714285704360000000,1,2],[661714285704360000000,1,3],[1,34,15,0,20653048687950000000000],[1,34,31,1,159441535870974000000000]]⟩

noncomputable def catalog : SiteCache.Index := (.node 8 ⟨4,6283237046742,0,32665680700279,[(0,-1278066895140)],[8,9,11,15,31]⟩ (.node 3 ⟨2,4948027294460,0,21184461787264,[(1,57142857142)],[3,7,11,15,31]⟩ (.node 1 ⟨1,4976598723031,0,21270176072977,[(0,28571428571)],[1,3,7,9,11,15,31]⟩ (.node 0 ⟨0,5005170151602,0,21327318930119,[],[0,1,3,7,8,9,11,15,31]⟩ .empty .empty) .empty) (.node 7 ⟨3,57142857142,0,1620924037992,[(3,14672653311954)],[7,15,31]⟩ .empty .empty)) (.node 15 ⟨7,1335209752282,8917551246,8011258513692,[(11,19563537749272),(7,-5112267580560)],[15,31]⟩ (.node 11 ⟨6,6226094189600,0,32465680700282,[(9,85714285713),(3,-3834200685420)],[11,15,31]⟩ (.node 9 ⟨5,6254665618171,0,32579966414566,[(8,57142857142),(1,-2556133790280)],[9,11,15,31]⟩ .empty .empty) .empty) (.node 31 ⟨8,0,-68843495627,0,[(15,6676048761410)],[31]⟩ .empty .empty)))
noncomputable def view : Image := ⟨[0,1,3,7,8,9,11,15,31],9,31,-12162118673126,#[],[1,3,7,8,9,11,15],true,catalog⟩
noncomputable def q0 : List (Nat × Nat) := []
noncomputable def qs : List (Nat × Nat) := q0
noncomputable def row : Evidence := ⟨key,packet,[]⟩
theorem checked : Rapid.certify row view qs = true := by decide +kernel
theorem excluded : Impossible ([0,1,3,0,15],3) := by
  intro α R A L g
  exact FastBoard.certified row checked
end NOTTKernel.R10991

namespace NOTTKernel.R10992
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096

noncomputable def key : Node := ([0,1,3,1,0],0)
noncomputable def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1221950297308797934863003,[],[[4671738331288771572841550000,7,2,3],[3737689680205006857694640000,7,3,4],[307701775439200000,24,4,1214711769170000,6827272709332647],[14477056277838812079840000000,1,0],[14477056277838812079840000000,1,1],[14477056277838812079840000000,1,2],[14477056277838812079840000000,1,3],[14477056277838812079840000000,1,4]]⟩

noncomputable def catalog : SiteCache.Index := (.node 16 ⟨7,3889482917053,0,21331253359976,[(0,11918099952)],[16,17,19,23,25,27,31]⟩ (.node 7 ⟨3,19682225935,0,106175255658,[(3,14441391196374)],[7,15,23,31]⟩ (.node 1 ⟨1,4845397391345,0,19397117817346,[(0,-943996374340)],[1,3,7,9,11,15,17,19,23,25,27,31]⟩ (.node 0 ⟨0,3901401017005,0,17509125068666,[],[0,1,3,7,9,11,15,16,17,19,23,25,27,31]⟩ .empty .empty) (.node 3 ⟨2,4833479291393,0,19361363517490,[(1,23836199904)],[3,7,11,15,19,23,27,31]⟩ .empty .empty)) (.node 11 ⟨5,4825715165410,0,24140493927002,[(9,35754299856),(3,23292377949)],[11,15,27,31]⟩ (.node 9 ⟨4,4837633265362,0,24188166326810,[(1,15528251966)],[9,11,15,25,27,31]⟩ .empty .empty) (.node 15 ⟨6,11918099952,0,71508599712,[(11,19255188261832),(7,31056503932)],[15,31]⟩ .empty .empty))) (.node 25 ⟨11,4825715165410,0,28942372892508,[(17,23292377949),(9,35754299856)],[25,27,31]⟩ (.node 19 ⟨9,4821561191441,0,24115570083188,[(17,35754299856),(3,35754299856)],[19,23,27,31]⟩ (.node 17 ⟨8,4833479291393,0,24163242482996,[(16,-1887992748680),(1,23836199904)],[17,19,23,25,27,31]⟩ .empty .empty) (.node 23 ⟨10,7764125983,0,46584755898,[(19,19255188261832),(7,47672399808)],[23,31]⟩ .empty .empty)) (.node 31 ⟨13,0,0,0,[(27,24068985327290),(23,38820629915),(15,59590499760)],[31]⟩ (.node 27 ⟨12,4813797065458,0,28882782392748,[(25,47672399808),(19,31056503932),(11,47672399808)],[27,31]⟩ .empty .empty) .empty)))
noncomputable def view : Image := ⟨[0,1,3,7,9,11,15,16,17,19,23,25,27,31],14,31,-13805706677564,#[],[0,1,3,7,9,11,15,16,17,19,23,25,27],true,catalog⟩
noncomputable def q0 : List (Nat × Nat) := [(7,223)]
noncomputable def qs : List (Nat × Nat) := q0
noncomputable def row : Evidence := ⟨key,packet,[]⟩
theorem checked : Rapid.certify row view qs = true := by decide +kernel
theorem excluded : Impossible ([0,1,3,1,0],0) := by
  intro α R A L g
  exact FastBoard.certified row checked
end NOTTKernel.R10992
